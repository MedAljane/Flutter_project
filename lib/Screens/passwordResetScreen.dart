import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class passwordResetScreen extends StatefulWidget {
  const passwordResetScreen({super.key});

  @override
  State<passwordResetScreen> createState() => _passwordResetScreenState();
}

class _passwordResetScreenState extends State<passwordResetScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF122553),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),

              // Back to Login
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Text(
                  '← Back to Login',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: const Color(0xFF2ECC71),
                  ),
                ),
              ),
              const SizedBox(height: 156),

              // Lock icon
              Center(
                child: Container(
                  width: 64,
                  height: 64,
                  child: const Icon(
                    Icons.lock_open_rounded,
                    color:  Color(0xFF2ECC71),
                    size: 64,
                  ),
                ),
              ),
              const SizedBox(height: 13),

              // Subtitle
              Center(
                child: Text(
                  'Enter your email below\nand we\'ll send you a reset link.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: Colors.white,
                    height: 1.22,
                  ),
                ),
              ),
              const SizedBox(height: 55),

              // Email label
              Text(
                'Email Address',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.4),
                ),
              ),
              const SizedBox(height: 4),

              // Email field
              Container(
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0x401E1E1E),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textAlignVertical: TextAlignVertical.center,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                  decoration: InputDecoration(
                    hintText: 'username@mail.com',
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
              ),
              const SizedBox(height: 20),

              // Send button
              GestureDetector(
                onTap: () {},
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
                    'SEND',
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Colors.black.withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
