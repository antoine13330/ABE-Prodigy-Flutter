# 📱 Lancer l'App sur iPhone

## Prérequis

### ⚠️ Important
- **macOS** est obligatoire pour développer sur iOS
- **Xcode** (gratuit sur l'App Store)
- **iPhone** avec câble USB
- **Compte Apple** (gratuit pour tester)

## 🔧 Installation

### 1. Installer Xcode

```bash
# Installer Xcode depuis l'App Store
# Ou télécharger depuis developer.apple.com

# Après installation, installer les outils en ligne de commande :
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

### 2. Accepter les licences

```bash
sudo xcodebuild -license accept
```

### 3. Installer CocoaPods (gestionnaire de dépendances iOS)

```bash
sudo gem install cocoapods
```

### 4. Vérifier Flutter pour iOS

```bash
flutter doctor
```

Vous devriez voir :
```
[✓] Xcode - develop for iOS and macOS
    • Xcode at /Applications/Xcode.app/Contents/Developer
    • CocoaPods version 1.x.x
```

## 📱 Configuration de l'iPhone

### 1. Activer le Mode Développeur

Sur votre iPhone :
1. **Réglages** → **Confidentialité et sécurité**
2. Scroll tout en bas → **Mode développeur**
3. **Activer** et redémarrer l'iPhone

### 2. Brancher l'iPhone

1. Connectez votre iPhone au Mac avec un câble USB
2. Sur l'iPhone, **Faire confiance à cet ordinateur** quand demandé
3. Vérifier que Flutter détecte l'iPhone :

```bash
flutter devices
```

Vous devriez voir votre iPhone :
```
iPhone de Antoine (mobile) • 00008xxx-xxxxx • ios • iOS 17.x
```

## 🎯 Configuration du Projet

### 1. Installer les dépendances iOS

```bash
cd ios
pod install
cd ..
```

### 2. Configurer le Bundle Identifier

Ouvrir le projet dans Xcode :

```bash
open ios/Runner.xcworkspace
```

Dans Xcode :
1. Sélectionner **Runner** dans la sidebar
2. Aller dans **Signing & Capabilities**
3. **Team** : Sélectionner votre compte Apple
   - Si vous n'en avez pas : Cliquer "Add Account..." et se connecter
4. **Bundle Identifier** : Changer pour quelque chose d'unique
   - Ex: `com.votreprenom.abeprodigy` au lieu de `com.abeprodigy.abe_prodigy_flutter`

### 3. Configurer l'URL de l'API

Créer/Modifier `.env` à la racine du projet :

```env
# Pour iPhone sur le même réseau WiFi
API_BASE_URL=http://[IP_DE_VOTRE_MAC]:3000
STRIPE_PUBLISHABLE_KEY=pk_test_...
```

**Trouver l'IP de votre Mac :**

```bash
# Sur macOS
ifconfig | grep "inet " | grep -v 127.0.0.1
```

Vous verrez quelque chose comme `192.168.1.100` - utilisez cette IP !

## 🚀 Lancer l'Application

### Méthode 1 : Avec Flutter CLI (Recommandé)

```bash
# S'assurer que l'iPhone est détecté
flutter devices

# Lancer l'app en mode debug
flutter run
```

Si plusieurs appareils sont détectés, spécifier l'iPhone :

```bash
flutter run -d "iPhone de Antoine"
# ou
flutter run -d 00008xxx-xxxxx  # ID de l'appareil
```

### Méthode 2 : Avec Xcode

```bash
open ios/Runner.xcworkspace
```

1. En haut, sélectionner votre iPhone comme destination
2. Cliquer sur ▶️ (Play) ou `Cmd+R`

## ⚡ Mode Release (Plus Rapide)

Pour tester les performances réelles :

```bash
flutter run --release
```

## 🔧 Troubleshooting

### ❌ "iPhone is not paired with your computer"

**Solution :**
1. Débrancher et rebrancher l'iPhone
2. Déverrouiller l'iPhone
3. Appuyer sur "Faire confiance" quand demandé

### ❌ "Could not find an option named 'ios'"

**Solution :** Vous n'êtes pas sur macOS. Le développement iOS nécessite un Mac.

### ❌ "No valid code signing certificates were found"

**Solution :**

1. Ouvrir `ios/Runner.xcworkspace` dans Xcode
2. **Signing & Capabilities** → **Team** → Sélectionner votre compte
3. Si nécessaire, créer un certificat automatique

### ❌ "Untrusted Developer"

Sur l'iPhone après installation :
1. **Réglages** → **Général** → **Gestion VPN et appareils**
2. Sous "APP DÉVELOPPEUR", appuyer sur votre email
3. **Faire confiance à [votre email]**

### ❌ "App installation failed - Could not install"

**Solutions :**
```bash
# Nettoyer et reconstruire
flutter clean
cd ios
pod install
pod update
cd ..
flutter run
```

### ❌ "Connection to API failed"

**Vérifications :**
1. iPhone et Mac sur le **même réseau WiFi**
2. Backend Next.js **démarré** sur le Mac
3. URL dans `.env` utilise l'**IP du Mac** (pas localhost)
4. Firewall du Mac autorise les connexions
5. Tester l'URL dans Safari sur l'iPhone : `http://[IP]:3000/api/health`

### ❌ "CocoaPods not installed"

```bash
sudo gem install cocoapods
```

## 🔥 Hot Reload

Pendant que l'app tourne :
- **r** : Hot reload (recharger l'UI)
- **R** : Hot restart (redémarrer l'app)
- **q** : Quitter

## 📊 Logs et Debugging

### Voir les logs

```bash
flutter logs
```

### Flutter DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

Puis ouvrir l'URL affichée dans le navigateur.

## 🏗️ Build pour Distribution (TestFlight)

### 1. Créer un build

```bash
flutter build ios --release
```

### 2. Archiver dans Xcode

```bash
open ios/Runner.xcworkspace
```

1. **Product** → **Scheme** → **Runner**
2. **Product** → **Destination** → **Any iOS Device**
3. **Product** → **Archive**
4. Une fois terminé, la fenêtre Organizer s'ouvre
5. **Distribute App** → **TestFlight**

## 💡 Conseils

### Performance
- **Debug** : Lent mais avec hot reload
- **Profile** : Performance réelle avec debugging
- **Release** : Le plus rapide, sans debugging

```bash
flutter run --debug    # Développement
flutter run --profile  # Test de performance
flutter run --release  # Production
```

### Développement Rapide
1. Garder l'iPhone branché et déverrouillé
2. Utiliser le hot reload (touche `r`)
3. Les changements s'appliquent instantanément !

### Économiser la Batterie
L'app peut vider la batterie en mode debug. En mode release c'est normal.

## 📱 Tester sans Mac

### Alternatives (non recommandées pour production)

1. **Codemagic** : CI/CD qui peut build pour iOS
2. **Expo** (React Native, pas Flutter)
3. **Louer un Mac dans le cloud** : MacStadium, MacinCloud

Mais pour du vrai développement iOS avec Flutter, un Mac est nécessaire.

## 🎯 Checklist

Avant de lancer :

- [ ] macOS avec Xcode installé
- [ ] CocoaPods installé
- [ ] iPhone en mode développeur
- [ ] iPhone connecté et approuvé
- [ ] `flutter devices` détecte l'iPhone
- [ ] `pod install` exécuté dans `/ios`
- [ ] Bundle ID configuré dans Xcode
- [ ] Compte Apple configuré
- [ ] `.env` avec l'IP correcte du Mac
- [ ] Backend Next.js démarré

Puis :
```bash
flutter run
```

## 🆘 Besoin d'Aide ?

Si ça ne fonctionne toujours pas :

```bash
# Diagnostique complet
flutter doctor -v

# Envoyer le résultat pour debug
```

---

Bon développement sur iOS ! 📱✨

