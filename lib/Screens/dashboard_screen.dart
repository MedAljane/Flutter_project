import 'package:firstapp/providers/user_provider.dart';
import 'package:firstapp/theme/app_colors.dart';
import 'package:firstapp/widgets/ai_hero_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// ─── Data Models ─────────────────────────────────────────────────────────────

class _CourtModel {
  const _CourtModel({
    required this.name,
    required this.distance,
    required this.rating,
    required this.reviewCount,
    required this.accentColor,
    required this.imageUrl,
  });

  final String name;
  final String distance;
  final double rating;
  final int reviewCount;
  final Color accentColor;
  final String imageUrl;
}

class _MatchModel {
  const _MatchModel({
    required this.dateTime,
    required this.venueName,
    required this.sport,
  });

  final DateTime dateTime;
  final String venueName;
  final String sport;

  /// True when the match starts within the next 2 hours.
  bool get isWithinTwoHours {
    final diff = dateTime.difference(DateTime.now());
    return diff.inMinutes >= 0 && diff.inMinutes <= 120;
  }

  String get countdownLabel {
    final diff = dateTime.difference(DateTime.now());
    if (diff.inMinutes <= 0) return 'Starting now!';
    if (diff.inMinutes < 60) return 'In ${diff.inMinutes} min';
    return 'In ${diff.inHours}h ${diff.inMinutes % 60}m';
  }
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────

/// Four sample courts used until the NodeJS API is wired up.
const _kCourts = <_CourtModel>[
  _CourtModel(
    name: 'Arena Central Park',
    distance: '1.5 km',
    rating: 4.8,
    reviewCount: 132,
    accentColor: Color(0xFF1A3A2A),
    imageUrl: 'https://picsum.photos/seed/court1/400/230',
  ),
  _CourtModel(
    name: 'SportZone Westside',
    distance: '2.3 km',
    rating: 4.5,
    reviewCount: 87,
    accentColor: Color(0xFF1A2A3A),
    imageUrl: 'https://picsum.photos/seed/court2/400/230',
  ),
  _CourtModel(
    name: 'Green Field Academy',
    distance: '3.1 km',
    rating: 4.2,
    reviewCount: 64,
    accentColor: Color(0xFF3A1A2A),
    imageUrl: 'https://picsum.photos/seed/court3/400/230',
  ),
  _CourtModel(
    name: 'Urban Padel Club',
    distance: '4.0 km',
    rating: 4.9,
    reviewCount: 210,
    accentColor: Color(0xFF2A3A1A),
    imageUrl: 'https://picsum.photos/seed/court4/400/230',
  ),
];

// ─── Screen ──────────────────────────────────────────────────────────────────

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedCategory = 0;

  static const _categories = <String>[
    'Football',
    'Padel',
    'Basketball',
    'Tennis',
    'Volleyball',
  ];

  // 75-min demo offset → always triggers the neon-glow condition in the UI.
  late final _MatchModel _upcomingMatch = _MatchModel(
    dateTime: DateTime.now().add(const Duration(minutes: 75)),
    venueName: 'Arena Central Hub',
    sport: 'Football',
  );

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    // 5.2 % of screen width → correct on iPhone 14 through 16 Pro Max.
    final hPad = MediaQuery.of(context).size.width * 0.052;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(user: user),
              const SizedBox(height: 26),
              const AiHeroCard(),
              const SizedBox(height: 26),
              const _SectionLabel('Sport Categories'),
              const SizedBox(height: 12),
              _CategoryChips(
                categories: _categories,
                selectedIndex: _selectedCategory,
                onTap: (i) => setState(() => _selectedCategory = i),
              ),
              const SizedBox(height: 26),
              const _SectionLabel('Upcoming Match'),
              const SizedBox(height: 12),
              _UpcomingMatchCard(match: _upcomingMatch),
              const SizedBox(height: 26),
              const _SectionLabel('Nearby Courts'),
              const SizedBox(height: 12),
              const _NearbyCourtsRow(courts: _kCourts),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.montserrat(
        color: AppColors.textPrimary,
        fontSize: 17,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }
}

