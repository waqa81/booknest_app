import 'package:flutter/material.dart';

import '../../controllers/auth_controller.dart';
import 'login_screen.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final AuthController controller = AuthController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Sign up',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Create account',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'Join us and discover a world of stories',
              style: TextStyle(color: Color(0xFF989898), fontSize: 12),
            ),
            const SizedBox(height: 24),
            _SignupField(
              label: 'Full name',
              hint: 'Enter your full name',
              icon: Icons.person_outline,
              textController: nameController,
              onChanged: (value) => controller.credentials.fullName = value,
            ),
            const SizedBox(height: 14),
            _SignupField(
              label: 'Email',
              hint: 'Enter your email',
              icon: Icons.email_outlined,
              textController: emailController,
              onChanged: (value) => controller.credentials.email = value,
            ),
            const SizedBox(height: 14),
            _SignupField(
              label: 'Password',
              hint: 'Enter your password',
              icon: Icons.lock_outline,
              isPassword: true,
              textController: passwordController,
              onChanged: (value) => controller.credentials.password = value,
            ),
            const SizedBox(height: 14),
            _SignupField(
              label: 'Confirm password',
              hint: 'Re-enter password',
              icon: Icons.lock_outline,
              isPassword: true,
              textController: confirmController,
              onChanged:
                  (value) => controller.credentials.confirmPassword = value,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (!controller.signup()) return;
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute<void>(builder: (_) => LoginScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6862E8),
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Sign Up'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignupField extends StatelessWidget {
  const _SignupField({
    required this.label,
    required this.hint,
    required this.icon,
    required this.textController,
    required this.onChanged,
    this.isPassword = false,
  });

  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final TextEditingController textController;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 7),
        TextField(
          controller: textController,
          onChanged: onChanged,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFFB8B8B8), fontSize: 11),
            prefixIcon: Icon(icon, size: 17, color: const Color(0xFFACACAC)),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: const BorderSide(color: Color(0xFFE8E8E8)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: const BorderSide(color: Color(0xFF6862E8)),
            ),
          ),
        ),
      ],
    );
  }
}
