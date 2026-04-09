#!/bin/bash

# === Définitions des couleurs ===
RED='\033[0;31m'
DARK_RED='\033[1;31m'
GREEN='\033[0;32m'
DARK_GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
DARK_BLUE='\033[1;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
NC='\033[0m' # No Color

# === Styles ===
BOLD='\033[1m'
UNDERLINE='\033[4m'

# === Fonction pour imprimer avec couleur ===
print_color() {
    local color="$1"
    local message="$2"
    echo -e "${color}${message}${NC}"
}

# === Fonctions rapides ===
print_red() {
    print_color "$RED" "$1"
}

print_green() {
    print_color "$GREEN" "$1"
}

print_yellow() {
    print_color "$YELLOW" "$1"
}

print_blue() {
    print_color "$BLUE" "$1"
}

print_cyan() {
    print_color "$CYAN" "$1"
}
