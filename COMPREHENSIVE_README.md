# NutriVision - Nutrition Analysis Mobile App

## 📱 Project Overview

**NutriVision** is a Flutter-based mobile application that helps users track their nutritional intake by analyzing food images. The app uses AI/ML technology (TensorFlow Lite) to identify foods, extract nutritional information, and provide health insights. Users can manage their dietary history, track glycemia levels, and monitor calorie consumption.

### Key Objective
Transform food photography into comprehensive nutritional analysis with real-time insights and historical tracking.

---

## ✨ Features

- **User Authentication**: Firebase-based secure login/registration system
- **Food Image Analysis**: AI-powered food recognition using TensorFlow Lite
- **Nutritional Tracking**: Calories, glycemia, and macro-nutrient monitoring
- **History Management**: View, delete, and manage scanned food items
- **User Account Management**: Profile management and account settings
- **Beautiful UI**: Modern, responsive design with green health theme
- **Offline Capability**: Shared preferences for local data persistence

---

## 🛠️ Tech Stack

| Category | Technology |
|----------|-----------|
| **Frontend** | Flutter (Dart) |
| **State Management** | Riverpod 2.5.1 |
| **Backend** | Firebase (Auth, Firestore) |
| **ML/AI** | TensorFlow Lite |
| **Camera** | Camera plugin, Image Picker |
| **UI** | Google Fonts, FL Chart |
| **Database** | Cloud Firestore |
| **Authentication** | Firebase Auth + Google Sign-in |
| **Localization** | Intl package |

---

## 📁 Project Structure

### Root Level Files

#### `pubspec.yaml`
- **Purpose**: Flutter project configuration and dependency management
- **Contains**: All external package dependencies, assets, and project metadata
- **Key Dependencies**: 
  - `flutter_riverpod`: State management
  - `firebase_core`, `firebase_auth`: Backend services
  - `cloud_firestore`: Real-time database
  - `tflite_flutter`: ML model inference
  - `camera`, `image_picker`: Media handling

#### `README.md`
- **Purpose**: Basic project documentation (currently minimal)
- **Status**: Needs expansion

#### `firebase.json`
- **Purpose**: Firebase project configuration for deployment
- **Contains**: Project settings and deployment rules

#### `API_GUIDE.md`
- **Purpose**: API documentation and integration guidelines
- **Contains**: Backend API endpoints and usage examples

#### `analysis_options.yaml`
- **Purpose**: Dart linter configuration for code quality
- **Enforces**: Coding standards and best practices

---

## 📂 Directory Structure & File Descriptions

### `/lib` - Main Application Code

#### `main.dart`
```
├─ Entry point of the application
├─ Firebase initialization
├─ Riverpod ProviderScope setup
├─ Theme configuration
├─ SplashScreen as initial route
└─ AuthWrapper for navigation logic
```
- Initializes Firebase Core
- Sets up Riverpod state management
- Routes to SplashScreen first for app initialization
- Handles onboarding and authentication routing

---

### `/lib/features` - Feature Modules

#### 🔐 `auth/` - Authentication Feature
```
auth/
├─ screens/
│  ├─ login_screen.dart      [Login UI with email/password]
│  ├─ register_screen.dart   [User registration]
│  └─ splash_screen.dart     [App startup/loading screen]
├─ providers/
│  └─ auth_provider.dart     [Riverpod authentication state]
└─ services/
   └─ auth_service.dart      [Firebase Auth logic]
```

**Key Files:**

- **`login_screen.dart`** (attached)
  - Email/password login form
  - Password visibility toggle
  - Loading state management
  - Automatic redirect on successful login
  - Navigation to registration screen
  - Uses `authStateProvider` from Riverpod

- **`register_screen.dart`**
  - New user account creation
  - Form validation
  - Firebase registration service

- **`auth_provider.dart`**
  - Riverpod providers for auth state
  - `authStateProvider`: Manages user authentication state
  - `currentUserProvider`: Current logged-in user
  - Login/register/logout logic

---

#### 🏠 `home/` - Home & Dashboard Feature
```
home/
├─ screens/
│  └─ home_screen.dart       [Main dashboard with history]
└─ providers/
   └─ [State management for home]
```

**Key Files:**

- **`home_screen.dart`** (attached)
  - **Three-tab Interface**:
    1. **Home Tab**: Food history list with analytics
    2. **Camera Tab**: Food image capture for analysis
    3. **Account Tab**: User profile and settings
  
  - **Components**:
    - Header with user greeting and logout button
    - History list with dismissible cards (swipe to delete)
    - Empty state when no foods scanned
    - Delete single item or all history
    - Food cards showing: image, name, calories, glycemia level, date/time
    - Bottom navigation bar for tab switching
  
  - **Responsive Design**:
    - Color-coded glycemia levels (Green/Orange/Red)
    - Circular progress feedback
    - Gesture-based interactions
    - Base64 image encoding/decoding

