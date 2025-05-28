import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'sign_up.dart';
import 'log_out.dart';
import 'face_login_screen.dart'; // ← تسجيل الدخول بالوجه

class SignInFive extends StatefulWidget {
  const SignInFive({Key? key}) : super(key: key);

  @override
  State<SignInFive> createState() => _SignInFiveState();
}

class _SignInFiveState extends State<SignInFive> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF21899C),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo and title
              SvgPicture.asset('assets/images/logo2.png', height: size.height / 8),
              const SizedBox(height: 16),
              Text(
                'LOGIN PAGE',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // Email input
              emailTextField(),
              const SizedBox(height: 16),

              // Password input
              passwordTextField(),
              const SizedBox(height: 16),

              // Login button
              signInButton(),
              const SizedBox(height: 12),

              // تسجيل الدخول بالوجه
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FaceLoginPage()),
                  );
                },
                child: const Text(
                  "Login with Face",
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 16),

              // رابط التسجيل
              buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget emailTextField() {
    return TextField(
      controller: emailController,
      decoration: InputDecoration(
        hintText: 'Email',
        filled: true,
        fillColor: Colors.white24,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hintStyle: const TextStyle(color: Colors.white70),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }

  Widget passwordTextField() {
    return TextField(
      controller: passController,
      obscureText: true,
      decoration: InputDecoration(
        hintText: 'Password',
        filled: true,
        fillColor: Colors.white24,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hintStyle: const TextStyle(color: Colors.white70),
      ),
      style: const TextStyle(color: Colors.white),
    );
  }

  Widget signInButton() {
    return ElevatedButton(
      onPressed: () async {
        final email = emailController.text.trim();
        final password = passController.text.trim();

        try {
          final response = await Supabase.instance.client.auth.signInWithPassword(
            email: email,
            password: password,
          );

          if (response.session != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("✅ Logged in successfully")),
            );
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LogoutPage()),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("❌ Login failed. Try again.")),
            );
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("⚠️ Login error: $e")),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF56B3F),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: const Text(
        'Sign In',
        style: TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  Widget buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don't have an account? ",
            style: TextStyle(color: Colors.white)),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SignInFour()),
            );
          },
          child: const Text(
            'Sign up',
            style: TextStyle(
              color: Color(0xFFF9CA58),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
