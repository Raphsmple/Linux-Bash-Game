#!/bin/bash

source "$(dirname "$0")/../../common/colors.sh"
source "$(dirname "$0")/../../common/utils.sh"
source "$(dirname "$0")/../../common/sounds.sh"
source "$(dirname "$0")/mots.sh"
source "$(dirname "$0")/affichage.sh"

print_header "PENDU"

# Demander le pseudo
read -p "Entrez votre pseudo : " player_name

# Choisir un mot aléatoire
word_index=$((RANDOM % ${#MOTS[@]}))
secret_word="${MOTS[$word_index]}"
secret_word=$(echo "$secret_word" | tr '[:upper:]' '[:lower:]')
word_length=${#secret_word}

# Initialiser les variables
guessed_letters=""
wrong_letters=""
max_wrong=6
wrong_count=0
guessed_word=""

# Initialiser le mot affiché
for ((i=0; i<word_length; i++)); do
    guessed_word="${guessed_word}_"
done

echo ""
print_cyan "Bienvenue au jeu du Pendu !"
print_cyan "Trouvez le mot avant d'avoir 6 mauvaises lettres."
echo ""

# Boucle principale du jeu
while [ $wrong_count -lt $max_wrong ]; do
    # Afficher l'état du jeu
    display_hangman "$wrong_count"
    echo ""
    print_section "Mot : $guessed_word"
    print_cyan "Mauvaises lettres : ${wrong_letters:- (aucune)}"
    print_yellow "Tentatives restantes : $((max_wrong - wrong_count))"
    echo ""
    
    # Vérifier la victoire
    if [ "$guessed_word" = "$secret_word" ]; then
        play_victory
        echo ""
        print_header "VICTOIRE !"
        print_green "Vous avez deviné le mot : $secret_word"
        score=$((100 - wrong_count * 10))
        print_yellow "Score : $score points"
        save_score "Pendu" "$player_name" "$score"
        show_top_scores "Pendu"
        pause_game
        exit 0
    fi
    
    # Demander une lettre
    read -p "Entrez une lettre : " letter
    letter=$(echo "$letter" | tr '[:upper:]' '[:lower:]')
    
    # Valider
    if [[ ! "$letter" =~ ^[a-z]$ ]]; then
        print_red "Veuillez entrer une seule lettre !"
        continue
    fi
    
    if [[ "$guessed_letters" == *"$letter"* ]]; then
        print_yellow "Vous avez déjà essayé cette lettre !"
        continue
    fi
    
    # Ajouter à la lettre aux lettres devinées
    guessed_letters="${guessed_letters}${letter}"
    
    # Chercher la lettre dans le mot
    found=false
    new_guessed_word=""
    for ((i=0; i<word_length; i++)); do
        if [ "${secret_word:$i:1}" = "$letter" ]; then
            new_guessed_word="${new_guessed_word}${letter}"
            found=true
        else
            new_guessed_word="${new_guessed_word}${guessed_word:$i:1}"
        fi
    done
    guessed_word="$new_guessed_word"
    
    if [ "$found" = true ]; then
        play_success
        print_green "Bonne lettre !"
    else
        play_error
        print_red "Mauvaise lettre !"
        wrong_letters="${wrong_letters}${letter} "
        wrong_count=$((wrong_count + 1))
    fi
    
    echo ""
done

# Défaite
echo ""
display_hangman "$max_wrong"
echo ""
print_header "DÉFAITE !"
print_red "Le mot était : $secret_word"
save_score "Pendu" "$player_name" "0"

pause_game
