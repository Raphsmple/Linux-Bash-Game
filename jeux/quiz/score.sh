#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"

# === Gestion des scores du Quiz ===

# Afficher le score
display_score() {
    local current_score=$1
    local max_score=$2
    local percentage=$((current_score * 100 / max_score))
    
    print_cyan "Score : $current_score / $max_score ($percentage%)"
}

# Évaluer la performance
evaluate_performance() {
    local percentage=$1
    
    if [ $percentage -ge 90 ]; then
        print_green "Génial ! Vous maîtrisez le sujet !"
    elif [ $percentage -ge 75 ]; then
        print_green "Très bien ! Bravo !"
    elif [ $percentage -ge 60 ]; then
        print_yellow "Pas mal ! Continuez vos efforts."
    else
        print_red "À revoir... Réessayez bientôt !"
    fi
}