- **`historyProvider`**
  - StreamProvider fetching food history in real-time
  - Connected to HistoryService

---

#### 📷 `analysis/` - Food Analysis Feature
```
analysis/
├─ screens/
│  └─ camera_screen.dart     [Camera capture interface]
├─ providers/
│  └─ analysis_provider.dart [Analysis state management]
└─ services/
   └─ analysis_service.dart  [TensorFlow Lite integration]
```

**Purpose**: Captures food images and performs AI analysis

- **`camera_screen.dart`**
  - Real-time camera feed
  - Photo capture functionality
  - Image preprocessing
  - Calls `analysis_service` for TensorFlow inference
  - Displays analysis results with confidence scores

- **`analysis_provider.dart`** (Current file)
  - Riverpod providers for analysis state
  - Food recognition results
  - Loading and error states

- **`analysis_service.dart`**
  - TensorFlow Lite model loading (`model.tflite`)
  - Image classification inference
  - Nutrition data extraction
  - Food name and macro-nutrient prediction

---

#### 📊 `history/` - History Management Feature
```
history/
├─ screens/
│  └─ history_screen.dart    [Detailed history view]
└─ services/
   └─ history_service.dart   [Firestore operations]
```

**Purpose**: Manages food scan history storage and retrieval

- **`history_service.dart`**
  - CRUD operations for food items
  - Firebase Firestore integration
  - Query builder for user-specific history
  - Delete operations (single/batch)
  - Real-time stream listening

---

### `/lib/models` - Data Models

#### `food_model.dart`
```dart
class FoodModel {
  String id;              // Unique identifier
  String foodName;        // Food name
  int calories;           // Energy value (kcal)
  String glycemia;        // Glucose impact level (Élevé/Modéré/Bas)
  double protein;         // Protein grams
  double carbs;           // Carbohydrate grams
  double fat;             // Fat grams
  String? imageBase64;    // Base64 encoded image
  DateTime? date;         // Scan timestamp
  String userId;          // Owner's user ID
}
```

---

### `/lib/widgets` - Reusable Components

Common UI widgets used across features:
- Custom buttons, cards, inputs
- Loading indicators
- Dialogs and modals
- Navigation components

---

### `/lib/core` - Core Utilities

Shared utilities and helpers:
- Constants (colors, sizes, strings)
- Theme configuration
- Error handling
- Utility functions

---

### `/assets` - Static Assets

```
assets/
├─ model.tflite          [TensorFlow Lite ML model]
│                        [Trained food classification model]
│                        [~50MB - used for image inference]
│
├─ labels.txt            [Model class labels]
│                        [List of food types the model recognizes]
│
└─ logo.png             [App logo/branding]
                        [Displayed on login and splash screens]
```

**Model Details:**
- Pre-trained TensorFlow Lite model for food recognition
- Supports ~1000+ food categories
- Input: 224x224 RGB images
- Output: Confidence scores for food classes
- Inference time: <500ms on mobile

---

### `/android` - Android Platform Code

```
android/
├─ app/                 [Main Android app module]
│  ├─ build.gradle.kts  [Android-specific dependencies]
│  ├─ google-services.json [Firebase configuration]
│  └─ src/              [Android source code]
│
├─ gradle/
│  └─ wrapper/          [Gradle build system]
│
├─ build.gradle.kts     [Project-level Gradle config]
├─ settings.gradle.kts  [Gradle settings]
└─ local.properties     [Local build configuration]
```

---

### `/ios` - iOS Platform Code

```
ios/
├─ Runner/              [Main iOS app]
├─ Flutter/             [Flutter engine integration]
└─ RunnerTests/         [iOS unit tests]
```

---

### `/web` - Web Platform Code

```
web/
├─ index.html           [Web entry point]
├─ manifest.json        [PWA configuration]
└─ icons/               [Web app icons]
```

---

### `/windows`, `/linux`, `/macos` - Desktop Platforms

Platform-specific code for desktop deployment.

---

## 🔄 Application Flow

### 1. **App Startup**
```
main() 
  → Firebase Initialization
  → Riverpod Setup
  → SplashScreen
```

### 2. **First-time User**
```
SplashScreen
  → Check SharedPreferences for onboarding flag
  → OnboardingScreen (if not seen)
  → LoginScreen
```

### 3. **Returning User**
```
SplashScreen
  → Check Firebase Auth status
  → If logged in → HomeScreen
  → If logged out → LoginScreen
```

