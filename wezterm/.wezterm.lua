local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- Font
config.font = wezterm.font('JetBrainsMono NF')
config.font_size = 14.0

-- ─── APPEARANCE ─────────────────────────────────────────────
config.color_scheme = 'Tokyo Night'
config.window_background_opacity = 0.92
config.macos_window_background_blur = 30
config.window_decorations = 'TITLE|RESIZE'
-- bottom must not be 0: the window height is rarely an exact multiple of the cell
-- height, and with nothing to absorb the remainder the last row gets clipped
config.window_padding = { left = 8, right = 8, top = 8, bottom = 8 }
config.use_fancy_tab_bar = false        -- the macOS fancy bar looks like a title bar

config.native_macos_fullscreen_mode = true
-- ─── KEYBOARD ───────────────────────────────────────────────
-- Left Option reaches the shell as Meta: fzf's Alt+C and zsh's Alt+B / Alt+F / Alt+.
-- Right Option composes, so the French layout's { } [ ] | \ ~ come through: the
-- keyboard sends them with right Option.
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- ─── PANES: split + navigation ──────────────────────────────
local NVIM_CMD_R = '\x1b[114;9u'

config.keys = {
  -- Split the current pane
  { key = 'd', mods = 'CMD',       action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } }, -- left | right
  { key = 'd', mods = 'CMD|SHIFT', action = act.SplitVertical   { domain = 'CurrentPaneDomain' } }, -- top / bottom
  -- Close the current pane
  { key = 'w', mods = 'CMD',       action = act.CloseCurrentPane { confirm = true } },
  -- Move focus between panes. CMD alone, not CMD|ALT: two fingers instead of
  -- three, and it keeps one rule for the whole machine, CMD outside nvim and
  -- CTRL inside it (nvim splits stay on CTRL+hjkl).
  -- Cost: CMD+h no longer hides WezTerm (CMD+m minimizes) and CMD+k no longer
  -- clears the scrollback (the `cl` alias does).
  { key = 'h', mods = 'CMD', action = act.ActivatePaneDirection 'Left' },
  { key = 'l', mods = 'CMD', action = act.ActivatePaneDirection 'Right' },
  { key = 'k', mods = 'CMD', action = act.ActivatePaneDirection 'Up' },
  { key = 'j', mods = 'CMD', action = act.ActivatePaneDirection 'Down' },

  { key = 'Backspace',  mods = 'CMD',       action = act.SendString '\x1b\x7f' },
  { key = 'Backspace',  mods = 'CMD|SHIFT', action = act.SendString '\x1bd' },
  { key = 'LeftArrow',  mods = 'CMD|SHIFT', action = act.SendString '\x1b[H' },
  { key = 'RightArrow', mods = 'CMD|SHIFT', action = act.SendString '\x1b[F' },
  { key = 'LeftArrow',  mods = 'CMD',       action = act.SendString '\x1bb' },
  { key = 'RightArrow', mods = 'CMD',       action = act.SendString '\x1bf' },
  { key = 'UpArrow',    mods = 'CMD',       action = act.SendString '\x1b{' },
  { key = 'DownArrow',  mods = 'CMD',       action = act.SendString '\x1b}' },
  { key = 'u',          mods = 'CMD',       action = act.SendString '\x1f' },
  { key = 'u',          mods = 'CMD|SHIFT', action = act.SendString '\x1bU' },
  { key = 'f',          mods = 'CTRL|CMD',  action = act.ToggleFullScreen },

  { key = 'r', mods = 'CMD', action = wezterm.action_callback(function(window, pane)
    local in_nvim = (pane:get_foreground_process_name() or ''):find('nvim')
    window:perform_action(in_nvim and act.SendString(NVIM_CMD_R) or act.ReloadConfiguration, pane)
  end) },

  -- Neovim alone on screen, the other panes keep running behind it
  { key = 'p', mods = 'CMD', action = wezterm.action_callback(function(_, pane)
    local tab = pane:tab()
    for _, info in ipairs(tab:panes_with_info()) do
      if info.is_zoomed then return tab:set_zoomed(false) end
    end
    for _, info in ipairs(tab:panes_with_info()) do
      if (info.pane:get_foreground_process_name() or ''):find('nvim') then
        info.pane:activate()
        break
      end
    end
    tab:set_zoomed(true)
  end) },
}

