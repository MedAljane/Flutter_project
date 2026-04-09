import 'package:firstapp/providers/user_provider.dart';
import 'package:firstapp/Screens/personal_info_screen.dart';
import 'package:firstapp/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final hPad = MediaQuery.of(context).size.width * 0.052;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top bar ───────────────────────────────────────────────────
              Row(
                children: [
                  Text(
                    'Profile',
                    style: GoogleFonts.montserrat(
                      color: AppColors.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // ── Avatar card ───────────────────────────────────────────────
              Center(
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor:
                              const Color.fromRGBO(46, 204, 113, 0.15),
                          child: Text(
                            user.avatarInitials,
                            style: GoogleFonts.montserrat(
                              color: AppColors.neonGreen,
                              fontWeight: FontWeight.w800,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      user.name,
                      style: GoogleFonts.montserrat(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user.email,
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // ── Stats row ─────────────────────────────────────────────────
              Row(
                children: [
                  _StatChip(label: 'Matches', value: '24'),
                  const SizedBox(width: 12),
                  _StatChip(label: 'Friends', value: '18'),
                  const SizedBox(width: 12),
                  _StatChip(label: 'Courts', value: '7'),
                ],
              ),
              const SizedBox(height: 28),

              // ── Personal Info section ─────────────────────────────────────
              _SectionHeader(label: 'Personal Info'),
              const SizedBox(height: 14),
              _ActionTile(
                icon: FontAwesomeIcons.user,
                label: 'Personal Information',
                subtitle: user.name,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PersonalInfoScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // ── Account Actions section ───────────────────────────────────
              _SectionHeader(label: 'Account'),
              const SizedBox(height: 14),
              _ActionTile(
                icon: FontAwesomeIcons.lock,
                label: 'Change Password',
                onTap: () {},
              ),
              const SizedBox(height: 10),
              _ActionTile(
                icon: FontAwesomeIcons.bell,
                label: 'Notification Settings',
                onTap: () {},
              ),
              const SizedBox(height: 10),
              _ActionTile(
                icon: FontAwesomeIcons.shieldHalved,
                label: 'Privacy & Security',
                onTap: () {},
              ),
              const SizedBox(height: 10),
              _ActionTile(
                icon: FontAwesomeIcons.rightFromBracket,
                label: 'Sign Out',
                destructive: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Sub-widgets ──────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.montserrat(
        color: AppColors.textPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF282828)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.montserrat(
                color: AppColors.neonGreen,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                color: AppColors.textSecondary,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.subtitle,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? Colors.redAccent : AppColors.textPrimary;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Row(
            children: [
              FaIcon(icon, color: color, size: 15),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              FaIcon(FontAwesomeIcons.chevronRight,
                  color: AppColors.textSecondary, size: 11),
            ],
          ),
        ),
      ),
    );
  }
}
