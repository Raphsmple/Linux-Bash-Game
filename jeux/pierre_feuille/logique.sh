#!/bin/bash

# === Logique du jeu Pierre/Feuille/Ciseaux ===

# Obtenir le choix aléatoire de l'ordinateur
get_computer_choice() {
    local choices=("pierre" "feuille" "ciseaux")
    local index=$((RANDOM % 3))
    echo "${choices[$index]}"
}

# Déterminer le gagnant
determine_winner() {
    local player="$1"
    local computer="$2"
    
    # Cas d'égalité
    if [ "$player" = "$computer" ]; then
        echo "draw"
        return
    fi
    
    # Cas où le joueur gagne
    case "$player" in
        "pierre")
            [ "$computer" = "ciseaux" ] && echo "win" && return
            ;;
        "feuille")
            [ "$computer" = "pierre" ] && echo "win" && return
            ;;
        "ciseaux")
            [ "$computer" = "feuille" ] && echo "win" && return
            ;;
    esac
    
    # Sinon le joueur perd
    echo "lose"
}
