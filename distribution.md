# 📦 Distribution de CatTalk

Votre dossier CatTalk est maintenant **complet et portable** !

## ✅ Que contient ce dossier

- **lanceur.bat** - Pour Windows (double-cliquez)
- **lanceur.sh** - Pour Mac/Linux (exécutez dans terminal)
- **lanceur.py** - Le serveur (démarré automatiquement)
- **index.html** - L'application complète
- **README.md** - Documentation détaillée
- **SETUP.txt** - Guide d'installation simple
- **textures/** - Tous les assets (vidéo, audio, modèle 3D)

## 🚀 Comment utiliser sur un autre PC

### 1. Copiez le dossier `CatTalk` en entier vers l'autre ordinateur

```bash
# Windows: Copiez via l'Explorateur
# Mac/Linux: cp -r ~/Desktop/CatTalk /chemin/destination/
```

### 2. Vérifiez que Python 3.8+ est installé

**Windows:**
```powershell
python --version
```

**Mac/Linux:**
```bash
python3 --version
```

Si not installed: https://www.python.org/

### 3. Lancez l'application

**Windows:**
```
Double-cliquez sur lanceur.bat
```

**Mac/Linux:**
```bash
chmod +x lanceur.sh
./lanceur.sh
```

## 📋 Prérequis pour chaque OS

### Windows
- Python 3.8+ (assurez-vous que "Add to PATH" est coché)
- Navigateur web

### Mac
- Python 3.8+ via `brew install python3` ou python.org
- Navigateur web
- Peut demander permission pour ouvrir le navigateur

### Linux
- Python 3.8+ via apt/yum/pacman
- Navigateur web
- Port 8050 non bloqué par firewall

## 🔧 Configuration (facultatif)

Pour personnaliser l'application, éditez le fichier `index.html`:

- **Citations**: Modifiez l'array `quotes` (lignes ~48-80)
- **Vitesse d'animation**: Cherchez `typingBlend` et modifiez le multiplicateur
- **Port**: Modifiez `PORT = 8050` dans `lanceur.py`
- **Couleurs**: Changez les valeurs hex dans la section CSS

## ❌ Problèmes courants

### Le port 8050 est déjà utilisé
```python
# Ouvrez lanceur.py et changez:
PORT = 8050  # → changez 8050 vers 8051, 8052, etc.
```

### Le son ne fonctionne pas
- Vérifiez que `textures/catmeme.mp3` existe
- Vérifiez que votre volume n'est pas muet
- Certains navigateurs demandent une interaction (cliquez sur la page)

### La vidéo de fond ne charge pas
- Vérifiez que `textures/background.mp4` existe
- Vérifiez votre connexion Internet (pour le moment)
- Le fichier fait 51 MB, assurez-vous d'avoir assez d'espace

### Le chat n'apparaît pas
- Vérifiez que `textures/oiiaioooooiai_cat.glb` existe
- Vérifiez la console du navigateur (F12) pour les erreurs
- Essayez un navigateur différent

## 📱 Compatibilité

| OS | Python | Navigateur | Status |
|----|--------|-----------|--------|
| **Windows 10/11** | 3.8-3.12 | Chrome, Edge, Firefox | ✅ Complet |
| **Mac (Intel)** | 3.8-3.12 | Safari, Chrome, Firefox | ✅ Complet |
| **Mac (Apple Silicon)** | 3.8-3.12 | Safari, Chrome, Firefox | ⚠️ Demande permission |
| **Linux (Ubuntu/Debian)** | 3.8-3.12 | Chrome, Firefox | ✅ Complet |

## 💾 Taille des fichiers

- **background.mp4**: 51 MB (vidéo looping en 1080p)
- **catmeme.mp3**: 3 MB (audio "oiiaioiiiai")
- **oiiaioooooiai_cat.glb**: 7.9 MB (modèle 3D du chat)
- **Autres fichiers**: < 500 KB
- **Total**: ~62 MB (facile à transporter par USB)

## 🔐 Sécurité

Cette application est **100% locale**:
- Aucune donnée n'est envoyée vers Internet
- Fonctionne complètement hors-ligne après le chargement initial
- Pas de tracking, pas de publicités
- Les vidéos et modèles sont chargés localement

## 📞 Support

Si des problèmes persistent:
1. Vérifiez que TOUS les fichiers de `textures/` sont présents
2. Essayez avec Python 3.10 ou 3.11 (les plus stables)
3. Vérifiez la console du navigateur (F12 → Console)
4. Essayez un autre port si 8050 est bloqué
5. Essayez un navigateur différent

---

**Version créée**: Février 2026  
**Dossier**: CatTalk (complet et portable)  
**Prêt à distribuer**: OUI ✅
