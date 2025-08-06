# Wellness App

A comprehensive Flutter mobile application for personalized fitness and wellness tracking, built with clean architecture principles.

## 🚀 Features

### Authentication
- **User Registration**: Comprehensive signup flow with health assessment questionnaire
- **Login**: Secure authentication with JWT tokens
- **Token Management**: Automatic token refresh with retry logic
- **User Profiles**: Personalized user data collection including physical metrics and wellness goals

### Wellness Tracking
- **Dashboard**: Overview of daily activities, progress, and motivational content
- **Activity Logging**: Track various fitness and wellness activities
- **Journal**: Mood, stress, and energy level tracking with daily entries
- **Progress Visualization**: Charts and statistics showing wellness journey progress
- **Personalized Plans**: AI-driven recommendations based on user segmentation

### Backend Integration
- **Django REST Framework**: Seamless API integration
- **Random Forest Classification**: User segmentation for personalized experiences
- **Reinforcement Learning**: Adaptive plan personalization based on user engagement

## 🏗️ Architecture

This app follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/                          # Shared utilities and configurations
│   ├── constants/                 # App constants and API endpoints
│   ├── error/                     # Error handling and failures
│   ├── network/                   # API client with interceptors
│   ├── utils/                     # Validation and helper utilities
│   ├── di/                        # Dependency injection
│   └── router/                    # App routing configuration
│
├── features/
│   ├── auth/                      # Authentication feature
│   │   ├── data/                  # Data sources and repositories
│   │   ├── domain/                # Entities, repositories, and use cases
│   │   └── presentation/          # UI (pages, widgets, BLoC)
│   │
│   └── wellness/                  # Wellness tracking feature
│       ├── data/                  # Data sources and repositories
│       ├── domain/                # Entities, repositories, and use cases
│       └── presentation/          # UI (pages, widgets, BLoC)
│
└── main.dart                      # App entry point
```

### Key Design Patterns
- **BLoC Pattern**: State management for predictable state updates
- **Repository Pattern**: Abstraction layer for data access
- **Dependency Injection**: Loose coupling between components
- **Use Cases**: Single responsibility business logic encapsulation

## 🛠️ Technologies

### Core Framework
- **Flutter & Dart**: Cross-platform mobile development
- **Material Design 3**: Modern UI components

### State Management
- **flutter_bloc**: Predictable state management
- **equatable**: Value equality for entities

### Network & Data
- **dio**: HTTP client with interceptors
- **json_serialization**: Type-safe JSON parsing
- **shared_preferences**: Local key-value storage
- **hive**: Local database for complex data

### Navigation & UI
- **go_router**: Declarative routing
- **fl_chart**: Beautiful charts for progress visualization

### Development Tools
- **build_runner**: Code generation
- **retrofit**: Type-safe API client generation

## 🔧 Setup

### Prerequisites
- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 3.0.0)
- Android Studio / VS Code
- Android SDK or Xcode (for mobile development)

### Installation

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate code**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **Configure API endpoints**
   ```dart
   // Update lib/core/constants/api_constants.dart
   static const String baseUrl = 'https://your-backend-url.com/api';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔐 Authentication Flow

The app implements a comprehensive authentication system:

1. **Login**: Users authenticate with username/password
2. **Registration**: Multi-step signup with health assessment
3. **Token Management**: Automatic refresh of JWT tokens
4. **Secure Storage**: Tokens stored securely using shared preferences

### Health Assessment Questionnaire
During registration, users provide:
- Personal information (age, gender, height, weight)
- Stress levels and GAD-7 scores
- Physical activity levels and goals
- Wellness priorities and preferences

## 🎯 Wellness Features

### Dashboard
- Daily activity overview
- Progress statistics
- Motivational quotes
- Quick access to key features

### Activity Tracking
- Various activity types (fitness, mindfulness, nutrition)
- Duration and difficulty tracking
- Progress logging and streaks

### Journaling
- Daily mood, stress, and energy ratings
- Text-based journal entries
- Tag-based categorization
- Historical data visualization

### Progress Analytics
- Weekly and monthly progress charts
- Category-based statistics
- Streak tracking and achievements
- Trend analysis

## 🔌 API Integration

The app integrates with a Django REST Framework backend:

### Authentication Endpoints
- `POST /signup/` - User registration
- `POST /token/` - Login authentication
- `POST /token/refresh/` - Token refresh

### Wellness Endpoints
- `GET /wellness/plans/` - Fetch personalized plans
- `POST /wellness/activities/` - Log activities
- `GET /wellness/journal/` - Journal entries
- `GET /wellness/progress/` - Progress data

## 🚀 Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📈 Machine Learning Integration

The backend uses advanced ML techniques:

- **Random Forest Classification**: Segments users based on their profile and behavior patterns
- **Reinforcement Learning**: Continuously adapts wellness plans based on user engagement and progress
- **Personalization Engine**: Provides tailored recommendations and content

---

Built with ❤️ using Flutter and Clean Architecture principles.
