# Unfold — Colors & Typography

**Design System:** v1.0  
**Product:** Unfold  
**Platform:** Flutter / Android  
**Typography:** Krisha + Manrope  
**Primary Brand Colors:** Bright Sun + Big Stone

---

## 1. Design Direction

Unfold is a social-feed application centered around photo posts, profiles, following, likes, comments, saves, search, and interest-based discovery.

The visual direction is intentionally **bold, colorful, dark, expressive, and youthful**. The interface should not rely on a white background. Big Stone and Midnight form the visual foundation, while Bright Sun becomes the recognizable brand/action color.

The product scope includes a personalized feed, search/explore, photo posting, timelines, profiles, saved posts, likes, comments, and follows. These are the core interactions the visual system should support.

## Design Principles

1. **Dark by default** — create a rich, immersive environment.
2. **Bright accents, controlled usage** — color creates hierarchy rather than noise.
3. **Strong typography** — Krisha provides personality while Manrope handles readable UI content.
4. **Color with purpose** — accents communicate interaction categories and states.
5. **Photography remains important** — the interface should frame user-generated images rather than compete with them.
6. **Consistency over decoration** — every color should have a defined role.

---

# 2. Brand Color Foundation

## Bright Sun — `#FCDB32`

Bright Sun is the primary brand color.

**Represents:** energy, expression, optimism, attention, and action.

**Recommended uses:**
- Primary CTA buttons
- Follow buttons
- Create-post action
- Active navigation indicators
- Important statistics
- Selected states
- Onboarding highlights
- Key words in promotional typography
- Important interactive elements

Do not use Bright Sun as the general page background. Large areas of saturated yellow can become exhausting and reduce the impact of the brand color.

---

## Big Stone — `#141D38`

Big Stone is the primary visual foundation of Unfold.

**Recommended uses:**
- Main feed
- Profile
- Explore
- Search
- Timeline
- Main screen backgrounds
- Large navigation areas

Big Stone should occupy most of the visual environment.

---

## Midnight — `#0B1024`

Midnight provides deeper contrast than Big Stone.

**Recommended uses:**
- Bottom navigation
- Full-screen image viewer
- Modal backgrounds
- Image overlays
- Deep sections
- High-contrast navigation areas

The background hierarchy is:

**Midnight → Big Stone → Surface → Elevated Surface**

---

# 3. Complete Color Palette

## Core Brand

| Token | Name | HEX | Primary Role |
|---|---|---|---|
| `color.primary` | Bright Sun | `#FCDB32` | Brand / primary action |
| `color.primaryLight` | Sunlight | `#FFE66D` | Highlight / light primary |
| `color.primaryDark` | Deep Sun | `#D5B516` | Pressed / darker primary |
| `color.background` | Big Stone | `#141D38` | Main application background |
| `color.backgroundDeep` | Midnight | `#0B1024` | Deep background |

## Surface Colors

| Token | Name | HEX | Role |
|---|---|---|---|
| `color.surface` | Blue Slate | `#222D49` | Cards / containers |
| `color.surfaceElevated` | Steel Blue | `#3A4662` | Elevated / selected surfaces |
| `color.border` | Dark Border | `#303A59` | Borders / dividers |

## Accent Colors

| Token | Name | HEX | Role |
|---|---|---|---|
| `color.accentBlue` | Dusty Blue | `#7186B3` | Search / links / information |
| `color.accentPurple` | Muted Lavender | `#8A7BA8` | Discovery / interests |
| `color.accentCoral` | Warm Coral | `#C87578` | Likes / social emphasis |
| `color.accentGreen` | Sage | `#789B86` | Success / positive states |

## Text Colors

| Token | Name | HEX | Role |
|---|---|---|---|
| `color.textPrimary` | Soft White | `#F3F1E8` | Main text |
| `color.textSecondary` | Cool Gray | `#AEB7C9` | Supporting text |
| `color.textMuted` | Slate Gray | `#707B94` | Placeholder / disabled text |

---

# 4. Color Hierarchy

Do not give every color equal visual weight.

