# Complete Utility Implementations — Unfold

> **Instructions**: Each file below is located in `lib/` in your project directory. All custom tokens, themes, utilities, and helper classes use the **`U` prefix** for **Unfold**.

---

## 1. Constants

---

### `lib/utils/constants/colors.dart`

```dart
import 'package:flutter/material.dart';

class UColors {
  UColors._();

  // Core Brand Colors — matches Unfold design system
  static const Color primary = Color(0xFFFCDB32);       // Bright Sun — Brand / primary action
  static const Color primaryLight = Color(0xFFFFE66D);  // Sunlight — Highlight / light primary
  static const Color primaryDark = Color(0xFFD5B516);   // Deep Sun — Pressed / darker primary

  // Background Colors
  static const Color background = Color(0xFF141D38);    // Big Stone — Main application background
  static const Color backgroundDeep = Color(0xFF0B1024);// Midnight — Deep background / bottom nav

  // Surface Colors
  static const Color surface = Color(0xFF222D49);       // Blue Slate — Cards / containers / input fill
  static const Color surfaceElevated = Color(0xFF3A4662);// Steel Blue — Elevated / selected surfaces
  static const Color border = Color(0xFF303A59);        // Dark Border — Borders / dividers

  // Accent Colors
  static const Color accentBlue = Color(0xFF7186B3);    // Dusty Blue — Search / links / info
  static const Color accentPurple = Color(0xFF8A7BA8);  // Muted Lavender — Discovery / interests
  static const Color accentCoral = Color(0xFFC87578);   // Warm Coral — Likes / social emphasis
  static const Color accentGreen = Color(0xFF789B86);   // Sage — Success / positive states

  // Text Colors
  static const Color textPrimary = Color(0xFFF3F1E8);   // Soft White — Main text
  static const Color textSecondary = Color(0xFFAEB7C9); // Cool Gray — Supporting text
  static const Color textMuted = Color(0xFF707B94);     // Slate Gray — Placeholder / disabled text

  // Semantic Colors
  static const Color success = Color(0xFF789B86);       // Sage — Successful actions
  static const Color warning = Color(0xFFD39A45);       // Warm Amber — Attention / warning
  static const Color error = Color(0xFFC75C64);         // Crimson — Errors / validation
  static const Color info = Color(0xFF7186B3);          // Dusty Blue — Informational messages

  // Legacy / Basic compatibility aliases
  static const Color black = Color(0xFF0B1024);
  static const Color white = Color(0xFFF3F1E8);
  static const Color darkGrey = Color(0xFF707B94);
  static const Color grey = Color(0xFFAEB7C9);
  static const Color lightGrey = Color(0xFF222D49);
}
```

---

### `lib/utils/constants/sizes.dart`

```dart
class USizes {
  USizes._();

  // Padding and Margin Sizes
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  // Icons Sizes
  static const double iconXs = 12.0;
  static const double iconSm = 16.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;

  // Font Sizes
  static const double fontSizeSm = 14.0;
  static const double fontSizeMd = 16.0;
  static const double fontSizeLg = 18.0;

  // Button Sizes
  static const double buttonHeight = 18.0;
  static const double buttonRadius = 12.0;
  static const double buttonWidth = 120.0;
  static const double buttonElevation = 4.0;

  // Appbar Height
  static const double appBarHeight = 56.0;

  // Image Size
  static const double imageThumbSize = 80.0;

  // Default Spacing between sections
  static const double defaultSpace = 24.0;
  static const double spaceBtwItems = 16.0;
  static const double spaceBtwSections = 32.0;

  // BorderRadius
  static const double borderRadiusSm = 4.0;
  static const double borderRadiusMd = 8.0;
  static const double borderRadiusLg = 12.0;
  static const double borderRadiusXl = 16.0;

  // Divider Height
  static const double dividerHeight = 1.0;

  // Post / Card dimensions
  static const double productImgSize = 120.0;
  static const double productImgRadius = 16.0;
  static const double productItemHeight = 160.0;

  // Input Field
  static const double inputFieldRadius = 12.0;
  static const double spaceBtwInputFields = 16.0;

  // Card sizes
  static const double cardRadiusXs = 6.0;
  static const double cardRadiusSm = 10.0;
  static const double cardRadiusMd = 12.0;
  static const double cardRadiusLg = 16.0;
  static const double cardElevation = 2.0;

  // Image Carousel Height
  static const double imageCarouselHeight = 200.0;

  // Loading Indicator Size
  static const double loadingIndicatorSize = 36.0;

  // Grid View Spacing
  static const double gridViewSpacing = 16.0;
}
```

