# Unfold — Coding Agent Prompt: Signup Screen 1 — Profile Details

## Context
Unfold is a Flutter/Android social-feed app, built manually as a 10-day internship sprint using GetX + feature-first folders + full Firebase backend. This is **Signup Step 1 of 2**, reached from the Sign In screen's "Sign Up" link. Must visually match the approved reference render exactly — this prompt locks the exact layout, not just the general style spec.

## Task
Build the Signup Profile Details screen (`features/auth/screens/signup_profile_screen.dart`) matching the reference pixel-for-pixel in structure: inverted two-tone wave panel (Big Stone top / Bright Sun bottom), profile picture affordance in the top-right of the upper panel, then Email, Password, Username, First/Last Name (side by side), Gender (segmented pills) + Address (optional, side by side), Date of Birth, Bio (optional), page indicator, and a Continue button.

## IMPORTANT — Exact Field Set Correction
The reference render shows **Email** and **Password** fields on this screen. Per the project PRD, Signup does **not** collect Email/Password separately from Firebase Auth — those are captured during the initial auth step (or this screen doubles as Email/Password account creation if Signup is being used as an alternative entry point to Sign In). **Confirm with the user which is correct before building:**
- **Option A:** This screen is a standalone account-creation form (Email + Password create the Firebase Auth account directly here, then the rest of the fields populate the Firestore user doc in the same flow)
- **Option B:** Email/Password shouldn't be here at all — the reference mockup included them by mistake/for visual completeness, and this screen should start directly at Username

Do not silently pick one — this affects whether `FirebaseAuth.createUserWithEmailAndPassword` is called from this screen or was already called earlier in the flow. Flag it and proceed with Option A (matching the reference exactly) only once confirmed, since the user asked for an exact match.

## Exact Layout Spec (top to bottom, matching reference)

### App Bar / Upper Panel (Big Stone, wave bottom edge)
- Top-left: Unfold logo mark (small, circular dark badge treatment as shown)
- Top-right: "Sign In" text link, Manrope, Soft White, italic style as shown, navigates back to Sign In screen
- Below that row: "CREATE ACCOUNT" headline, Krisha, large (~32–36px), Soft White, two lines, left-aligned, tight line height
- To the right of the headline, roughly vertically centered with it: circular profile-picture upload target — dark circle with a person-outline icon, small "Add profile photo (optional)" caption beneath it in tiny Manrope Cool Gray text, right-aligned under the circle
- Below the headline: small caption "Step 1 of 2 — Tell us about yourself.", Manrope, Cool Gray, small size
- Bottom edge of this panel: organic wave curve (reuse `WavePanelBackground` if already built for Login/reverse its color order — Big Stone here instead of Bright Sun)

### Lower Panel (Bright Sun fill)
Fields in this exact order, exact grouping:

1. **Email** — full width, centered placeholder "you@example.com", label "Email" shown above in small Manrope Big Stone/dark text (note: reference shows label ABOVE field here, not centered-in-field — small label caption above, placeholder text centered within the field itself)
2. **Password** — full width, same treatment, placeholder masked dots, label "Password" above
3. **Username** — full width, same treatment, placeholder "you@example.com" in reference (likely a mockup copy error — should read something like "Choose a username"; flag and use sensible placeholder text), label "Username" above
4. **First Name / Last Name** — side by side, two equal-width pill fields in one row, no visible labels above (placeholder text serves as the label, centered)
5. **Gender / Address row** — side by side, unequal proportions:
   - Left side (Gender): label "Gender" above, then a **2-row pill chip group** — "Male" and "Female" as two pills in the first row, "Prefer not to say" as a wider pill spanning beneath in the second row; selected state = solid Bright Sun-adjacent fill (use Deep Sun or a Big-Stone-on-Bright-Sun-panel-appropriate selected color — reference shows selected pills in a warm gold tone against the yellow panel, confirm exact token, likely `Deep Sun #D5B516` fill with Big Stone text for selected, Big Stone outline/no-fill for unselected)
   - Right side (Address, optional): label "Address (Optional)" above, multi-line text area matching the height of the Gender chip group, placeholder "21st Jump Street, Satellite Town" style text, Big Stone text on a Big Stone-outlined/dark input surface
