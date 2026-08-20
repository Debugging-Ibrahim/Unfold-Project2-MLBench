# Unfold Architecture Rules

> **Purpose**: This document defines the mandatory architectural rules, conventions, and patterns for **Unfold**. Hand this to any agent or developer building features so they adhere strictly to the project architecture.

---

## Table of Contents

1. [State Management Rules](#1-state-management-rules)
2. [Class & Widget Prefix Mandate: `U`](#2-class--widget-prefix-mandate-u)
3. [Widget Extraction & Directory Architecture](#3-widget-extraction--directory-architecture)
4. [Pre-Build Widget Audit & Reuse Decision Flow](#4-pre-build-widget-audit--reuse-decision-flow)
5. [No Hardcoded Values — Constants Rules](#5-no-hardcoded-values--constants-rules)
6. [Typography System & Single Dark Theme Rules](#6-typography-system--single-dark-theme-rules)
7. [Layout & Spacing Rules](#7-layout--spacing-rules)
8. [Helper Function & Device Utility Mandate](#8-helper-function--device-utility-mandate)
9. [Validation & Centralized Error Handling Rules](#9-validation--centralized-error-handling-rules)
10. [Data Layer Architecture](#10-data-layer-architecture)
11. [Navigation Rules](#11-navigation-rules)
12. [Common Styles Presets](#12-common-styles-presets)
13. [Asset Management Rules](#13-asset-management-rules)
14. [Anti-Patterns to Avoid](#14-anti-patterns-to-avoid)
15. [Agent Checklist](#15-agent-checklist)

---

## 1. State Management Rules

> **Core Principle**: Everything is stateless. Use proper GetX reactive state management for EVERYTHING.

### 1.1 — GetX is the ONLY State Management Solution
- Use the `get` package for reactive state, navigation, and dependency injection.
- Use `get_storage` for local persistence (wrapped via `ULocalStorage`).

### 1.2 — All Screens & Components MUST be `StatelessWidget`
- **NEVER** use `StatefulWidget`. If a screen or widget needs local state, create a dedicated `GetxController`.
- Use `Obx(() => ...)` to reactively rebuild UI when observable state changes.

### 1.3 — Controller Pattern
```dart
class FeedController extends GetxController {
  static FeedController get instance => Get.find();

  final isLiked = false.obs;

  void toggleLike() {
    isLiked.value = !isLiked.value;
  }
}
```

### 1.4 — Controller Instantiation & Access
- Use `Get.put()` for controllers initialized at screen entry: `final controller = Get.put(FeedController());`.
- Use `Get.lazyPut()` inside bindings for deferred initialization.
- Access existing controllers via `Get.find()` or `ControllerName.instance`.

---

## 2. Class & Widget Prefix Mandate: `U`

> **Core Principle**: ALL custom utility, constant, theme, helper, data model, and shared/extracted widget classes MUST be prefixed with `U` (stands for Unfold).

- **Examples**: `UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, `UDeviceUtils`, `UFormatter`, `UHelperFunctions`, `UAppTheme`, `UTextTheme`, `UShadowStyle`, `USpacesStyle`, `UAppBar`, `UGridLayout`, `URoundedContainer`, `UFeedHeader`, `UStoryAvatarRow`, `UPostCard`, `UFeedEmptyState`, `UDobTimelinePicker`, `UAuthTextField`, `UWavePanelBackground`, `UInvertedWavePanelBackground`, `UInterestTile`, `UGoogleLogoWidget`, `UAppBottomNav`.

---

## 3. Widget Extraction & Directory Architecture

> **Core Principle**: Anything that CAN be reduced to a widget MUST be extracted and placed in the appropriate `widgets/` directory.

### 3.1 — Screen-Level Widget Extraction
- Every screen directory MUST have a `widgets/` subdirectory.
- Large sections of a screen's `build()` method MUST be extracted into separate files inside that `widgets/` directory.
```
lib/features/feed/
├── screens/
│   └── feed_screen.dart
├── widgets/
│   ├── feed_header.dart         ← Extracted Header
│   ├── story_avatar_row.dart    ← Extracted Story Row
│   ├── post_card.dart           ← Extracted Post Card
│   └── feed_empty_state.dart    ← Extracted Empty State
└── controllers/
    └── feed_controller.dart
```

### 3.2 — Reusable Cross-Feature Widgets → `lib/common/widgets/`
- Move multi-screen widgets to `lib/common/widgets/` organized by category subdirectories (`appbar/`, `cards/`, `chips/`, `containers/`, `dialogs/`, `icons/`, `inputs/`, `layouts/`, `nav/`).

### 3.3 — Widget Design Principles
- Accept configuration parameters via constructor.
- Use named parameters with sensible defaults.
- Always include `super.key`.

---

## 4. Pre-Build Widget Audit & Reuse Decision Flow

> **Core Principle**: Before building ANY new feature, audit existing common and feature widgets. Never duplicate logic or layout structure.

1. **Check `lib/common/widgets/`** for existing matching components.
2. **Check feature `widgets/` subdirectories**. If a widget can be reused across features, promote it to `lib/common/widgets/`.
3. Refactor existing widgets to take constructor parameters rather than creating near-duplicate components.

---

## 5. No Hardcoded Values — Constants Rules

> **Core Principle**: ZERO hardcoded strings, colors, sizes, or asset paths in widget code. All live in `lib/utils/constants/`.

### 5.1 — Every Color → `UColors` (`colors.dart`)
- **Primary / Brand**: Big Stone (`#141D38`), Midnight (`#0B1024`), Bright Sun (`#FCDB32`), Blue Slate (`#222D49`), Steel Blue (`#3A4662`), Dark Border (`#303A59`), Dusty Blue (`#7186B3`), Muted Lavender (`#8A7BA8`), Warm Coral (`#C87578`), Sage (`#789B86`), Soft White (`#F3F1E8`), Cool Gray (`#AEB7C9`), Slate Gray (`#707B94`).

### 5.2 — Every Image & Asset Path → `UImages` (`image_strings.dart`)
- Register every logo, image, avatar, background, and Lottie animation path in `UImages`.

### 5.3 — Every User-Facing String → `UTexts` (`text_strings.dart`)
- Store headlines, subtitles, placeholders, button labels, and messages in `UTexts`.
- **Mandatory `UTexts` Usage**: ZERO inline hardcoded user-facing text strings anywhere in widget files. Every string MUST be registered as a `static const String` in `UTexts` and referenced as `UTexts.stringName`.

### 5.4 — Every Size & Spacing Token → `USizes` (`sizes.dart`)
- Use `USizes` for padding, margins, border radii, icon dimensions, spacing gaps (`USizes.spaceBtwItems`, `USizes.spaceBtwSections`, `USizes.defaultSpace`).

### 5.5 — API Configuration & Enums
- Base URLs and keys live in `UApiConstants` (`api_constants.dart`).
- Global enums live in `enums.dart`.

---

## 6. Typography System & Single Dark Theme Rules

### 6.1 — Typography Palette
- **Headlines & Main Display**: **Boldonse** (`fontFamily: 'Boldonse'`)
- **Body, Subtitles & Controls**: **Manrope** (`fontFamily: 'Manrope'`)
- **Script Accents**: **Caveat** (`fontFamily: 'Caveat'`)
- **Onboarding & Auth Headers**: **Hogiva** (`fontFamily: 'Hogiva'`)

### 6.2 — Theme Text Styling Mandate
- **Use `Theme.of(context).textTheme`**: Text styling in widgets SHOULD leverage `Theme.of(context).textTheme.*` (or `UTextTheme` extensions) configured in `UTextTheme`, or reference `UColors` tokens and design typography rules. Visual appearance, font sizes, weights, line heights, and colors MUST remain 100% identical.

### 6.3 — Single Dark Theme Mandate
- UnFold operates strictly under a single, dark design theme (`UAppTheme.darkTheme`). Light theme switching is disabled.

---

## 7. Layout & Spacing Rules

- **Flutter Constructs**: Use standard layout widgets (`Expanded`, `Flexible`, `Padding`, `Column`, `Row`, `SizedBox`) combined with `USizes` spacing tokens.
- **Dynamic Device Measurements**: ALWAYS retrieve screen dimensions via `UDeviceUtils.getScreenHeight()` and `UDeviceUtils.getScreenWidth(context)`. Never write inline `MediaQuery.of(context).size` calls.
- **No Inline Scale Math**: Do not add inline scale multipliers or ad-hoc ternary breakpoint math inside widgets.

---

## 8. Helper Function & Device Utility Mandate

> **Core Principle**: All shared device metrics, string formatting, and date calculations live in `lib/utils/`.

- **`UDeviceUtils` (`device_utility.dart`)**: `getScreenHeight()`, `getScreenWidth(context)`, `hideKeyboard(context)`, `getStatusBarHeight()`, `getBottomNavigationBarHeight()`, `getAppBarHeight()`, `isAndroid()`, `isIOS()`.
- **`UHelperFunctions` (`helper_funtions.dart`)**: `isDarkMode(context)`, `isPortrait(context)`, `truncateText(text, maxLength)`, `getFormattedDate(date)`, `calculateAge(formattedDate)`.
- **`UFormatter` (`formatter.dart`)**: Phone number and date/time formatting.
- **`ULocalStorage` (`local_storage.dart`)**: GetStorage wrapper for persistent key-value storage.
- **`ULoggerHelper` (`logging.dart`)**: Centralized logger for debug, info, warning, and error events.

---

## 9. Validation & Centralized Error Handling Rules

- **`UValidator` (`validators.dart`)**: Centralized static validators (`validateEmail`, `validatePassword`, `validateUsername`, `validateEmptyText`).
- **`USnackbars` (`snackbars.dart`)**: Centralized, theme-aligned feedback toasts (Big Stone `#141D38` background, Bright Sun `#FCDB32` accents, pill rounded corners, and glowing shadows).
- **No Technical Error Leaks**: Never expose raw system, Dart, or Firebase exceptions to users.

---

## 10. Data Layer Architecture

```
Controller (features/*/controllers/)
    ↓ calls
Repository (data/repositories/)
    ↓ calls
Service (data/services/)
    ↓ communicates with
Firebase / Firestore / External APIs
```

---

## 11. Navigation Rules

- **GetX Navigation**: `Get.to(() => TargetScreen())`, `Get.off(() => TargetScreen())`, `Get.offAll(() => TargetScreen())`, `Get.back()`.
- **No Direct `Navigator.push`** in feature code.
- **Shell Navigation**: `NavController` manages active tab index with `UAppBottomNav` (4 pure-icon floating pill navbar).

---

## 12. Common Styles Presets

- **`UShadowStyle` (`shadows.dart`)**: Reusable `BoxShadow` tokens.
- **`USpacesStyle` (`spaces_style.dart`)**: Reusable `EdgeInsets` presets.

---

## 13. Asset Management Rules

- Store assets in `assets/logos/`, `assets/icons/`, `assets/images/`, `assets/fonts/`.
- Register all paths in `pubspec.yaml` and reference via `UImages`.

---

## 14. Anti-Patterns to Avoid

| ❌ Anti-Pattern | ✅ Correct Approach |
|---|---|
| `StatefulWidget` for UI state | `StatelessWidget` + `GetxController` + `Obx` |
| `setState(() { ... })` | Mutate `controller.observable.value` |
| Inline `Color(0xFF...)` | Reference `UColors.colorName` |
| Raw asset string `'assets/...'` | Reference `UImages.imageName` |
| Direct `MediaQuery.of(context).size` | Call `UDeviceUtils.getScreenHeight()` / `getScreenWidth()` |
| Direct `Navigator.push(...)` | `Get.to(() => Screen())` or `Get.back()` |
| Missing `U` class prefix | Add `U` prefix (`UWidgetName`, `UModelName`) |
| `print()` statements | Use `ULoggerHelper` |
| Exposing raw exception strings | Map via `USnackbars.showError()` |

---

## 15. Agent Checklist

- [ ] App entry point uses `GetMaterialApp`
- [ ] ALL custom classes, components, and widgets are prefixed with `U`
- [ ] ZERO `StatefulWidget` usage in `lib/` (100% `StatelessWidget`)
- [ ] All colors reference `UColors` design system tokens
- [ ] All spacing references `USizes`
- [ ] All asset paths registered in `UImages`
- [ ] All text strings stored in `UTexts` or structured constants
- [ ] Device measurements call `UDeviceUtils` or `UHelperFunctions`
- [ ] Navigation uses GetX (`Get.to`, `Get.off`, `Get.back`)
- [ ] `flutter analyze` reports 0 errors and 0 warnings