-- WezTerm cannot border the focused pane nor thicken the split: the other panes
-- are dimmed hard instead, and the status bar names the focused one
config.colors = {
  split = '#7aa2f7'
}
config.inactive_pane_hsb = { saturation = 0.5, brightness = 0.35 }

-- Fullscreen at launch: no config option does this, the gui-startup hook is required
local mux = wezterm.mux
-- The first workspace takes the name of the folder WezTerm opens in, not "default"
wezterm.on('gui-startup', function(cmd)
  local spawn = cmd or {}
  spawn.workspace = (spawn.cwd or wezterm.home_dir):match('[^/]+$')
  local _, _, window = mux.spawn_window(spawn)
  mux.set_active_workspace(spawn.workspace)
  wezterm.GLOBAL.startup_workspace = spawn.workspace
  window:gui_window():toggle_fullscreen()
end)

-- New window (CMD + N) need to open wezterm in Fullscreen too
wezterm.on('window-focus-changed', function(window)
  local key = 'fullscreened_' .. window:window_id()
  if not window:is_focused() or wezterm.GLOBAL[key] then return end
  wezterm.GLOBAL[key] = true
  if not window:get_dimensions().is_full_screen then
    window:toggle_fullscreen()
  end
end)

-- ─── WORKSPACES: one Claude Code session per project ───────
-- One window, no tabs: each project is a workspace named after its folder.
--   CMD+o        open a project (creates it, or goes back to it)
--   CMD+i        switch session
--   CMD+e        exit a session without going to it (Esc cancels)
local HOME = os.getenv('HOME')
local PROJECT_ROOTS = { HOME .. '/ibanfirst', HOME .. '/raph' }

-- Tokyo Night night palette
local C = {
  bg = '#1a1b26', fg = '#c0caf5', dim = '#565f89',
  blue = '#7aa2f7', green = '#9ece6a', dark = '#16161e', orange = '#ff9e64',
}
local ICON = {
  terminal = '\u{f489}', folder = '\u{f07b}', clock = '\u{f017}',
  arrow = '\u{e0b0}', active = '●', idle = '○',
}

local function is_open(name)
  for _, open in ipairs(mux.get_workspace_names()) do
    if open == name then return true end
  end
  return false
end

