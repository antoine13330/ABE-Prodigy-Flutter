# Guide de Contribution - ABE Prodigy Flutter

Merci de contribuer au projet ABE Prodigy Flutter ! 🎉

## Code de Conduite

Ce projet adhère au [Contributor Covenant Code of Conduct](https://www.contributor-covenant.org/). En participant, vous vous engagez à respecter ce code.

## Comment Contribuer

### Reporting de Bugs

1. Vérifier que le bug n'a pas déjà été reporté dans les [Issues](../../issues)
2. Créer une nouvelle issue avec le template de bug
3. Fournir un maximum de détails :
   - Version de l'app
   - Appareil / OS
   - Étapes pour reproduire
   - Comportement attendu vs actuel
   - Screenshots si possible

### Suggestions de Fonctionnalités

1. Vérifier qu'elle n'existe pas déjà
2. Créer une issue avec le template de feature
3. Décrire clairement :
   - Le problème résolu
   - La solution proposée
   - Les alternatives considérées

### Pull Requests

1. **Fork** le repository
2. **Créer une branche** depuis `main` :
   ```bash
   git checkout -b feature/ma-fonctionnalite
   ```

3. **Coder** en respectant les conventions

4. **Tester** vos changements :
   ```bash
   flutter test
   flutter analyze
   ```

5. **Commit** avec des messages clairs :
   ```bash
   git commit -m "feat: ajout de la fonctionnalité X"
   ```

6. **Push** votre branche :
   ```bash
   git push origin feature/ma-fonctionnalite
   ```

7. **Créer une Pull Request** avec :
   - Titre clair
   - Description détaillée
   - Screenshots si UI
   - Tests ajoutés

## Conventions de Code

### Style Dart

Suivre les [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines :

```dart
// ✅ Bon
class UserProfile {
  final String name;
  final String email;
  
  const UserProfile({
    required this.name,
    required this.email,
  });
}

// ❌ Mauvais
class user_profile {
  String Name;
  String Email;
}
```

### Nommage

- **Classes** : PascalCase (`UserProfile`)
- **Variables/Fonctions** : camelCase (`getUserProfile`)
- **Constantes** : camelCase avec const (`primaryColor`)
- **Fichiers** : snake_case (`user_profile.dart`)

### Organisation des Fichiers

```dart
// 1. Imports de package
import 'package:flutter/material.dart';

// 2. Imports relatifs
import '../widgets/button.dart';

// 3. Code
class MyWidget extends StatelessWidget {
  // ...
}
```

### Comments

```dart
/// Documentation pour la classe ou méthode publique
/// 
/// Utiliser triple slash pour la documentation
class MyClass {
  // Commentaire simple pour expliquer le code complexe
  void complexMethod() {
    // ...
  }
}
```

## Architecture

### Clean Architecture

Respecter la structure en couches :

```
feature/
├── data/
│   ├── datasources/    # API calls
│   ├── models/         # Data models
│   └── repositories/   # Repository impl
├── domain/
│   ├── entities/       # Business entities
│   ├── repositories/   # Repository interfaces
│   └── usecases/       # Business logic
└── presentation/
    ├── bloc/           # BLoC
    ├── pages/          # Screens
    └── widgets/        # UI components
```

### BLoC Pattern

```dart
// Event
abstract class MyEvent extends Equatable {}

// State
abstract class MyState extends Equatable {}

// BLoC
class MyBloc extends Bloc<MyEvent, MyState> {
  MyBloc() : super(MyInitial()) {
    on<MyEventTriggered>(_onEventTriggered);
  }
  
  Future<void> _onEventTriggered(
    MyEventTriggered event,
    Emitter<MyState> emit,
  ) async {
    // Logic here
  }
}
```

## Tests

### Unit Tests

```dart
test('should return User when login is successful', () async {
  // Arrange
  when(mockRepository.login(any, any))
      .thenAnswer((_) async => Right(tUser));
  
  // Act
  final result = await usecase('email', 'password');
  
  // Assert
  expect(result, Right(tUser));
  verify(mockRepository.login('email', 'password'));
});
```

### Widget Tests

```dart
testWidgets('should display loading indicator', (tester) async {
  await tester.pumpWidget(MyApp());
  
  expect(find.byType(CircularProgressIndicator), findsOneWidget);
});
```

## Git Workflow

### Branches

- `main` : Production
- `develop` : Développement
- `feature/xxx` : Nouvelles fonctionnalités
- `fix/xxx` : Corrections de bugs
- `hotfix/xxx` : Corrections urgentes

### Commits

Format : `type(scope): message`

Types :
- `feat` : Nouvelle fonctionnalité
- `fix` : Correction de bug
- `docs` : Documentation
- `style` : Formatage, indentation
- `refactor` : Refactoring
- `test` : Tests
- `chore` : Maintenance

Exemples :
```
feat(auth): add password reset functionality
fix(dashboard): correct chart data display
docs(readme): update installation instructions
```

## Checklist PR

Avant de soumettre une PR :

- [ ] Code respecte les conventions
- [ ] Tests ajoutés/mis à jour
- [ ] `flutter analyze` passe sans erreur
- [ ] `flutter test` passe
- [ ] Documentation mise à jour
- [ ] Pas de `print()` ou `debugPrint()` laissés
- [ ] Pas de TODO non résolus
- [ ] Screenshots pour changements UI

## Questions ?

- Ouvrir une [Discussion](../../discussions)
- Contacter : dev@abeprodigy.com

Merci pour votre contribution ! 🚀

