import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../service/face_compare_service.dart';
import 'log_out.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';

class FaceLoginPage extends StatefulWidget {
  const FaceLoginPage({super.key});

  @override
  State<FaceLoginPage> createState() => _FaceLoginPageState();
}

class _FaceLoginPageState extends State<FaceLoginPage> {
  final ImagePicker _picker = ImagePicker();
  final AudioPlayer _player = AudioPlayer();

  Future<void> _checkAndPickImage() async {
    final status = await Permission.camera.request();

    if (!status.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم رفض صلاحية الكاميرا")),
      );
      return;
    }

    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("لم يتم التقاط صورة.")),
      );
      return;
    }

    await _compareFace(File(pickedFile.path));
  }

  Future<void> _compareFace(File newImage) async {
    final user = Supabase.instance.client.auth.currentUser;
    final faceUrl = user?.userMetadata?['face_url'];

    if (faceUrl == null) {
      await _playSound('assets/sounds/failure.mp3');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("لا يوجد صورة محفوظة للمستخدم.")),
      );
      return;
    }

    try {
      final response = await http.get(Uri.parse(faceUrl));
      final image1Base64 = base64Encode(response.bodyBytes);
      final image2Base64 = base64Encode(await newImage.readAsBytes());

      final confidence = await FaceCompareService.compareFaces(
          image1Base64, image2Base64);

      if (confidence != null && confidence >= 80) {
        await _playSound('assets/sounds/success.mp3');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("✅ تم التحقق بنجاح: $confidence%")),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LogoutPage()),
        );
      } else {
        await _playSound('assets/sounds/failure.mp3');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "❌ فشل التحقق. النسبة: ${confidence?.toStringAsFixed(2) ?? '0'}%",
            ),
          ),
        );
      }
    } catch (e) {
      await _playSound('assets/sounds/failure.mp3');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("حدث خطأ أثناء المقارنة: $e")),
      );
    }
  }

  Future<void> _playSound(String assetPath) async {
    try {
      await _player.setAsset(assetPath);
      await _player.play();
    } catch (e) {
      print("خطأ في تشغيل الصوت: $e");
    }
  }

  @override
  void dispose() {
    _player.dispose(); // مهم لتجنب تسريب الموارد
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تسجيل الدخول بالوجه")),
      body: Center(
        child: ElevatedButton(
          onPressed: _checkAndPickImage,
          child: const Text("التقاط صورة باستخدام الكاميرا"),
        ),
      ),
    );
  }
}
