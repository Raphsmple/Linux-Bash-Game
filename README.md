# 🎮 Linux Bash Game

Une collection de mini-jeux interactifs développés en Bash pur, sans dépendances externes.

## 📋 Table des matières
- [Installation](#installation)
- [Jeux disponibles](#jeux-disponibles)
- [Utilisation](#utilisation)
- [Structure du projet](#structure-du-projet)

## 🚀 Installation

```bash
cd Linux-Bash-Game
chmod +x menu.sh
./menu.sh
```

## 🎯 Jeux disponibles

### 1. **Devinette** 🔮
Devinez un nombre entre 1 et 100. Le jeu vous donne des indices à chaque tentative.
- **Difficulté** : Facile
- **Temps estimé** : 2-5 minutes

### 2. **Pierre / Feuille / Ciseaux** ✋
Affrontez l'ordinateur dans ce jeu de stratégie classique.
- **Difficulté** : Facile
- **Temps estimé** : Illimité
- **Scoring** : Meilleur des 5 manches

### 3. **Quiz** 🧠
Testez vos connaissances avec des questions à choix multiples.
- **Difficulté** : Moyen
- **Temps estimé** : 5-10 minutes
- **Scoring** : Points par réponse correcte

### 4. **Pendu** 📝
Trouvez le mot caché avant de manquer de tentatives!
- **Difficulté** : Moyen
- **Temps estimé** : 3-10 minutes
- **Scoring** : Basé sur les tentatives restantes

### 5. **Exploration** 🗺️
Une aventure textuelle où vous explorez une forêt mystérieuse.
- **Difficulté** : Facile
- **Temps estimé** : 5 minutes
- **Story-driven** : Oui

### 6. **Calcul Mental** 🧮
Résolvez des opérations mathématiques le plus vite possible.
- **Difficulté** : Moyen à Difficile
- **Temps estimé** : Illimité
- **Scoring** : Points par calcul correct

## 📁 Structure du projet

```
Linux-Bash-Game/
├── menu.sh                 # Menu principal
├── config.sh              # Configuration globale
├── README.md              # Ce fichier
├── common/                # Fonctions partagées
│   ├── colors.sh          # Gestion des couleurs
│   ├── sounds.sh          # Gestion des sons
│   └── utils.sh           # Utilitaires généraux
├── jeux/                  # Dossiers des jeux
│   ├── devinette/
│   ├── pierre_feuille/
│   ├── quiz/
│   ├── pendu/
│   ├── exploration/
│   └── calcul/
└── logs/                  # Fichiers de log et scores
    └── scores.log         # Historique des scores

```

## 💻 Utilisation

### Lancer le menu principal
```bash
./menu.sh
```

### Lancer un jeu directement
```bash
bash jeux/quiz/main.sh
bash jeux/pendu/main.sh
bash jeux/calcul/main.sh
```

## 📊 Système de scores

Tous les scores sont automatiquement sauvegardés dans `logs/scores.log` au format :
```
YYYY-MM-DD HH:MM:SS | NOM_JEU | PSEUDO | SCORE
```

Chaque jeu affiche le top 5 des meilleurs scores à la fin.

## 🛠️ Fonctionnalités principales

- ✅ Interface colorée et intuitive
- ✅ Système de scores persistant
- ✅ 6 jeux différents et variés
- ✅ Validation d'entrée robuste
- ✅ Effets sonores (optionnels)
- ✅ Code modulaire et réutilisable

## 📝 Notes techniques

- Langage : Bash 4.0+
- Dépendances : Aucune (optionnel : `paplay` ou `speaker-test` pour les sons)
- Plateforme : Linux

## 👨‍💻 Auteur

Créé avec ❤️ en Bash

## 📄 Licence

Libre d'utilisation et de modification.
