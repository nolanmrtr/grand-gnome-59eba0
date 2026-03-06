# 🐱 CatTalk - Le Chat Philosophe

Application interactive 3D en temps réel : un chat philosophe affiche des citations pessimistes avec une dynamique 3D réactive à la souris.

## 📋 Contenu du dossier

```
CatTalk/
├── README.md              (ce fichier)
├── lanceur.py            (programme principal Python)
├── lanceur.bat           (lanceur rapide pour Windows)
├── lanceur.sh            (lanceur pour Mac/Linux)
├── index.html            (application web)
└── textures/
    ├── background.mp4    (vidéo de fond - 51.3 MB)
    ├── catmeme.mp3       (son d'enregistrement du chat)
    └── oiiaioooooiai_cat.glb  (modèle 3D du chat)
```

## 🚀 Lancement rapide

### Windows
**Double-cliquez sur `lanceur.bat`** ou exécutez en terminal :
```powershell
python lanceur.py
```

### Mac / Linux
Ouvrez un terminal dans le dossier et exécutez :
```bash
chmod +x lanceur.sh
./lanceur.sh
```

Ou directement :
```bash
python3 lanceur.py
```

## ✨ Fonctionnalités

- **Chat philosophe 3D** : Modèle GLB animé avec mouvements dynamiques
- **Citations pessimistes** : 30 citations philosophiques différentes
- **Dynamique temporelle** :
  - **En écriture** : Mouvements 2,3,4,5,6 (ondulation, spin, inclinaisons, pulsation) + son
  - **Au repos** : Mouvements 4,6 seulement (calme subtle)
- **Contrôl 3D à la souris** :
  - Déplacez votre souris pour contrôler la caméra
  - Effet parallaxe : le chat se sépare du fond vidéo
  - Permet de voir la profondeur 3D
- **Écran complet** : Se lance en fullscreen au premier clic/appui clavier
- **Typewriter** : Texte s'affiche lettre par lettre
- **Audio synchronisé** : Son "oiia" joué pendant la dactylographie

## 📦 Configuration requise

### Windows 10/11
- Python 3.8+ (https://www.python.org/)
- Navigateur moderne (Chrome, Firefox, Edge)
- **Taille disque** : ~100 MB

### Mac (Intel/Apple Silicon)
- Python 3.8+ (pré-installé sur macOS 10.15+)
- Safari, Chrome, ou Firefox
- **Taille disque** : ~100 MB

### Linux
- Python 3.8+
- Navigateur moderne
- **Taille disque** : ~100 MB

## 🔧 Installation

### 1ère fois uniquement
Aucune installation supplémentaire ! Le programme utilise :
- Python natif (stdio, subprocess)
- Navigateur système (HTML5 + Three.js CDN)
- Pas de dépendances externes à installer

### Pour vérifier que Python est installé

**Windows (PowerShell)** :
```powershell
python --version
```

**Mac/Linux (Terminal)** :
```bash
python3 --version
```

## ⚠️ Incompatibilités connues

### Version Windows
✅ Entièrement compatible Windows 10/11

### Version Mac/Linux
⚠️ **Problèmes potentiels** :
1. **Port 8050** : Peut être bloqué par le firewall ou utilisé par autre application
   - Solution : Modifier le port dans `lanceur.py` ligne ~20
2. **Permissions** : Possibilités nécessaires pour ouvrir le navigateur
   - Solution : Manuellement, ouvrir `http://localhost:8050` dans le navigateur
3. **Fullscreen** : Demande permission navigateur (certains navigateurs refusent)
   - Solution : Cliquer dans la fenêtre pour déclencher fullscreen

## 🎮 Utilisation

1. **Lancer l'application**
   - Double-cliquez `lanceur.bat` (Windows)
   - Exécutez `./lanceur.sh` (Mac/Linux)

2. **Première interaction**
   - Cliquez n'importe où → L'application passe en fullscreen

3. **Les citations apparaissent** automatiquement (2-8 secondes d'intervalle aléatoire)

4. **Mouvez votre souris** pour voir l'effet parallaxe 3D
   - Gauche/Droite : Déplacement horizontal
   - Haut/Bas : Déplacement vertical + profondeur

5. **Quitter**
   - Appuyez sur `ESC` pour quitter fullscreen
   - Fermez le navigateur ou terminal

## 🔍 Dépannage

### Le serveur ne démarre pas
**Erreur** : `Port 8050 already in use`
- Solution : Vérifier qu'aucune autre application n'utilise ce port
- Alternative : Modifier le port dans `lanceur.py`

### Le chat ne bouge pas
**Cause** : JavaScript désactivé ou navigateur non compatible
- Solution : Utiliser Chrome, Firefox, Safari ou Edge récent

### Le son ne joue pas
**Cause** : Haut-parleurs muets ou fichier manquant
- Vérifier que `textures/catmeme.mp3` existe
- Augmenter le volume du système

### La vidéo de fond est noire/grise
**Cause** : Format non supporté par le navigateur
- Solution : Convertir à MP4 H.264 (voir installation initiale)

## 🛠️ Configuration personnalisée

### Changer le port
Éditer `lanceur.py`, ligne ~20 :
```python
PORT = 8050  # Remplacer par votre port préféré
```

### Ajouter des citations
Éditer `index.html`, chercher `const quotes = [` et ajouter :
```javascript
{ text: "Votre citation ici", author: "Le Chat" },
```

### Modifier la position/hauteur du chat
Éditer `index.html`, chercher `camera.position.set(0, 1.2, 1.7)` :
```javascript
camera.position.set(X, Y, Z);  // Ajuster X, Y, Z
```

## 📊 Spécifications

| Aspect | Détails |
|--------|---------|
| **Langage** | Python 3 + HTML5/WebGL |
| **Serveur** | HTTP Python natif (SimpleHTTPServer) |
| **3D** | Three.js 0.160 (CDN) |
| **Navigateur** | WebGL compatible (Chrome, Firefox, Safari, Edge) |
| **Résolution** | Fullscreen adaptatif |
| **FPS** | 60 fps (selon périphérique) |
| **Taille** | ~100 MB (avec vidéo) |
| **Format vidéo** | MP4 H.264 |
| **Format audio** | MP3 |
| **Format modèle 3D** | GLB (GLTF 2.0) |

## 🎨 Personnalisation (avancé)

### Animation rapide vs lente
Éditer `index.html`, section ANIMATION LOOP :
```javascript
const bounceIntensity = 0.4 * typingBlend;  // Augmenter pour plus d'intensité
const wobbleIntensity = 0.8 * typingBlend;  // Amplifier l'ondulation
```

### Effet parallaxe
Modifier les valeurs de caméra :
```javascript
camera.position.x = ... + mouseX * 2.0;  // Augmenter pour plus de parallaxe
camera.position.y = ... + mouseY * 1.2;
camera.position.z = 1.7 + mouseY * -0.4;
```

## 📝 Licence

Libre d'utilisation à titre personnel et éducatif.

## 🆘 Support

Si vous rencontrez des problèmes :
1. Vérifier que Python 3.8+ est installé
2. S'assurer que le port 8050 est disponible
3. Vérifier que tous les fichiers textures/ sont présents
4. Essayer avec un autre navigateur
5. Vérifier la console navigateur (F12) pour les erreurs

---

**Créé avec ❤️ | Version 1.0 | Février 2026**
