# AgriGo - Farm Management Platform

A modern, mobile-first farm management platform built for African farmers using Flutter and Firebase.

## 🌾 About AgriGo

AgriGo is designed to be:
- **Simple** - Easy to use for non-technical farmers
- **Mobile-first** - Optimized for smartphones with offline support
- **Offline-capable** - Works without internet connectivity
- **AI-powered** - Uses AI for disease detection and crop health
- **Farmer-friendly** - Built specifically for African farming context

## 🏗️ Project Structure

```
lib/
├── core/               # Core utilities, constants, and themes
├── features/           # Feature-based modules
│   ├── auth/           # Authentication & User Profile
│   ├── dashboard/      # Main stats and overview
│   ├── livestock/      # Livestock management
│   ├── crops/          # Crop management
│   ├── tasks/          # Task scheduling & tracking
│   ├── finance/        # Income, expenses, and budgeting
│   ├── workers/        # Farm labor management
│   ├── farm_health/    # AI disease detection & health logs
│   ├── scanner/        # QR/Barcode & AI scanning
│   ├── premium/        # Subscription & Pro features
│   └── settings/       # App preferences
├── models/             # Global data models
├── services/           # Backend & infrastructure services
├── providers/          # State management providers
├── widgets/            # Reusable UI components
├── screens/            # Top-level screen widgets
└── utils/              # Helper functions & extensions
```

## 🚀 Tech Stack

### Frontend
- **Flutter 3.x** - Cross-platform mobile development
- **Riverpod** - State management
- **Go Router** - Navigation
- **Hive & Drift** - Local database and offline sync

### Backend
- **Firebase** - Authentication, Firestore, Cloud Functions
- **Cloud Storage** - File storage
- **Cloud Messaging** - Push notifications

### Development
- **Freezed** - Code generation for immutable models
- **Retrofit** - HTTP client generation
- **Build Runner** - Code generation

## 📋 MVP Features (Phase 1)

- ✅ User authentication (Firebase Auth)
- ✅ Dashboard with farm stats
- ✅ Livestock management
- ✅ Crop management
- ✅ Task tracking
- ✅ Transaction logging
- ✅ Farm health incidents
- ✅ Bulk CSV upload
- ✅ Offline sync
- ✅ Subscription plans
- ✅ Push notifications

## 🛠️ Setup Instructions

### Prerequisites
- Flutter 3.10 or higher
- Dart 3.0 or higher
- Firebase account
- Android Studio or Xcode

### Installation

1. **Clone the repository**
   ```bash
   git clone <repo-url>
   cd agrigo
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project at https://console.firebase.google.com
   - Update `lib/config/firebase_config.dart` with your credentials
   - Download google-services.json and GoogleService-Info.plist

4. **Generate code**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Supported Platforms

- Android 6.0+ (API level 21)
- iOS 12.0+
- Web (future phase)

## 🏛️ Architecture

This project uses **Clean Architecture** with:
- **Presentation Layer** - UI and controllers
- **Domain Layer** - Business logic and entities
- **Data Layer** - Repositories and data sources

Each feature follows this structure independently.

## 🔄 Data Sync

AgriGo uses an **offline-first** approach:
1. All data is saved locally (Hive/Drift)
2. Changes are queued in a sync queue
3. When online, changes are synced to Firestore
4. Conflicts are resolved using last-write-wins strategy

## 📚 Database Schema

See `ARCHITECTURE.md` for complete Firestore schema documentation.

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature`
2. Commit changes: `git commit -am 'Add feature'`
3. Push to branch: `git push origin feature/your-feature`
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 📞 Support

For support, email support@agrigo.com or visit our website.

---

**AgriGo** - Making farm management simple for African farmers. 🌾