| Layer | Approx. Usage |
|---|---:|
| Big Stone / Midnight | 70–80% |
| Surface colors | 10–15% |
| Bright Sun | 5–10% |
| Accent colors | 5% or less |

These are visual guidelines rather than strict implementation requirements.

### Priority

1. **Big Stone / Midnight** — create the environment.
2. **Bright Sun** — create recognition and action.
3. **Surface colors** — create hierarchy and separation.
4. **Accent colors** — add personality and secondary meaning.

---

# 5. Accent Color Semantics

## Dusty Blue — `#7186B3`

Use for:
- Search-related UI
- Links
- Informational content
- Secondary interactive states
- Neutral discovery elements

Keep Dusty Blue subtle so it does not compete with Bright Sun.

## Muted Lavender — `#8A7BA8`

Use for:
- Explore
- Interest categories
- Suggested users
- Discovery components
- Recommendation-related UI

## Warm Coral — `#C87578`

Use for:
- Likes
- Social activity
- Favorite-related interactions
- Social highlights

The muted tone keeps social interactions expressive without creating a neon palette.

## Sage — `#789B86`

Use for:
- Success
- Completed actions
- Successful profile updates
- Successful post publishing
- Positive confirmation states

---

# 6. Semantic Colors

| State | HEX | Usage |
|---|---|---|
| Success | `#789B86` | Successful actions |
| Warning | `#D39A45` | Attention / warning |
| Error | `#C75C64` | Errors / validation |
| Info | `#7186B3` | Informational messages |

Use these consistently across snackbars, validation messages, status indicators, dialogs, and confirmation states.

---

# 7. Typography System

Unfold uses two typefaces:

## Display Typeface — Krisha

**Role:** Brand and display typography.

Krisha provides the visual personality of Unfold.

### Recommended uses

- Hero headlines
- Major screen titles
- Section headings
- Large numbers
- Promotional statements
- Onboarding headlines
- Category titles
- Empty-state headlines
- Important short phrases

### Avoid using Krisha for

- Long paragraphs
- Dense descriptions
- Form fields
- Helper text
- Long captions
- Complex settings
- Large amounts of body copy

Krisha should be used where typography needs to make a visual statement.

---

## UI Typeface — Manrope

**Role:** Interface and content typography.

Manrope handles the majority of readable product content.

### Recommended uses

- Body text
- Post captions
- Buttons
- Navigation
- Labels
- Search
- Input fields
- Comments
- Profile information
- Metadata
- Error messages
- Helper text
- Settings

---

# 8. Typography Relationship

> **Krisha creates personality. Manrope creates usability.**

Example:

### Krisha
**FIND YOUR PEOPLE**

### Manrope
Share moments, discover people, and explore what matters to you.

Krisha should occupy the **short, large, high-impact** layer.

Manrope should occupy the **small, readable, information-heavy** layer.

---

# 9. Recommended Type Scale

| Style | Font | Size | Weight | Usage |
|---|---|---:|---|---|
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

If the installed Krisha font has different available weights, preserve the hierarchy using its available styles rather than forcing unavailable weights.

---

# 10. Screen Typography

## Onboarding

Use Krisha for the main statement.

**FIND YOUR PEOPLE**

Use Manrope for supporting copy and CTAs.

## Feed

Use Manrope for most feed content.

Recommended:
- Username → Manrope SemiBold
- Timestamp → Manrope Medium
- Caption → Manrope Regular
- Like/comment/save counts → Manrope Medium
- Section title → Krisha

The feed should prioritize the photograph.

## Explore

Use Krisha for the major discovery heading.

**EXPLORE**

Use Manrope for:
- Search
- Interest chips
- Usernames
- Descriptions
- Recommendation metadata

## Profile

Use Krisha for:
- Profile section title
- Large follower/following numbers
- Important profile headings

Use Manrope for:
- Username
- Bio
- Buttons
- Post counts
- Labels
- Profile details

## Create Post

Use Krisha sparingly.

**CREATE**

Use Manrope for:
- Caption field
- Upload controls
- Camera/gallery actions
- Publish button
- Helper text

---

