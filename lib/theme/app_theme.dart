// lib/theme/app_theme.dart
enum AppTheme { light, dark, black }

ThemeData getTheme(AppTheme theme) {
  switch (theme) {
    case AppTheme.light:
      return _lightTheme;
    case AppTheme.dark:
      return _darkTheme;
    case AppTheme.black:
      return _blackTheme;
  }
}

final _lightTheme = ThemeData(
  colorScheme: ColorScheme.light(
    primary: Colors.purple[800]!,
    secondary: Colors.red[600]!,
  ),
);

final _darkTheme = ThemeData(
  colorScheme: ColorScheme.dark(
    primary: Colors.purple[300]!,
    secondary: Colors.red[400]!,
  ),
);

final _blackTheme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: Colors.black,
  colorScheme: ColorScheme.dark(
    primary: Colors.purple[300]!,
    secondary: Colors.red[400]!,
    surface: Colors.black,
  ),
);