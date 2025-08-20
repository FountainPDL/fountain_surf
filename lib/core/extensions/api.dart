// lib/core/extensions/api.dart
void setupExtensionAPI(InAppWebViewController controller) {
  controller.addJavaScriptHandler(
    handlerName: 'extensionAPI',
    callback: (args) {
      // Handle extension messages (e.g., ad blocking, password saving)
      print("Extension message: $args");
    },
  );
}