# GoRouter Signals Demo - Phase 2 Plan

This document outlines the next steps to enhance this demo, focusing on fixing the tests, showcasing more advanced `go_router` features, and improving the UI to make it a more comprehensive and practical example.

## Progress Checklist

- [ ] **Step 1: Fix All Tests**
- [ ] **Step 2: Implement a Loading Screen**
- [ ] **Step 3: Add Route Parameters (Details Page)**
- [ ] **Step 4: Implement a 404/Error Page**
- [ ] **Step 5: Enhance UI/UX**
- [ ] **Step 6: Update Documentation**

---

### Step 1: Fix All Tests

**Goal:** Achieve a 100% pass rate on the test suite to ensure the demo is robust and trustworthy.

- **Tasks:**
  1.  Un-comment the failing router tests in `test/src/router_test.dart` and fix the asynchronous timing issues.
  2.  Un-comment and fix the failing "successful login" test in `test/src/screens/login_screen_test.dart`.
  3.  Un-comment and fix the failing "logout" tests in `test/src/screens/home_screen_test.dart` and `test/src/screens/preferences_screen_test.dart`.
  4.  Un-comment and fix the timer-related tests in `test/src/auth_service_test.dart`.

- **Test:** Running `flutter test` should result in all tests passing.

---

### Step 2: Implement a Loading Screen

**Goal:** Provide a better user experience by showing a loading indicator while the app initializes the authentication state.

- **Tasks:**
  1.  Create a new `lib/src/screens/loading_screen.dart`.
  2.  Add a new signal to `AuthService`, e.g., `final Signal<bool> isLoading = signal(true);`.
  3.  Update `authService.init()` to set `isLoading` to `false` after it has finished loading from `SharedPreferences`.
  4.  Update the `redirect` logic in `router.dart` to show the `/loading` route if `authService.isLoading.value` is `true`.

- **Test:** On a fresh app start, the user should briefly see a loading screen before being redirected to either the login or home screen.

---

### Step 3: Add Route Parameters (Details Page)

**Goal:** Demonstrate how to handle route parameters, a fundamental feature of `go_router`.

- **Tasks:**
  1.  Create a new `lib/src/screens/details_screen.dart` that accepts an ID from the route.
  2.  Add a new nested route `/details/:id` under the `/` route in `router.dart`.
  3.  On the `HomeScreen`, display a simple list of items (e.g., "Item 1", "Item 2").
  4.  Make each item tappable, navigating to its corresponding details page (e.g., `context.go('/details/1')`).

- **Test:** Tapping an item on the home screen should navigate to the details screen, which should correctly display the ID passed in the URL.

---

### Step 4: Implement a 404/Error Page

**Goal:** Show how to handle invalid routes gracefully.

- **Tasks:**
  1.  Create a new `lib/src/screens/error_screen.dart`.
  2.  Implement the `errorBuilder` property in the `GoRouter` constructor in `router.dart` to show the `ErrorScreen`.

- **Test:** Manually attempting to navigate to a non-existent route (e.g., `/this-route-does-not-exist`) should display the custom error screen.

---

### Step 5: Enhance UI/UX

**Goal:** Make the demo feel more polished and visually intuitive.

- **Tasks:**
  1.  On the `HomeScreen`, display a welcome message that confirms the logged-in state (e.g., "Welcome, User!").
  2.  On the `LoginScreen`, show a `CircularProgressIndicator` within the "Login" button while the `authService.login()` future is completing.
  3.  Flesh out the `PreferencesScreen` and `DetailsScreen` with some placeholder content to make them feel more like real pages.

- **Test:** The UI should reflect the new changes and provide better visual feedback to the user.

---

### Step 6: Update Documentation

**Goal:** Ensure the `README.md` is comprehensive and reflects all the new features.

- **Tasks:**
  1.  Update the `README.md` to explain the new features (loading screen, route params, error handling).
  2.  Consider adding a GIF or screenshots to the `README.md` to demonstrate the app's functionality.
  3.  Review all code for clarity and add comments where necessary.

- **Test:** The `README.md` should be a complete and accurate guide to the project.
