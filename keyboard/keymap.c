// Copyright 2025 @arn
// SPDX-License-Identifier: GPL-2.0-or-later

#include QMK_KEYBOARD_H
#include "keymap_french_mac_iso.h"

// macOS input source: Français (Apple AZERTY), not ABC.

enum layers {
    _BASE,
    _LOWER,
    _RAISE,
    _ADJUST
};

enum custom_keycodes {
    ACCENT = SAFE_RANGE,
    DK_TILD,
    DK_CIRC,
    DK_GRV,
};

#define LOWER MO(_LOWER)
#define RAISE MO(_RAISE)
#define ADJUST MO(_ADJUST)

// ============================================================================
// HOME ROW MODS - tap = letter, hold = modifier
// ============================================================================
//
//   q  s  d  f          j  k  l  m
//   ⌘  ⌥  ⌃  ⇧          ⇧  ⌃  ⌥  ⌘
//
// Mirrored, so every modifier exists on both hands. CHORDAL_HOLD (config.h)
// only lets a hold through when the other key is on the opposite hand.

#define HM_Q LGUI_T(FR_Q)
#define HM_S LALT_T(FR_S)
#define HM_D LCTL_T(FR_D)
#define HM_F LSFT_T(FR_F)

#define HM_J RSFT_T(FR_J)
#define HM_K RCTL_T(FR_K)
#define HM_L LALT_T(FR_L)
#define HM_M RGUI_T(FR_M)

// ⌥ symbols go through RIGHT Option: WezTerm composes it into the character,
// while left Option (home row ⌥ on both hands) stays Meta for zsh and fzf.
#define AZ_LCBR RALT(FR_LPRN)
#define AZ_RCBR RALT(FR_RPRN)
#define AZ_LBRC RALT(S(FR_LPRN))
#define AZ_RBRC RALT(S(FR_RPRN))
#define AZ_PIPE RALT(S(FR_L))
#define AZ_BSLS RALT(S(FR_COLN))
#define AZ_TILD RALT(FR_N)
#define AZ_ACUT RALT(S(FR_AMPR))
#define AZ_CCCE RALT(FR_LCCE)

#define SPOTLT LGUI(KC_SPC)
#define DESK_L LCTL(KC_LEFT)
#define DESK_R LCTL(KC_RGHT)
#define TAB_L  LCTL(LSFT(KC_TAB))
#define TAB_R  LCTL(KC_TAB)
// Next window of the app: ⌘< on the macOS French layout.
#define WIN_NX G(FR_LABK)

// LAYOUT_split_3x6_3_ex2: the 7th key of the two top rows is the inner key.
// On the right half, the inner key comes first.

