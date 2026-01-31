# SizeSeeker Flutter App

Find your size, every time. The mobile app for hard-to-find sizes.

## 🚀 Quick Start

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / Xcode (for emulators)
- VS Code or Android Studio (recommended)

### Installation

```bash
# 1. Clone the repository
git clone <your-repo-url>
cd sizeseeker_flutter

# 2. Install dependencies
flutter pub get

# 3. Run code generation (for models)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Run the app
flutter run
```

## 📁 Project Structure

```
lib/
├── main.dart                  # App entry point
├── app.dart                   # MaterialApp configuration
│
├── core/                      # Core functionality
│   ├── config/
│   │   └── app_config.dart    # App configuration
│   ├── constants/
│   │   ├── app_colors.dart    # Color palette
│   │   └── app_constants.dart # App constants
│   ├── router/
│   │   └── app_router.dart    # Navigation routing
│   └── theme/
│       └── app_theme.dart     # Theme configuration
│
├── models/                    # Data models
│   ├── user.dart              # User model
│   ├── size_profile.dart      # Size profile model
│   ├── item.dart              # Product item model
│   └── retailer.dart          # Retailer model
│
├── services/                  # Services layer
│   ├── api_service.dart       # Backend API communication
│   ├── storage_service.dart   # Local storage
│   ├── analytics_service.dart # Analytics tracking
│   └── notification_service.dart # Push notifications
│
├── providers/                 # State management (Riverpod)
│   ├── auth_provider.dart     # Authentication state
│   ├── profile_provider.dart  # Profile state
│   ├── items_provider.dart    # Items state
│   └── favorites_provider.dart # Favorites state
│
├── screens/                   # UI Screens
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── onboarding/
│   │   └── onboarding_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── profile/
│   │   ├── setup_screen.dart
│   │   └── edit_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── search/
│   │   └── search_screen.dart
│   ├── item/
│   │   └── item_detail_screen.dart
│   ├── favorites/
│   │   └── favorites_screen.dart
│   └── settings/
│       └── settings_screen.dart
│
└── widgets/                   # Reusable widgets
    ├── common/
    │   ├── primary_button.dart
    │   ├── loading_indicator.dart
    │   └── error_widget.dart
    └── item/
        ├── item_card.dart
        └── item_grid.dart
```

## 🔧 Configuration

### API Base URL

Update the API base URL in `lib/core/config/app_config.dart`:

```dart
static String get apiBaseUrl {
  if (isDevelopment) {
    return 'http://localhost:8000/v1'; // Your local dev server
  }
  return 'https://api.sizeseeker.com/v1'; // Your production server
}
```

### Firebase Setup

1. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
2. Add iOS and Android apps to your Firebase project
3. Download configuration files:
   - `google-services.json` for Android → `android/app/`
   - `GoogleService-Info.plist` for iOS → `ios/Runner/`
