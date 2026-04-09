#!/bin/bash

# === Gestion des sons ===
# Les sons utilisent simplement des beeps système (plus discrets)

# === Son de succès ===
play_success() {
    echo -ne "\a"
}

# === Son d'erreur ===
play_error() {
    echo -ne "\a\a"
}

# === Son neutre (beep) ===
play_beep() {
    echo -ne "\a"
}

# === Son de victoire ===
play_victory() {
    echo -ne "\a\a\a"
}
