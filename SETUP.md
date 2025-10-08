# ABE Prodigy Flutter - Guide de Setup

## Prérequis

- Flutter SDK (3.0.0 ou supérieur)
- Dart SDK (3.0.0 ou supérieur)
- Android Studio (pour Android)
- Xcode (pour iOS, macOS uniquement)
- Un éditeur de code (VS Code recommandé avec les extensions Flutter/Dart)

## Installation

### 1. Installer Flutter

Suivez le guide officiel : https://docs.flutter.dev/get-started/install

Vérifiez l'installation :
```bash
flutter doctor
```

### 2. Cloner et configurer le projet

```bash
cd abe-prodigy-flutter
```

### 3. Installer les dépendances

```bash
flutter pub get
```

### 4. Configuration de l'API

Créez un fichier `.env` à la racine du projet :

```env
API_BASE_URL=http://votre-serveur.com:3000
STRIPE_PUBLISHABLE_KEY=pk_test_votre_cle_stripe
```

**Important** : Pour tester avec le backend local Next.js :
- Si vous testez sur un émulateur Android : utilisez `http://10.0.2.2:3000`
- Si vous testez sur un appareil physique : utilisez l'IP locale de votre machine (ex: `http://192.168.1.100:3000`)
- Si vous testez sur un simulateur iOS : utilisez `http://localhost:3000`

### 5. Lancer l'application

#### Android
```bash
flutter run
```

#### iOS (macOS uniquement)
```bash
cd ios
pod install
cd ..
flutter run
```

#### Mode debug avec hot reload
```bash
flutter run --debug
```

#### Mode release
```bash
flutter run --release
```

## Structure du Projet

```
lib/
├── core/                      # Code partagé
│   ├── config/               # Configuration (DI, router)
│   ├── constants/            # Constantes
│   ├── error/                # Gestion d'erreurs
│   ├── network/              # Clients HTTP
│   ├── theme/                # Thème ABE
│   ├── utils/                # Utilitaires
│   └── widgets/              # Widgets partagés
├── features/                  # Fonctionnalités
│   ├── auth/                 # Authentification
│   │   ├── data/            # Data sources, models, repositories
│   │   ├── domain/          # Entities, repositories, use cases
│   │   └── presentation/    # BLoC, pages, widgets
│   ├── dashboard/            # Dashboard et consommation
│   ├── profile/              # Profil utilisateur
│   ├── addresses/            # Gestion des adresses
│   ├── devices/              # Gestion des appareils
│   └── notifications/        # Notifications
└── main.dart                  # Point d'entrée
```

## Architecture

Le projet utilise **Clean Architecture** avec **BLoC** pour la gestion d'état :

### Layers (Couches)

1. **Presentation** : UI, BLoC (Business Logic Component)
2. **Domain** : Entities, Use Cases, Repository interfaces
3. **Data** : Repository implementations, Data sources, Models

### Flux de données

```
UI ←→ BLoC ←→ Use Case ←→ Repository ←→ Data Source ←→ API
```

## APIs Utilisées

L'application se connecte au backend Next.js existant :

### Auth
- `POST /api/auth/sign-in` - Connexion
- `GET /api/auth/session` - Vérifier la session

### User
- `GET /api/account` - Récupérer le profil
- `PUT /api/account` - Mettre à jour le profil

### Dashboard / InfluxDB
- `GET /api/influxdb/buckets/tp_base_energy/plug/getImportExport/{addressAlias}` - Données de consommation

### Addresses
- `GET /api/prisma/address/getAllAddress` - Liste des adresses

### Devices
- `GET /api/prisma/devices/plugs/getAddressPlugsWithInfluxDatas/{addressAlias}` - Appareils avec données

### Notifications
- `GET /api/notifications` - Liste des notifications
- `POST /api/notifications/{id}/approve` - Approuver
- `POST /api/notifications/{id}/reject` - Rejeter

## Design System

Le design respecte les couleurs ABE :

### Couleurs principales
- **Primary Orange** : `#E65100` (HSL 6° 90% 49%)
- **Primary Orange Foreground** : `#FBE9E7` (HSL 6° 90% 89%)

### Thème
- Interface minimaliste noir et blanc
- Espacement réduit
- Bordures arrondies (16px)
- Sans élévation (flat design)

### Typographie
- Police : Google Fonts Inter
- Tailles : 12px à 32px
- Poids : Regular (400), Medium (500), SemiBold (600), Bold (700)

## Gestion d'État

Le projet utilise **flutter_bloc** :

```dart
// Exemple d'utilisation
BlocProvider(
  create: (context) => getIt<AuthBloc>(),
  child: BlocBuilder<AuthBloc, AuthState>(
    builder: (context, state) {
      // UI basée sur l'état
    },
  ),
)
```

## Injection de Dépendances

Utilise **get_it** configuré dans `lib/core/config/injection.dart` :

```dart
// Récupérer une dépendance
final authBloc = getIt<AuthBloc>();
```

## Navigation

Utilise **go_router** configuré dans `lib/core/config/router.dart` :

```dart
// Navigation
context.go('/dashboard');
context.push('/profile');
```

## Sécurité

- **Tokens** : Stockés dans `flutter_secure_storage`
- **HTTPS** : À activer en production
- **Validation** : Côté client et serveur
- **Auth Guard** : Protection des routes

## Tests

```bash
# Lancer les tests
flutter test

# Coverage
flutter test --coverage
```

## Build Production

### Android (APK)
```bash
flutter build apk --release
```

### Android (App Bundle pour Play Store)
```bash
flutter build appbundle --release
```

### iOS (IPA pour App Store)
```bash
flutter build ios --release
```

## Debugging

### Activer les logs
Les logs sont configurés dans `lib/core/network/dio_client.dart`

### Flutter DevTools
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

## Troubleshooting

### Erreur de connexion à l'API
- Vérifiez que le backend Next.js est démarré
- Vérifiez l'URL dans `.env`
- Sur Android émulateur, utilisez `10.0.2.2` au lieu de `localhost`

### Erreurs de build Android
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Erreurs de build iOS
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter pub get
```

## Contribution

1. Créer une branche : `git checkout -b feature/ma-fonctionnalite`
2. Commit : `git commit -m "Ajout de ma fonctionnalité"`
3. Push : `git push origin feature/ma-fonctionnalite`
4. Créer une Pull Request

## Ressources

- [Documentation Flutter](https://docs.flutter.dev/)
- [Documentation BLoC](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