4. Follow [FlutterFire setup guide](https://firebase.google.com/docs/flutter/setup)

### Code Generation

This project uses code generation for models. After making changes to model files, run:

```bash
# Generate once
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes (development)
flutter pub run build_runner watch --delete-conflicting-outputs
```

## 📱 Running the App

### Development

```bash
# Run on connected device/emulator
flutter run

# Run in debug mode with hot reload
flutter run --debug

# Run in profile mode (performance testing)
flutter run --profile

# Run on specific device
flutter devices  # List devices
flutter run -d <device_id>
```

### Building for Production

#### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

#### iOS

```bash
# Build IPA
flutter build ios --release

# Open Xcode for further configuration
open ios/Runner.xcworkspace
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/services/api_service_test.dart
```

## 📦 Dependencies

### Core
- `flutter_riverpod` - State management
- `dio` - HTTP client
- `firebase_core` - Firebase integration

### UI
- `cached_network_image` - Image caching
- `shimmer` - Loading effects
- `fl_chart` - Charts and graphs

### Storage
- `shared_preferences` - Simple key-value storage
- `flutter_secure_storage` - Secure token storage

### Utils
- `url_launcher` - Open URLs
- `share_plus` - Share functionality
- `intl` - Internationalization

See `pubspec.yaml` for complete list.

## 🎨 Design System

### Colors

```dart
Primary: #2563EB (Blue)
Secondary: #10B981 (Green)
Accent: #F59E0B (Amber)
Error: #EF4444 (Red)
Background: #F9FAFB (Light Gray)
Surface: #FFFFFF (White)
```

### Typography

- Font: Inter
- Sizes: 12, 14, 16, 18, 20, 24, 28, 32
- Weights: Regular (400), Medium (500), SemiBold (600), Bold (700)

### Spacing

- XS: 4px
- SM: 8px
- MD: 12px
- LG: 16px
- XL: 24px
- 2XL: 32px

## 🔐 Authentication Flow

1. User opens app → Splash Screen
2. Check if authenticated:
   - Yes → Check if profile exists:
     - Yes → Go to Home
     - No → Go to Profile Setup
   - No → Check if seen onboarding:
     - Yes → Go to Login
     - No → Go to Onboarding

## 📊 State Management

This app uses Riverpod for state management. Key providers:

- `authProvider` - User authentication state
- `userProfileProvider` - User size profile
- `itemsProvider` - Product items list
- `favoritesProvider` - Favorite items

Example usage:

```dart
class MyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(itemsProvider());
    
    return itemsAsync.when(
      data: (items) => ListView.builder(...),
      loading: () => CircularProgressIndicator(),
      error: (error, stack) => ErrorWidget(error: error),
    );
  }
}
```

## 🚢 Deployment Checklist

### Before Release

- [ ] Update version number in `pubspec.yaml`
- [ ] Update API base URL to production
- [ ] Test on real devices (iOS & Android)
- [ ] Enable analytics and crash reporting
- [ ] Test payment flows
- [ ] Verify deep links
- [ ] Test push notifications
- [ ] Review privacy policy and terms
- [ ] Prepare app store assets (screenshots, descriptions)
- [ ] Test on different screen sizes

### App Store Assets

#### iOS (App Store Connect)
- App icon (1024x1024)
- Screenshots (6.5", 5.5", 12.9")
- App preview video (optional)
- Privacy policy URL
- Support URL

#### Android (Google Play Console)
- App icon (512x512)
- Feature graphic (1024x500)
- Screenshots (multiple sizes)
- Privacy policy URL
- App content rating

## 🐛 Troubleshooting

### Common Issues

**Build fails with model generation errors:**
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

**Pod install fails (iOS):**
```bash
cd ios
pod deintegrate
pod install
cd ..
```

**Gradle build fails (Android):**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

**Firebase not working:**
- Verify configuration files are in correct locations
- Check Firebase project settings
- Ensure app package name matches Firebase configuration

## 📝 Environment Variables

Create a `.env` file for sensitive configuration:

```env
API_BASE_URL=https://api.sizeseeker.com/v1
FIREBASE_API_KEY=your_key_here
SENTRY_DSN=your_sentry_dsn
```

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Run tests: `flutter test`
4. Run code generation if needed
5. Submit a pull request

## 📄 License

[Your License Here]

## 🆘 Support

- Email: support@sizeseeker.com
- Documentation: https://docs.sizeseeker.com
- Issues: [GitHub Issues]

## 🎯 Roadmap

### Phase 1 (Weeks 1-4) ✓
- [x] Authentication
- [x] Size profile setup
- [x] Home screen
- [x] Search & filters
- [x] Item details
- [x] Favorites

### Phase 2 (Weeks 5-8)
- [ ] Push notifications
- [ ] Price alerts
- [ ] Advanced filters
- [ ] Premium subscription flow
- [ ] Analytics dashboard
- [ ] Performance optimization

### Phase 3 (Weeks 9-12)
- [ ] Social sharing
- [ ] Wishlist sharing
- [ ] Review system
- [ ] Referral program
- [ ] Multi-language support
- [ ] Dark mode

## 📞 Contact

For questions or support, contact:
- Email: dev@sizeseeker.com
- Website: https://sizeseeker.com
