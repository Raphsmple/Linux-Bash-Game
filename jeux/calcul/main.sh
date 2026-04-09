#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"
source "$(dirname "$0")/../../common/utils.sh"
source "$(dirname "$0")/../../common/sounds.sh"
source "$(dirname "$0")/operations.sh"

print_header "CALCUL MENTAL"

# Demander le pseudo
read -p "Entrez votre pseudo : " player_name

# Choisir le nombre de questions
read -p "Combien de calculs voulez-vous faire ? [1-20] : " num_questions
while ! validate_range "$num_questions" 1 20; do
    print_red "Veuillez entrer un nombre entre 1 et 20"
    read -p "Nombre de calculs : " num_questions
done

# Choisir la difficulté
echo ""
echo "Choisissez la difficulté :"
echo "  1) Facile (addition/soustraction 1-10)"
echo "  2) Moyen (multiplication 1-12)"
echo "  3) Difficile (division et mélange 1-100)"
echo ""
read -p "Difficulté [1-3] : " difficulty
while ! validate_range "$difficulty" 1 3; do
    print_red "Veuillez entrer 1, 2 ou 3"
    read -p "Difficulté [1-3] : " difficulty
done

score=0
correct=0
total_time=0

print_cyan "C'est parti ! Répondez le plus rapidement possible."
echo ""

for ((i=1; i<=num_questions; i++)); do
    # Générer une opération
    generate_operation "$difficulty"
    answer=$RESULT
    
    # Extraire l'expression lisible
    expression="$OPERATION"
    
    print_section "Calcul $i / $num_questions"
    print_cyan "$expression = ?"
    
    # Chronomètrer
    start_time=$SECONDS
    read -p "Votre réponse : " user_answer
    end_time=$SECONDS
    elapsed=$((end_time - start_time))
    total_time=$((total_time + elapsed))
    
    # Vérifier
    if [ "$user_answer" = "$answer" ]; then
        play_success
        print_green "Correct ! ($elapsed secondes)"
        # Bonus pour la rapidité
        time_bonus=$((elapsed <= 5 ? 5 : elapsed <= 10 ? 3 : 1))
        points=$((10 + time_bonus))
        score=$((score + points))
        correct=$((correct + 1))
    else
        play_error
        print_red "Incorrect ! La bonne réponse était : $answer"
    fi
    
    echo ""
done

# Résultat final
echo ""
print_header "RÉSULTATS"
print_cyan "Bonnes réponses : $correct / $num_questions"
print_cyan "Score : $score points"
print_cyan "Temps total : ${total_time}s"
avg_time=$((total_time / num_questions))
print_cyan "Temps moyen par calcul : ${avg_time}s"
echo ""

if [ $correct -eq $num_questions ]; then
    play_victory
    print_green "Parfait ! Aucune erreur !"
elif [ $correct -ge $((num_questions * 70 / 100)) ]; then
    print_yellow "Très bien !"
else
    print_red "À améliorer!"
fi

save_score "Calcul Mental" "$player_name" "$score"
show_top_scores "Calcul Mental"

pause_game
