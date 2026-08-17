# Unfold — Rules

## 1. Coding Conventions

**Naming**
- Custom classes & helpers: prefixed with `U` (e.g., `UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, `UDeviceUtils`, `UFormatter`, `UHelperFunctions`, `UAppTheme`, `UTextTheme`, `UShadowStyle`, `USpacesStyle`)
- Custom widgets: prefixed with `U` (e.g., `UAppBar`, `UGridLayout`, `URoundedContainer`)
- Files: `snake_case.dart` (e.g., `feed_screen.dart`, `post_controller.dart`)
- Classes: `PascalCase` (e.g., `FeedController`, `PostModel`)
- Variables/functions: `camelCase`
- GetX controllers suffixed `Controller` (e.g., `AuthController`, `ProfileController`)
- GetX bindings suffixed `Binding` (e.g., `FeedBinding`)
- Firestore collection names: lowercase plural, e.g. `users`, `posts`, `follows`, `comments`

**State management: GetX**
- One controller per screen/feature, not shared "god controllers"
- Use `Rx` observables for reactive state (`.obs`), `Obx()` or `GetX<T>()` widgets to consume — avoid `setState` entirely once GetX is wired in for a screen
- Use GetX bindings for dependency injection per route — no manual controller instantiation inside widgets
- Navigation via `Get.to()`, `Get.off()`, `Get.back()` — no direct `Navigator.push` calls

**Folder structure: feature-first**
```
lib/
  common/
    styles/            # shadows.dart, spaces_style.dart
    widgets/           # shared/reusable widgets only (prefixed with U)
  core/
    constants/         # interests list, etc.
  data/
    models/
    services/          # firebase_auth_service.dart, firestore_service.dart, storage_service.dart
  features/
    onboarding/
      screens/
      controllers/
      widgets/
    auth/
    feed/
    search/
    post/
    timeline/
    profile/
  utils/               # constants, device, formatters, helpers, http, local_storage, logging, theme, validators
  app.dart
  main.dart
```
- Each feature folder is self-contained: its own `screens/`, `controllers/`, and feature-specific `widgets/`
- Shared/reusable widgets only go in `common/widgets/` — if a widget is used in exactly one feature, it stays in that feature's folder

## 2. Do's and Don'ts

**Do:**
- Write Firestore security rules alongside each feature that touches new data (don't leave rules as a final "cleanup" step)
- Keep Firestore reads scoped/paginated (e.g., feed queries should use `.limit()` — don't pull entire collections)
- Compress/resize images client-side before uploading to Storage
- Handle loading/error/empty states explicitly for every screen that reads from Firestore
- Test signup with all required fields filled, and separately with only required fields (optional fields skipped)

**Don't:**
- Don't store passwords or sensitive auth data anywhere outside Firebase Auth itself
- Don't fetch the entire `users` or `posts` collection client-side to filter locally — always query-filter server-side
- Don't hardcode the interests list in multiple places — define it once (e.g., `core/constants/interests.dart`) and reference it everywhere
- Don't skip null/optional-field handling for profile picture, address, and bio — these are explicitly optional per the PRD
- Don't introduce a second state management approach (e.g., Provider, Bloc) alongside GetX — pick one and stay consistent
- Don't add `url_launcher` package for v1 build

## 3. What "Done" Requires

A feature is done when:
- It matches its corresponding item in the PRD feature list exactly (no unrequested extras, no missing pieces)
- Loading, error, and empty states are all handled — not just the happy path
- It's been manually tested on a real device or emulator, not just hot-reloaded and eyeballed
- Firestore security rules for any new data touched are in place (not left as "allow read, write: if true")
- Code has been written manually per the sprint's learning goal — AI-assisted code should be the exception, understood and adapted, not pasted wholesale
