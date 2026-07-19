@echo off
REM =====================================================
REM Script de lancement du serveur PFE Backend corrigé
REM =====================================================

echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║    Lancement du Backend PFE avec corrections          ║
echo ║    Fix: Problème de connexion utilisateur             ║
echo ╚════════════════════════════════════════════════════════╝
echo.

REM Vérifier que nous sommes dans le bon répertoire
if not exist "pom.xml" (
    echo ❌ Erreur: pom.xml non trouvé
    echo Assurez-vous d'être dans le répertoire PFE-backend
    pause
    exit /b 1
)

echo ✓ Répertoire validé
echo.

REM Option 1: Lancer avec Maven (recommandé pour le développement)
echo Sélectionnez une option:
echo 1. Redémarrer avec Maven (mvnw spring-boot:run)
echo 2. Lancer le JAR compilé
echo 3. Quitter
echo.

set /p choice="Votre choix (1-3): "

if "%choice%"=="1" (
    echo.
    echo 🚀 Lancement avec Maven...
    echo.
    call mvnw clean spring-boot:run
) else if "%choice%"=="2" (
    if not exist "target\pfe_backend-1.0.0.jar" (
        echo ❌ JAR non trouvé. Compilation en cours...
        call mvnw package -DskipTests
        if errorlevel 1 (
            echo ❌ Erreur lors de la compilation
            pause
            exit /b 1
        )
    )
    echo.
    echo 🚀 Lancement du JAR...
    echo.
    java -jar target\pfe_backend-1.0.0.jar
) else if "%choice%"=="3" (
    echo Au revoir!
    exit /b 0
) else (
    echo ❌ Choix invalide
    pause
    exit /b 1
)

echo.
echo ✓ Serveur démarré avec succès
echo.
echo Adresse: http://localhost:8080/api
echo.
echo Appuyez sur Ctrl+C pour arrêter le serveur
echo.
pause
