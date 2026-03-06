# macOS - Installation et Configuration

Ce guide spécial est pour les utilisateurs Mac qui rencontrent des problèmes de sécurité ou de permissions.

## ⚠️ Problèmes Mac courants

### 1. "Cannot open lanceur.sh" - Permission refusée

**Cause:** Les fichiers téléchargés n'ont pas les permissions d'exécution.

**Solution:**
```bash
# Ouvrez Terminal dans le dossier CatTalk
# Tapez:
chmod +x lanceur.sh
chmod +x lanceur.py

# Puis lancez:
./lanceur.sh
```

### 2. "Cannot verify developer" - Alerte de sécurité

**Cause:** macOS essaye de "signer" les fichiers Python.

**Solution:**
```bash
# Ouvrez Terminal et exécutez:
xattr -rd com.apple.quarantine ~/Desktop/CatTalk

# Puis lancez:
cd ~/Desktop/CatTalk
./lanceur.sh
```

### 3. Le navigateur ne s'ouvre pas automatiquement

**Cause:** Permissions de sécurité d'ouverture d'URL.

**Solution manuelle:**
```bash
# Dans Terminal:
open http://localhost:8050

# Lancez le serveur depuis Terminal:
python3 lanceur.py
```

### 4. "Port 8050 already in use" (Port déjà utilisé)

**Cause:** Une autre application utilise ce port.

**Solution:**
```bash
# Trouvez le processus:
lsof -i :8050

# Arrêtez-le avec:
kill -9 <PID>

# Ou changez le port dans lanceur.py (ligne 13)
# PORT = 8051  (au lieu de 8050)
```

## 🔧 Installation Python sur Mac

### Méthode 1: Homebrew (recommandé)
```bash
# Installez Homebrew d'abord (si pas déjà installé):
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Puis:
brew install python3

# Vérification:
python3 --version
```

### Méthode 2: Python.org
1. Visitez https://www.python.org/downloads/
2. Téléchargez "macOS 64-bit universal2 installer"
3. Exécutez l'installateur
4. Vérifiez: `python3 --version`

## 📝 Script d'installation automatique Mac

Créez un fichier `install_mac.sh` avec ce contenu:

```bash
#!/bin/bash

echo "=================================="
echo "CatTalk - Installation Mac"
echo "=================================="

# Check Python 3
if ! command -v python3 &> /dev/null; then
    echo "Python 3 n'est pas installé."
    echo "Installez depuis: https://www.python.org/"
    echo "OU utilisez Homebrew: brew install python3"
    exit 1
fi

# Fix permissions
echo "Correction des permissions..."
chmod +x lanceur.sh
xattr -rd com.apple.quarantine . 2>/dev/null || true

echo "✓ Setup complet!"
echo ""
echo "Pour lancer l'application:"
echo "  ./lanceur.sh"
echo ""
```

## 🔐 Désactiver les restrictions de sécurité

Si vous avez des problèmes persistants:

```bash
# Option 1: Quartantine des fichiers
xattr -rd com.apple.quarantine ~/Desktop/CatTalk

# Option 2: Modifier les permissions
chmod -R +x ~/Desktop/CatTalk

# Option 3: Vérifier les fichiers sont lisibles
ls -la ~/Desktop/CatTalk/
```

## 🌐 Ouvrir manuellement

Si autoplay ne fonctionne pas:

```bash
# Terminal 1 - Lancez le serveur:
cd ~/Desktop/CatTalk
python3 lanceur.py

# Terminal 2 - Dans un autre Terminal:
open http://localhost:8050
```

## 🍎 Navigateur recommandé sur Mac

- **Safari 14+** (mieux optimisé)
- **Chrome** (compatible)
- **Firefox** (compatible)

Évitez les anciennes versions de Safari (< 14).

## 💻 Compatibilité Mac

| Version | Python | Status | Notes |
|---------|--------|--------|-------|
| macOS 10.15 (Catalina) | 3.8-3.10 | ⚠️ Partielle | Permissions strictes |
| macOS 11 (Big Sur) | 3.8-3.11 | ✅ Bon | Stable |
| macOS 12 (Monterey) | 3.8-3.12 | ✅ Bon | Stable |
| macOS 13 (Ventura) | 3.9-3.12 | ✅ Excellent | Privilèges normaux |
| macOS 14 (Sonoma) | 3.10-3.12 | ✅ Excellent | Recommandé |

## 🆘 Aide supplémentaire

Si toujours pas de succès:

1. **Vérifiez Python:**
   ```bash
   which python3
   python3 --version
   ```

2. **Vérifiez les permissions:**
   ```bash
   ls -la ~/Desktop/CatTalk/
   ```

3. **Test simple du serveur:**
   ```bash
   cd ~/Desktop/CatTalk
   python3 -m http.server 8050
   ```

4. **Test du navigateur:**
   ```bash
   open http://localhost:8050/index.html
   ```

Si vous voyez la page HTML, le serveur fonctionne! Le problème est peut-être le JavaScript ou les assets.

## 📺 Vérifier les assets

```bash
# Vérifiez les fichiers requis:
ls -lh ~/Desktop/CatTalk/textures/
```

Vous devez voir:
- background.mp4 (51 MB)
- catmeme.mp3 (136 KB)
- oiiaioooooiai_cat.glb (7.9 MB)

## 🚀 Le plus simple

Si tout échoue, utilisez la ligne de commande directe:

```bash
cd ~/Desktop/CatTalk
python3 lanceur.py &
sleep 3
open http://localhost:8050
```

---

**Dernière mise à jour:** Février 2026
**Supporté:** macOS 10.15+
**Testé sur:** Apple Silicon M1/M2 et Intel