6. **Date of Birth** — full width, label "Date of Birth *" above (asterisk indicates required), tappable field opens a date picker, shows selected date centered once chosen (reference shows "01-Jan-2002" as placeholder/example)
7. **Bio / About Me (optional)** — full width, taller multi-line box, label "Tell us about yourself (Optional)" above, placeholder/example text shown centered when short (per reference), but **must switch to left-aligned once real multi-line text is entered** — do not force long paragraphs to stay centered

### Page Indicator
- Two small dots beneath the form, first dot active (wider/filled), second dot inactive — matches the established onboarding dot-indicator pattern, reused here for the 2-step signup flow

### Primary CTA
- Full-width pill button, "Continue" with forward-arrow icon in a circular outline on the right, Big Stone fill, Bright Sun text, Manrope SemiBold — matches reference exactly
- Disabled/muted state until required fields are valid (Email, Password, Username, First Name, Last Name, Gender, Date of Birth — Address and Bio stay optional)

## Relevant Rules (from project Rules doc)
- GetX only: `SignupController` with `Rx` fields for each input, `RxBool isUsernameAvailable`, `RxBool isLoading`, `Rx<DateTime?> dateOfBirth`, `RxString selectedGender`
- Navigation: `Get.to()` to push the Interests screen (Step 2) on Continue tap, passing/holding the collected data in the shared controller (don't lose state between steps — use a controller that persists across both signup screens, not one scoped to just this screen)
- Feature-first folders: `features/auth/`
- Design tokens from `core/theme/` only

## Relevant Guardrails
- **Do not silently assume Option A vs B above** — flag it, get confirmation, then proceed
- **No new pub.dev dependency without approval** — date picker should use Flutter's built-in `showDatePicker`/`CupertinoDatePicker`, no new package needed
- Reuse `WavePanelBackground` from Login rather than rebuilding wave-curve logic from scratch — if the color-order reversal (Big Stone top instead of Bright Sun) isn't already parameterized in that widget, extend it to accept a color pair, don't fork a second copy of the file
- **Username uniqueness check**: query Firestore `users` collection where `username == enteredValue` — debounce this check (don't fire on every keystroke; wait ~500ms after typing stops) to avoid excessive reads
- Verify Krisha renders correctly for "CREATE ACCOUNT" — screenshot and compare against the reference before marking done
- Do not touch the Sign In screen, its controller, or its wave panel styling as part of this task

## Acceptance Criteria
- Layout matches the reference render's exact field order, grouping (First/Last Name paired, Gender/Address paired), and visual hierarchy
- Wave panel is Big Stone (top) / Bright Sun (bottom) — confirmed inverted from Login
- Profile picture upload target is tappable and opens an image source picker (gallery/camera) — actual upload-to-Storage logic can be stubbed/TODO if Firebase Storage wiring isn't part of this task's scope (confirm)
- Gender chips behave as a single-select group (selecting one deselects any other)
- Date of Birth opens a native date picker and displays the selected value correctly formatted
- Bio field starts centered (short/empty) and switches to left-aligned once the user enters wrapping text
- Continue button is disabled until all required fields are valid, and navigates to Signup Step 2 (Interests) while preserving all entered data
- No hardcoded hex/font values — everything from `core/theme/`
- No overflow/render errors at small (~360px) and large (~430px) widths

## Out of Scope
- The Interests screen (separate task/prompt)
- Actual Firebase Storage upload of the profile picture (flag if this needs to happen here vs. deferred to account-creation completion on the Interests screen)
- Sign In screen changes
- Final `FirebaseAuth` account creation call placement — dependent on the Option A/B decision above; do not implement until confirmed
