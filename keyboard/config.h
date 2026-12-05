// Copyright 2025 @arn
// SPDX-License-Identifier: GPL-2.0-or-later

#pragma once

// ============================================================================
// VIAL
// ============================================================================

// UID of the Keebart Corne Choc Pro, so the Vial app recognises the board.
#define VIAL_KEYBOARD_UID {0x89, 0x36, 0x2A, 0xC7, 0xFA, 0xD8, 0x89, 0x45}
#define VIAL_UNLOCK_COMBO_ROWS {0, 0}
#define VIAL_UNLOCK_COMBO_COLS {0, 1}

// ============================================================================
// ERGONOMICS SETTINGS
// ============================================================================

// Home row mods: tap = letter, hold = modifier
#define TAPPING_TERM 200
#define PERMISSIVE_HOLD
#define QUICK_TAP_TERM 0

// Only allow a hold when the other key is on the OPPOSITE hand.
// Kills same-hand misfires ("de", "sa", "kl") that make home row mods unusable.
// The Keebart fork already defines it on the command line.
#ifndef CHORDAL_HOLD
#    define CHORDAL_HOLD
#endif

// Caps Word: tap both shifts to UPPERCASE one word, auto-off at space
#define BOTH_SHIFTS_TURNS_ON_CAPS_WORD

// ============================================================================
// LIGHTING
// ============================================================================

// Always on while typing: no idle timeout. The board turns it off only when the Mac sleeps.
#define RGB_MATRIX_TIMEOUT 0
