#!/bin/bash

# === Configuration globale du projet ===

# Nom du projet
PROJECT_NAME="LINUX BASH GAME"
PROJECT_VERSION="1.0.0"

# Chemins
GAME_DIR="$(cd "$(dirname "$0")" && pwd)"
LOGS_DIR="$GAME_DIR/logs"
COMMON_DIR="$GAME_DIR/common"

# Paramètres de difficulté
DIFFICULTY="normal" # easy, normal, hard

# Paramètres sonores
ENABLE_SOUNDS=true

# Paramètres de sauvegarde
ENABLE_SCORING=true
SCORES_FILE="$LOGS_DIR/scores.log"
