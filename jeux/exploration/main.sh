#!/bin/bash

source "$(dirname "$0")/histoire.sh"
source "$(dirname "$0")/choix.sh"

clear
echo "Mini-Jeu Exploration "

etape="depart"

while true; do
    echo ""
    echo "${HISTOIRE[$etape]}"
    echo ""

    if [[ "$etape" == "cascade" || "$etape" == "coffre" ]]; then
        echo "Vous avez terminé l'exploration !"
        break
    fi

    # Boucle tant que le choix n'est pas valide
    while true; do
        nouvelle_etape=$(faire_choix "$etape")
        if [[ "$nouvelle_etape" != "$etape" ]]; then
            etape=$nouvelle_etape
            break
        fi
        echo "Veuillez entrer un choix valide."
    done
done