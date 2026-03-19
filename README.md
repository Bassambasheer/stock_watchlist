# Diamond Hands Machine Test

A Flutter application for managing a stock watchlist, built with a focus on modern development practices and clean architecture.

## 🚀 Features

- **Dependency Injection**: Powered by [GetIt](https://pub.dev/packages/get_it) and [Injectable](https://pub.dev/packages/injectable) for a robust and testable dependency graph.
- **Routing**: [GoRouter](https://pub.dev/packages/go_router) for declarative and deep-linking support.
- **State Management**: [BLoC](https://pub.dev/packages/flutter_bloc) for predictable state management.
- **Modern UI**: Clean and responsive design using Flutter's Material 3.
- **Reorderable Watchlist**: Interactive UI to reorder stocks in the watchlist.

## 🏗️ Architecture

The project follows a **Feature-based Clean Architecture**:

- `lib/core`: Global configurations (DI, Router, Themes).
- `lib/feature`: Componentized features (Watchlist).
    - `data`: Repositories and Models.
    - `presentation`: BLoCs, Pages, and Widgets.
- `lib/shared`: Shared widgets and utilities.

## 🛠️ Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (sdk: ^3.9.0)
- [Dart SDK](https://dart.dev/get-started)

### Setup

1.  **Clone the repository**:
    ```bash
    git clone <repository_url>
    cd diamond_hands_machine_test
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Generate code**:
    Run `build_runner` to generate the dependency injection graph and other necessary code:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

4.  **Run the app**:
    ```bash
    flutter run
    ```

## 📜 License

This project is for demonstration and testing purposes.
