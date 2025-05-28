import 'dart:convert';
import 'package:http/http.dart' as http;

class FaceCompareService {
  // مفاتيح Face++ API (تأكد من تغييرها إذا كانت حساسة)
  static const String _apiKey = 'tvPk4-K5HoBeEJXJVmddBfEz0yqjDRhD';
  static const String _apiSecret = 'eWcZiBRYu47Madtevtzhik2R6H-z0j0r';

  /// تقارن بين صورتين بصيغة base64 وترجع نسبة التطابق (confidence)
  static Future<double?> compareFaces(String image1Base64, String image2Base64) async {
    const String url = 'https://api-us.faceplusplus.com/facepp/v3/compare';

    final response = await http.post(
      Uri.parse(url),
      body: {
        'api_key': _apiKey,
        'api_secret': _apiSecret,
        'image_base64_1': image1Base64,
        'image_base64_2': image2Base64,
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json['confidence']; // ← نسبة التطابق من 0 إلى 100
    } else {
      print('❌ Face++ Error: ${response.body}');
      return null;
    }
  }
}
