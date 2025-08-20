import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:cryptography/cryptography.dart';

class PasswordManager {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<void> savePassword(String url, String username, String password) async {
    final encryptedPass = await _encrypt(password);
    await _storage.write(key: '$url::$username', value: encryptedPass);
  }

  Future<String?> getPassword(String url, String username) async {
    final encrypted = await _storage.read(key: '$url::$username');
    return encrypted != null ? _decrypt(encrypted) : null;
  }

  Future<String> _encrypt(String data) async {
    // Use AES encryption (simplified)
    final algorithm = AesGcm.with256bits();
    final secretKey = await algorithm.newSecretKey();
    final encrypted = await algorithm.encrypt(
      data.codeUnits,
      secretKey: secretKey,
    );
    return base64.encode(encrypted.nonce) + '|' + base64.encode(encrypted.cipherText);
  }

  Future<String> _decrypt(String encrypted) async {
    // Decryption logic
    final parts = encrypted.split('|');
    final nonce = base64.decode(parts[0]);
    final cipherText = base64.decode(parts[1]);
    final algorithm = AesGcm.with256bits();
    final secretKey = await algorithm.newSecretKey();
    final decrypted = await algorithm.decrypt(
      SecretBox(cipherText, nonce: nonce),
      secretKey: secretKey,
    );
    return String.fromCharCodes(decrypted);
  }
}