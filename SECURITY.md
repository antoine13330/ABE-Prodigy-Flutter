# Sécurité - ABE Prodigy Flutter

## Vue d'ensemble

Ce document décrit les mesures de sécurité implémentées dans l'application mobile ABE Prodigy.

## Authentification et Autorisation

### Gestion des Sessions
- **Stockage sécurisé** : Les tokens d'authentification sont stockés dans `FlutterSecureStorage` (Keychain sur iOS, KeyStore sur Android)
- **Vérification de session** : Vérification automatique de la session au démarrage de l'app
- **Expiration** : Détection automatique des tokens expirés avec redirection vers login
- **Logout sécurisé** : Nettoyage complet des données lors de la déconnexion

### Protection des Routes
- **Auth Guard** : Middleware de vérification d'authentification sur toutes les routes protégées
- **Redirection automatique** : Redirection vers login si non authentifié

## Communication Réseau

### HTTPS
- **Production** : HTTPS obligatoire en production
- **Développement** : HTTP autorisé uniquement en développement local
- **Certificate Pinning** : À implémenter pour une sécurité maximale

### Headers HTTP
```dart
headers: {
  'Content-Type': 'application/json',
  'Accept': 'application/json',
  'Authorization': 'Bearer $token',
}
```

### Intercepteurs Dio
- **Token automatique** : Ajout automatique du token dans chaque requête
- **Gestion 401** : Déconnexion automatique en cas d'erreur 401
- **Logs** : Logs détaillés en développement, désactivés en production

## Stockage des Données

### Données Sensibles
- **FlutterSecureStorage** : Pour tokens, mots de passe, données sensibles
- **SharedPreferences** : Uniquement pour données non sensibles (préférences UI)

### Nettoyage
- **Logout** : Suppression complète de toutes les données stockées
- **Erreur 401** : Nettoyage automatique en cas de session invalide

## Validation des Données

### Côté Client
- **Email** : Validation regex du format email
- **Mot de passe** : Minimum 8 caractères
- **Téléphone** : Format français validé
- **Code postal** : Format 5 chiffres

### Côté Serveur
- **Double validation** : Toujours valider côté serveur également
- **Sanitization** : Nettoyage des entrées utilisateur

## Protection XSS et Injection

### Input Sanitization
```dart
// Ne jamais faire confiance aux entrées utilisateur
String sanitize(String input) {
  return input
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
}
```

### SQL Injection
- **ORM Prisma** : Protection automatique via Prisma côté backend
- **Paramètres** : Utilisation de paramètres dans les requêtes

## Permissions

### Android (`AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
```

### iOS (`Info.plist`)
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Cette application a besoin d'accéder à votre position pour afficher les cartes.</string>
```

## Stripe et Paiements

### Configuration Stripe
- **Clé publique** : Uniquement la clé publique dans l'app
- **Clé secrète** : Jamais dans l'app, toujours côté serveur
- **PCI Compliance** : Utilisation de Stripe Elements/SDK

### 3D Secure
- **SCA** : Support de Strong Customer Authentication
- **Validation** : Validation côté serveur avant confirmation

## Logs et Monitoring

### Logs en Production
```dart
// En production, désactiver les logs sensibles
if (kDebugMode) {
  print('Debug info');
}
```

### Informations à NE PAS logger
- ❌ Mots de passe
- ❌ Tokens complets
- ❌ Numéros de carte bancaire
- ❌ Données personnelles sensibles

### Informations OK à logger
- ✅ IDs utilisateur (hashés)
- ✅ Erreurs (sans données sensibles)
- ✅ Métriques de performance
- ✅ Navigation/Analytics

## Meilleures Pratiques

### Code
1. **Pas de secrets hardcodés** : Utiliser des variables d'environnement
2. **Validation stricte** : Valider toutes les entrées
3. **Gestion d'erreurs** : Ne pas exposer d'informations techniques
4. **Updates régulières** : Maintenir les dépendances à jour

### Déploiement
1. **Obfuscation** : Activer l'obfuscation du code en production
```bash
flutter build apk --obfuscate --split-debug-info=./debug-info
```

2. **ProGuard** : Activer ProGuard pour Android
3. **App Transport Security** : Activé sur iOS

### Tests de Sécurité
1. **Analyse statique** : Utiliser `flutter analyze`
2. **Dépendances** : Vérifier avec `flutter pub outdated`
3. **Tests de pénétration** : Prévu pour la production

## Checklist de Sécurité

### Avant Production
- [ ] Désactiver les logs de debug
- [ ] Activer HTTPS uniquement
- [ ] Vérifier toutes les clés API
- [ ] Activer l'obfuscation
- [ ] Tester la gestion des erreurs
- [ ] Vérifier les permissions
- [ ] Tester sur appareils réels
- [ ] Audit de sécurité

### Configuration API
- [ ] CORS configuré correctement
- [ ] Rate limiting activé
- [ ] Validation des tokens
- [ ] HTTPS forcé
- [ ] Logs de sécurité activés

## Reporting de Vulnérabilités

Si vous découvrez une vulnérabilité de sécurité :

1. **Ne pas** créer une issue publique
2. Contacter : security@abeprodigy.com
3. Fournir un maximum de détails
4. Attendre une réponse avant divulgation

## Ressources

- [OWASP Mobile Security](https://owasp.org/www-project-mobile-security/)
- [Flutter Security Best Practices](https://docs.flutter.dev/security)
- [Stripe Security](https://stripe.com/docs/security)

## Mise à Jour

Ce document doit être mis à jour à chaque changement de sécurité.

**Dernière mise à jour** : Octobre 2025

