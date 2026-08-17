import 'package:flutter/material.dart';
import 'app.dart';
import 'utils/local_storage/storage_utillity.dart';

Future<void> main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Local Storage singleton
  await ULocalStorage.init('unfold_storage');

  runApp(const App());
}
