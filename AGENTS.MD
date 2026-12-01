
# LostLink — AI Agent Instructions

## Project Overview

LostLink is a Flutter-based Lost and Found mobile application.

The application uses Firebase for backend services and follows:
- Clean Architecture principles
- Atomic Design for UI components
- Provider for state management

## Technology Stack

- Flutter / Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- Provider
- Material Design

## Project Structure

```text
lib/
├── main.dart
├── main_firebase.dart
├── firebase_options.dart
├── core/
│   ├── constants/
│   ├── utils/
│   └── theme/
├── data/
│   └── services/
├── models/
├── providers/
└── presentation/
    ├── atoms/
    ├── molecules/
    ├── organisms/
    ├── templates/
    └── pages/
        ├── auth/
        ├── home/
        ├── search/
        ├── report/
        ├── items/
        ├── notifications/
        ├── profile/
        └── navigation/
```

## Architecture Guidelines

1. Keep business logic out of UI components.
2. Use Providers for application state management.
3. Keep Firebase operations inside the data/services layer.
4. Keep data models inside `models/`.
5. Reuse existing components before creating new ones.
6. Follow Atomic Design:
   - Atoms: Basic UI elements.
   - Molecules: Combinations of atoms.
   - Organisms: Complex reusable UI sections.
   - Templates: Reusable page layouts.
   - Pages: Complete application screens.
7. Avoid unnecessary abstractions and duplicate components.

## Coding Guidelines

- Use null safety.
- Prefer `const` constructors when possible.
- Use meaningful variable and function names.
- Handle exceptions using try/catch where appropriate.
- Avoid hardcoded configuration and sensitive credentials.
- Follow Flutter and Dart conventions.
- Preserve existing UI styling unless explicitly requested to change it.

## Firebase Guidelines

- Preserve existing Firebase Authentication behavior.
- Do not replace Firebase functionality with mock data.
- Keep Firestore queries and Firebase operations in their respective services.
- Handle loading, success, empty, and error states.
- Never expose private API keys or credentials.

## Important Instructions

- Inspect existing code before modifying it.
- Do not rewrite entire files unless necessary.
- Do not remove existing functionality without permission.
- Do not introduce unnecessary dependencies.
- Explain significant architectural changes.
- Verify modifications using:

```bash
flutter analyze
```

- Fix errors before considering a task complete.
- Do not treat informational lints as build errors.

## Development Priorities

1. Stability and functionality.
2. Maintainable architecture.
3. Consistent UI and user experience.
4. Reusability without unnecessary complexity.
5. Firebase data integrity.
