// lib/features/browser/browser_screen.dart
class BrowserScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<SettingsManager>(context).getTheme();

    return Scaffold(
      appBar: CustomAppBar(),
      body: Consumer<ExtensionManager>(
        builder: (_, extManager, __) => InAppWebView(
          initialUrlRequest: URLRequest(url: Uri.parse('https://fountainsearch.com')),
          onWebViewCreated: (controller) {
            // Inject extensions
            controller.evaluateJavascript(source: extManager.injectExtensionScripts());
            setupExtensionAPI(controller);
          },
        ),
      ),
      bottomNavigationBar: BottomNavBar(),
    );
  }
}