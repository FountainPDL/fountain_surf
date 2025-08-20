// lib/core/extensions/manager.dart
class ExtensionManager {
  final List<BrowserExtension> _extensions = [];

  Future<void> loadExtensions() async {
    // Load from assets or user storage
    _extensions.add(
      BrowserExtension(
        name: "Ad Blocker",
        enabled: true,
        script: await rootBundle.loadString('assets/extensions/adblock.js'),
      ),
    );
  }

  String injectExtensionScripts() {
    return _extensions.where((e) => e.enabled).map((e) => e.script).join('\n');
  }
}