# 🍎 Guide de Lancement sur Mac

## Prérequis

1. **Flutter** doit être installé
   ```bash
   # Vérifier si Flutter est installé
   flutter --version
   
   # Si pas installé, téléchargez depuis https://flutter.dev/docs/get-started/install/macos
   ```

2. **Xcode** doit être installé (pour le simulateur iOS)
   ```bash
   # Installer Xcode depuis l'App Store
   # Puis accepter les licences
   sudo xcodebuild -license accept
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```

## 🚀 Lancement du Projet

### 1. Cloner le repository
```bash
cd ~/Documents
git clone https://github.com/antoine13330/ABE-Prodigy-Flutter.git
cd ABE-Prodigy-Flutter
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Vérifier que tout est OK
```bash
flutter doctor
```

### 4. Lancer sur le simulateur iOS
```bash
# Ouvrir le simulateur iOS
open -a Simulator

# Lancer l'application
flutter run
```

### Alternative : Lancer sur Chrome (Web)
```bash
flutter run -d chrome
```

## 📱 Choix du Simulateur

Si vous voulez choisir un simulateur spécifique :

```bash
# Lister tous les appareils disponibles
flutter devices

# Lancer sur un appareil spécifique
flutter run -d <device-id>
```

## 🔧 En cas de problèmes

### Problème : CocoaPods non installé
```bash
sudo gem install cocoapods
cd ios
pod install
cd ..
```

### Problème : Erreur de signature
Dans Xcode :
1. Ouvrez `ios/Runner.xcworkspace`
2. Sélectionnez le projet Runner
3. Dans "Signing & Capabilities", cochez "Automatically manage signing"
4. Sélectionnez votre équipe (ou créez un Apple ID gratuit)

### Problème : Simulateur ne s'ouvre pas
```bash
# Lister les simulateurs disponibles
xcrun simctl list devices

# Créer un nouveau simulateur si nécessaire
xcrun simctl create "iPhone 15" "iPhone 15"

# Démarrer un simulateur
xcrun simctl boot "iPhone 15"
```

## 📦 Structure du Projet

Votre app Flutter ABE Prodigy utilise :
- ✅ Clean Architecture (Domain, Data, Presentation)
- ✅ BLoC pour la gestion d'état
- ✅ Dio pour les appels API
- ✅ GetIt pour l'injection de dépendances
- ✅ Go Router pour la navigation

## 🌐 Configuration API

L'app est configurée pour utiliser l'API :
- **Base URL** : Défini dans `lib/core/config/app_config.dart`

Pour changer l'URL de l'API, modifiez :
```dart
// lib/core/config/app_config.dart
static const String baseUrl = 'https://votre-api.com';
```

## 📝 Fonctionnalités Disponibles

- 🔐 **Authentification** (Login/Logout)
- 📊 **Dashboard** avec données de consommation
- 👤 **Profil utilisateur**
- 🔔 **Notifications**
- 📍 **Gestion d'adresses**
- 🔌 **Gestion d'appareils**

## ⚡ Hot Reload

Une fois l'app lancée, vous pouvez :
- Appuyer sur `r` pour recharger (hot reload)
- Appuyer sur `R` pour redémarrer complètement (hot restart)
- Appuyer sur `q` pour quitter

---

**Bon développement ! 🚀**

Pour toute question, consultez la [documentation Flutter](https://flutter.dev/docs).