### 4. **Food Analysis Flow**
```
HomeScreen (Camera Tab)
  → CameraScreen
  → Capture Image
  → TFLite Inference (analysis_service)
  → Extract Nutrition Data
  → Save to Firestore (history_service)
  → Return to HomeScreen
  → Display in History List
```

### 5. **History Management**
```
HomeScreen (Home Tab)
  → historyProvider fetches data
  → Display as ListView
  → Swipe/Delete options
  → Real-time updates via Stream
```

---

## 🔐 Authentication Flow

```
User Input (Email, Password)
    ↓
LoginScreen validation
    ↓
Firebase Auth Service
    ↓
Firebase Returns User/Error
    ↓
Riverpod authStateProvider updates
    ↓
Listen updates HomeScreen
    ↓
Auto-redirect or Error SnackBar
```

---

## 📊 State Management (Riverpod)

All state is managed through Riverpod providers:

```dart
// Auth State
authStateProvider          // Login/logout state
currentUserProvider        // Current user info

// History State
historyProvider            // Real-time food history
                           // Streams from Firestore

// Analysis State
analysisProvider           // Food recognition results
loadingProvider            // Analysis loading state
```

---

## 🗄️ Firebase Integration

### Firestore Collections

```
users/
├─ {userId}/
│  ├─ email
│  ├─ createdAt
│  └─ preferences

scans/
├─ {scanId}/
│  ├─ userId
│  ├─ foodName
│  ├─ calories
│  ├─ glycemia
│  ├─ image (base64)
│  └─ timestamp
```

---

## 📱 Screen Hierarchy

```
SplashScreen (Initial)
├─ → OnboardingScreen (First time)
│
AuthScreen
├─ LoginScreen
└─ RegisterScreen
   
HomeScreen (Main - After Auth)
├─ Tab 1: HomeFeedScreen (History)
├─ Tab 2: CameraScreen (Photo)
└─ Tab 3: AccountScreen (Profile)
```

---

## 🎨 Design System

### Color Palette
```
Primary Green:    #1B5E20 (Dark Green - Health theme)
Light Green:      #C8E6C9 (Light background)
Pale Green:       #F1F8E9 (Input background)
Secondary Green:  #2E7D32
Alert Red:        #D32F2F
Warning Orange:   #F57C00
Success Green:    #388E3C
```

### Typography
- **Google Fonts** integration for modern fonts
- Headers: Bold, 26-32px
- Body: Regular, 14-16px
- Labels: Regular, 11-13px

---

## 🚀 Installation & Setup

### Prerequisites
- Flutter SDK 3.11.5+
- Dart SDK 3.11.5+
- Android Studio or Xcode
- Firebase account

### Steps

1. **Clone & Navigate**
```bash
cd nutrition
flutter pub get
```

2. **Firebase Setup**
```bash
flutterfire configure
# Select your Firebase project
# Follow prompts for each platform
```

3. **Run Development Build**
```bash
# Android
flutter run -d android

# Web (Debug)
flutter run -d chrome

# iOS
flutter run -d ios
```

4. **Build Release**
```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web --release
```

---

## 🔧 Configuration Files

### `firebase_options.dart`
Auto-generated by `flutterfire configure`
Contains Firebase project credentials for each platform.

### `google-services.json`
Firebase configuration for Android.
**Never commit** - Keep in `.gitignore`

### Local Properties
`android/local.properties` contains SDK paths.

---

## 📝 Coding Standards

- **State Management**: Always use Riverpod (no setState)
- **Async Operations**: Use AsyncValue for loading states
- **Navigation**: Use MaterialPageRoute
- **Error Handling**: SnackBars for user-facing errors
- **Images**: Convert to Base64 for storage
- **Comments**: French comments in some files, use consistent language

---

## 🐛 Known Issues & Future Improvements

- [ ] Offline sync for food history
- [ ] Advanced nutritional analytics dashboard
- [ ] Multi-language support (currently French)
- [ ] Dark mode support
- [ ] Voice search for foods
- [ ] Nutritionist consultation features
- [ ] Export nutrition reports
- [ ] Social sharing capabilities

---

## 📞 Support & Contribution

For issues or feature requests, please document them with:
1. Expected behavior
2. Actual behavior
3. Steps to reproduce
4. Device/Platform info

---

## 📜 License

[Specify your license - e.g., MIT, Apache 2.0]

---

## 👨‍💻 Developer Notes

- **Language Mix**: Code primarily in English with French UI strings
- **IDE**: VS Code with Flutter/Dart extensions recommended
- **Testing**: Unit tests in `test/`, integration tests in `integration_test/`
- **Performance**: TFLite inference optimized for <500ms inference time

---

**Last Updated**: May 2026  
**Version**: 0.1.0
