# Unfold — Design System

**Design System:** v1.0  
**Product:** Unfold  
**Platform:** Flutter / Android  
**Typography:** Krisha (Headlines / Display) + Manrope (Body / UI)  
**Primary Brand Colors:** Bright Sun (`#FCDB32`) + Big Stone (`#141D38`)

---

## 1. Visual Direction & Principles

Unfold is a social-feed application centered around photo posts, profiles, following, likes, comments, saves, search, and interest-based discovery.

The visual direction is intentionally **bold, colorful, dark, expressive, and youthful**. The interface does not rely on a white background. Big Stone and Midnight form the visual foundation, while Bright Sun becomes the recognizable brand/action color.

### Design Principles

1. **Dark by default** — create a rich, immersive environment.
2. **Bright accents, controlled usage** — color creates hierarchy rather than noise.
3. **Strong typography** — Krisha provides personality for tall display titles while Manrope handles readable UI content.
4. **Color with purpose** — accents communicate interaction categories and states.
5. **Photography remains dominant** — the interface frames user-generated images rather than competing with them.
6. **Consistency over decoration** — every color has a defined role and semantic token.

---

## 2. Brand Color Foundation

### Bright Sun — `#FCDB32` (`UColors.primary`)
Primary brand color representing energy, expression, optimism, attention, and action.

**Used for:** Primary CTAs, follow buttons, create-post action, active tab navigation, selected states, onboarding highlights.

### Big Stone — `#141D38` (`UColors.background`)
Primary visual foundation of Unfold.

**Used for:** Main feed, profile, explore, search, timeline, main screen backgrounds.

### Midnight — `#0B1024` (`UColors.backgroundDeep`)
Deeper contrast layer than Big Stone.

**Used for:** Bottom navigation bar, full-screen image viewer, modal backgrounds, deep sections.

**Background Hierarchy:** `Midnight → Big Stone → Surface (Blue Slate) → Elevated Surface (Steel Blue)`

---

## 3. Complete Color Tokens (`UColors`)

| Token | Name | HEX | Primary Role |
|---|---|---|---|
| `UColors.primary` | Bright Sun | `#FCDB32` | Brand / primary action |
| `UColors.primaryLight` | Sunlight | `#FFE66D` | Highlight / light primary |
| `UColors.primaryDark` | Deep Sun | `#D5B516` | Pressed / darker primary |
| `UColors.background` | Big Stone | `#141D38` | Main application background |
| `UColors.backgroundDeep` | Midnight | `#0B1024` | Deep background |
| `UColors.surface` | Blue Slate | `#222D49` | Cards / containers |
| `UColors.surfaceElevated` | Steel Blue | `#3A4662` | Elevated / selected surfaces |
| `UColors.border` | Dark Border | `#303A59` | Borders / dividers |
| `UColors.accentBlue` | Dusty Blue | `#7186B3` | Search / links / info |
| `UColors.accentPurple` | Muted Lavender | `#8A7BA8` | Discovery / interests |
| `UColors.accentCoral` | Warm Coral | `#C87578` | Likes / social emphasis |
| `UColors.accentGreen` | Sage | `#789B86` | Success / positive states |
| `UColors.textPrimary` | Soft White | `#F3F1E8` | Main text |
| `UColors.textSecondary` | Cool Gray | `#AEB7C9` | Supporting text |
| `UColors.textMuted` | Slate Gray | `#707B94` | Placeholder / disabled text |
| `UColors.warning` | Warm Amber | `#D39A45` | Warning / attention |
| `UColors.error` | Crimson | `#C75C64` | Errors / validation |
| `UColors.info` | Dusty Blue | `#7186B3` | Informational state |

---

## 4. Typography System (`UTextTheme`)

Unfold uses two primary typefaces plus a script accent:

### Display Typeface — Boldonse (Google Fonts)
- **Role:** Brand and display typography (bold, high-impact headlines).
- **Used for:** Hero headlines, main screen titles, section headings, large follower/stat numbers, category titles, empty-state headlines.

### UI Typeface — Manrope
- **Role:** Interface and content typography.
- **Used for:** Body text, post captions, buttons, navigation labels, input fields, comments, metadata, profile details.

### Script Accent — Caveat (Google Fonts)
- **Role:** Cursive script wordmark highlights (e.g. "Unfold").

### Recommended Type Scale

| Style | Font | Size | Weight | Usage |
|---|---|---|---|---|
| Display | Krisha | 48–64 px | Regular | Hero / onboarding |
| H1 | Krisha | 36–44 px | Regular | Main screen title |
| H2 | Krisha | 28–34 px | Regular | Section title |
| H3 | Krisha | 22–28 px | Regular | Subsection |
| Large Stat | Krisha | 40–56 px | Regular | Followers / counts |
| Body Large | Manrope | 17–18 px | Regular | Important supporting text |
| Body | Manrope | 14–16 px | Regular | Default content |
| Button | Manrope | 14–16 px | SemiBold | CTAs |
| Label | Manrope | 12–14 px | Medium | Compact labels |
| Caption | Manrope | 11–12 px | Medium | Metadata |
| Helper | Manrope | 11–12 px | Regular | Supporting information |

---

## 5. UI Component Specifications

- **Primary Button:** Fill `UColors.primary` (`#FCDB32`), Text `UColors.background` (`#141D38`), Font Manrope SemiBold, radius 12-16px.
- **Secondary Button:** Fill `UColors.surface` (`#222D49`), Border `UColors.border` (`#303A59`), Text `UColors.textPrimary` (`#F3F1E8`).
- **Cards & Containers:** Fill `UColors.surface` (`#222D49`), Elevated fill `UColors.surfaceElevated` (`#3A4662`), radius 16-20px.
- **Bottom Navigation:** Background `UColors.backgroundDeep` (`#0B1024`), Active item `UColors.primary` (`#FCDB32`), Inactive item `UColors.textMuted` (`#707B94`).
- **Inputs:** Fill `UColors.surface` (`#222D49`), Border `UColors.border` (`#303A59`), Focused Border `UColors.primary` (`#FCDB32`), Text `UColors.textPrimary`.