-- the path under its root: `data-ai`, or `nao/data-nao` for a nested repo, so
-- two nested repos with the same name never share a session
local function project_name(path)
  for _, root in ipairs(PROJECT_ROOTS) do
    if path:sub(1, #root + 1) == root .. '/' then return path:sub(#root + 2) end
  end
  return path:match('[^/]+$')
end

-- folder icon, parent dimmed, name bold, green dot when already open
local function project_label(path)
  local parent, name = path:sub(#HOME + 2):match('^(.*/)([^/]+)$')
  return wezterm.format {
    { Foreground = { Color = C.blue } }, { Text = ICON.folder .. '  ' },
    { Foreground = { Color = C.dim } }, { Text = parent },
    { Foreground = { Color = C.fg } }, { Attribute = { Intensity = 'Bold' } }, { Text = name },
    'ResetAttributes',
    { Foreground = { Color = C.green } }, { Text = is_open(project_name(path)) and ('  ' .. ICON.active) or '' },
  }
end

local function list_projects()
  local paths, seen = {}, {}
  for _, root in ipairs(PROJECT_ROOTS) do
    for _, pattern in ipairs({ '/*/.git', '/*/*/.git' }) do
      for _, git_dir in ipairs(wezterm.glob(root .. pattern)) do
        local path = git_dir:gsub('/%.git$', '')
        if not seen[path] then
          seen[path] = true
          table.insert(paths, path)
        end
      end
    end
  end
  table.sort(paths)
  local projects = {}
  for _, path in ipairs(paths) do
    table.insert(projects, { id = path, label = project_label(path) })
  end
  return projects
end

-- Claude Code keeps a project's conversations in ~/.claude/projects/<path with
-- every non-alphanumeric character turned into a dash>
local function has_claude_conversation(path)
  local dir = HOME .. '/.claude/projects/' .. path:gsub('[^%w]', '-')
  return #wezterm.glob(dir .. '/*.jsonl') > 0
end

-- --ide connects to the project's Neovim (claudecode.nvim), whose server must
-- be up first: hence the pause
local function claude_command(path)
  local flags = has_claude_conversation(path) and ' --chrome --ide --continue' or ' --chrome --ide'
  -- the shell stays once Claude exits, so the workspace survives
  return { '/bin/zsh', '-lic', 'sleep 1; claude' .. flags .. '; exec zsh' }
end

-- Claude on the left, the project in Neovim on the right, a shell under it
local function spawn_project_layout(name, path)
  local _, claude_pane = mux.spawn_window { workspace = name, cwd = path, args = claude_command(path) }
  local nvim_pane = claude_pane:split {
    direction = 'Right', size = 0.6, cwd = path, args = { '/bin/zsh', '-lic', 'nvim; exec zsh' },
  }
  nvim_pane:split { direction = 'Bottom', size = 0.3, cwd = path }
  claude_pane:activate()
end

local function panes_of_workspace(name)
  local pane_ids = {}
  for _, mux_window in ipairs(mux.all_windows()) do
    if mux_window:get_workspace() == name then
      for _, tab in ipairs(mux_window:tabs()) do
        for _, p in ipairs(tab:panes()) do
          table.insert(pane_ids, tostring(p:pane_id()))
        end
      end
    end
  end
  return pane_ids
end

-- filled green dot and bold for the active session, empty dot for the others
-- the startup terminal is not a session: hidden from the bar and the lists
-- unless it is the one on screen, where it shows as ~
local function is_startup(name)
  return name == wezterm.GLOBAL.startup_workspace
end

local function visible_sessions(active)
  local names = {}
  for _, name in ipairs(mux.get_workspace_names()) do
    if not is_startup(name) or name == active then table.insert(names, name) end
  end
  return names
end

local function session_label(name)
  return is_startup(name) and '~' or name
end

local function workspace_choices(window, skip)
  local active = window:active_workspace()
  local choices = {}
  for _, name in ipairs(visible_sessions(active)) do
    if skip and skip[name] then goto continue end
    local is_active = name == active
    table.insert(choices, {
      id = name,
      label = wezterm.format {
        { Foreground = { Color = is_active and C.green or C.dim } },
        { Text = (is_active and ICON.active or ICON.idle) .. '  ' },
        { Foreground = { Color = is_active and C.fg or C.dim } },
        { Attribute = { Intensity = is_active and 'Bold' or 'Normal' } },
        { Text = session_label(name) },
      },
    })
    ::continue::
  end
  return choices
end

local open_project = wezterm.action_callback(function(window, pane)
  window:perform_action(act.InputSelector {
    title = 'Open a project',
    fuzzy = true,
    choices = list_projects(),
    action = wezterm.action_callback(function(win, p, path)
      if not path then return end
      local name = project_name(path)
      if not is_open(name) then spawn_project_layout(name, path) end
      win:perform_action(act.SwitchToWorkspace { name = name }, p)
    end),
  }, pane)
end)

local switch_session = wezterm.action_callback(function(window, pane)
  window:perform_action(act.InputSelector {
    title = 'Switch session',
    fuzzy = true,
    choices = workspace_choices(window),
    action = wezterm.action_callback(function(win, p, name)
      if name then win:perform_action(act.SwitchToWorkspace { name = name }, p) end
    end),
  }, pane)
end)

-- Enter closes the highlighted session and the list comes back without it, so
-- several can go in a row. Esc leaves the list.
-- closed: names already killed, kept out of the list while their panes die
local function close_picker(window, closed)
  local choices = workspace_choices(window, closed)
  if #choices == 0 then return end
  window:perform_action(act.InputSelector {
    title = 'Close session (Enter closes, Esc leaves)',
    fuzzy = true,
    choices = choices,
    action = wezterm.action_callback(function(win, _, name)
      if not name then return end
      local remaining = {}
      for _, other in ipairs(mux.get_workspace_names()) do
        if other ~= name and not closed[other] then table.insert(remaining, other) end
      end
      if #remaining == 0 then
        win:toast_notification('WezTerm', 'Last session, nothing to switch to', nil, 3000)
        return
      end
      if name == win:active_workspace() then
        -- the list's own pane is already gone: use the window's real one
        win:perform_action(act.SwitchToWorkspace { name = remaining[1] }, win:active_pane())
      end
      -- the Lua API cannot kill a pane, the CLI can
      for _, pane_id in ipairs(panes_of_workspace(name)) do
        wezterm.run_child_process {
          wezterm.executable_dir .. '/wezterm', 'cli', 'kill-pane', '--pane-id', pane_id,
        }
      end
      closed[name] = true
      -- let the switch settle before the list opens again
      wezterm.time.call_after(0.1, function() close_picker(win, closed) end)
    end),
  }, window:active_pane())
end

local close_session = wezterm.action_callback(function(window)
  close_picker(window, {})
end)

table.insert(config.keys, { key = 'o', mods = 'CMD',       action = open_project })
table.insert(config.keys, { key = 'i', mods = 'CMD',       action = switch_session })
table.insert(config.keys, { key = 'e', mods = 'CMD',       action = close_session })
-- no tabs and one window: CMD+t and CMD+n would open what the bar never shows
table.insert(config.keys, { key = 't', mods = 'CMD',       action = act.DisableDefaultAssignment })
table.insert(config.keys, { key = 'n', mods = 'CMD',       action = act.DisableDefaultAssignment })

-- The tab bar stays, at the top, as a status line: every open session, the
-- active one as a blue pill, then the active pane's folder and the time on the
-- right. Never the tabs.
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = false
config.show_tabs_in_tab_bar = false
config.show_new_tab_button_in_tab_bar = false
config.colors.tab_bar = { background = C.bg }

local function focused_pane_label(pane)
  local process = (pane:get_foreground_process_name() or ''):match('[^/]+$') or ''
  local text, color = 'zsh', C.dim
  if process:find('nvim') then
    text, color = 'nvim', C.green
  elseif process:find('claude') or (pane:get_title() or ''):find('Claude') then
    text, color = 'claude', C.orange
  end
  local tab = pane:tab()
  for _, info in ipairs(tab and tab:panes_with_info() or {}) do
    if info.is_zoomed then text = text .. ' · ZOOM' end
  end
  return { text = text, color = color }
end

wezterm.on('update-status', function(window, pane)
  local active = window:active_workspace()
  local cells = {}
  local function add(fg, bg, text, bold)
    table.insert(cells, { Foreground = { Color = fg } })
    table.insert(cells, { Background = { Color = bg } })
    table.insert(cells, { Attribute = { Intensity = bold and 'Bold' or 'Normal' } })
    table.insert(cells, { Text = text })
  end
  for _, name in ipairs(visible_sessions(active)) do
    if name == active then
      add(C.dark, C.blue, ' ' .. ICON.terminal .. ' ' .. session_label(name) .. ' ', true)
      add(C.blue, C.bg, ICON.arrow)
    else
      add(C.dim, C.bg, '  ' .. session_label(name) .. ' ')
    end
  end
  window:set_left_status(wezterm.format(cells))
  local focused = focused_pane_label(pane)
  local cwd = pane:get_current_working_dir()
  local folder = cwd and cwd.file_path:gsub('/$', ''):gsub('^' .. HOME, '~') or ''
  window:set_right_status(wezterm.format {
    { Background = { Color = focused.color } },
    { Foreground = { Color = C.dark } }, { Attribute = { Intensity = 'Bold' } }, { Text = ' ' .. focused.text .. ' ' },
    'ResetAttributes',
    { Background = { Color = C.bg } }, { Text = '  ' },
    { Foreground = { Color = C.blue } }, { Text = ICON.folder .. ' ' },
    { Foreground = { Color = C.fg } }, { Text = folder .. '   ' },
    { Foreground = { Color = C.dim } }, { Text = ICON.clock .. ' ' .. wezterm.strftime('%H:%M') .. '  ' },
  })
end)

return config