const uint16_t PROGMEM keymaps[][MATRIX_ROWS][MATRIX_COLS] = {

    /* BASE
     * ┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
     * │ESC│ A │ Z │ E │ R │ T │⌘␣ │   │ - │ Y │ U │ I │ O │ P │DEL│
     * ├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
     * │TAB│ Q⌘│ S⌥│ D⌃│ F⇧│ G │CW │   │ACC│ H │ J⇧│ K⌃│ L⌥│ M⌘│ENT│
     * ├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
     * │SFT│ W │ X │ C │ V │ B │           │ N │ , │ . │ ' │ _ │SFT│
     * └───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
     *             │ ⌘ │LOW│SPC│           │BSP│RAI│ : │
     *             └───┴───┴───┘           └───┴───┴───┘
     */
    [_BASE] = LAYOUT_split_3x6_3_ex2(
        KC_ESC,  FR_A,    FR_Z,    FR_E,    FR_R,    FR_T,    SPOTLT,      FR_MINS, FR_Y,    FR_U,    FR_I,    FR_O,    FR_P,    KC_DEL,
        KC_TAB,  HM_Q,    HM_S,    HM_D,    HM_F,    FR_G,    CW_TOGG,     ACCENT,  FR_H,    HM_J,    HM_K,    HM_L,    HM_M,    KC_ENT,
        KC_LSFT, FR_W,    FR_X,    FR_C,    FR_V,    FR_B,                          FR_N,    FR_COMM, FR_DOT,  FR_QUOT, FR_UNDS, KC_RSFT,
                                            KC_LGUI, LOWER,   KC_SPC,      KC_BSPC, RAISE,   FR_COLN
    ),

    /* LOWER - symbols left, numpad right, desktops on the right inner keys
     * ┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
     * │ ~ │ ! │ @ │ # │ $ │ % │ ▽ │   │D← │ [ │ ] │ ^ │ 1 │ 2 │ 3 │
     * ├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
     * │CTL│ - │ + │ * │ = │ / │ \ │   │D→ │ ( │ ) │ " │ 4 │ 5 │ 6 │
     * ├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
     * │SFT│   │ & │ | │ < │ > │           │ { │ } │ ; │ 7 │ 8 │ 9 │
     * └───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
     *             │ ⌘ │///│SPC│           │ 0 │ADJ│ ? │
     *             └───┴───┴───┘           └───┴───┴───┘
     */
    [_LOWER] = LAYOUT_split_3x6_3_ex2(
        DK_TILD, FR_EXLM, FR_AT,   FR_HASH, FR_DLR,  FR_PERC, _______,     DESK_L,  AZ_LBRC, AZ_RBRC, DK_CIRC, FR_1,    FR_2,    FR_3,
        KC_LCTL, FR_MINS, FR_PLUS, FR_ASTR, FR_EQL,  FR_SLSH, AZ_BSLS,     DESK_R,  FR_LPRN, FR_RPRN, FR_DQUO, FR_4,    FR_5,    FR_6,
        KC_LSFT, XXXXXXX, FR_AMPR, AZ_PIPE, FR_LABK, FR_RABK,                       AZ_LCBR, AZ_RCBR, FR_SCLN, FR_7,    FR_8,    FR_9,
                                            KC_LGUI, _______, KC_SPC,      FR_0,    ADJUST,  FR_QUES
    ),

    /* RAISE - navigation and F-keys, browser/WezTerm tabs on the left inner keys
     * ┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
     * │ ` │F1 │F2 │F3 │F4 │F5 │T← │   │ ▽ │F6 │F7 │F8 │F9 │F10│F11│
     * ├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
     * │CTL│HOM│PUP│PDN│END│TAB│T→ │   │ ▽ │ ← │ ↓ │ ↑ │ → │ENT│F12│
     * ├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
     * │SFT│UND│CUT│CPY│PST│⌘< │           │ ! │ ? │ ; │ : │ " │SFT│
     * └───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
     *             │ ⌘ │LOW│SPC│           │BSP│///│DEL│
     *             └───┴───┴───┘           └───┴───┴───┘
     */
    [_RAISE] = LAYOUT_split_3x6_3_ex2(
        DK_GRV,  KC_F1,   KC_F2,   KC_F3,   KC_F4,   KC_F5,   TAB_L,       _______, KC_F6,   KC_F7,   KC_F8,   KC_F9,   KC_F10,  KC_F11,
        KC_LCTL, KC_HOME, KC_PGUP, KC_PGDN, KC_END,  KC_TAB,  TAB_R,       _______, KC_LEFT, KC_DOWN, KC_UP,   KC_RGHT, KC_ENT,  KC_F12,
        KC_LSFT, G(FR_Z), G(FR_X), G(FR_C), G(FR_V), WIN_NX,                        FR_EXLM, FR_QUES, FR_SCLN, FR_COLN, FR_DQUO, KC_RSFT,
                                            KC_LGUI, _______, KC_SPC,      KC_BSPC, _______, KC_DEL
    ),

    /* ADJUST - LOWER + RAISE together
     * ┌───┬───┬───┬───┬───┬───┬───┐   ┌───┬───┬───┬───┬───┬───┬───┐
     * │RST│SRC│   │   │   │   │ ▽ │   │ ▽ │   │   │   │   │   │SRC│
     * ├───┼───┼───┼───┼───┼───┼───┤   ├───┼───┼───┼───┼───┼───┼───┤
     * │   │   │   │   │   │   │ ▽ │   │ ▽ │PRV│PLY│NXT│   │   │   │
     * ├───┼───┼───┼───┼───┼───┼───┘   └───┼───┼───┼───┼───┼───┼───┤
     * │   │   │   │CW │   │   │           │   │MUT│V- │V+ │   │   │
     * └───┴───┴───┼───┼───┼───┤           ├───┼───┼───┼───┴───┴───┘
     *             │   │///│   │           │   │///│   │
     *             └───┴───┴───┘           └───┴───┴───┘
     */
    [_ADJUST] = LAYOUT_split_3x6_3_ex2(
        QK_BOOT, KC_WSCH, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, _______,     _______, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, KC_WSCH,
        XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, XXXXXXX, _______,     _______, KC_MPRV, KC_MPLY, KC_MNXT, XXXXXXX, XXXXXXX, XXXXXXX,
        XXXXXXX, XXXXXXX, XXXXXXX, CW_TOGG, XXXXXXX, XXXXXXX,                       XXXXXXX, KC_MUTE, KC_VOLD, KC_VOLU, XXXXXXX, XXXXXXX,
                                            XXXXXXX, _______, XXXXXXX,     XXXXXXX, _______, XXXXXXX
    )
};

layer_state_t layer_state_set_user(layer_state_t state) {
    return update_tri_layer_state(state, _LOWER, _RAISE, _ADJUST);
}

// Rows 0 to 3 of the matrix are the left half.
char chordal_hold_handedness(keypos_t key) {
    return key.row < MATRIX_ROWS / 2 ? 'L' : 'R';
}

