#!/bin/bash

# Histoire du jeu Exploration
# Chaque clé correspond à un lieu ou événement

declare -A HISTOIRE

HISTOIRE["depart"]="Vous vous trouvez à l'entrée d'une forêt mystérieuse. Deux chemins se présentent : gauche ou droite."
HISTOIRE["clairiere"]="Vous prenez le chemin de gauche et trouvez une clairière ensoleillée avec un renard qui vous observe."
HISTOIRE["cabane"]="Vous prenez le chemin de droite et arrivez devant une vieille cabane abandonnée."
HISTOIRE["cascade"]="Le renard vous invite à suivre un sentier secret vers une cascade cachée."
HISTOIRE["coffre"]="La cabane contient un coffre. Vous l'ouvrez et trouvez un parchemin ancien."