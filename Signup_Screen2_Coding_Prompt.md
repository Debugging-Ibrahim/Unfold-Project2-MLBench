# Unfold — Coding Agent Prompt: Signup Screen 2 — Interests

## Context
Unfold is a Flutter/Android social-feed app, built manually as a 10-day internship sprint using GetX + feature-first folders + full Firebase backend. This is **Signup Step 2 of 2**, reached from Screen 1 (Profile Details) via Continue. Must visually match the approved reference render exactly.

## Task
Build the Signup Interests screen (`features/auth/screens/signup_interests_screen.dart`) matching the reference: single-panel Big Stone background, back-navigation to Step 1, "PICK YOUR INTERESTS" Krisha headline, live selection counter, an uneven masonry grid of interest tiles, page indicator (step 2 of 2), and a "Unfold" button that completes signup.

## Exact Layout Spec (top to bottom, matching reference)

### Top Row
- Top-left: Unfold logo mark (small, same badge style as Screen 1), functions as a back button OR a separate small back-chevron sits beside/near it — reference shows a "‹ Profile Details" label near the top-right, suggesting the back affordance is a labeled link back to Step 1, not just an icon. Implement as a tappable "‹ Profile Details" text link, Manrope, Cool Gray, top-right area, navigating back to Screen 1 with previously entered data preserved.
- Top-right, below the back link: selection counter pill, e.g. "0 of 5 selected", small rounded badge, Blue Slate fill, Manrope text — updates live as the user selects/deselects tiles

### Headline
- "PICK YOUR INTERESTS", Krisha, large (~28–32px), Soft White, two lines, left-aligned
- Beneath it: "Choose exactly 5 to personalize your feed.", Manrope, Cool Gray, small

### Masonry Interest Grid
- Uneven tile grid — tiles vary in width (some ~48% width, some wider ~60%+) creating the staggered masonry look shown in the reference, arranged in loosely aligned rows rather than a strict uniform grid
- Each tile: rounded corners (16px), icon + label pair — small emoji or icon on the left, Manrope label text on the right, single row layout within each tile (not stacked)
- **Unselected state:** Blue Slate (`#222D49`) fill, Soft White text/icon
- **Selected state:** Bright Sun (`#FCDB32`) fill, Big Stone text/icon — reference shows this exact treatment on "Art" and one other tile in the example state
- Reference shows these example interests (use as the predefined list unless a different final list has been established — flag if this needs to be reconciled with the "open question" predefined list from the project Memory doc): Photography, Music, Travel, Art, Fitness, Food & Cooking, Gaming, Technology, Nature, Pets, Movies & TV, Books, Sports, Dance, Yoga, Architecture, Science, Comedy, Wellness, Fashion
- Grid should be scrollable if the full interest list doesn't fit in one viewport — confirm whether reference intends a fixed single-screen grid (interests list kept short enough to fit) or a scrollable list; the shown list (20 items) likely requires scroll on smaller devices, build it scrollable to be safe

### Selection Logic
- Tapping an unselected tile selects it (Blue Slate → Bright Sun) and increments the counter
- Tapping a selected tile deselects it and decrements the counter
- Once 5 are selected, all remaining unselected tiles become non-interactive and visually dimmed (~50% opacity) until the user deselects one — do not allow a 6th selection
- Counter badge updates live: "0 of 5 selected" → "3 of 5 selected" → "5 of 5 selected"

### Page Indicator
- Two dots, second one active — mirrors Screen 1's indicator, confirms step 2 of 2

### Primary CTA
- Full-width pill button labeled **"Unfold"** (per reference — this is the final signup-completion action, distinct copy from a generic "Finish"), Bright Sun fill, Big Stone text, forward-arrow icon in circular outline, Manrope SemiBold
- Disabled/muted until exactly 5 interests are selected
- On tap: finalizes signup — writes the complete user profile (from Screen 1 + selected interests) to Firestore, completes any pending Firebase Auth account creation if not already done on Screen 1, then navigates into the main app shell

## Relevant Rules (from project Rules doc)
- GetX only: extend the shared `SignupController` from Screen 1 (don't create a separate disconnected controller) with `RxList<String> selectedInterests`
- Navigation: `Get.back()` for the "‹ Profile Details" link (preserves Screen 1's entered state since it's held in the shared controller, not screen-local state); `Get.offAll()` into the main app shell on successful "Unfold" completion
- Feature-first folders: `features/auth/`
- Design tokens from `core/theme/` only
- Interests list should be defined once as a constant (e.g. `core/constants/interests.dart`) per the existing "don't hardcode the interests list in multiple places" rule — not inline in this widget

## Relevant Guardrails
- **Confirm the final interests list** against the Memory doc's flagged open question before hardcoding the 20 shown in the reference — if a different list was already decided elsewhere, use that instead and flag the discrepancy
- **No new pub.dev dependency** — masonry/staggered grid layout should use Flutter's built-in `Wrap`, a custom `Flow`/`CustomMultiChildLayout`, or manually alternating tile widths in a `Column` of `Row`s; if a genuinely uneven masonry proves hard without a package, flag `flutter_staggered_grid_view` as a proposal rather than adding it silently
- Do not touch Screen 1's fields, controller structure (beyond the additive `selectedInterests` field), or wave panel — this screen is intentionally single-panel Big Stone, not a continuation of the wave pattern
- **This is the final signup step that writes to Firestore and (depending on Screen 1's Option A/B resolution) may finalize the Firebase Auth account** — confirm the exact write payload/field names against the signup data model before implementing; do not invent field names
- Verify Krisha renders correctly for "PICK YOUR INTERESTS" — screenshot and compare against reference

## Acceptance Criteria
- Masonry grid renders with visibly uneven tile widths, matching the staggered look in the reference (not a uniform grid)
- Selection/deselection works correctly, counter updates live, 5-max constraint enforced with dimmed disabled state on excess tiles
- "‹ Profile Details" back link returns to Screen 1 with all previously entered data intact
- "Unfold" button disabled until exactly 5 selected, and on tap successfully writes the complete signup payload to Firestore and navigates into the main app
- Page indicator shows step 2 of 2 correctly
- Interests list sourced from a single shared constant, not hardcoded inline
- No hardcoded hex/font values — everything from `core/theme/`
- No overflow/render errors at small (~360px) and large (~430px) widths; grid scrolls cleanly if content exceeds viewport height

## Out of Scope
- Screen 1 (Profile Details) — separate task, already built
- Building the main app shell/navbar this screen navigates to on completion — assume it exists or is stubbed
- Deciding the final canonical interests list if it conflicts with what's already been decided elsewhere — flag and pause rather than resolving unilaterally
- Adding `flutter_staggered_grid_view` or any other package without first attempting a built-in-widgets approach and getting approval if that proves insufficient
