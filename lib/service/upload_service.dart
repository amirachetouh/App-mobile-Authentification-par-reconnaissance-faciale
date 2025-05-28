import 'dart:io';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as p;
import 'package:supabase_flutter/supabase_flutter.dart';

class UploadService {
  static final _client = Supabase.instance.client;

  /// رفع صورة الوجه داخل مجلد faces/{userId}/
  static Future<String?> uploadFaceImage(File imageFile, String userId) async {
    try {
      final fileExt = p.extension(imageFile.path);
      final fileName = '${DateTime.now().millisecondsSinceEpoch}$fileExt';
      final filePath = 'faces/$userId/$fileName';

      final fileBytes = await imageFile.readAsBytes();
      final contentType = lookupMimeType(imageFile.path);

      await _client.storage.from('faces').uploadBinary(
        filePath,
        fileBytes,
        fileOptions: FileOptions(contentType: contentType),
      );

      final publicUrl = _client.storage.from('faces').getPublicUrl(filePath);
      return publicUrl;
    } catch (e) {
      print('❌ Upload failed: $e (${e.runtimeType})');
      return null;
    }
  }

  /// جلب رابط الصورة من مجلد faces/{userId}/
  static Future<String?> getFaceUrl(String userId, String fileName) async {
    final filePath = 'faces/$userId/$fileName';
    try {
      return _client.storage.from('faces').getPublicUrl(filePath);
    } catch (e) {
      print('❌ Download error: $e');
      return null;
    }
  }
}
