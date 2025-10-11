# Refactoring Plan: DI and Router Integration

This plan outlines the steps to refactor the application to use `SignalProvider` for Dependency Injection (DI) and to improve the integration between `go_router` and `signals`.

## Checklist

- [x] **Step 1:** Introduce `SignalProvider`
- [x] **Step 2:** Refactor the Router
- [ ] **Step 3:** Refactor Screens and Their Tests
  - [x] Refactor `HomeScreen`
  - [x] Refactor `LoginScreen`
  - [x] Refactor `PreferencesScreen`
- [x] **Step 4:** Final Cleanup

---

## Detailed Steps

### Step 1: Introduce `SignalProvider`

*   **Action:** Wrap the `MainApp` in a `SignalProvider` in `main.dart`.
*   **Verification:** All existing tests passed.

### Step 2: Refactor the Router

*   **Action:** Create a `createRouter` function that accepts an `AuthService` instance and set up a local `effect` in `main.dart` to handle router refreshes.
*   **Verification:** All tests passed.

### Step 3: Refactor Screens and Their Tests (One by One)

This will be done incrementally for each screen to ensure stability.

*   **Implementation Notes for Screens:**
    *   To access the signal, wrap the `Scaffold` (or relevant part of the widget tree) in a `Builder` widget to get a new `BuildContext`.
    *   Use `final authServiceSignal = SignalProvider.of<Signal<AuthService>>(context)!;` to retrieve the signal.
    *   Access the service with `authServiceSignal.value`.
    *   Update the corresponding test file to wrap the widget under test in a `SignalProvider<Signal<AuthService>>` that creates a mock signal.

*   **`HomeScreen`**
    *   **Action:** Modify `HomeScreen` to get the `AuthService` signal from context using the pattern above.
    *   **Verification:** All tests passed.

*   **`LoginScreen`**
    *   **Action:** Apply the implementation pattern to `LoginScreen`.
    *   **Verification:** Update and verify `login_screen_test.dart`.

*   **`PreferencesScreen`**
    *   **Action:** Apply the implementation pattern to `PreferencesScreen`.
    *   **Verification:** Update and verify `preferences_screen_test.dart`.

### Step 4: Final Cleanup

*   **Action:** After all screens and the router have been migrated to use the provider, the global `authServiceSignal` will no longer be needed. Delete it from `main.dart`.
*   **Verification:** Run the entire test suite one last time to guarantee that the complete, refactored application is working as expected.