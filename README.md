# ABE Prodigy Flutter 🔋⚡

Application mobile Flutter pour la gestion énergétique intelligente - Portail utilisateur d'ABE Prodigy.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-Proprietary-red)

## 📱 À propos

ABE Prodigy Flutter est l'application mobile native qui permet aux utilisateurs de :

- 📊 **Visualiser** leur consommation électrique en temps réel
- 🏠 **Gérer** leurs adresses et dispositifs intelligents
- 💡 **Contrôler** leurs prises connectées
- 💳 **Suivre** leur facturation et abonnements
- 📈 **Analyser** leurs données de consommation avec des graphiques détaillés
- 🔔 **Recevoir** des notifications sur leur consommation

## ✨ Fonctionnalités

### 🔐 Authentification
- Connexion sécurisée avec email/mot de passe
- Gestion de session avec tokens sécurisés
- Récupération de mot de passe
- Déconnexion avec nettoyage complet

### 📊 Dashboard
- Vue d'ensemble de la consommation actuelle
- Graphiques import/export d'énergie
- Métriques en temps réel (puissance, kWh)
- Pull-to-refresh pour actualiser les données

### 👤 Profil
- Informations personnelles
- Photo de profil
- Gestion des paramètres
- Liste des adresses et appareils

### 🏠 Gestion Multi-Adresses
- Plusieurs adresses par utilisateur
- Sélection d'adresse active
- Localisation sur carte

### 🔌 Appareils Connectés
- Liste des prises intelligentes
- État en ligne/hors ligne
- Consommation par appareil
- Contrôle des dispositifs

### 💳 Facturation
- Intégration Stripe
- Gestion SEPA
- Historique des factures
- Abonnements

### 🔔 Notifications
- Alertes de consommation
- Notifications push
- Centre de notifications

## 🏗️ Architecture

Le projet utilise **Clean Architecture** avec **BLoC** :

```
lib/
├── core/                      # Code partagé
│   ├── config/               # DI, Router, Config
│   ├── constants/            # Constantes
│   ├── error/                # Gestion erreurs
│   ├── network/              # HTTP Client (Dio)
│   ├── theme/                # Thème ABE
│   ├── utils/                # Utilitaires
│   └── widgets/              # Widgets partagés
├── features/                  # Fonctionnalités
│   ├── auth/                 # Authentification
│   │   ├── data/            # Sources, Models, Repos
│   │   ├── domain/          # Entities, Use Cases
│   │   └── presentation/    # BLoC, Pages, Widgets
│   ├── dashboard/            # Dashboard
│   ├── profile/              # Profil
│   ├── addresses/            # Adresses
│   ├── devices/              # Appareils
│   └── notifications/        # Notifications
└── main.dart                  # Point d'entrée
```

## 🎨 Design System

### Couleurs ABE
- **Primary Orange** : `#E65100` - Couleur principale de la marque
- **Fond clair** : `#FFFFFF`
- **Fond sombre** : `#0A0A0A`
- **Bordures** : `#E5E5E5` (clair) / `#262626` (sombre)

### Style
- ⚪ Interface minimaliste noir et blanc
- 🎯 Design épuré avec espacement minimal
- 📱 100% optimisé mobile
- 🌗 Support mode clair/sombre
- 🔲 Bordures arrondies (16px)
- 📏 Design flat (sans élévation)

### Typographie
- Police : **Google Fonts Inter**
- Tailles : 12px → 32px
- Poids : Regular, Medium, SemiBold, Bold

## 🚀 Démarrage Rapide

### Prérequis
```bash
flutter --version  # 3.0.0 minimum
```

### Installation

