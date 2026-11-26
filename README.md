# 🥗 Flutter Nutrition

Application de nutrition multiplateforme développée avec Flutter : analysez vos aliments grâce à l'IA et suivez votre historique nutritionnel.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-DD2C00?logo=firebase&logoColor=white)
![TensorFlow Lite](https://img.shields.io/badge/TensorFlow%20Lite-FF6F00?logo=tensorflow&logoColor=white)

---

## Sommaire

- [Fonctionnalités](#-fonctionnalités)
- [Technologies](#️-technologies)
- [Prérequis](#-prérequis)
- [Installation](#-installation)
- [Configuration](#️-configuration)
- [Lancement](#️-lancement)
- [Build](#-build)
- [Dépannage](#-dépannage)
- [Sécurité](#-sécurité)
- [Auteure](#-auteure)

## Fonctionnalités

- 🔐 **Authentification** avec Firebase
- 🤖 **Analyse IA** des aliments
- 📷 **Scanner** via la caméra
- 📊 **Historique nutritionnel**
- 📱 **Multiplateforme** : Android, iOS, Web et Desktop

## Technologies

| Domaine | Outil |
|---|---|
| Framework | Flutter |
| Langage | Dart |
| Backend et authentification | Firebase |
| Gestion d'état | Riverpod |
| Intelligence artificielle | TensorFlow Lite, API OpenRouter |

## Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Git](https://git-scm.com/)
- Un éditeur, par exemple [VS Code](https://code.visualstudio.com/)
- Un projet [Firebase](https://console.firebase.google.com/)
- Une clé API [OpenRouter](https://openrouter.ai/)

Vérifiez votre environnement :

```bash
flutter doctor
```

## Installation

```bash
git clone https://github.com/EyaIbenRadhouane/Flutter-Nutrition.git
cd Flutter-Nutrition
flutter pub get
```

## Configuration

### 1. Firebase

Les fichiers de configuration Firebase peuvent être absents du dépôt. Téléchargez-les depuis la console Firebase et placez-les ici :

| Plateforme | Emplacement |
|---|---|
| Android | `android/app/google-services.json` |
| iOS | `ios/Runner/GoogleService-Info.plist` |

### 2. Variables d'environnement

Créez un fichier `.env` à la racine du projet :

```env
OPENROUTER_API_KEY=YOUR_API_KEY
```

Vérifiez que `pubspec.yaml` contient la dépendance et déclare le fichier comme ressource :

```yaml
dependencies:
  flutter_dotenv: ^5.1.0

flutter:
  assets:
    - .env
```

Puis relancez `flutter pub get`.

## Lancement

```bash
flutter devices            # Lister les appareils disponibles
flutter run                # Appareil ou émulateur mobile
flutter run -d chrome      # Web
flutter run -d windows     # Windows
```

> Si un dossier de plateforme est manquant, générez-le avec `flutter create .`

## Build

| Cible | Commande | Sortie |
|---|---|---|
| APK Android | `flutter build apk` | `build/app/outputs/flutter-apk/` |
| Web | `flutter build web` | `build/web/` |

## Dépannage

En cas d'erreur de compilation :

```bash
flutter clean
flutter pub get
```

Commandes utiles :

```bash
flutter --version      # Version installée
flutter logs           # Journaux de l'appareil
flutter pub upgrade    # Mettre à jour les packages
```

## Sécurité

Ne publiez jamais vos clés API ni vos secrets. Ajoutez ces lignes à `.gitignore` :

```gitignore
.env
android/app/google-services.json
ios/Runner/GoogleService-Info.plist
```

> ⚠️ Le fichier `.env` déclaré dans les ressources est inclus dans l'application compilée : la clé peut en être extraite. Pour une mise en production, faites passer les appels OpenRouter par un serveur ou une fonction backend.

## Auteure

**Eya Iben Radhouane**
