# Flutter Nutrition App

Application Flutter de nutrition avec :
- Authentification Firebase
- Analyse IA des aliments
- Scanner / caméra
- Historique nutritionnel
- Support Android / iOS / Web / Desktop

---

# 1. Cloner le projet

```bash
git clone https://github.com/EyaIbenRadhouane/Flutter-Nutrition.git
```

---

# 2. Ouvrir le projet

```bash
cd Flutter-Nutrition
code .
```

---

# 3. Installer Flutter dependencies

```bash
flutter pub get
```

---

# 4. Vérifier Flutter

```bash
flutter doctor
```

Corriger les problèmes si nécessaire.

---

# 5. Configuration Firebase

IMPORTANT :
Les fichiers Firebase peuvent ne pas être sur GitHub.

Vérifier l’existence de :

## Android

```text
android/app/google-services.json
```

## iOS

```text
ios/Runner/GoogleService-Info.plist
```

Si absents :
- Aller sur Firebase Console
- Télécharger les fichiers
- Les remettre dans leurs dossiers

---

# 6. Configuration API Key

Créer un fichier :

```text
.env
```

Ajouter :

```env
OPENROUTER_API_KEY=YOUR_API_KEY
```

NE JAMAIS push ce fichier sur GitHub.

---

# 7. Installer flutter_dotenv

Vérifier dans `pubspec.yaml` :

```yaml
dependencies:
  flutter_dotenv: ^5.1.0
```

Puis :

```bash
flutter pub get
```

---

# 8. Lancer le projet

## Android

```bash
flutter run
```

## Chrome

```bash
flutter run -d chrome
```

## Windows

```bash
flutter run -d windows
```

---

# 9. Générer les plateformes si nécessaire

Si un dossier plateforme manque :

```bash
flutter create .
```

---

# 10. Nettoyer le projet en cas d’erreur

```bash
flutter clean
flutter pub get
```

---

# 11. Vérifier les appareils disponibles

```bash
flutter devices
```

---

# 12. Build APK

```bash
flutter build apk
```

APK généré dans :

```text
build/app/outputs/flutter-apk/
```

---

# 13. Build Web

```bash
flutter build web
```

---

# 14. Git Commands utiles

## Ajouter modifications

```bash
git add .
```

## Commit

```bash
git commit -m "update"
```

## Push

```bash
git push
```

## Pull dernières modifications

```bash
git pull
```

---

# 15. IMPORTANT SECURITY

NE JAMAIS :
- push API keys
- push `.env`
- push secrets Firebase

Ajouter dans `.gitignore` :

```gitignore
.env
android/app/google-services.json
ios/Runner/GoogleService-Info.plist
```

---

# 16. Technologies utilisées

- Flutter
- Dart
- Firebase
- Riverpod
- TensorFlow Lite
- OpenRouter API

---

# 17. Commandes utiles

## Mettre à jour packages

```bash
flutter pub upgrade
```

## Vérifier versions

```bash
flutter --version
```

## Voir logs

```bash
flutter logs
```

---

# 18. Auteur

Eya Iben Radhouane