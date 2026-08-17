# Unfold — AI Guardrails

These rules apply to any AI coding agent (e.g. Antigravity) working on this project.

## 1. Actions the Agent Should Never Take Unprompted

- **Never add a new dependency/package** to `pubspec.yaml` without explicit approval — including `url_launcher` or utility packages. Ask first, name the package and why it's needed.
- **Never touch Firebase Auth flows** (signup, login, password reset, Google Sign-In) beyond the specific task requested — auth bugs are high-risk and should be scoped narrowly.
- **Never modify Firestore security rules** without flagging exactly what changed and why — security rules are a common source of silent data-exposure bugs.
- **Never change locked design tokens** — colors (`UColors`), font choices (`Krisha` & `Manrope`), corner radius values — as defined in `02_Design_System.md` and `Unfold_Colors_and_Typography.md`. If a screen seems to need a new color/style, flag it as a question rather than inventing one.
- **Never introduce a second state-management pattern** (Provider, Bloc, plain `setState` alongside GetX) — GetX is locked per `04_Rules.md`.
- **Never fabricate Firestore field names or collection structures** that aren't defined in the data model — if a needed field isn't specified, ask rather than guessing a name.
- **Never delete or overwrite existing working code** to "clean up" or "simplify" without being asked — especially in files the user is actively learning from.
- **Never fabricate tool/package/API names** — verify against actual documentation or the project's own defined constants (`UColors`, `USizes`, `UImages`, `UTexts`).

## 2. Escalation Rule

The agent stops and asks instead of guessing when:
- A requested feature isn't in the PRD's in-scope list (could be scope creep, or could be a legitimate addition — check with the user either way)
- A data model decision is genuinely ambiguous and affects future screens (e.g., the open questions in `03_Memory_Context.md` — comment structure, saved-posts structure)
- Implementing something would require touching more than one feature folder — that's a sign the task might need to be broken down further
- The interests list, username-uniqueness UX, or other flagged open questions haven't been resolved yet but are needed for the current task

## 3. Scope Boundary

For any single task/prompt, the agent should stay within:
- The specific feature folder(s) named in the task (e.g., a "build the feed screen" task touches `features/feed/` and reads from `data/services/`, `data/models/` — it does not touch `features/profile/`)
- `core/` or `utils/` files only when the task explicitly involves shared widgets, theme, or constants
- No cross-feature refactors "while I'm in here" — flag the improvement, don't make it unprompted
