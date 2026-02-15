# Al-Mansour Al-Mahsiri Family ERP

A premium, bilingual (Arabic/English) mobile application serving as a comprehensive ERP for family funds, social hub, genealogy visualizer, and monetized via Google AdMob.

## 🚀 Quick Start

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Firebase project with Authentication and Firestore enabled
- Android Studio / VS Code

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd mansour_family
```

2. Install dependencies:
```bash
flutter pub get
```

3. Configure Firebase:
   - Copy `google-services.json` to `android/app/`
   - Copy `GoogleService-Info.plist` to `ios/Runner/`

4. Run the app:
```bash
flutter run
```

## 🔐 First Time Setup - Super Admin Seeding

Since the whitelist is initially empty, you need to bootstrap the first Super Admin user. See [`docs/SUPER_ADMIN_SEEDING.md`](docs/SUPER_ADMIN_SEEDING.md) for detailed instructions.

### Quick Method (Development)

1. Navigate to the `SeedSuperAdminScreen` (temporarily available)
2. Enter your phone number in local Jordanian format (e.g., `0790000000`)
3. Enter a name (e.g., "System Admin")
4. Click "Seed Super Admin"
5. Register the account using the Register Screen

### Manual Method (Production)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Navigate to Firestore Database
3. Add a document to the `allowed_numbers` collection:
   - **Document ID:** `0790000000` (your phone number)
   - **Fields:**
     ```json
     {
       "phone": "0790000000",
       "name": "System Admin",
       "isSuperAdmin": true,
       "createdAt": "2026-02-10T08:00:00.000Z"
     }
     ```
4. Register the account using the Register Screen

## 📱 Phone Number Format

The application uses **local Jordanian phone format** only:
- Must start with `079`, `077`, or `078`
- Must be exactly 10 digits total
- Example: `0791234567`

**Do NOT use international format** (e.g., `+962791234567`).

## 🏗️ Architecture

This project follows **Clean Architecture** principles with three main layers:

- **Data Layer:** Firebase repositories, models, data sources
- **Domain Layer:** Use cases, entities, repository interfaces
- **Presentation Layer:** Screens, providers, widgets

## 📚 Documentation

- [`PROJECT_MASTER_PLAN.md`](PROJECT_MASTER_PLAN.md) - Complete implementation roadmap
- [`WEEK_1_IMPLEMENTATION.md`](WEEK_1_IMPLEMENTATION.md) - Week 1 progress
- [`docs/SUPER_ADMIN_SEEDING.md`](docs/SUPER_ADMIN_SEEDING.md) - Super Admin setup guide

## 🛠️ Development

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📄 License

This project is proprietary software for the Al-Mansour Al-Mahsiri family.

## 🤝 Contributing

This is a private family project. External contributions are not accepted at this time.

## 📞 Support

For technical support or questions, please contact the development team.
