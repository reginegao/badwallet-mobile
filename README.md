# BadWallet Mobile

Application mobile multiplateforme Flutter développée pour la gestion d’un portefeuille numérique BadWallet.

## Fonctionnalités principales
- Écran de démarrage avec logo BadWallet
- Authentification simulée avec saisie du numéro de téléphone
- Tableau de bord avec affichage du solde et actions rapides
- Transfert d’argent
- Paiement de factures
- Historique des transactions
- Consommation de l’API BadWallet via HTTP et Provider

## Technologies utilisées
- Flutter
- Dart
- Provider
- HTTP
- flutter_secure_storage
- intl
- google_fonts

## Structure du projet
- core : constantes, services et utilitaires
- features : auth, dashboard, transfers, bills, history
- models : modèles de données

## Exécution
```bash
flutter pub get
flutter run
```

## Génération de l’APK
```bash
flutter build apk --release
```

L’APK sera généré dans :
```text
build/app/outputs/flutter-apk/app-release.apk
```

## Remarque importante
L’application est conçue pour consommer l’API BadWallet sur l’adresse http://localhost:8080. Sur un émulateur Android, l’adresse correcte à utiliser est généralement http://10.0.2.2:8080.
