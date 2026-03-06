@echo off
REM Script de packaging CatTalk pour distribution
REM Ce script crée un fichier ZIP du dossier CatTalk

setlocal enabledelayedexpansion

echo.
echo ===================================
echo PACKAGING CATTALK
echo ===================================
echo.

REM Check if 7-Zip or tar is available
where 7z >nul 2>&1
set has7z=%errorlevel%

REM Try tar (built-in on Windows 10+)
tar --version >nul 2>&1
set hastar=%errorlevel%

if %has7z% equ 0 (
    echo Utilisation de 7-Zip...
    cd "%~dp0.."
    7z a -r CatTalk.zip CatTalk\
    echo.
    echo OK! Archive créée: CatTalk.zip
) else if %hastar% equ 0 (
    echo Utilisation de tar (Windows 10+)...
    cd "%~dp0.."
    tar -czf CatTalk.tar.gz CatTalk\
    echo.
    echo OK! Archive créée: CatTalk.tar.gz
) else (
    echo [ERREUR] 7-Zip ou tar n'est pas installé
    echo Options:
    echo 1. Installez 7-Zip: https://www.7-zip.org/
    echo 2. Copiez manuellement le dossier CatTalk
    echo.
)

pause