# 11. UI Component Colors

| Component | Default | Active / Pressed | Text |
|---|---|---|---|
| Primary Button | `#FCDB32` | `#D5B516` | `#141D38` |
| Secondary Button | `#222D49` | `#3A4662` | `#F3F1E8` |
| Main Background | `#141D38` | — | `#F3F1E8` |
| Deep Background | `#0B1024` | — | `#F3F1E8` |
| Card | `#222D49` | `#3A4662` | `#F3F1E8` |
| Input | `#222D49` | `#3A4662` | `#F3F1E8` |
| Input Border | `#303A59` | `#FCDB32` | — |
| Primary Link | `#FCDB32` | `#FFE66D` | — |
| Like | `#C87578` | `#C87578` | — |
| Success | `#789B86` | — | `#F3F1E8` |

---

# 12. Navigation

The bottom navigation should use **Midnight `#0B1024`** or a visually distinct dark surface.

### Inactive

`#707B94`

### Active

`#FCDB32`

### Navigation labels

Use Manrope Medium.

Only the active state should receive the strong yellow emphasis.

---

# 13. Buttons

## Primary Button

```text
Background: #FCDB32
Text:       #141D38
Font:       Manrope SemiBold
```

Example:

**FOLLOW**

## Secondary Button

```text
Background: #222D49
Text:       #F3F1E8
Border:     #303A59
Font:       Manrope SemiBold
```

## Destructive Button

Use a dark surface with Coral rather than a giant red button:

```text
Background: #3A252F
Text:       #C75C64
```

---

# 14. Cards & Surfaces

Avoid pure black cards.

Use:

```text
App Background
#141D38

Deep Surface
#0B1024

Card
#222D49

Elevated Card
#3A4662
```

The palette should create most of the depth. Use shadows lightly.

---

# 15. Images & Photography

Unfold is image-driven, so user-generated photography should remain visually dominant.

Recommended approach:
- Dark neutral container
- Image
- Comfortable spacing
- Manrope metadata
- Small Bright Sun interactions
- Occasional Warm Coral social indicators

The UI should **frame the content rather than compete with it**.

---

# 16. Accessibility & Contrast

The dark palette requires careful text treatment.

### On Big Stone `#141D38`

- Primary text → `#F3F1E8`
- Secondary text → `#AEB7C9`
- Muted text → `#707B94`

### On Bright Sun `#FCDB32`

Use:

`#141D38`

Avoid:
- White text on Bright Sun
- Muted gray text for important information
- Bright yellow body paragraphs
- Low-contrast accent text on cards

Bright Sun should primarily be an **action/highlight color**, not a body-text color.

---

# 17. Design Tokens

Use semantic names in the Flutter codebase instead of scattering raw HEX values throughout the application.

```text
color.primary          = #FCDB32
color.primaryLight     = #FFE66D
color.primaryDark      = #D5B516

color.background       = #141D38
color.backgroundDeep   = #0B1024

color.surface          = #222D49
color.surfaceElevated  = #3A4662
color.border           = #303A59

color.accentBlue       = #7186B3
color.accentPurple     = #8A7BA8
color.accentCoral      = #C87578
color.accentGreen      = #789B86

color.textPrimary      = #F3F1E8
color.textSecondary    = #AEB7C9
color.textMuted        = #707B94

color.warning          = #D39A45
color.error            = #C75C64
color.info             = #7186B3

font.display           = Krisha
font.body              = Manrope
```

---

# 18. Final Design Formula

The Unfold visual identity follows this formula:

**BIG STONE + MIDNIGHT**  
→ establish the environment

**BRIGHT SUN**  
→ establish the brand

**KRISHA**  
→ establish personality

**MANROPE**  
→ establish usability

**DUSTY BLUE + MUTED LAVENDER + WARM CORAL + SAGE**  
→ provide controlled variety

The goal is not to make every screen colorful.

The goal is to make **color feel intentional**.

---

# 19. One-Line Brand System

> **Unfold is a dark, expressive social experience built around Big Stone depth, Bright Sun energy, Krisha personality, and Manrope clarity.**
