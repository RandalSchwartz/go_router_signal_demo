# Refactoring Plan: DI and Router Integration

This plan outlines the steps to refactor the application to use a more robust Dependency Injection (DI) pattern with `provider` and to improve the integration between `go_router` and `signals`.

## Checklist

- [x] **Step 1:** Introduce `Provider` and Update Tests
- [x] **Step 2:** Refactor the Router
- [ ] **Step 3:** Refactor Screens and Their Tests
  - [ ] Refactor `HomeScreen`
  - [ ] Refactor `LoginScreen`
  - [ ] Refactor `PreferencesScreen`
- [ ] **Step 4:** Final Cleanup

---

## Detailed Steps

### Step 1: Introduce `Provider` and Update Tests

*   **Action:** Wrap the `MainApp` in a `Provider<AuthService>` in `main.dart`. The global `authServiceSignal` will temporarily remain to ensure existing code doesn't break.
*   **Verification:** Run all existing tests to confirm they still pass.

### Step 2: Refactor the Router

*   **Action:** Create a `createRouter` function that accepts an `AuthService` instance. Modify it to use `authService.isLoggedIn.toValueListenable()` for its refresh mechanism. Remove the global `effect` from `main.dart`.
*   **Verification:** Update `test/src/router_test.dart` to instantiate the router with a mock `AuthService`. Run these specific tests to confirm that redirection logic still works perfectly.

### Step 3: Refactor Screens and Their Tests (One by One)

This will be done incrementally for each screen to ensure stability.

*   **`HomeScreen`**
    *   **Action:** Modify `HomeScreen` to get the `AuthService` from `context.read<AuthService>()` instead of the global signal.
    *   **Verification:** Update `test/src/screens/home_screen_test.dart` to wrap the `HomeScreen` widget in a `Provider` with a mock `AuthService`. Run the test to ensure it passes.
*   **`LoginScreen`**
    *   **Action:** Repeat the process for `LoginScreen`.
    *   **Verification:** Repeat the verification process for `login_screen_test.dart`.
*   **`PreferencesScreen`**
    *   **Action:** Repeat the process for `PreferencesScreen`.
    *   **Verification:** Repeat the verification process for `preferences_screen_test.dart`.

### Step 4: Final Cleanup

*   **Action:** After all screens and the router have been migrated to use the provider, the global `authServiceSignal` will no longer be needed. Delete it from `main.dart`.
*   **Verification:** Run the entire test suite one last time to guarantee that the complete, refactored application is working as expected.