1. **Cloner le projet**
```bash
cd abe-prodigy-flutter
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configurer l'API**

Créer un fichier `.env` :
```env
API_BASE_URL=http://10.0.2.2:3000  # Android emulator
STRIPE_PUBLISHABLE_KEY=pk_test_...
```

4. **Lancer l'app**
```bash
flutter run
```

## 📖 Documentation

- [📘 Setup Guide](SETUP.md) - Installation et configuration détaillée
- [🔌 API Integration](API_INTEGRATION.md) - Documentation des API
- [🔒 Security](SECURITY.md) - Sécurité et bonnes pratiques
- [🤝 Contributing](CONTRIBUTING.md) - Guide de contribution

## 🔧 Stack Technique

### Core
- **Flutter** 3.0+ - Framework UI
- **Dart** 3.0+ - Langage

### State Management
- **flutter_bloc** - Gestion d'état
- **equatable** - Comparaison d'objets

### Navigation
- **go_router** - Routing déclaratif

### Network
- **dio** - Client HTTP
- **pretty_dio_logger** - Logs réseau

### Storage
- **flutter_secure_storage** - Stockage sécurisé (tokens)
- **shared_preferences** - Préférences

### UI/UX
- **google_fonts** - Typographie
- **fl_chart** - Graphiques
- **cached_network_image** - Images optimisées
- **shimmer** - Loading states

### Maps
- **flutter_map** - Cartes interactives
- **latlong2** - Coordonnées GPS

### Utilities
- **get_it** - Injection de dépendances
- **dartz** - Programmation fonctionnelle
- **intl** - Internationalisation

### Stripe
- **flutter_stripe** - Paiements

### Firebase (optionnel)
- **firebase_messaging** - Notifications push

## 🏃‍♂️ Commandes Utiles

```bash
# Développement
flutter run --debug

# Release
flutter run --release

# Tests
flutter test

# Analyse du code
flutter analyze

# Build Android
flutter build apk --release

# Build iOS
flutter build ios --release

# Nettoyage
flutter clean
```

## 🔗 Connexion au Backend

L'app se connecte au backend Next.js d'**ABE-WebApp** :

### URLs selon l'environnement

| Environnement | URL |
|--------------|-----|
| Android Emulator | `http://10.0.2.2:3000` |
| iOS Simulator | `http://localhost:3000` |
| Appareil physique | `http://[IP_MACHINE]:3000` |
| Production | `https://api.abeprodigy.com` |

### Endpoints utilisés
- ✅ `/api/auth/*` - Authentification
- ✅ `/api/account` - Profil utilisateur
- ✅ `/api/influxdb/*` - Données de consommation
- ✅ `/api/prisma/address/*` - Adresses
- ✅ `/api/prisma/devices/*` - Appareils
- ✅ `/api/stripe/*` - Paiements
- ✅ `/api/notifications/*` - Notifications

## 🎯 Roadmap

### Phase 1 - MVP ✅
- [x] Architecture Clean + BLoC
- [x] Authentification
- [x] Dashboard avec graphiques
- [x] Profil utilisateur
- [x] Thème ABE

### Phase 2 - Features Complètes
- [ ] Gestion complète des adresses
- [ ] Contrôle des appareils
- [ ] Intégration Stripe complète
- [ ] Notifications push
- [ ] Mode hors ligne

### Phase 3 - Optimisations
- [ ] Cache intelligent
- [ ] Synchronisation background
- [ ] Optimisation performances
- [ ] Tests E2E
- [ ] CI/CD

### Phase 4 - Production
- [ ] App Store
- [ ] Play Store
- [ ] Analytics
- [ ] Crash reporting

## 🐛 Bugs Connus

Consultez les [Issues](../../issues) pour la liste complète.

## 🤝 Contribution

Les contributions sont les bienvenues ! Voir [CONTRIBUTING.md](CONTRIBUTING.md).

## 📄 Licence

Proprietary - © 2025 ABE Prodigy. Tous droits réservés.

## 👥 Équipe

- **Antoine** - Développement initial

## 📞 Support

- 📧 Email : support@abeprodigy.com
- 💬 Discord : [ABE Community](https://discord.gg/abe)
- 📚 Docs : [docs.abeprodigy.com](https://docs.abeprodigy.com)

## 🙏 Remerciements

- Next.js pour le backend
- Flutter team pour le framework
- Toute la communauté open source

---

**TRUE POWER™ Prodigy** - Votre énergie, intelligemment gérée. ⚡
