# GoRouter Signals Demo Plan

This document outlines the incremental steps to build a Flutter application demonstrating how to use the `signals` package to manage authentication state for `go_router`.

## Progress Checklist

- [x] **Step 1: Project Setup & Dependencies**
- [x] **Step 2: Authentication Service (Core Logic)**
- [x] **Step 3: Basic UI Screens (Placeholders)**
- [x] **Step 4: Router Configuration**
- [x] **Step 5: Integrate Auth Service with Router**
- [x] **Step 6: Implement UI and User Flow**
- [x] **Step 7: Add Auto-Logout Timer**
- [x] **Step 8: Final Polish & Cleanup**

---

### Step 1: Project Setup & Dependencies

**Goal:** Add the necessary packages to the project.

- **Tasks:**
  1. Add `go_router`, `signals`, and `shared_preferences` to the `dependencies` section of `pubspec.yaml`.
  2. Run `flutter pub get` to install the new packages.

- **Test:** The project should still build and run without errors after adding the dependencies.

---

### Step 2: Authentication Service (Core Logic)

**Goal:** Create a self-contained, testable service to handle all authentication logic.

- **Tasks:**
  1. Create a new file: `lib/src/auth_service.dart`.
  2. Inside `AuthService`, create a `Signal<bool>` named `isLoggedIn` to hold the auth state.
  3. Implement an `init()` method to load the persisted login state from `shared_preferences`.
  4. Implement a `login()` method that sets `isLoggedIn` to `true` and saves the state.
  5. Implement a `logout()` method that sets `isLoggedIn` to `false` and saves the state.

- **Test:** We can create a unit test for `AuthService` to verify:
  - The `isLoggedIn` signal defaults to `false`.
  - Calling `login()` sets the signal to `true`.
  - Calling `logout()` sets the signal to `false`.
  - The state is correctly persisted to and loaded from a mock `SharedPreferences` instance.

---

### Step 3: Basic UI Screens (Placeholders)

**Goal:** Create the basic screen widgets that the router will navigate between.

- **Tasks:**
  1. Create `lib/src/screens/login_screen.dart`. It should contain a `Scaffold` with an `AppBar` titled "Login".
  2. Create `lib/src/screens/home_screen.dart`. It should contain a `Scaffold` with an `AppBar` titled "Home".
  3. Create `lib/src/screens/preferences_screen.dart`. It should contain a `Scaffold` with an `AppBar` titled "Preferences".

- **Test:** These are just UI components, so the test is that they exist and can be instantiated without error in the next step.

---

### Step 4: Router Configuration

**Goal:** Set up `go_router` with all the necessary routes and the core redirection logic.

- **Tasks:**
  1. Create a new file: `lib/src/router.dart`.
  2. Define a top-level `GoRouter` instance.
  3. Add `GoRoute` entries for `/login`, `/`, and a nested route `/preferences` under `/`.
  4. Implement the `redirect` logic. For now, it will read from a temporary, hardcoded boolean to decide if a redirect is needed.

- **Test:** In `main.dart`, hook up the router to `MaterialApp.router`. Manually toggle the hardcoded boolean in the `redirect` logic. Relaunching the app should show the `/login` screen when `false` and the `/` (Home) screen when `true`.

---

### Step 5: Integrate Auth Service with Router

**Goal:** Connect the reactive `AuthService` to the router to drive navigation automatically.

- **Tasks:**
  1. In `main.dart`, instantiate the `AuthService`.
  2. Create an `effect` that listens to the `authService.isLoggedIn` signal.
  3. Inside the `effect`'s callback, call `router.refresh()`.
  4. Update the router's `redirect` logic to use the actual `authService.isLoggedIn.value` instead of the hardcoded boolean.

- **Test:** The app should now be fully reactive. We can add temporary buttons to the UI to manually call `login()` and `logout()` and verify that the router automatically navigates between the `/login` and `/` screens.

---

### Step 6: Implement UI and User Flow

**Goal:** Build out the final UI and connect all the user-facing buttons.

- **Tasks:**
  1. In `LoginScreen`, add a button that, when pressed, calls `authService.login()`.
  2. In `HomeScreen`, add a button that navigates to the preferences page using `context.go('/preferences')`.
  3. In both `HomeScreen` and `PreferencesScreen`, add a `Logout` `IconButton` to the `AppBar` that calls `authService.logout()`.
  4. In `AuthService`, add a 5-minute timeout `Timer` to the `login()` method that calls `logout()`.

- **Test:** The full user flow can be manually tested:
  - Start the app, see the login screen.
  - Log in, get redirected to the home screen.
  - Navigate to preferences.
  - Log out from preferences, get redirected to the login screen.
  - Log in and wait 5 minutes to ensure the automatic logout and redirect works.

---

### Step 7: Final Polish & Cleanup

**Goal:** Remove any temporary code and ensure the project is clean.

- **Tasks:**
  1. Remove any temporary test buttons used in Step 5.
  2. Add comments where the logic is complex.
  3. Format all code using `dart format .`.
  4. Review the `PLAN.md` checklist to ensure all steps are complete.

- **Test:** The final application is complete and works as expected.
