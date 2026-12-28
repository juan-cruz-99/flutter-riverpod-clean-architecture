# Flutter Riverpod Clean Architecture Template

[![CI](https://github.com/juan-cruz-99/flutter-riverpod-clean-architecture/actions/workflows/ci.yml/badge.svg)](https://github.com/juan-cruz-99/flutter-riverpod-clean-architecture/actions/workflows/ci.yml)

A production-ready Flutter starter template structured with **Clean Architecture**, **Riverpod 3**, and **Freezed**, designed to be used as a GitHub Template repository for scalable mobile apps.

## Architecture

The project follows a strict feature-first Clean Architecture layout with unidirectional dependency flow:

```text
Presentation (Riverpod + UI)  --->  Domain (Entities, UseCases, Contracts)  <---  Infrastructure (DataSources, Freezed Models, Repo Impls)
```

- **Domain (`domain/`)**: Pure Dart layer with zero Flutter or third-party infrastructure imports. Contains immutable entities, repository contracts, and single-responsibility use cases.
- **Infrastructure (`infrastructure/`)**: Implements domain repository contracts, maps `Freezed` DTOs (`*Model`) to domain entities, and translates `DioException` errors into domain `Failure` objects.
- **Presentation (`presentation/`)**: Uses `@riverpod` notifiers and `AsyncValue.when()` for exhaustive UI state handling, `GoRouter` for declarative navigation, and Material 3 `ThemeData`.

## Project Structure

```text
lib/
  core/
    config/         # Environment config via --dart-define
    di/             # Composition root Riverpod DI providers
    errors/         # Sealed domain Failure classes
    network/        # Dio client, Riverpod provider, error mapper
    router/         # GoRouter Riverpod provider & routes
    storage/        # LocalStorage abstraction + FlutterSecureStorage provider
    theme/          # Material 3 light & dark themes
    widgets/        # Shared UI components (LoadingView, ErrorView, PrimaryButton)
  features/
    tasks/          # Reference CRUD feature
      domain/
        entities/
        repositories/
        usecases/
      infrastructure/
        datasources/
        models/
        repositories/
      presentation/
        providers/
        screens/
        widgets/
  main.dart
```

## Tech Stack

| Concern | Package |
| :--- | :--- |
| State Management & DI | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` |
| Models & Serialization | `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation` |
| Navigation | `go_router` |
| Networking | `dio` |
| Local Storage | `flutter_secure_storage`, `shared_preferences` |
| Testing | `flutter_test`, `mocktail` |

## Getting Started

1. Click **"Use this template"** on GitHub or clone the repository:
   ```bash
   git clone https://github.com/juan-cruz-99/flutter-riverpod-clean-architecture.git
   cd flutter-riverpod-clean-architecture
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. (Optional) Re-run code generation after editing models or providers:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. Run the app (optionally override `API_BASE_URL`):
   ```bash
   flutter run --dart-define=API_BASE_URL=https://jsonplaceholder.typicode.com
   ```

## Quality Checks

```bash
flutter analyze
flutter test
```
