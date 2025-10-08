# Intégration API - ABE Prodigy Flutter

## Vue d'ensemble

Ce document décrit comment l'application Flutter communique avec le backend Next.js d'ABE-WebApp.

## Configuration de Base

### URL de l'API

L'URL de base est configurée dans `.env` :

```env
API_BASE_URL=http://localhost:3000
```

**Important** : Ajuster selon l'environnement :
- **Android Emulator** : `http://10.0.2.2:3000`
- **iOS Simulator** : `http://localhost:3000`
- **Appareil Physique** : `http://[IP_DE_VOTRE_MACHINE]:3000`
- **Production** : `https://votre-domaine.com`

### Client HTTP

Le projet utilise **Dio** configuré dans `lib/core/network/dio_client.dart` :

```dart
Dio(
  BaseOptions(
    baseUrl: AppConfig.instance.apiBaseUrl,
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ),
)
```

## Endpoints Disponibles

### 🔐 Authentification

#### Login
```dart
POST /api/auth/sign-in
Body: {
  "email": "user@example.com",
  "password": "password123"
}
Response: {
  "session": {
    "user": {
      "id": "...",
      "email": "...",
      "name": "...",
      "roles": ["USER"],
      "profilePicture": "...",
      "stripeCustomerId": "..."
    }
  }
}
```

#### Vérifier Session
```dart
GET /api/auth/session
Response: {
  "session": {
    "user": { ... }
  }
}
```

### 👤 Profil Utilisateur

#### Récupérer Profil
```dart
GET /api/account
Response: {
  "id": "...",
  "email": "...",
  "name": "...",
  "profilePicture": "...",
  "stripeCustomerId": "..."
}
```

#### Mettre à Jour Profil
```dart
PUT /api/account
Body: {
  "name": "Nouveau nom",
  "email": "newemail@example.com"
}
```

### 📊 Dashboard / Consommation

#### Données Import/Export
```dart
GET /api/influxdb/buckets/tp_base_energy/plug/getImportExport/{addressAlias}
Response: {
  "success": true,
  "datas": [
    {
      "_time": "2025-10-08T10:00:00Z",
      "import": 1250.5,
      "export": 320.8
    },
    ...
  ]
}
```

#### Données de Consommation
```dart
GET /api/influxdb/buckets/tp_base_energy/plug/getConso/{addressAlias}
```

#### Puissance Solaire
```dart
GET /api/influxdb/buckets/tp_base_energy/plug/getSolarPower/{addressAlias}
```

#### Liste des Prises
```dart
GET /api/influxdb/buckets/tp_base_energy/plug/getPlugs/{addressAlias}
```

### 🏠 Adresses

#### Toutes les Adresses
```dart
GET /api/prisma/address/getAllAddress
Response: [
  {
    "id": "...",
    "alias": "Maison principale",
    "street": "123 Rue Example",
    "city": "Paris",
    "postalCode": "75001",
    "latitude": 48.8566,
    "longitude": 2.3522
  },
  ...
]
```

### 🔌 Appareils

#### Prises avec Données
```dart
GET /api/prisma/devices/plugs/getAddressPlugsWithInfluxDatas/{addressAlias}
Response: {
  "plugs": [
    {
      "id": "...",
      "name": "Prise salon",
      "type": "PLUG",
      "isOnline": true,
      "currentPower": 125.5,
      "roomId": "..."
    },
    ...
  ]
}
```

### 💳 Stripe / Facturation

#### Liste des IBANs
```dart
GET /api/stripe/ibans
Response: [
  {
    "id": "...",
    "last4": "1234",
    "bankName": "BNP Paribas",
    "status": "verified"
  },
  ...
]
```

#### Configuration SEPA
```dart
POST /api/user/setup-sepa
Body: {
  "iban": "FR...",
  "name": "John Doe"
}
```

### 🔔 Notifications

#### Liste des Notifications
```dart
GET /api/notifications
Response: [
  {
    "id": "...",
    "title": "Nouvelle facture",
    "message": "Votre facture de septembre est disponible",
    "type": "BILLING",
    "createdAt": "2025-10-08T10:00:00Z",
    "isRead": false
  },
  ...
]
```

#### Approuver Notification
```dart
POST /api/notifications/{id}/approve
```

#### Rejeter Notification
```dart
POST /api/notifications/{id}/reject
```

