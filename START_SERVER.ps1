# =====================================================
# Script PowerShell de lancement du serveur PFE Backend corrigé
# Fonction: Redémarrer le serveur avec les corrections de login
# =====================================================

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║    Lancement du Backend PFE avec corrections          ║" -ForegroundColor Cyan
Write-Host "║    Fix: Problème de connexion utilisateur             ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier que nous sommes dans le bon répertoire
if (-not (Test-Path "pom.xml")) {
    Write-Host "❌ Erreur: pom.xml non trouvé" -ForegroundColor Red
    Write-Host "Assurez-vous d'être dans le répertoire PFE-backend" -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host "✓ Répertoire validé" -ForegroundColor Green
Write-Host ""

# Menu de sélection
Write-Host "Sélectionnez une option:" -ForegroundColor Cyan
Write-Host "1. Redémarrer avec Maven (mvnw spring-boot:run)" -ForegroundColor White
Write-Host "2. Lancer le JAR compilé" -ForegroundColor White
Write-Host "3. Quitter" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Votre choix (1-3)"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "🚀 Lancement avec Maven..." -ForegroundColor Green
        Write-Host ""
        
        if ($IsWindows) {
            & .\mvnw.cmd clean spring-boot:run
        } else {
            & ./mvnw clean spring-boot:run
        }
    }
    "2" {
        if (-not (Test-Path "target\pfe_backend-1.0.0.jar")) {
            Write-Host "❌ JAR non trouvé. Compilation en cours..." -ForegroundColor Yellow
            Write-Host ""
            
            if ($IsWindows) {
                & .\mvnw.cmd package -DskipTests
            } else {
                & ./mvnw package -DskipTests
            }
            
            if ($LASTEXITCODE -ne 0) {
                Write-Host "❌ Erreur lors de la compilation" -ForegroundColor Red
                Read-Host "Appuyez sur Entrée pour quitter"
                exit 1
            }
        }
        
        Write-Host ""
        Write-Host "🚀 Lancement du JAR..." -ForegroundColor Green
        Write-Host ""
        
        java -jar "target\pfe_backend-1.0.0.jar"
    }
    "3" {
        Write-Host "Au revoir!" -ForegroundColor Yellow
        exit 0
    }
    default {
        Write-Host "❌ Choix invalide" -ForegroundColor Red
        Read-Host "Appuyez sur Entrée pour quitter"
        exit 1
    }
}

Write-Host ""
Write-Host "✓ Serveur démarré avec succès" -ForegroundColor Green
Write-Host ""
Write-Host "Adresse: http://localhost:8080/api" -ForegroundColor Cyan
Write-Host ""
Write-Host "Appuyez sur Ctrl+C pour arrêter le serveur" -ForegroundColor Yellow
Write-Host ""

Read-Host "Appuyez sur Entrée pour fermer"
