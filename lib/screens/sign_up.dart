import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../service/upload_service.dart';
import 'sign_in.dart';

class SignInFour extends StatefulWidget {
  const SignInFour({Key? key}) : super(key: key);

  @override
  State<SignInFour> createState() => _SignInFourState();
}

class _SignInFourState extends State<SignInFour> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();

  File? faceImage;
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF21899C),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
            child: Column(
              children: [
                const SizedBox(height: 40),
                SvgPicture.asset('assets/images/logo2.png', height: 100),
                const SizedBox(height: 20),
                Text(
                  'SIGN UP',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                textField("First Name", firstNameController),
                const SizedBox(height: 16),
                textField("Last Name", lastNameController),
                const SizedBox(height: 16),
                textField("Birth Date (YYYY-MM-DD)", birthDateController),
                const SizedBox(height: 16),
                textField("Email", emailController),
                const SizedBox(height: 16),
                textField("Password", passController, isPassword: true),
                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () async {
                    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
                    if (pickedFile != null) {
                      setState(() {
                        faceImage = File(pickedFile.path);
                      });
                    }
                  },
                  child: const Text("Capture Face"),
                ),
                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () async {
                    final firstName = firstNameController.text.trim();
                    final lastName = lastNameController.text.trim();
                    final birthDate = birthDateController.text.trim();
                    final email = emailController.text.trim();
                    final password = passController.text.trim();

                    if (firstName.isEmpty || lastName.isEmpty || birthDate.isEmpty || email.isEmpty || password.isEmpty || faceImage == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please fill all fields and capture face")),
                      );
                      return;
                    }

                    try {
                      final result = await Supabase.instance.client.auth.signUp(
                        email: email,
                        password: password,
                      );

                      final userId = result.user?.id;
                      if (userId == null) throw Exception("Signup failed");

                      final imageUrl = await UploadService.uploadFaceImage(faceImage!, userId);
                      if (imageUrl == null) throw Exception("Image upload failed");

                      await Supabase.instance.client.auth.updateUser(
                        UserAttributes(data: {
                          'first_name': firstName,
                          'last_name': lastName,
                          'birth_date': birthDate,
                          'face_url': imageUrl,
                        }),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Account created successfully!")),
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignInFive()),
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Error: $e")),
                      );
                    }
                  },
                  child: const Text("Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textField(String hint, TextEditingController controller, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white24,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hintStyle: const TextStyle(color: Colors.white70),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }
}
