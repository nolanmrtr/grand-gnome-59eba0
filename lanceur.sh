#!/bin/bash
# CatTalk - Lanceur Mac / Linux
# Exécutez: chmod +x lanceur.sh && ./lanceur.sh

echo ""
echo "==================================="
echo "CATTALK - Le Chat Philosophe"
echo "==================================="
echo ""

# Check Python 3
if ! command -v python3 &> /dev/null; then
    echo "[ERREUR] Python 3 n'est pas installé"
    echo "Installation requise:"
    echo "  - Mac: brew install python3"
    echo "  - Linux: apt-get install python3"
    echo "  - ou télécharger depuis: https://www.python.org/"
    read -p "Appuyez sur Entrée pour quitter..."
    exit 1
fi

echo "Vérification de Python..."
python3 --version

echo ""
echo "Changement du répertoire..."
cd "$(dirname "$0")"

echo "Démarrage du serveur..."
echo ""
echo "L'application s'ouvrira automatiquement dans votre navigateur."
echo "Appuyez sur Ctrl+C pour arrêter le serveur."
echo ""

# Run server
python3 lanceur.py
