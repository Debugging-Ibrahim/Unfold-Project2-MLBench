# Unfold — Memory / Context

## What This Project Is

Unfold is a Flutter social feed app — a scoped-down Instagram clone — built as a 10-working-day internship task (Day 25–34, due as an APK by August 26). The core loop: sign up, build a profile with interests, follow other users, and share image posts with captions to a feed. The explicit goal of the sprint is to reinforce Flutter/Firebase concepts by writing code manually, using AI tools mainly for planning/specs rather than implementation. Daily progress updates are expected during the build.

## Key Decisions Already Locked

- **Name: Unfold** — chosen deliberately; captures the idea of feeds/profiles/stories opening up as you scroll or tap in.
- **State management: GetX** — consistent with prior project conventions, keeps controller/binding patterns familiar.
- **Folder structure: feature-first** — feature-based separation with `core/`, `common/`, `data/`, `utils/`.
- **Naming convention: `U` prefix** — all constant, helper, utility, theme, and common classes use the `U` prefix (e.g. `UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, `UDeviceUtils`, `UFormatter`, `UHelperFunctions`, `UAppTheme`, `UTextTheme`).
- **Backend: Full Firebase stack** — Firebase Auth (Email/Password + Google Sign-In), Firestore (users, posts, follows, comments, saved posts), Firebase Storage (profile pictures, post images).
- **Platform: Android / Google Play only** — no iOS build in scope.
- **Design direction: Dark & Expressive** — Big Stone (`#141D38`) & Midnight (`#0B1024`) deep background, Bright Sun (`#FCDB32`) primary brand/CTA accent color. Krisha font for headlines/display titles, Manrope font for UI/body text.
- **Image handling: single image per post**, from gallery or camera — no multi-image carousels, no video, in v1.
- **Username uniqueness** is verified against Firestore (not just Firebase Auth) since Auth doesn't natively support username-based uniqueness checks.
- **Interests:** users select exactly 5 from a predefined list at signup; this list drives both the Explore "suggested users" logic and feed ranking.
- **No `url_launcher` package** for v1 build scope.

## Open Questions

- **Predefined interests list** — exact categories/count to be finalized before signup and explore screens are built.
- **Username uniqueness check UX** — real-time as-you-type check vs. on-submit check against Firestore.
- **Comment data model** — flat subcollection under each post vs. a top-level comments collection with postId reference.
- **Saved posts data model** — array field on user doc vs. dedicated subcollection.
- **Image compression/resizing strategy** before Storage upload.

## Cross-References

- Feature scope and what's explicitly out-of-scope → **01_PRD.md**
- Color palette, typography, component inventory → **02_Design_System.md** & **Unfold_Colors_and_Typography.md**
- Coding conventions, folder structure, done-criteria → **04_Rules.md**
- What the coding/design agent should never do unprompted → **05_AI_Guardrails.md**