---

### `lib/utils/constants/image_strings.dart`

```dart
/// This class contains all image paths as string constants.
/// Register EVERY asset here — never use raw paths in widgets.

class UImages {
  UImages._();

  // App logos
  static const String darkAppLogo = 'assets/logos/app-logo-dark.png';
  static const String lightAppLogo = 'assets/logos/app-logo-light.png';

  // Social Logos
  static const String google = 'assets/logos/google-logo.png';
  static const String facebook = 'assets/logos/facebook-logo.png';

  // Profile Images
  static const String user = 'assets/images/Profile/user.png';

  // OnBoarding Images / Animations
  static const String onBoardingImage1 = 'assets/images/OnBoarding_Images/onboarding_1.json';
  static const String onBoardingImage2 = 'assets/images/OnBoarding_Images/onboarding_2.json';
  static const String onBoardingImage3 = 'assets/images/OnBoarding_Images/onboarding_3.json';

  // Verify Email Images / Animations
  static const String verifyEmailImage1 = 'assets/images/verifyEmail_Images/verify_loader.json';
  static const String verifyEmailImage2 = 'assets/images/verifyEmail_Images/success_animation.json';

  // General Animations
  static const String emailSent = 'assets/images/Animations/email_sent.json';
}
```

---

### `lib/utils/constants/textStrings.dart`

```dart
class UTexts {
  UTexts._();

  // GLOBAL Texts
  static const String submit = 'Submit';
  static const String appName = 'Unfold';
  static const String uContinue = 'Continue';
  static const String and = 'and';
  static const String done = 'Done';

  // Onboarding Texts
  static const String onBoardingTitle1 = 'FIND YOUR PEOPLE';
  static const String onBoardingTitle2 = 'SHARE YOUR MOMENTS';
  static const String onBoardingTitle3 = 'EXPLORE WHAT MATTERS';

  static const String onBoardingSubTitle1 = 'Connect with creators and friends who share your interests.';
  static const String onBoardingSubTitle2 = 'Post photos with captions and build your social feed.';
  static const String onBoardingSubTitle3 = 'Discover new feeds curated for your passion.';

  // Validation Error Messages
  static const String dateOfBirthError = 'You must be at least 18 years old.';
  static const String uEmailCannotEmpty = 'Email cannot be empty';
  static const String uInvalidEmailFormat = 'Invalid email format';
  static const String uNoRecordFound = 'No record found';

  // Login & Auth
  static const String loginTitle = 'Welcome Back';
  static const String loginSubTitle = 'Sign in to unfold your feed and catch up with friends';
  static const String firstName = 'First Name';
  static const String lastName = 'Last Name';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String newPassword = 'New Password';
  static const String username = 'Username';
  static const String phoneNumber = 'Phone Number';
  static const String rememberMe = 'Remember Me';
  static const String forgetPassword = 'Forgot Password?';
  static const String signIn = 'Sign In';
  static const String createAccount = 'Create Account';
  static const String orSignInWith = 'or sign in with';
  static const String orSignUpWith = 'or sign up with';
  static const String inAgreeTo = 'I agree to';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfUse = 'Terms of Use';
  static const String verificationCode = 'Verification Code';
  static const String resendEmail = 'Resend email';
  static const String signupTitle = "Let's create your account";
  static const String forgetPasswordTitle = 'Forgot Password';
  static const String forgetPasswordSubTitle = "Enter your email address to receive a password reset link";
}
```

---

### `lib/utils/constants/enums.dart`

```dart
/// List of ENUMS
enum TextSizes { small, medium, large }
enum PostStatus { draft, published, archived }
enum InteractionType { like, comment, save }
```

---

### `lib/utils/constants/api_constants.dart`

```dart
class APIConstants {
  APIConstants._();

  static const String uSecretAPIKey = '';
  static const String uBaseUrl = '';
}
```

---

## 2. Device Utility

### `lib/utils/device/device_utility.dart`

```dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class UDeviceUtils {
  UDeviceUtils._();

  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static Future<void> setStatusBarColor(Color color) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: color),
    );
  }

  static bool isLandscapeOrientation(BuildContext context) {
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom == 0;
  }

  static bool isPortraitOrientation(BuildContext context) {
    final viewInsets = View.of(context).viewInsets;
    return viewInsets.bottom != 0;
  }

  static void setFullScreen(bool enable) {
    SystemChrome.setEnabledSystemUIMode(
      enable ? SystemUiMode.immersiveSticky : SystemUiMode.edgeToEdge,
    );
  }

  static double getScreenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getPixelRatio() {
    return MediaQuery.of(Get.context!).devicePixelRatio;
  }

  static double getStatusBarHeight() {
    return MediaQuery.of(Get.context!).padding.top;
  }

  static double getBottomNavigationBarHeight() {
    return kBottomNavigationBarHeight;
  }

  static double getAppBarHeight() {
    return kToolbarHeight;
  }

  static double getKeyboardHeight() {
    final viewInsets = MediaQuery.of(Get.context!).viewInsets;
    return viewInsets.bottom;
  }

  static Future<bool> isKeyboardVisible() async {
    final viewInsets = View.of(Get.context!).viewInsets;
    return viewInsets.bottom > 0;
  }

  static Future<bool> isPhysicalDevice() async {
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  static void vibrate(Duration duration) {
    HapticFeedback.vibrate();
    Future.delayed(duration, () => HapticFeedback.vibrate());
  }

  static void hideStatusBar() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
  }

  static void showStatusBar() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
  }

  static Future<void> setPreferredOrientations(
    List<DeviceOrientation> orientations,
  ) async {
    await SystemChrome.setPreferredOrientations(orientations);
  }

  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static bool isIOS() => Platform.isIOS;
  static bool isAndroid() => Platform.isAndroid;
}
```

---

## 3. Formatters

### `lib/utils/formatters/formatter.dart`

```dart
import 'package:intl/intl.dart';

class UFormatter {
  UFormatter._();

  static String formatDateandTime(DateTime? date, {bool use24HourFormat = false}) {
    date ??= DateTime.now();
    final onlyDate = DateFormat('dd/MM/yyyy').format(date);
    final timeFormat = use24HourFormat ? 'HH:mm' : 'hh:mm a';
    final onlyTime = DateFormat(timeFormat).format(date);
    return '$onlyDate at $onlyTime';
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }

  static String formatePhoneNumber(String phnNmbr) {
    if (phnNmbr.length == 10) {
      return '(${phnNmbr.substring(0, 3)}) ${phnNmbr.substring(3, 6)} ${phnNmbr.substring(6)}';
    } else if (phnNmbr.length == 11) {
      return '(${phnNmbr.substring(0, 4)}) ${phnNmbr.substring(4, 7)} ${phnNmbr.substring(7)}';
    }
    return phnNmbr;
  }
}
```

---

## 4. Helper Functions

### `lib/utils/helpers/helper_funtions.dart`

```dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UHelperFunctions {
  UHelperFunctions._();

  static double getTopSafeArea(BuildContext context) {
    return MediaQuery.of(context).viewPadding.top;
  }

  static double getBottomSafeArea(BuildContext context) {
    return MediaQuery.of(context).viewPadding.bottom;
  }

  static void showSnackBar(String msg) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  static void showAlert(String title, String msg) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    } else {
      return '${text.substring(0, maxLength)}...';
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  static double screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  static double screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  static String getFormattedDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(date);
  }

  static DateTime? convertToDateTime<T>(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value.runtimeType.toString() == 'Timestamp' || (value is T)) {
      try {
        return value.toDate();
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
```

---

## 5. HTTP Client

