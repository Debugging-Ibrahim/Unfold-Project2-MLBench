# Unfold — Starter Folder Structure

> **Project Package:** `unfold`  
> **Prefix:** `U` (`UColors`, `USizes`, `UImages`, `UTexts`, `UValidator`, `UDeviceUtils`, `UFormatter`, `UHelperFunctions`, `UAppTheme`, `UTextTheme`, `UShadowStyle`, `USpacesStyle`)

---

```
unfold/
│
├── assets/
│   ├── fonts/                              # Krisha & Manrope font files
│   ├── icons/                              # App icons
│   ├── images/                             # Image assets & Animations/
│   └── logos/                              # Light + dark app logos
│
├── lib/
│   ├── main.dart                           # Entry point — storage init & GetMaterialApp
│   ├── app.dart                            # GetMaterialApp — theme, home screen
│   ├── navigation_menu.dart                # Bottom nav bar (5 tabs: Feed, Explore, Post, Timeline, Profile)
│   │
│   ├── bindings/                           # GetX initial bindings
│   ├── localization/                       # Translation files
│   │
│   ├── data/                               # Data layer
│   │   ├── repositories/                   #   Repository pattern classes
│   │   └── services/                       #   Firebase Auth, Firestore, Storage services
│   │
│   ├── common/                             # Shared across ALL features
│   │   ├── styles/                         #   UShadowStyle, USpacesStyle
│   │   └── widgets/                        #   Reusable U-prefixed widgets
│   │
│   ├── features/                           # Feature-first modules
│   │   ├── onboarding/
│   │   ├── auth/
│   │   ├── feed/
│   │   ├── search/
│   │   ├── post/
│   │   ├── timeline/
│   │   └── profile/
│   │
│   └── utils/                              # Utility layer (U-prefixed)
│       ├── constants/
│       │   ├── api_constants.dart           #   APIConstants
│       │   ├── colors.dart                  #   UColors (Big Stone, Midnight, Bright Sun, etc.)
│       │   ├── enums.dart                   #   Global enums
│       │   ├── image_strings.dart           #   UImages
│       │   ├── sizes.dart                   #   USizes
│       │   └── textStrings.dart             #   UTexts
│       │
│       ├── device/
│       │   └── device_utility.dart          #   UDeviceUtils (no url_launcher)
│       │
│       ├── formatters/
│       │   └── formatter.dart               #   UFormatter
│       │
│       ├── helpers/
│       │   ├── helper_funtions.dart          #   UHelperFunctions
│       │   └── pricing_calculator.dart       #   UPricingCalculator
│       │
│       ├── http/
│       │   └── http_client.dart             #   UHttpHelper
│       │
│       ├── local_storage/
│       │   └── storage_utillity.dart        #   ULocalStorage
│       │
│       ├── logging/
│       │   └── loggers.dart                 #   ULoggerHelper
│       │
│       ├── theme/
│       │   ├── theme.dart                   #   UAppTheme — lightTheme + darkTheme
│       │   └── custom/                      #   U-prefixed widget themes
│       │
│       └── validators/
│           └── validators.dart              #   UValidator
│
├── pubspec.yaml                             # Dependencies & asset registration
└── analysis_options.yaml                    # Lint rules
```

---

## Starter Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management & Storage
  get: ^4.7.3
  get_storage: ^2.1.1

  # Utility & Network
  http: ^1.6.0
  intl: ^0.20.2
  logger: ^2.6.2
  lottie: ^3.3.2

  # Icons
  cupertino_icons: ^1.0.8
  iconsax: ^0.0.8
```