// ─── Header ───────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  const _Header({required this.user});
  final UserProvider user;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Profile Avatar ──────────────────────────────────────────────────
        CircleAvatar(
          radius: 26,
          backgroundColor: const Color.fromRGBO(46, 204, 113, 0.12),
          child: Text(
            user.avatarInitials,
            style: GoogleFonts.montserrat(
              color: AppColors.neonGreen,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ),
        const SizedBox(width: 14),

        // ── Greeting ────────────────────────────────────────────────────────
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Game! 👋',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Hello, ${user.name}',
                style: GoogleFonts.montserrat(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),

        // ── Notification Bell ───────────────────────────────────────────────
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {},
                child: const SizedBox(
                  width: 46,
                  height: 46,
                  child: Center(
                    child: FaIcon(
                      FontAwesomeIcons.bell,
                      color: AppColors.textPrimary,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
            if (user.notificationCount > 0)
              Positioned(
                top: -3,
                right: -3,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: AppColors.neonGreen,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${user.notificationCount}',
                      style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Reusable small pill badge (countdown, etc.)
class _PillBadge extends StatelessWidget {
  const _PillBadge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(46, 204, 113, 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromRGBO(46, 204, 113, 0.40)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: const Color.fromRGBO(46, 204, 113, 1.0),
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ─── Quick Filter Chips ───────────────────────────────────────────────────────

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({
    required this.categories,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  static const _iconMap = <String, IconData>{
    'Football': FontAwesomeIcons.futbol,
    'Padel': FontAwesomeIcons.tableTennisPaddleBall,
    'Basketball': FontAwesomeIcons.basketball,
    'Tennis': FontAwesomeIcons.tableTennisPaddleBall,
    'Volleyball': FontAwesomeIcons.volleyball,
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final active = i == selectedIndex;
          final label = categories[i];
          final icon = _iconMap[label] ?? FontAwesomeIcons.circleCheck;

          return GestureDetector(
            onTap: () => onTap(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: active ? AppColors.neonGreen : AppColors.chipInactiveBg,
                borderRadius: BorderRadius.circular(24),
                border: active
                    ? null
                    : Border.all(color: AppColors.chipInactiveBorder),
              ),
              child: Row(
                children: [
                  FaIcon(
                    icon,
                    color: active ? Colors.black : AppColors.textSecondary,
                    size: 13,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      color: active ? Colors.black : AppColors.textSecondary,
                      fontWeight:
                          active ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── Upcoming Match Card ──────────────────────────────────────────────────────

class _UpcomingMatchCard extends StatelessWidget {
  const _UpcomingMatchCard({required this.match});
  final _MatchModel match;

  String _fmtDate(DateTime dt) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  String _fmtTime(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:'
      '${dt.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final glow = match.isWithinTwoHours;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        // Conditional neon glow when the match is within 2 hours.
        boxShadow: [
          BoxShadow(
            color: glow
                ? const Color.fromRGBO(46, 204, 113, 0.30)
                : const Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: glow ? 28 : 14,
            spreadRadius: glow ? 2 : 0,
            offset: const Offset(0, 4),
          ),
        ],
        border: glow
            ? Border.all(color: const Color.fromRGBO(46, 204, 113, 0.55))
            : Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Sport + Countdown Badge Row ─────────────────────────────────
          Row(
            children: [
              const FaIcon(
                FontAwesomeIcons.futbol,
                color: AppColors.neonGreen,
                size: 14,
              ),
              const SizedBox(width: 7),
              Text(
                match.sport.toUpperCase(),
                style: GoogleFonts.montserrat(
                  color: AppColors.neonGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.6,
                ),
              ),
              const Spacer(),
              if (glow) _PillBadge(label: match.countdownLabel),
            ],
          ),
          const SizedBox(height: 8),

          // ── Venue Name ──────────────────────────────────────────────────
          Text(
            match.venueName,
            style: GoogleFonts.montserrat(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Divider(color: AppColors.divider, height: 1, thickness: 1),
          const SizedBox(height: 16),

          // ── Date / Time / Invite ─────────────────────────────────────────
          Row(
            children: [
              _InfoPill(
                icon: FontAwesomeIcons.calendarDay,
                label: _fmtDate(match.dateTime),
              ),
              const SizedBox(width: 18),
              _InfoPill(
                icon: FontAwesomeIcons.clock,
                label: _fmtTime(match.dateTime),
              ),
              const Spacer(),
              const _InviteButton(),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FaIcon(icon, color: AppColors.textSecondary, size: 12),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }
}

class _InviteButton extends StatelessWidget {
  const _InviteButton();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.neonGreen,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          // TODO: open invite flow when API is ready
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FaIcon(FontAwesomeIcons.userPlus, color: Colors.black, size: 12),
              const SizedBox(width: 7),
              Text(
                'Invite',
                style: GoogleFonts.montserrat(
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Nearby Courts ────────────────────────────────────────────────────────────

class _NearbyCourtsRow extends StatelessWidget {
  const _NearbyCourtsRow({required this.courts});
  final List<_CourtModel> courts;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 205,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: courts.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) => _CourtCard(court: courts[i]),
      ),
    );
  }
}

class _CourtCard extends StatelessWidget {
  const _CourtCard({required this.court});
  final _CourtModel court;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Image Placeholder with Distance Badge ────────────────────────
          SizedBox(
            height: 115,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Network image with coloured fallback while loading.
                Image.network(
                  court.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(
                      color: court.accentColor,
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.neonGreen,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, _, __) => Container(
                    color: court.accentColor,
                    child: Center(
                      child: FaIcon(
                        FontAwesomeIcons.imagePortrait,
                        color: const Color.fromRGBO(255, 255, 255, 0.20),
                        size: 36,
                      ),
                    ),
                  ),
                ),
                // Distance badge (top-right)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(0, 0, 0, 0.65),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.locationArrow,
                          color: AppColors.neonGreen,
                          size: 9,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          court.distance,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Court Info ───────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  court.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.montserrat(
                    color: AppColors.textPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.star,
                      color: AppColors.starColor,
                      size: 11,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      court.rating.toStringAsFixed(1),
                      style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '(${court.reviewCount})',
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