### `lib/utils/http/http_client.dart`

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class UHttpHelper {
  UHttpHelper._();

  static const String _baseUrl = 'https://api.unfold.app';

  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint'));
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> post(String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
```

---

## 6. Local Storage

### `lib/utils/local_storage/storage_utillity.dart`

```dart
import 'package:get_storage/get_storage.dart';

class ULocalStorage {
  late final GetStorage _storage;

  static ULocalStorage? _instance;

  ULocalStorage._internal();

  factory ULocalStorage.instance() {
    _instance ??= ULocalStorage._internal();
    return _instance!;
  }

  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance = ULocalStorage._internal();
    _instance!._storage = GetStorage(bucketName);
  }

  Future<void> writeData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  Future<void> clearAll() async {
    await _storage.erase();
  }
}
```

---

## 7. Logger

### `lib/utils/logging/loggers.dart`

```dart
import 'package:logger/logger.dart';

class ULoggerHelper {
  ULoggerHelper._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(),
    level: Level.debug,
  );

  static void debug(String message) => _logger.d(message);
  static void info(String message) => _logger.i(message);
  static void warning(String message) => _logger.w(message);
  static void error(String message, [dynamic error]) {
    _logger.e(message, error: error, stackTrace: StackTrace.current);
  }
}
```

---

## 8. Validators

### `lib/utils/validators/validators.dart`

```dart
class UValidator {
  UValidator._();

  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateUserName(String? username) {
    if (username == null || username.isEmpty) {
      return 'Username is required.';
    }
    const pattern = r"^[a-zA-Z0-9_-]{3,20}$";
    final regex = RegExp(pattern);
    if (!regex.hasMatch(username)) {
      return 'Username is not valid';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }
    final emailRegExp = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid Email address.';
    }
    return null;
  }

  static String? validatePassword(String? pwd) {
    if (pwd == null || pwd.isEmpty) {
      return 'Password is required.';
    }
    if (pwd.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }
}
```

---

## 9. Theme Master & Custom Themes

### `lib/utils/theme/theme.dart`

```dart
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'custom/appbarTheme.dart';
import 'custom/bottom_sheet_theme.dart';
import 'custom/checkbox_theme.dart';
import 'custom/chipTheme.dart';
import 'custom/elevated_button_theme.dart';
import 'custom/outlinedThemeButton.dart';
import 'custom/textFieldTheme.dart';
import 'custom/text_theme.dart';

class UAppTheme {
  UAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: UColors.primary,
    fontFamily: 'Manrope',
    brightness: Brightness.light,
    textTheme: UTextTheme.lightTextTheme,
    chipTheme: UChipTheme.lightChipTheme,
    appBarTheme: UAppBarTheme.lightAppBarTheme,
    checkboxTheme: UCheckBoxTheme.lightCheckboxTheme,
    bottomSheetTheme: UBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: UElevatedButtonTheme.lightElevatedThemeButton,
    outlinedButtonTheme: UOutlinedThemeButton.lightOutlinedThemeButton,
    inputDecorationTheme: UTextFieldTheme.lightInputDecorationTheme,
    scaffoldBackgroundColor: UColors.background,
  );

  static ThemeData darktheme = ThemeData(
    useMaterial3: true,
    primaryColor: UColors.primary,
    fontFamily: 'Manrope',
    brightness: Brightness.dark,
    textTheme: UTextTheme.darkTextTheme,
    chipTheme: UChipTheme.darkChipTheme,
    appBarTheme: UAppBarTheme.darkAppBarTheme,
    checkboxTheme: UCheckBoxTheme.darkCheckboxTheme,
    bottomSheetTheme: UBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: UElevatedButtonTheme.darkElevatedThemeButton,
    outlinedButtonTheme: UOutlinedThemeButton.darkOutlinedThemeButton,
    inputDecorationTheme: UTextFieldTheme.darkInputDecorationTheme,
    scaffoldBackgroundColor: UColors.background,
  );
}
```

---

### `lib/utils/theme/custom/text_theme.dart`

```dart
import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class UTextTheme {
  UTextTheme._();

  /// Headlines — Krisha (Display / Tall Headlines)
  /// Body / UI — Manrope (Content & Controls)

  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: const TextStyle().copyWith(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Krisha', color: UColors.textPrimary),
    headlineMedium: const TextStyle().copyWith(fontSize: 24, fontWeight: FontWeight.w600, fontFamily: 'Krisha', color: UColors.textPrimary),
    headlineSmall: const TextStyle().copyWith(fontSize: 18, fontWeight: FontWeight.w600, fontFamily: 'Krisha', color: UColors.textPrimary),

    titleLarge: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Manrope', color: UColors.textPrimary),
    titleMedium: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textPrimary),
    titleSmall: const TextStyle().copyWith(fontSize: 16, fontWeight: FontWeight.w400, fontFamily: 'Manrope', color: UColors.textPrimary),

    bodyLarge: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textPrimary),
    bodyMedium: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textPrimary),
    bodySmall: const TextStyle().copyWith(fontSize: 14, fontWeight: FontWeight.w500, fontFamily: 'Manrope', color: UColors.textSecondary),

    labelLarge: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textPrimary),
    labelMedium: const TextStyle().copyWith(fontSize: 12, fontWeight: FontWeight.normal, fontFamily: 'Manrope', color: UColors.textMuted),
  );

  static TextTheme darkTextTheme = lightTextTheme;
}
```
