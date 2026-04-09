import 'package:firstapp/Screens/main_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firstapp/Screens/signupScreen.dart';
import 'package:firstapp/Screens/passwordResetScreen.dart';

class loginScreen extends StatefulWidget {
  const loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  bool _obscurePassword = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF122553),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 53),

              // Logo
              Center(
                child: Image.asset(
                  'assets/arena_logo_1.png',
                  width: 210,
                  height: 210,
                  fit: BoxFit.contain,
                ),
              ),

              // Title
              Text(
                'Welcome Back!',
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w700,
                  fontSize: 32,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 39),

              // Email
              _label('Email Address'),
              const SizedBox(height: 4),
              _inputField(
                controller: _emailController,
                hint: 'username@mail.com',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 13),

              // Password
              _label('Password'),
              const SizedBox(height: 4),
              _passwordField(),
              const SizedBox(height: 10),

              // Forgot password
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const passwordResetScreen(),
                    ),
                  ),
                  child: Text(
                    'Forgot Password?',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: const Color(0xFF2ECC71),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Login button
              _greenButton(
                label: 'LOGIN',
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainShell(),
                  ),
                ),
              ),
              const SizedBox(height: 19),

              // Sign up link
              Center(
                child: Text.rich(
                  TextSpan(
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: const Color(0xFFA1A1A1),
                    ),
                    children: [
                      const TextSpan(text: "Don't have an account yet?\n"),
                      TextSpan(
                        text: 'Sign Up',
                        style: const TextStyle(color: Color(0xFF2ECC71)),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const signupScreen(),
                                ),
                              ),
                      ),
                      const TextSpan(text: ' now!'),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: Colors.white.withValues(alpha: 0.4),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
  }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0x401E1E1E),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        textAlignVertical: TextAlignVertical.center,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w700,
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.4),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.4),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 18),
          isCollapsed: true,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _passwordField() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0x401E1E1E),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _passwordController,
        obscureText: _obscurePassword,
        textAlignVertical: TextAlignVertical.center,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w700,
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.4),
        ),
        decoration: InputDecoration(
          hintText: '············',
          hintStyle: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.4),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 17),
          isCollapsed: true,
          border: InputBorder.none,
          suffixIcon: GestureDetector(
            onTap: () => setState(() => _obscurePassword = !_obscurePassword),
            child: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }

  Widget _greenButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF2ECC71),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x402ECC71),
              blurRadius: 15,
              offset: Offset(0, 4),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: Colors.black.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
