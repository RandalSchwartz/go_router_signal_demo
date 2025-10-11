# GoRouter + Signals Authentication Example

This is a sample Flutter application that demonstrates a clean and modern approach to handling authentication-based navigation using the `go_router` and `signals` packages.

## Key Concepts Illustrated

*   **Declarative Routing:** `go_router` is used to define all application routes in a centralized and declarative way.
*   **Authentication State Management:** The `signals` package manages the user's authentication state (`isLoggedIn`).
*   **Reactive Redirection:** A `SignalProvider` provides the authentication signal to the widget tree. An `effect` in the application's composition root listens for changes in the authentication state and automatically triggers `router.refresh()` to re-evaluate the navigation guards.
*   **Dependency Injection:** The application is structured to use `SignalProvider` for dependency injection, making the `AuthService` available to the widget tree without using global variables. This makes the widgets decoupled and highly testable.
*   **Protected Routes:** The `redirect` guard in `go_router` inspects the authentication state to protect routes, redirecting unauthenticated users to the login screen.

## Project Structure

*   `lib/main.dart`: The application's entry point, where the `AuthService` and `GoRouter` are instantiated and wired together (the "Composition Root").
*   `lib/src/auth_service.dart`: A simple class that manages the authentication state using signals and persists it to `SharedPreferences`.
*   `lib/src/router.dart`: Contains the `GoRouter` configuration, including all route definitions and the authentication redirect logic.
*   `lib/src/screens/`: Contains the individual screen widgets for the application (Login, Home, Preferences).

This project serves as a clear example of how to integrate these two powerful packages to build a robust and scalable navigation and state management system in Flutter.