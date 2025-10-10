# GoRouter and Signals for Auth Demo

This project demonstrates how to use the `go_router` and `signals` packages together to handle authentication state and navigation in a Flutter application.

## Key Concepts

*   **`signals` for State Management:** The authentication state (`isLoggedIn`) is managed by a `Signal`. This provides a reactive and efficient way to update the UI and trigger navigation events.
*   **`go_router` for Navigation:** The `go_router` package is used to define the application's routes and handle navigation.
*   **Reactive Redirection:** An `effect` is used to listen for changes in the `isLoggedIn` signal. When the signal changes, `router.refresh()` is called, which re-evaluates the `redirect` logic in the router and navigates the user to the appropriate screen.
*   **Dependency Injection with Signals:** The `AuthService` is provided to the application using a `Signal`. This allows for easy mocking in tests and a clean separation of concerns.

## Project Structure

*   `lib/src/auth_service.dart`: The `AuthService` class, which manages the authentication state.
*   `lib/src/router.dart`: The `GoRouter` configuration, including the routes and the `redirect` logic.
*   `lib/main.dart`: The main application entry point, where the `AuthService` is initialized and the `effect` is created.
*   `lib/src/screens/`: The UI screens for the application.

## How it Works

1.  The `main` function initializes the `AuthService` and creates an `effect` that listens for changes in the `isLoggedIn` signal.
2.  When the `isLoggedIn` signal changes, the `effect` calls `router.refresh()`.
3.  The `router.refresh()` method re-evaluates the `redirect` logic in the `GoRouter` configuration.
4.  The `redirect` logic checks the value of the `isLoggedIn` signal and returns the appropriate route.
5.  The `GoRouter` navigates to the new route.