## Gestion des Erreurs

### Codes HTTP

| Code | Signification | Action |
|------|---------------|--------|
| 200  | Succès | Continuer normalement |
| 401  | Non autorisé | Déconnecter et rediriger vers login |
| 403  | Interdit | Afficher message d'erreur |
| 404  | Non trouvé | Afficher erreur spécifique |
| 500  | Erreur serveur | Afficher erreur générique |

### Intercepteur d'Erreurs

```dart
dio.interceptors.add(
  InterceptorsWrapper(
    onError: (error, handler) async {
      if (error.response?.statusCode == 401) {
        // Déconnexion automatique
        await localDataSource.deleteAuthToken();
        await localDataSource.deleteUser();
      }
      return handler.next(error);
    },
  ),
);
```

## Authentification

### Gestion du Token

Les cookies de session sont gérés automatiquement par le backend Next.js via Lucia.

Pour une vraie application mobile, il faudrait :

1. **Récupérer le token** lors du login
2. **Stocker** dans `FlutterSecureStorage`
3. **Ajouter** automatiquement à chaque requête

```dart
// Exemple d'ajout automatique
dio.interceptors.add(
  InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await storage.read(key: 'auth_token');
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      return handler.next(options);
    },
  ),
);
```

## Utilisation dans l'App

### 1. Data Source

```dart
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  @override
  Future<UserModel> login(String email, String password) async {
    final response = await apiClient.login(email, password);
    return UserModel.fromJson(response.data['session']['user']);
  }
}
```

### 2. Repository

```dart
class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      return Right(userModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
```

### 3. Use Case

```dart
class Login {
  final AuthRepository repository;

  Future<Either<Failure, User>> call(String email, String password) async {
    return await repository.login(email, password);
  }
}
```

### 4. BLoC

```dart
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  on<AuthLoginRequested>((event, emit) async {
    emit(AuthLoading());
    final result = await login(event.email, event.password);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  });
}
```

### 5. UI

```dart
BlocBuilder<AuthBloc, AuthState>(
  builder: (context, state) {
    if (state is AuthLoading) {
      return CircularProgressIndicator();
    }
    // ... autres états
  },
)
```

## Testing de l'API

### Avec Postman

1. Importer la collection Postman (à créer)
2. Configurer l'URL de base
3. Tester chaque endpoint

### Avec l'App

```dart
// Mode debug avec logs
flutter run --dart-define=DEBUG_API=true
```

Les logs Dio afficheront :
- URL complète
- Headers
- Body de requête
- Réponse complète
- Temps de réponse

## Performance

### Cache

Pour améliorer les performances, implémenter un cache :

```dart
// Exemple avec dio_cache_interceptor
dio.interceptors.add(
  DioCacheInterceptor(
    options: CacheOptions(
      store: MemCacheStore(),
      maxStale: Duration(days: 7),
    ),
  ),
);
```

### Pagination

Pour les listes longues :

```dart
GET /api/users/list?page=1&limit=20
```

### Compression

Activer la compression GZIP :

```dart
headers: {
  'Accept-Encoding': 'gzip',
}
```

## Troubleshooting

### Erreur de connexion

```
DioException [connection timeout]: null
```

**Solutions** :
1. Vérifier que le backend est démarré
2. Vérifier l'URL dans `.env`
3. Sur Android émulateur, utiliser `10.0.2.2` au lieu de `localhost`
4. Vérifier le firewall

### Erreur CORS

```
Access to XMLHttpRequest blocked by CORS policy
```

**Solution** : Configurer CORS dans Next.js :

```typescript
// next.config.js
async headers() {
  return [
    {
      source: '/api/:path*',
      headers: [
        { key: 'Access-Control-Allow-Origin', value: '*' },
        { key: 'Access-Control-Allow-Methods', value: 'GET,POST,PUT,DELETE' },
      ],
    },
  ];
}
```

### Erreur 401 persistante

1. Vérifier que le token est bien stocké
2. Vérifier que le token est ajouté aux headers
3. Vérifier que le token n'est pas expiré

## Roadmap

- [ ] Implémenter le refresh token
- [ ] Ajouter un système de retry automatique
- [ ] Implémenter le cache offline
- [ ] Ajouter la synchronisation en arrière-plan
- [ ] Optimiser les requêtes avec GraphQL (optionnel)

