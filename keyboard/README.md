# keyboard

QMK keymap `arn` for the Keebart Corne Choc Pro (46 keys, RP2040, Vial), copied into `~/vial-qmk-keebart` by `sync.sh`.
Sends macOS French (AZERTY) keycodes: set the input source to Français, not ABC or Français – PC. `~` `^` `` ` `` are sent with a space, so they type at once.

Legend: `▽` transparent, `·` unused, `D←` `D→` desktop (`⌃←` `⌃→`), `T←` `T→` tab (`⌃⇧⇥` `⌃⇥`), `CW` Caps Word, `ACC` accent.

## Home row

Tap = letter, hold = modifier. Opposite hand fires at once, same hand needs a beat.

```text
        q   s   d   f              j   k   l   m
        ⌘   ⌥   ⌃   ⇧              ⇧   ⌃   ⌥   ⌘
```

## BASE

```text
┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
│ESC│ A │ Z │ E │ R │ T │⌘␣ │   │ - │ Y │ U │ I │ O │ P │DEL│
├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
│TAB│ Q │ S │ D │ F │ G │CW │   │ACC│ H │ J │ K │ L │ M │ENT│
│   │ ⌘ │ ⌥ │ ⌃ │ ⇧ │   │   │   │   │   │ ⇧ │ ⌃ │ ⌥ │ ⌘ │   │
├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
│SFT│ W │ X │ C │ V │ B │           │ N │ , │ . │ ' │ _ │SFT│
└───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
            │ ⌘ │LOW│SPC│           │BSP│RAI│ : │
            └───┴───┴───┘           └───┴───┴───┘
```

## LOWER (left thumb)

```text
┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
│ ~ │ ! │ @ │ # │ $ │ % │ ▽ │   │D← │ [ │ ] │ ^ │ 1 │ 2 │ 3 │
├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
│CTL│ - │ + │ * │ = │ / │ \ │   │D→ │ ( │ ) │ " │ 4 │ 5 │ 6 │
├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
│SFT│ · │ & │ | │ < │ > │           │ { │ } │ ; │ 7 │ 8 │ 9 │
└───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
            │ ⌘ │///│SPC│           │ 0 │ADJ│ ? │
            └───┴───┴───┘           └───┴───┴───┘
```

## RAISE (right thumb)

```text
┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
│ ` │F1 │F2 │F3 │F4 │F5 │T← │   │ ▽ │F6 │F7 │F8 │F9 │F10│F11│
├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
│CTL│HOM│PUP│PDN│END│TAB│T→ │   │ ▽ │ ← │ ↓ │ ↑ │ → │ENT│F12│
├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
│SFT│UND│CUT│CPY│PST│⌘< │           │ ! │ ? │ ; │ : │ " │SFT│
└───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
            │ ⌘ │LOW│SPC│           │BSP│///│DEL│
            └───┴───┴───┘           └───┴───┴───┘
```

## ADJUST (both thumbs)

```text
┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
│RST│SRC│ · │ · │ · │ · │ ▽ │   │ ▽ │ · │ · │ · │ · │ · │SRC│
├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
│ · │ · │ · │ · │ · │ · │ ▽ │   │ ▽ │PRV│PLY│NXT│ · │ · │ · │
├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
│ · │ · │ · │CW │ · │ · │           │ · │MUT│V- │V+ │ · │ · │
└───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
            │ · │///│ · │           │ · │///│ · │
            └───┴───┴───┘           └───┴───┴───┘
```

## Accents

`ACC` cycles the accents of the letter just typed, through the macOS ABC dead keys.

| Letter | `ACC` taps        |
| ------ | ----------------- |
| `e`    | `é` `è` `ê` `ë` `e` |
| `a`    | `à` `â` `a`       |
| `u`    | `ù` `û` `ü` `u`   |
| `i`    | `î` `ï` `i`       |
| `o`    | `ô` `o`           |
| `c`    | `ç` `c`           |

## Rules

- One thumb holds the layer, the other hand acts: tabs on RAISE are on the left inner keys, desktops on LOWER on the right inner keys.
- `DEL` on RAISE sits on the outer right thumb: under the held RAISE key it could never fire.
- Per-key lighting stays on (no idle timeout), it turns off only when the Mac sleeps. Colour and effect can be changed in Vial.
- `RST` = bootloader. Tap both shifts for Caps Word.
- Visual: https://claude.ai/artifact/CWATgtuBAvJvbUjuY75xjT

## Flash

Build from the Keebart fork (`github.com/Keebart/vial-qmk-keebart`, branch `vial`): upstream QMK has no `keebart/corne_choc_pro`.

| Command                                                                     | Does  |
| --------------------------------------------------------------------------- | ----- |
| `qmk compile -kb keebart/corne_choc_pro/standard -km arn`                    | build |
| `picotool load -x ~/vial-qmk-keebart/keebart_corne_choc_pro_standard_arn.uf2` | flash |

Put each half in bootloader first: hold `A` on the left half (or `P` on the right half) while plugging that half in, or hold BOOT, tap RESET, release BOOT through the holes underneath. Flash both halves.

The work Mac (MDM) refuses to mount the `RPI-RP2` drive, so `qmk flash` waits forever: `picotool` (`brew install picotool`) writes over USB without the drive.
