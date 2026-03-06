@echo off
REM Vérification d'intégrité du package CatTalk
REM Exécutez ce script pour vérifier que tous les fichiers sont présents

setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ===================================
echo VERIFICATION D'INTEGRITE CATTALK
echo ===================================
echo.

set count=0
set missing=0

echo Vérification des fichiers requis...
echo.

REM Check Python files
for %%F in (lanceur.py launcher.sh launcher.bat) do (
    if exist %%F (
        echo [OK] %%F
        set /a count+=1
    ) else (
        echo [MANQUANT] %%F
        set /a missing+=1
    )
)

REM Check documentation
for %%F in (README.md SETUP.txt START.txt DISTRIBUTION.md) do (
    if exist %%F (
        echo [OK] %%F
        set /a count+=1
    ) else (
        echo [MANQUANT] %%F
        set /a missing+=1
    )
)

REM Check main app
if exist index.html (
    echo [OK] index.html
    set /a count+=1
) else (
    echo [MANQUANT] index.html
    set /a missing+=1
)

REM Check textures directory
if exist textures\ (
    echo [OK] textures/ (dossier)
    
    REM Check assets inside
    if exist textures\background.mp4 (
        echo    [OK] textures/background.mp4
        set /a count+=1
    ) else (
        echo    [MANQUANT] textures/background.mp4
        set /a missing+=1
    )
    
    if exist textures\catmeme.mp3 (
        echo    [OK] textures/catmeme.mp3
        set /a count+=1
    ) else (
        echo    [MANQUANT] textures/catmeme.mp3
        set /a missing+=1
    )
    
    if exist textures\oiiaioooooiai_cat.glb (
        echo    [OK] textures/oiiaioooooiai_cat.glb
        set /a count+=1
    ) else (
        echo    [MANQUANT] textures/oiiaioooooiai_cat.glb
        set /a missing+=1
    )
) else (
    echo [MANQUANT] textures/ (dossier)
    set /a missing+=1
)

echo.
echo ===================================

if %missing% equ 0 (
    echo Resultat: TOUS LES FICHIERS SONT PRESENTS [OK]
) else (
    echo Resultat: %missing% FICHIER(S) MANQUANT(S) [ERREUR]
)

echo ===================================
echo.
pause
