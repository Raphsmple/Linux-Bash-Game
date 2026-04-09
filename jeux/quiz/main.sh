#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"
source "$(dirname "$0")/../../common/utils.sh"
source "$(dirname "$0")/../../common/sounds.sh"
source "$(dirname "$0")/questions.sh"

print_header "QUIZ"

# Demander le pseudo
read -p "Entrez votre pseudo : " player_name

score=0
total_questions=${#QUESTIONS[@]}
correct_answers=0

print_cyan "Répondez à $total_questions questions à choix multiples."
echo ""

for i in "${!QUESTIONS[@]}"; do
    # Diviser la question en parties
    IFS='|' read -r question opt1 opt2 opt3 correct <<< "${QUESTIONS[$i]}"
    
    # Numéro de la question
    current=$((i + 1))
    print_section "Question $current / $total_questions"
    echo ""
    print_cyan "$question"
    echo ""
    echo "  1) $opt1"
    echo "  2) $opt2"
    echo "  3) $opt3"
    echo ""
    
    # Boucle de validation
    while true; do
        read -p "Votre réponse [1-3] : " answer
        if validate_range "$answer" 1 3; then
            break
        fi
        print_red "Veuillez entrer 1, 2 ou 3"
    done
    
    # Vérifier la réponse
    if [ "$answer" = "$correct" ]; then
        play_success
        print_green "Correct !"
        score=$((score + 10))
        correct_answers=$((correct_answers + 1))
    else
        play_error
        print_red "Incorrect ! La bonne réponse était : $correct"
    fi
    echo ""
done

# Afficher le résultat final
echo ""
print_header "RÉSULTATS"
print_cyan "Score final : $score / $((total_questions * 10))"
print_cyan "Bonnes réponses : $correct_answers / $total_questions"
percentage=$((correct_answers * 100 / total_questions))
print_cyan "Pourcentage : $percentage%"
echo ""

if [ $percentage -ge 80 ]; then
    play_victory
    print_green "Excellent travail $player_name !"
elif [ $percentage -ge 60 ]; then
    print_yellow "Bien joué $player_name !"
else
    print_red "À bientôt pour une prochaine tentative !"
fi

save_score "Quiz" "$player_name" "$score"
show_top_scores "Quiz"

pause_game
