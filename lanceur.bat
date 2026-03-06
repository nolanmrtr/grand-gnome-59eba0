@echo off
REM CatTalk - Lanceur Windows
REM Double-cliquez ou exécutez ce fichier pour démarrer l'application

echo.
echo ===================================
echo CATTALK - Le Chat Philosophe
echo ===================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERREUR] Python n'est pas installé ou non accessible
    echo Téléchargez Python 3.8+ depuis : https://www.python.org/
    pause
    exit /b 1
)

echo Démarrage du serveur...
echo.
echo L'application s'ouvrira automatiquement dans votre navigateur.
echo Fermez cette fenêtre pour arrêter le serveur.
echo.

REM Get script directory
cd /d "%~dp0"

REM Run server
python lanceur.py

pause
