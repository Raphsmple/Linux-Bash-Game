#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"

# === Affichage du pendu ===

declare -a HANGMAN=(
    ""
    "  +---+
      |
      |
      |
     ===
"
    "  +---+
      |   O
      |
      |
     ===
"
    "  +---+
      |   O
      |   |
      |
     ===
"
    "  +---+
      |   O
      |  /|
      |
     ===
"
    "  +---+
      |   O
      |  /|\\
      |
     ===
"
    "  +---+
      |   O
      |  /|\\
      |  /
     ===
"
    "  +---+
      |   O
      |  /|\\
      |  / \\
     ===
"
)

display_hangman() {
    local wrong_count=$1
    echo -e "${RED}${HANGMAN[$wrong_count]}${NC}"
}
