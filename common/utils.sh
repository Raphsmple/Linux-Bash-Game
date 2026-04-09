#!/bin/bash

# Source colors
source "$(dirname "$0")/colors.sh"

# === Validation d'entrée ===
validate_number() {
    local input="$1"
    if [[ "$input" =~ ^[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

# === Validation d'entrée dans une plage ===
validate_range() {
    local input="$1"
    local min="$2"
    local max="$3"
    
    if validate_number "$input" && [ "$input" -ge "$min" ] && [ "$input" -le "$max" ]; then
        return 0
    else
        return 1
    fi
}

# === Demander un nombre dans une plage ===
ask_number() {
    local prompt="$1"
    local min="${2:-0}"
    local max="${3:-100}"
    local input
    
    while true; do
        read -p "$prompt" input
        if validate_range "$input" "$min" "$max"; then
            echo "$input"
            return 0
        else
            print_red "Veuillez entrer un nombre entre $min et $max"
        fi
    done
}

# === Afficher un titre ===
print_header() {
    local title="$1"
    clear
    echo -e "${BLUE}========================================${NC}"
    echo -e "${GREEN}${BOLD}  $title ${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
}

# === Afficher une section ===
print_section() {
    echo -e "${CYAN}--- $1 ---${NC}"
}

# === Pause avant de continuer ===
pause_game() {
    echo ""
    read -p "Appuyez sur Entrée pour continuer..."
}

# === Obtenir un nombre aléatoire ===
random_number() {
    local max="${1:-100}"
    echo $((RANDOM % max + 1))
}

# === Sauvegarder un score ===
save_score() {
    local game_name="$1"
    local player_name="$2"
    local score="$3"
    
    # Trouver le répertoire racine du projet
    local script_dir="$(dirname "${BASH_SOURCE[0]}")"
    local project_root="$(cd "$script_dir/.." && pwd)"
    local log_file="$project_root/logs/scores.log"
    
    # Créer le répertoire s'il n'existe pas
    if [ ! -d "$project_root/logs" ]; then
        mkdir -p "$project_root/logs" 2>/dev/null || return
    fi
    
    # Créer le fichier s'il n'existe pas
    if [ ! -f "$log_file" ]; then
        touch "$log_file" 2>/dev/null || return
    fi
    
    # Ajouter le score avec date et heure
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $game_name | $player_name | $score" >> "$log_file"
}

# === Afficher les meilleurs scores ===
show_top_scores() {
    local game_name="$1"
    
    # Trouver le répertoire racine du projet
    local script_dir="$(dirname "${BASH_SOURCE[0]}")"
    local project_root="$(cd "$script_dir/.." && pwd)"
    local log_file="$project_root/logs/scores.log"
    
    if [ ! -f "$log_file" ]; then
        print_yellow "Aucun score enregistré pour $game_name"
        return
    fi
    
    echo ""
    print_section "Top 5 meilleurs scores - $game_name"
    grep "$game_name" "$log_file" | sort -t'|' -k4 -rn | head -5 | cat -n
}

# === Délai avec spinner ===
spinner() {
    local duration="$1"
    local frames=('⠋' '⠙' '⠹' '⠸' '⠼' '⠴' '⠦' '⠧' '⠇' '⠏')
    local end=$((SECONDS + duration))
    
    while [ $SECONDS -lt $end ]; do
        for frame in "${frames[@]}"; do
            echo -ne "\r${CYAN}${frame} Chargement...${NC}"
            sleep 0.1
        done
    done
    echo -ne "\r"
}
