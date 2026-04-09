#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"
source "$(dirname "$0")/../../common/utils.sh"
source "$(dirname "$0")/../../common/sounds.sh"

print_header "DEVINETTE"

# Demander le pseudo du joueur
read -p "Entrez votre pseudo : " player_name

# Nombre aléatoire entre 1 et 100
secret_number=$(random_number 100)
attempts=0
max_attempts=10

print_cyan "Je pense à un nombre entre 1 et 100."
print_cyan "Vous avez $max_attempts tentatives pour le trouver!"
echo ""

while [ $attempts -lt $max_attempts ]; do
    attempts=$((attempts + 1))
    
    guess=$(ask_number "Tentative $attempts/$max_attempts - Votre nombre : " 1 100)
    
    if [ "$guess" -eq "$secret_number" ]; then
        play_victory
        echo ""
        print_green "BRAVO ! Vous avez trouvé le nombre $secret_number en $attempts tentative(s) !"
        score=$(( (max_attempts - attempts + 1) * 10 ))
        print_yellow "Score : $score points"
        save_score "Devinette" "$player_name" "$score"
        show_top_scores "Devinette"
        break
    elif [ "$guess" -lt "$secret_number" ]; then
        play_error
        print_yellow "C'est plus grand !"
    else
        play_error
        print_yellow "C'est plus petit !"
    fi
done

if [ $attempts -eq $max_attempts ] && [ "$guess" -ne "$secret_number" ]; then
    echo ""
    print_red "☠️ Dommage ! Vous avez épuisé vos tentatives."
    print_red "Le nombre était : $secret_number"
    save_score "Devinette" "$player_name" "0"
fi

pause_game
