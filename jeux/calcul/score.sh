#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"

# === Gestion des scores Calcul Mental ===

display_calculation_stats() {
    local correct=$1
    local total=$2
    local time=$3
    
    local percentage=$((correct * 100 / total))
    
    echo ""
    print_section "Statistiques"
    print_cyan "Précision : $percentage%"
    print_cyan "Temps moyen : $((time / total))s"
}
