# AwardsPredictor

A Flutter application that allows users to make public predictions about award winners.

## Tech Stack

- **Flutter/Dart** - Cross-platform mobile and web app
- **Appwrite** - Backend-as-a-Service for authentication, database, and storage
- **Stripe** - Payment processing

## Getting Started

### Prerequisites

- Flutter SDK (3.24+)
- Dart SDK (3.5+)

### Setup

1. Clone the repository:
```bash
git clone https://github.com/ZachHandley/AwardsPredictor.git
cd AwardsPredictor
```

2. Copy the environment file and configure:
```bash
cp .env.example .env
```

3. Update `.env` with your credentials:
```
APPWRITE_ENDPOINT=https://appwrite.blackleafdigital.com/v1
APPWRITE_PROJECT_ID=your-project-id
STRIPE_PUBLISHABLE_KEY=your-stripe-publishable-key
```

4. Install dependencies:
```bash
flutter pub get
```

5. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── core/
│   ├── config/        # App configuration
│   ├── services/      # Core services (Appwrite, Stripe)
│   ├── providers/     # Riverpod providers
│   └── router/        # Go Router configuration
├── features/
│   ├── auth/          # Authentication feature
│   ├── awards/        # Awards browsing feature
│   ├── predictions/   # User predictions feature
│   └── payments/      # Payment processing feature
└── shared/
    ├── widgets/       # Reusable widgets
    ├── models/        # Shared data models
    └── utils/         # Utility functions
```

## Features

- Browse upcoming awards
- Make predictions for award categories
- Track prediction accuracy
- Premium features via Stripe payments

## Development

Generate code (for Riverpod, Freezed, JSON serialization):
```bash
dart run build_runner build --delete-conflicting-outputs
```
