#!/bin/bash

# Fonction pour demander le choix et renvoyer la prochaine étape
faire_choix() {
    local etape=$1
    local next=""

    case $etape in
        "depart")
            read -p "Options [gauche/droite] : " choix
            if [[ "$choix" == "gauche" ]]; then
                next="clairiere"
            elif [[ "$choix" == "droite" ]]; then
                next="cabane"
            else
                echo "Choix invalide !"
                next="depart"
            fi
            ;;
        "clairiere")
            read -p "Options [suivre/retour] : " choix
            if [[ "$choix" == "suivre" ]]; then
                next="cascade"
            elif [[ "$choix" == "retour" ]]; then
                next="depart"
            else
                echo "Choix invalide !"
                next="clairiere"
            fi
            ;;
        "cabane")
            read -p "Options [ouvrir/retour] : " choix
            if [[ "$choix" == "ouvrir" ]]; then
                next="coffre"
            elif [[ "$choix" == "retour" ]]; then
                next="depart"
            else
                echo "Choix invalide !"
                next="cabane"
            fi
            ;;
        *)
            next="depart"
            ;;
    esac

    echo "$next"
}