#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"
source "$(dirname "$0")/../../common/utils.sh"
source "$(dirname "$0")/../../common/sounds.sh"
source "$(dirname "$0")/logique.sh"
source "$(dirname "$0")/affichage.sh"

print_header "PIERRE / FEUILLE / CISEAUX"

# Demander le pseudo
read -p "Entrez votre pseudo : " player_name

total_score=0
rounds=5
print_cyan "Premier à gagner $rounds manches remporte la victoire!"
echo ""

for round in $(seq 1 $rounds); do
    display_round_header "$round" "$rounds"
    
    # Choix du joueur
    read -p "Votre choix [pierre/feuille/ciseaux] : " player_choice
    player_choice=$(echo "$player_choice" | tr '[:upper:]' '[:lower:]')
    
    # Valider le choix
    while [[ ! "$player_choice" =~ ^(pierre|feuille|ciseaux|p|f|c)$ ]]; do
        print_red "Choix invalide ! Entrez pierre, feuille ou ciseaux"
        read -p "Votre choix [pierre/feuille/ciseaux] : " player_choice
        player_choice=$(echo "$player_choice" | tr '[:upper:]' '[:lower:]')
    done
    
    # Convertir les abréviations
    case "$player_choice" in
        p) player_choice="pierre" ;;
        f) player_choice="feuille" ;;
        c) player_choice="ciseaux" ;;
    esac
    
    # Choix de l'ordinateur
    computer_choice=$(get_computer_choice)
    
    # Afficher les choix
    echo ""
    print_cyan "Vous : $player_choice"
    print_cyan "Ordinateur : $computer_choice"
    echo ""
    
    # Déterminer le gagnant
    result=$(determine_winner "$player_choice" "$computer_choice")
    
    case "$result" in
        "win")
            play_success
            print_green "Vous gagnez cette manche !"
            total_score=$((total_score + 1))
            ;;
        "lose")
            play_error
            print_red "L'ordinateur gagne cette manche"
            ;;
        "draw")
            play_beep
            print_yellow "Égalité !"
            ;;
    esac
    
    echo ""
    print_section "Score : Vous $total_score - Ordinateur $((round - total_score))"
    echo ""
done

# Résultat final
echo ""
print_header "RÉSULTAT FINAL"
if [ $total_score -gt $((rounds / 2)) ]; then
    play_victory
    print_green "Félicitations $player_name, vous avez gagné !"
    final_score=$((total_score * 20))
else
    print_red "Dommage, l'ordinateur a gagné !"
    final_score=$total_score
fi

print_yellow "Votre score : $final_score points"
save_score "Pierre/Feuille/Ciseaux" "$player_name" "$final_score"
show_top_scores "Pierre/Feuille/Ciseaux"

pause_game
