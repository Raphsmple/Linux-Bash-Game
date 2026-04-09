#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"

# === Fonctions d'affichage pour Pierre/Feuille/Ciseaux ===

display_round_header() {
    local current=$1
    local total=$2
    echo -e "${BLUE}════════════════════════════════════${NC}"
    echo -e "${GREEN}       MANCHE $current / $total${NC}"
    echo -e "${BLUE}════════════════════════════════════${NC}"
}

display_choice() {
    local choice=$1
    local emoji
    
    case "$choice" in
        "pierre") emoji="🪨" ;;
        "feuille") emoji="📄" ;;
        "ciseaux") emoji="✂️" ;;
        *) emoji="❓" ;;
    esac
    
    echo "$emoji $choice"
}
