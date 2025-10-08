# 📱 Lancer l'App sur Android (depuis Windows)

## Prérequis

- ✅ PC Windows (ce que vous avez !)
- ✅ Téléphone Android
- ✅ Câble USB
- ✅ Flutter installé

## 🚀 Configuration Rapide (5 minutes)

### 1. Activer le Mode Développeur sur Android

Sur votre téléphone Android :

1. **Paramètres** → **À propos du téléphone**
2. Appuyer **7 fois** sur "Numéro de build"
3. Message : "Vous êtes développeur !"

### 2. Activer le Débogage USB

1. **Paramètres** → **Système** → **Options pour les développeurs**
2. Activer **Débogage USB**
3. (Optionnel) Activer **Installer via USB**

### 3. Brancher le Téléphone

1. Connecter votre Android au PC avec USB
2. Sur le téléphone, autoriser le **Débogage USB**
3. Cocher "Toujours autoriser depuis cet ordinateur"

### 4. Vérifier la Connexion

Dans votre terminal Windows (PowerShell ou CMD) :

```bash
flutter devices
```

Vous devriez voir votre téléphone :
```
SM G991B (mobile) • RF8xxxxx • android-arm64 • Android 13
```

## 📝 Configuration de l'API

### Trouver l'IP de votre PC Windows

Dans PowerShell :
```powershell
ipconfig
```

Cherchez "Adresse IPv4" sous votre carte WiFi, exemple : `192.168.1.100`

### Configurer `.env`

À la racine du projet, créer/modifier `.env` :

```env
# Votre téléphone Android et PC doivent être sur le MÊME WiFi
API_BASE_URL=http://192.168.1.100:3000
STRIPE_PUBLISHABLE_KEY=pk_test_...
```

**⚠️ Important :**
- Utilisez l'**IP de votre PC**, pas `localhost`
- PC et téléphone sur le **même réseau WiFi**
- Backend Next.js doit être **démarré** sur le PC

## 🚀 Lancer l'Application

### 1. Démarrer le Backend Next.js

Dans un terminal séparé :
```bash
cd C:\Users\antoi\Documents\GitHub\ABE-WebAPP
npm run dev
```

Attendez le message : `Ready on http://localhost:3000`

### 2. Lancer l'App Flutter

Dans le terminal du projet Flutter :
```bash
flutter run
```

Ça va :
1. Compiler l'application
2. L'installer sur votre téléphone
3. La lancer automatiquement

**Durée :** 2-3 minutes la première fois, puis 30 secondes pour les lancements suivants.

## ⚡ Hot Reload (Magic!)

Une fois l'app lancée, vous pouvez modifier le code et :
- Appuyer sur **`r`** dans le terminal
- Les changements apparaissent **instantanément** sur le téléphone !

```
Commandes pendant l'exécution :
  r  Hot reload (recharger l'UI)
  R  Hot restart (redémarrer l'app)
  h  Aide
  q  Quitter
```

## 🔧 Troubleshooting

### ❌ "No devices found"

**Vérifications :**
1. Téléphone branché en USB
2. Débogage USB activé
3. Autorisation accordée sur le téléphone
4. Essayer un autre câble USB (certains ne font que charger)

**Solution :**
```bash
# Tuer et redémarrer le serveur ADB
adb kill-server
adb start-server
flutter devices
```

### ❌ "Connection refused" ou "Network error"

**Vérifications :**
1. Backend Next.js démarré (`npm run dev`)
2. PC et téléphone sur le même WiFi
3. IP correcte dans `.env`
4. Firewall Windows autorise les connexions

**Tester l'API :**
Sur le téléphone Android, ouvrir Chrome et aller sur :
```
http://[IP_DE_VOTRE_PC]:3000/api/health
```

Si ça ne marche pas, c'est un problème réseau, pas l'app.

### ❌ Firewall Windows bloque

Si le téléphone ne peut pas accéder à l'API :

1. **Panneau de configuration** → **Pare-feu Windows**
2. **Paramètres avancés**
3. **Règles de trafic entrant** → **Nouvelle règle**
4. Type : **Port**
5. Port : **3000**
6. Action : **Autoriser**

### ❌ "Waiting for another flutter command to release..."

```bash
# Tuer tous les processus Flutter
taskkill /F /IM dart.exe
taskkill /F /IM flutter.exe
```

### ❌ L'app s'installe mais ne se lance pas

```bash
flutter clean
flutter pub get
flutter run
```

## 📊 Mode Debug vs Release

### Debug (Développement)
```bash
flutter run
```
- Hot reload activé
- Logs détaillés
- Plus lent

### Release (Test de Performance)
```bash
flutter run --release
```
- Performance réelle
- Plus rapide
- Pas de hot reload

## 🎯 Workflow de Développement

**Setup initial (1 fois) :**
1. Brancher le téléphone
2. Activer débogage USB
3. Créer `.env` avec l'IP

**Développement quotidien :**

Terminal 1 - Backend :
```bash
cd ABE-WebAPP
npm run dev
```

Terminal 2 - Flutter :
```bash
cd abe-prodigy-flutter
flutter run
```

Puis modifier le code et appuyer sur `r` pour voir les changements !

## 🏗️ Build APK pour Installation

Pour partager l'app avec d'autres :

```bash
flutter build apk --release
```

L'APK sera dans : `build/app/outputs/flutter-apk/app-release.apk`

Vous pouvez :
- L'envoyer par email
- Le mettre sur un serveur
- L'installer sur d'autres Android

## 📱 Tester sur Émulateur (sans téléphone)

### Installer Android Studio

1. Télécharger : https://developer.android.com/studio
2. Installer avec les paramètres par défaut
3. Ouvrir **AVD Manager**
4. Créer un appareil virtuel (ex: Pixel 6)

### Lancer l'émulateur

Dans Android Studio → **AVD Manager** → ▶️

Ou depuis le terminal :
```bash
flutter emulators
flutter emulators --launch Pixel_6_API_33
```

Puis :
```bash
flutter run
```

**Note :** L'émulateur est plus lent qu'un vrai téléphone.

## 💡 Avantages d'Android pour le Développement

✅ Pas besoin de Mac
✅ Fonctionne sur Windows/Linux/Mac
✅ Hot reload ultra-rapide
✅ Débogage USB simple
✅ Gratuit (pas d'abonnement développeur)
✅ APK facile à distribuer

## 🎬 Résumé Ultra-Rapide

```bash
# 1. Sur le téléphone : Activer débogage USB
# 2. Brancher le téléphone au PC
# 3. Autoriser sur le téléphone

# Terminal 1 - Backend
cd C:\Users\antoi\Documents\GitHub\ABE-WebAPP
npm run dev

# Terminal 2 - Flutter (nouveau terminal)
cd C:\Users\antoi\Documents\GitHub\abe-prodigy-flutter

# Créer .env avec votre IP
echo API_BASE_URL=http://192.168.1.XXX:3000 > .env

# Lancer l'app
flutter run

# Appuyer sur 'r' pour hot reload après modifications !
```

---

**C'est parti ! 🚀** Testez d'abord sur Android, c'est beaucoup plus simple depuis Windows !

