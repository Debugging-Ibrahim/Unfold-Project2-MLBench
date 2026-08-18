# Unfold Architecture Rules

> **Purpose**: This document defines the mandatory architectural rules, conventions, and patterns for **Unfold**. Hand this to any agent or developer building features so they adhere strictly to the project architecture.

---

## 1. State Management Rules

### 1.1 — GetX is the ONLY state management solution
- Use `get` package for reactive state, navigation, and dependency injection.
- Use `get_storage` for local persistence (wrapped via `ULocalStorage`).

### 1.2 — All screens/pages MUST be `StatelessWidget`
- **NEVER** use `StatefulWidget`. If a screen needs local or reactive state, introduce a dedicated `GetxController`.
- Wrap reactive UI elements with `Obx(() => ...)`.

---

## 2. Class & Widget Prefix Mandate: `U`

- ALL custom utility, constant, theme, helper, and shared widget classes MUST be prefixed with `U` (stands for Unfold).
- Examples: `UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, `UDeviceUtils`, `UFormatter`, `UHelperFunctions`, `UAppTheme`, `UTextTheme`, `UShadowStyle`, `USpacesStyle`, `UAppBar`, `UGridLayout`, `URoundedContainer`.

---

## 3. Layout & Spacing Rules

- **Use Clean Flutter Layout Constructs**: Use standard `Expanded`, `Flexible`, `Padding`, and `SizedBox` with spacing tokens from `USizes` (`USizes.spaceBtwItems`, `USizes.spaceBtwSections`, `USizes.defaultSpace`).
- **Use `UDeviceUtils` Mandate**: ALWAYS use `UDeviceUtils.getScreenHeight()` and `UDeviceUtils.getScreenWidth(context)` for device dimensions instead of writing manual `MediaQuery.of(context).size` calls inline. Always consult `lib/utils/` before building custom utility logic.
- **Avoid Inline Screen Dimension Scaling**: Do not add ad-hoc ternary breakpoint band checks or manual scale math inline inside widgets. Keep typography and component sizes bold, clean, and consistent with design tokens.

---

## 4. No Hardcoded Values — Constants Rules

### 4.1 — Every Color → `UColors` (`colors.dart`)
- Big Stone (`#141D38`), Midnight (`#0B1024`), Bright Sun (`#FCDB32`), Blue Slate (`#222D49`), Steel Blue (`#3A4662`), Dark Border (`#303A59`), Dusty Blue (`#7186B3`), Muted Lavender (`#8A7BA8`), Warm Coral (`#C87578`), Sage (`#789B86`), Soft White (`#F3F1E8`), Cool Gray (`#AEB7C9`), Slate Gray (`#707B94`).
- **Single Theme Architecture**: UnFold runs strictly in a single dark theme mode (`UAppTheme.darkTheme`). Light/dark theme switching is disabled.

### 4.2 — Typography System → `UTextTheme`
- Headlines & Display: **Boldonse** (via `GoogleFonts.getFont('Boldonse')`)
- Body, UI & Controls: **Manrope**
- Script Accent: **Caveat** (via `GoogleFonts.caveat()`)

---

## 5. Navigation & Utilities Rules

- Navigation via GetX (`Get.to()`, `Get.off()`, `Get.offAll()`, `Get.back()`) — no direct `Navigator.push` in feature code.
- Centralized validation via `UValidator`.
- Logging via `ULoggerHelper`.
- No `url_launcher` package for v1 build scope.

---

## 6. Agent Checklist

- [ ] Project uses `GetMaterialApp`
- [ ] Class & Widget prefix is `U` throughout (`UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, etc.)
- [ ] `UColors` uses Big Stone, Midnight, Bright Sun design tokens
- [ ] `UTextTheme` uses `Krisha` for headlines, `Manrope` for UI text, and `Caveat` for script accents
- [ ] All layouts use clean `USizes` spacing, `Expanded`, and design token sizes (no inline MediaQuery font scaling)
- [ ] `UDeviceUtils` contains no `url_launcher` dependency
- [ ] All navigation uses GetX (`Get.to`, `Get.off`, `Get.back`)
- [ ] Logging via `ULoggerHelper`

---

## 7. Centralized Theme-Aligned Error Handling & Snackbars Rules

- **No Raw Technical Errors Exposed to Users**: Never display raw system, Dart, compiler, or Firebase exception strings (e.g. `[firebase_auth/user-not-found]`, `NullCheckError`, `FormatException`, `PlatformException`) directly to the user.
- **Centralized Error Mapping**: All catch blocks in controllers and services MUST map exceptions into clean, professional, user-friendly messages (e.g., `"Incorrect credentials. Please try again."`, `"Unable to connect. Please check your network."`).
- **Theme-Aligned Snackbars**: All feedback, warnings, and error notifications MUST be displayed via custom theme-aligned snackbars (`USnackbars`) styled with UnFold design tokens (Big Stone `#141D38` background, Bright Sun `#FCDB32` accents, pill rounded corners, and glowing shadows).
