# GhostDraw

Un MVP Flutter permettant de superposer une image semi-transparente sur un flux caméra en direct avec des fonctionnalités de manipulation interactive.

## 🎯 Fonctionnalités

### Écran d'accueil
- **Sélection d'image** : Choisir une image PNG/JPG depuis la galerie
- **Contrôle de transparence** : Slider pour ajuster l'opacité de 0% à 100%
- **Interface intuitive** : Preview de l'image sélectionnée avec indicateurs visuels

### Écran caméra
- **Flux caméra en direct** : Affichage en temps réel
- **Superposition interactive** : Image superposée avec respect de la transparence
- **Gestes tactiles** :
  - **Drag** : Déplacer l'image
  - **Pinch-to-zoom** : Redimensionner l'image (10% à 300%)
  - **Rotation** : Faire pivoter l'image avec deux doigts
- **Contrôles avancés** :
  - Changement de caméra (avant/arrière)
  - Activation/désactivation de la torche
  - Slider d'opacité en temps réel
  - Bouton de réinitialisation des transformations

## 🏗️ Architecture

Le projet suit les bonnes pratiques d'ingénierie logicielle avec une architecture modulaire :

```
lib/
├── models/              # Modèles de données
│   └── overlay_image_model.dart
├── providers/           # Gestionnaires d'état (Provider pattern)
│   └── overlay_image_provider.dart
├── services/            # Services métier
│   └── camera_service.dart
├── screens/             # Écrans de l'application
│   ├── home_screen.dart
│   └── camera_screen.dart
├── widgets/             # Composants UI réutilisables
│   ├── image_preview_card.dart
│   ├── opacity_slider.dart
│   ├── interactive_overlay_image.dart
│   └── camera_controls.dart
├── theme/               # Configuration du thème
│   └── app_theme.dart
└── main.dart           # Point d'entrée
```

### Principes appliqués
- **Séparation des responsabilités** : UI, logique métier et modèles séparés
- **State Management** : Provider pour une gestion d'état réactive
- **Modularité** : Widgets réutilisables et services indépendants
- **Lisibilité** : Code commenté et nommage explicite
- **Maintenabilité** : Structure claire pour faciliter les évolutions

## 📦 Dépendances

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1           # State management
  camera: ^0.10.5+9          # Fonctionnalités caméra
  image_picker: ^1.0.7       # Sélection d'images
  path_provider: ^2.1.2      # Gestion des fichiers
  cupertino_icons: ^1.0.6    # Icônes iOS
```

## 🚀 Installation et lancement

### Prérequis
- Flutter SDK (>=3.0.0)
- Android Studio / VS Code
- Appareil physique ou émulateur avec caméra

### Étapes
1. **Cloner le projet**
   ```bash
   git clone <url-du-repo>
   cd ghostdraw
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Configurer les permissions** (Android)
   Les permissions caméra et stockage sont déjà configurées dans `android/app/src/main/AndroidManifest.xml`

4. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📱 Utilisation

1. **Démarrage** : Ouvrir l'application sur l'écran d'accueil
2. **Sélection** : Appuyer sur "Choisir une image" pour sélectionner depuis la galerie
3. **Réglage** : Ajuster la transparence avec le slider (optionnel)
4. **Caméra** : Appuyer sur "Démarrer la caméra"
5. **Manipulation** : 
   - Glisser pour déplacer l'image
   - Pincer pour zoomer/dézoomer
   - Rotation avec deux doigts
   - Utiliser les contrôles pour ajuster l'opacité ou réinitialiser

## 🔧 Configuration des permissions

### Android
Les permissions suivantes sont requises et déjà configurées :

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### iOS
Ajouter dans `ios/Runner/Info.plist` :

```xml
<key>NSCameraUsageDescription</key>
<string>Cette app utilise la caméra pour superposer des images</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Cette app accède à vos photos pour sélectionner des images à superposer</string>
```

## 🎨 Personnalisation

Le thème de l'application peut être personnalisé dans `lib/theme/app_theme.dart` :
- Couleurs primaires et secondaires
- Styles des composants
- Thèmes clair et sombre

## 🧪 Tests

Pour exécuter les tests :
```bash
flutter test
```

## 📈 Évolutions possibles

- **Sauvegarde** : Enregistrer les compositions image + caméra
- **Filtres** : Ajouter des effets visuels
- **Historique** : Garder un historique des images utilisées
- **Partage** : Partager les créations sur les réseaux sociaux
- **Gestures avancés** : Support multi-touch pour plusieurs images
- **Performance** : Optimisations pour les appareils moins puissants

## 📄 Licence

Ce projet est un MVP à des fins de démonstration technique.