// ============================================================================
// ACCENT KEY - cycles the accents of the letter just typed
// ============================================================================
//
// e ACC → é, ACC → è, ACC → ê, ACC → ë, ACC → e. Same for a, u, i, o, c.
// Lowercase é è à ù ç are direct AZERTY keys; the rest goes through dead keys.

typedef struct {
    uint16_t dead;
    uint16_t direct;
} accent_t;

static const accent_t accents_e[] = {{AZ_ACUT, FR_LEAC}, {FR_GRV, FR_LEGR}, {FR_CIRC, 0}, {FR_DIAE, 0}};
static const accent_t accents_a[] = {{FR_GRV, FR_LAGR}, {FR_CIRC, 0}};
static const accent_t accents_u[] = {{FR_GRV, FR_LUGR}, {FR_CIRC, 0}, {FR_DIAE, 0}};
static const accent_t accents_i[] = {{FR_CIRC, 0}, {FR_DIAE, 0}};
static const accent_t accents_o[] = {{FR_CIRC, 0}};
static const accent_t accents_c[] = {{AZ_CCCE, FR_LCCE}};

static uint16_t accent_letter = KC_NO;
static bool     accent_upper  = false;
static uint8_t  accent_step   = 0;

static const accent_t *accent_list(uint16_t letter, uint8_t *count) {
    switch (letter) {
        case FR_E: *count = ARRAY_SIZE(accents_e); return accents_e;
        case FR_A: *count = ARRAY_SIZE(accents_a); return accents_a;
        case FR_U: *count = ARRAY_SIZE(accents_u); return accents_u;
        case FR_I: *count = ARRAY_SIZE(accents_i); return accents_i;
        case FR_O: *count = ARRAY_SIZE(accents_o); return accents_o;
        case FR_C: *count = ARRAY_SIZE(accents_c); return accents_c;
        default:   *count = 0; return NULL;
    }
}

static void accent_cycle(void) {
    uint8_t         count;
    const accent_t *list = accent_list(accent_letter, &count);
    if (!list) return;

    const uint8_t mods = get_mods();
    clear_mods();
    clear_weak_mods();
    clear_oneshot_mods();

    accent_step     = (accent_step + 1) % (count + 1);
    uint16_t letter = accent_upper ? S(accent_letter) : accent_letter;

    tap_code(KC_BSPC);
    if (accent_step == 0) {
        tap_code16(letter);
    } else {
        const accent_t a = list[accent_step - 1];
        if (accent_letter == FR_C) {
            tap_code16(accent_upper ? a.dead : a.direct);
        } else if (!accent_upper && a.direct) {
            tap_code16(a.direct);
        } else {
            tap_code16(a.dead);
            tap_code16(letter);
        }
    }

    set_mods(mods);
}

// ~ ^ ` are dead keys on the French layout: a space makes them type at once.
static void tap_dead_key(uint16_t dead) {
    const uint8_t mods = get_mods();
    clear_mods();
    clear_weak_mods();
    tap_code16(dead);
    tap_code(KC_SPC);
    set_mods(mods);
}

static bool is_shifted(void) {
    return ((get_mods() | get_weak_mods() | get_oneshot_mods()) & MOD_MASK_SHIFT) || is_caps_word_on();
}

bool process_record_user(uint16_t keycode, keyrecord_t *record) {
    if (!record->event.pressed) return true;

    switch (keycode) {
        case ACCENT:  accent_cycle(); return false;
        case DK_TILD: tap_dead_key(AZ_TILD); accent_letter = KC_NO; return false;
        case DK_CIRC: tap_dead_key(FR_CIRC); accent_letter = KC_NO; return false;
        case DK_GRV:  tap_dead_key(FR_GRV);  accent_letter = KC_NO; return false;
    }

    if (IS_MODIFIER_KEYCODE(keycode) || IS_QK_MOMENTARY(keycode)) return true;
    if (IS_QK_MOD_TAP(keycode) && record->tap.count == 0) return true;

    uint8_t count;
    if (accent_list(keycode, &count)) {
        accent_letter = keycode;
        accent_upper  = is_shifted();
        accent_step   = 0;
    } else {
        accent_letter = KC_NO;
    }
    return true;
}

// AZERTY codes: m sits on KC_SCLN, comma on KC_M, digits need shift.
bool caps_word_press_user(uint16_t keycode) {
    if (keycode == FR_COMM) return false;
    if ((keycode >= KC_A && keycode <= KC_Z) || keycode == FR_M || keycode == FR_MINS) {
        add_weak_mods(MOD_BIT(KC_LSFT));
        return true;
    }
    if (keycode >= FR_1 && keycode <= FR_0) return true;
    switch (keycode) {
        case KC_BSPC:
        case KC_DEL:
        case FR_UNDS:
        case ACCENT:
            return true;
        default:
            return false;
    }
}
