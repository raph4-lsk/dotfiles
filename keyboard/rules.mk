# Copyright 2025 @arn
# SPDX-License-Identifier: GPL-2.0-or-later

# Keebart Corne Choc Pro (RP2040), built from github.com/Keebart/vial-qmk-keebart
# qmk compile -kb keebart/corne_choc_pro/standard -km arn

# ============================================================================
# VIAL
# ============================================================================

VIA_ENABLE = yes
VIAL_ENABLE = yes
VIALRGB_ENABLE = yes

# ============================================================================
# FIRMWARE FEATURES
# ============================================================================

BOOTMAGIC_ENABLE = yes
EXTRAKEY_ENABLE = yes
NKRO_ENABLE = yes
CAPS_WORD_ENABLE = yes

# ============================================================================
# LIGHTING - per-key RGB on, OLED and encoders off (not fitted)
# ============================================================================

RGB_MATRIX_ENABLE = yes
OLED_ENABLE = no
ENCODER_ENABLE = no

# ============================================================================
# OTHER FEATURES
# ============================================================================

MOUSEKEY_ENABLE = no
CONSOLE_ENABLE = no
COMMAND_ENABLE = no
COMBO_ENABLE = no
TAP_DANCE_ENABLE = no
LEADER_ENABLE = no
UNICODE_ENABLE = no
SPACE_CADET_ENABLE = no
