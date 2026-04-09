#!/bin/bash

# === Chargement des couleurs ===
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear

# === Fonction pour afficher le menu ===
show_menu() {
    echo -e "${BLUE}======================================${NC}"
    echo -e "${GREEN}         LINUX BASH GAME             ${NC}"
    echo -e "${BLUE}======================================${NC}"
    echo ""
    echo "1  - Devinette"
    echo "2  - Pierre / Feuille / Ciseaux"
    echo "3  - Quiz"
    echo "4  - Pendu"
    echo "5  - Exploration"
    echo "6  - Calcul Mental"
    echo ""
    echo "0  - Quitter"
    echo ""
}

# === Boucle principale ===
while true
do
    show_menu
    read -p "Choisissez un jeu : " choix

    case $choix in
        1) bash jeux/devinette/main.sh ;;
        2) bash jeux/pierre_feuille/main.sh ;;
        3) bash jeux/quiz/main.sh ;;
        4) bash jeux/pendu/main.sh ;;
        5) bash jeux/exploration/main.sh ;;
        6) bash jeux/calcul/main.sh ;;
        0) 
            echo -e "${YELLOW}Au revoir${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}Choix invalide !${NC}"
            sleep 1
            ;;
    esac

    echo ""
    read -p "Appuyez sur Entrée pour revenir au menu..."
    clear
done