import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme/app_theme.dart';
import 'core/storage/settings.dart';
import 'core/extensions/manager.dart';
import 'features/browser/browser_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final settingsManager = SettingsManager(prefs);

  final extensionManager = ExtensionManager();
  await extensionManager.loadExtensions();

  runApp(
    MultiProvider(
      providers: [
        Provider<SettingsManager>.value(value: settingsManager),
        Provider<ExtensionManager>.value(value: extensionManager),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsManager>(context);

    return MaterialApp(
      title: 'Fountain Surf',
      theme: getTheme(settings.getTheme()),
      home: BrowserScreen(),
    );
  }
}
