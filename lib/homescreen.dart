import 'package:flutter/material.dart';

import 'cardiologist.dart';
import 'doctors.dart';
import 'premiumDashborad.dart';
import 'vision.dart';
import 'dental.dart';
import 'medcine.dart';
// Only import what we need so names like Doctor / Store can't clash with your other files.
import 'appoinments.dart'
    show AppointmentsScreen, clinicStore, doctorById, dayLabel, fmtTime;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _Category {
  final String title;
  final IconData icon;
  final Color color;
  final Color accent;
  final Widget Function()? screen;

  const _Category(this.title, this.icon, this.color, this.accent, this.screen);
}

class _TopDoctor {
  final String name;
  final String initials;
  final String specialty;
  final String clinic;
  final String rating;
  final String experience;
  final List<Color> colors;
  final Widget Function()? screen;

  const _TopDoctor({
    required this.name,
    required this.initials,
    required this.specialty,
    required this.clinic,
    required this.rating,
    required this.experience,
    required this.colors,
    this.screen,
  });
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color _brand = Color(0xFF10B981);
  static const Color _brandDark = Color(0xFF059669);

  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  late final List<_Category> _categories = [
    _Category(
      'Cardio',
      Icons.favorite_rounded,
      const Color(0xFFFFE4E6),
      const Color(0xFFE11D48),
      () => const CardioDoctorsScreen(),
    ),
    _Category(
      'Vision',
      Icons.remove_red_eye_rounded,
      const Color(0xFFFCE7F3),
      const Color(0xFFEC4899),
      () => const VisionDoctorsScreen(),
    ),
    _Category(
      'Dental',
      Icons.clean_hands_rounded,
      const Color(0xFFDCFCE7),
      const Color(0xFF10B981),
      () => const DentalDoctorsScreen(),
    ),
    _Category(
      'Medicine',
      Icons.medication_rounded,
      const Color(0xFFCCFBF1),
      const Color(0xFF0D9488),
      () => MedicineScreen(),
    ),
    const _Category(
      'Brain',
      Icons.psychology_rounded,
      Color(0xFFEDE9FE),
      Color(0xFF7C3AED),
      null,
    ),
    const _Category(
      'Skin',
      Icons.spa_rounded,
      Color(0xFFFFEDD5),
      Color(0xFFEA580C),
      null,
    ),
    const _Category(
      'Bones',
      Icons.accessibility_new_rounded,
      Color(0xFFFEF9C3),
      Color(0xFFCA8A04),
      null,
    ),
    _Category(
      'Appointments',
      Icons.event_available_rounded,
      const Color(0xFFE0E7FF),
      const Color(0xFF4F46E5),
      () => const AppointmentsScreen(),
    ),
  ];

  late final List<_TopDoctor> _doctors = [
    _TopDoctor(
      name: 'Dr. Martin Wood',
      initials: 'MW',
      specialty: 'Senior Cardiologist',
      clinic: 'Pulse Heart Institute',
      rating: '4.8',
      experience: '9 yrs',
      colors: const [Color(0xFFE11D48), Color(0xFFBE123C)],
      screen: () => const CardioDoctorsScreen(),
    ),
    _TopDoctor(
      name: 'Dr. Sarah Jenkins',
      initials: 'SJ',
      specialty: 'Senior Orthodontist',
      clinic: 'SmileCare Dental Studio',
      rating: '4.9',
      experience: '9 yrs',
      colors: const [Color(0xFF10B981), Color(0xFF059669)],
      screen: () => const DentalDoctorsScreen(),
    ),
    _TopDoctor(
      name: 'Dr. Robert Fox',
      initials: 'RF',
      specialty: 'Senior Ophthalmologist',
      clinic: 'ClearView Eye Institute',
      rating: '4.9',
      experience: '10 yrs',
      colors: const [Color(0xFFEC4899), Color(0xFFDB2777)],
      screen: () => const VisionDoctorsScreen(),
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _open(Widget screen) {
    return Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  List<_Category> get _filteredCategories {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _categories;
    return _categories
        .where((c) => c.title.toLowerCase().contains(q))
        .toList();
  }

  List<_TopDoctor> get _filteredDoctors {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _doctors;
    return _doctors
        .where((d) =>
            d.name.toLowerCase().contains(q) ||
            d.specialty.toLowerCase().contains(q) ||
            d.clinic.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF6F9FC);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor =
        isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1060),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 780;
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    isWide ? 28 : 18,
                    16,
                    isWide ? 28 : 18,
                    28,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(
                        isDark: isDark,
                        surfaceColor: surfaceColor,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textSecondary: textSecondary,
                      ),
                      const SizedBox(height: 18),
                      _buildSearchBar(
                        isDark: isDark,
                        surfaceColor: surfaceColor,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textSecondary: textSecondary,
                      ),
                      const SizedBox(height: 20),
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildAppointmentCard(isDark),
                                  const SizedBox(height: 24),
                                  _sectionTitle(
                                    'Medical Categories',
                                    'All Services',
                                    textPrimary,
                                    textSecondary,
                                    onAction: () =>
                                        _open(const DoctorBookingScreen()),
                                  ),
                                  const SizedBox(height: 14),
                                  _buildCategoryGrid(
                                    isDark: isDark,
                                    surfaceColor: surfaceColor,
                                    borderColor: borderColor,
                                    textPrimary: textPrimary,
                                  ),
                                  const SizedBox(height: 24),
                                  _sectionTitle(
                                    'Top Specialists',
                                    'Book All',
                                    textPrimary,
                                    textSecondary,
                                    onAction: () =>
                                        _open(const DoctorBookingScreen()),
                                  ),
                                  const SizedBox(height: 14),
                                  _buildDoctorsList(
                                    isDark: isDark,
                                    surfaceColor: surfaceColor,
                                    borderColor: borderColor,
                                    textPrimary: textPrimary,
                                    textSecondary: textSecondary,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 4,
                              child: Column(
                                children: [
                                  _buildPremiumBanner(),
                                  const SizedBox(height: 18),
                                  _buildQuickAiCard(
                                    isDark: isDark,
                                    surfaceColor: surfaceColor,
                                    borderColor: borderColor,
                                    textPrimary: textPrimary,
                                    textSecondary: textSecondary,
                                  ),
                                  const SizedBox(height: 18),
                                  _buildQuickActionsCard(
                                    isDark: isDark,
                                    surfaceColor: surfaceColor,
                                    borderColor: borderColor,
                                    textPrimary: textPrimary,
                                    textSecondary: textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      else
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAppointmentCard(isDark),
                            const SizedBox(height: 22),
                            _sectionTitle(
                              'Categories',
                              'View All',
                              textPrimary,
                              textSecondary,
                              onAction: () =>
                                  _open(const DoctorBookingScreen()),
                            ),
                            const SizedBox(height: 12),
                            _buildCategoryGrid(
                              isDark: isDark,
                              surfaceColor: surfaceColor,
                              borderColor: borderColor,
                              textPrimary: textPrimary,
                            ),
                            const SizedBox(height: 22),
                            _buildPremiumBanner(),
                            const SizedBox(height: 22),
                            _sectionTitle(
                              'Top Doctors',
                              'View All',
                              textPrimary,
                              textSecondary,
                              onAction: () =>
                                  _open(const DoctorBookingScreen()),
                            ),
                            const SizedBox(height: 12),
                            _buildDoctorsList(
                              isDark: isDark,
                              surfaceColor: surfaceColor,
                              borderColor: borderColor,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(
        isDark: isDark,
        surfaceColor: surfaceColor,
        borderColor: borderColor,
        textSecondary: textSecondary,
      ),
    );
  }

  // ───────────────────────── HEADER ─────────────────────────
  Widget _buildHeader({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_brand, _brandDark],
            ),
            boxShadow: [
              BoxShadow(
                color: _brand.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            'MM',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Welcome back 👋',
                    style: TextStyle(fontSize: 12.5, color: textSecondary),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: _brand.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Medical AI',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: _brandDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Muhammad Moosa',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
        _headerIconButton(
          icon: Icons.notifications_outlined,
          iconColor: textPrimary,
          surfaceColor: surfaceColor,
          borderColor: borderColor,
          showDot: true,
          onTap: () => _openNotificationsSheet(
            isDark: isDark,
            surfaceColor: surfaceColor,
            borderColor: borderColor,
            textPrimary: textPrimary,
            textSecondary: textSecondary,
          ),
        ),
        const SizedBox(width: 10),
        _headerIconButton(
          icon: Icons.dashboard_customize_rounded,
          iconColor: _brand,
          surfaceColor: surfaceColor,
          borderColor: borderColor,
          onTap: () => _open(const DoctorBookingScreen()),
        ),
      ],
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required Color iconColor,
    required Color surfaceColor,
    required Color borderColor,
    required VoidCallback onTap,
    bool showDot = false,
  }) {
    return Material(
      color: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 20, color: iconColor),
              if (showDot)
                Positioned(
                  top: 9,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      shape: BoxShape.circle,
                      border: Border.all(color: surfaceColor, width: 1.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────────────────── SEARCH BAR ─────────────────────────
  Widget _buildSearchBar({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: const Color(0xFF0F172A).withOpacity(0.03),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Icon(Icons.search_rounded, color: textSecondary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value),
              style: TextStyle(fontSize: 14, color: textPrimary),
              decoration: InputDecoration(
                hintText: 'Search doctors, categories, specialities...',
                hintStyle: TextStyle(color: textSecondary, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close_rounded,
                            size: 18, color: textSecondary),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          Material(
            borderRadius: BorderRadius.circular(13),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _openAiAssistantSheet,
              child: Ink(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? const [Color(0xFF4C1D95), Color(0xFF065F46)]
                        : const [Color(0xFFEDE9FE), Color(0xFFD1FAE5)],
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_awesome_rounded,
                      size: 15,
                      color: isDark
                          ? const Color(0xFFC4B5FD)
                          : const Color(0xFF7C3AED),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'AI Mode',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── NEXT APPOINTMENT (live) ─────────────────────────
  Widget _buildAppointmentCard(bool isDark) {
    return ListenableBuilder(
      listenable: clinicStore,
      builder: (context, _) {
        final waiting = clinicStore.waiting;
        final upcoming = clinicStore.upcoming;

        String badge = 'QUEUE LIVE';
        String label = 'Next appointment';
        String text = 'No appointments yet · Tap to book';

        if (waiting.isNotEmpty) {
          final a = waiting.first;
          badge = 'TICKET #${a.ticket}';
          label = 'Waiting now';
          text = '${a.name} · ${doctorById(a.doctorId).name}';
        } else if (upcoming.isNotEmpty) {
          final a = upcoming.first;
          badge = 'UPCOMING';
          text =
              '${doctorById(a.doctorId).name} · ${dayLabel(a.day)}, ${fmtTime(a.time)}';
        }

        return Material(
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF065F46), Color(0xFF0F766E)]
                    : const [_brand, _brandDark],
              ),
              boxShadow: [
                BoxShadow(
                  color: _brand.withOpacity(isDark ? 0.18 : 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: InkWell(
              onTap: () => _open(const AppointmentsScreen()),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.event_available_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.22),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  badge,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                label,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.88),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ───────────────────────── SECTION TITLE ─────────────────────────
  Widget _sectionTitle(
    String title,
    String actionLabel,
    Color textPrimary,
    Color textSecondary, {
    VoidCallback? onAction,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            color: textPrimary,
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onAction,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Text(
              actionLabel,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: _brand,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ───────────────────────── CATEGORIES ─────────────────────────
  Widget _buildCategoryGrid({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
  }) {
    final cats = _filteredCategories;
    if (cats.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          'No categories match "$_searchQuery".',
          style: TextStyle(color: textPrimary, fontSize: 13.5),
        ),
      );
    }

    return GridView.builder(
      itemCount: cats.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final c = cats[index];
        final isAppointments = c.title == 'Appointments';
        return Material(
          color: isDark ? surfaceColor : c.color.withOpacity(0.55),
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (c.screen != null) {
                _open(c.screen!());
              } else {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      content: Text('${c.title} specialists coming soon!'),
                    ),
                  );
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isDark ? borderColor : c.accent.withOpacity(0.16),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isDark
                              ? c.accent.withOpacity(0.18)
                              : Colors.white,
                          boxShadow: isDark
                              ? []
                              : [
                                  BoxShadow(
                                    color: c.accent.withOpacity(0.14),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                        ),
                        child: Icon(c.icon, size: 22, color: c.accent),
                      ),
                      if (isAppointments)
                        Positioned(
                          top: -4,
                          right: -4,
                          child: ListenableBuilder(
                            listenable: clinicStore,
                            builder: (_, __) {
                              final n = clinicStore.waiting.length;
                              if (n == 0) return const SizedBox.shrink();
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEF4444),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '$n',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    c.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ───────────────────────── PREMIUM BANNER ─────────────────────────
  Widget _buildPremiumBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 190),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F172A), Color(0xFF065F46)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'images.png',
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      const Color(0xFF0F172A).withOpacity(0.88),
                      const Color(0xFF065F46).withOpacity(0.65),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFBBF24).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFFBBF24).withOpacity(0.5),
                      ),
                    ),
                    child: const Text(
                      '★ PREMIUM CARE',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFFDE68A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Upgrade to Health Plus',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Unlimited AI consults, zero wait-time priority booking & 24/7 specialist chat.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.white.withOpacity(0.86),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _open(const PremiumDashboardScreen()),
                    icon: const Icon(Icons.bolt_rounded, size: 17),
                    label: const Text(
                      'Explore Premium',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _brand,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── DESKTOP SIDEBAR CARDS ─────────────────────────
  Widget _buildQuickAiCard({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFF7C3AED).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Color(0xFF7C3AED),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'AI Symptom Helper',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Not sure which specialist to see? Pick a symptom to find the right department.',
            style: TextStyle(fontSize: 12.5, color: textSecondary, height: 1.4),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _openAiAssistantSheet,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF7C3AED),
                side: BorderSide(
                  color: const Color(0xFF7C3AED).withOpacity(0.4),
                ),
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Launch Quick Triage',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsCard({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Access',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _quickLinkRow(
            icon: Icons.medication_rounded,
            color: const Color(0xFF0D9488),
            title: 'Medicine & Dosage Guide',
            subtitle: 'Check safe usage & side effects',
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            onTap: () => _open(MedicineScreen()),
          ),
          const SizedBox(height: 10),
          _quickLinkRow(
            icon: Icons.calendar_month_rounded,
            color: const Color(0xFF4F46E5),
            title: 'Manage Appointments',
            subtitle: 'Track live queue & bookings',
            textPrimary: textPrimary,
            textSecondary: textSecondary,
            onTap: () => _open(const AppointmentsScreen()),
          ),
        ],
      ),
    );
  }

  Widget _quickLinkRow({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required Color textPrimary,
    required Color textSecondary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 11.5, color: textSecondary),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: textSecondary),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── DOCTORS LIST ─────────────────────────
  Widget _buildDoctorsList({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final list = _filteredDoctors;
    if (list.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor),
        ),
        child: Text(
          'No doctors match "$_searchQuery".',
          style: TextStyle(color: textSecondary, fontSize: 13.5),
        ),
      );
    }

    return Column(
      children: list
          .map(
            (doc) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildDoctorTile(
                doc: doc,
                isDark: isDark,
                surfaceColor: surfaceColor,
                borderColor: borderColor,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildDoctorTile({
    required _TopDoctor doc,
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: const Color(0xFF0F172A).withOpacity(0.04),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: doc.colors,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  doc.initials,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                right: -1,
                bottom: -1,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF22C55E),
                    border: Border.all(color: surfaceColor, width: 2.5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        doc.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified_rounded,
                        size: 15, color: _brand),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${doc.specialty} • ${doc.clinic}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: textSecondary),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 15, color: Color(0xFFF59E0B)),
                    const SizedBox(width: 4),
                    Text(
                      doc.rating,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF0F172A)
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${doc.experience} exp',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () =>
                _open(doc.screen != null ? doc.screen!() : const DoctorBookingScreen()),
            style: ElevatedButton.styleFrom(
              backgroundColor: _brand,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Book',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── BOTTOM NAV ─────────────────────────
  Widget _buildBottomNav({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textSecondary,
  }) {
    final items = const [
      (Icons.home_rounded, 'Home'),
      (Icons.medical_services_rounded, 'Doctors'),
      (Icons.auto_awesome_rounded, 'AI'),
      (Icons.event_note_rounded, 'Queue'),
      (Icons.person_outline_rounded, 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(items.length, (index) {
                  final selected = _currentIndex == index;
                  final item = items[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => _handleNavTap(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(
                        horizontal: selected ? 14 : 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? _brand.withOpacity(0.14)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.$1,
                            size: 21,
                            color: selected ? _brand : textSecondary,
                          ),
                          if (selected) ...[
                            const SizedBox(width: 6),
                            Text(
                              item.$2,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: _brandDark,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleNavTap(int index) {
    setState(() => _currentIndex = index);
    if (index == 1) {
      _open(const DoctorBookingScreen()).then((_) {
        if (mounted) setState(() => _currentIndex = 0);
      });
    } else if (index == 2) {
      _openAiAssistantSheet().then((_) {
        if (mounted) setState(() => _currentIndex = 0);
      });
    } else if (index == 3) {
      _open(const AppointmentsScreen()).then((_) {
        if (mounted) setState(() => _currentIndex = 0);
      });
    } else if (index == 4) {
      _openProfileSheet().then((_) {
        if (mounted) setState(() => _currentIndex = 0);
      });
    }
  }

  Future<void> _openAiAssistantSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor =
        isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    final prompts = [
      (
        'Chest pain or palpitations',
        'Recommended: Cardiology',
        Icons.favorite_rounded,
        const Color(0xFFE11D48),
        () => const CardioDoctorsScreen(),
      ),
      (
        'Toothache or gum sensitivity',
        'Recommended: Dental Care',
        Icons.clean_hands_rounded,
        const Color(0xFF10B981),
        () => const DentalDoctorsScreen(),
      ),
      (
        'Blurred vision or eye strain',
        'Recommended: Vision Care',
        Icons.remove_red_eye_rounded,
        const Color(0xFFEC4899),
        () => const VisionDoctorsScreen(),
      ),
      (
        'Fever, headache, or dosage info',
        'Recommended: Medicine Guide',
        Icons.medication_rounded,
        const Color(0xFF0D9488),
        () => MedicineScreen(),
      ),
    ];

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              decoration: BoxDecoration(
                color: sheetBg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: borderColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome_rounded,
                          color: Color(0xFF7C3AED)),
                      const SizedBox(width: 8),
                      Text(
                        'AI Quick Symptom Triage',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Select what you are experiencing to jump straight to the right specialist:',
                    style: TextStyle(fontSize: 13, color: textSecondary),
                  ),
                  const SizedBox(height: 16),
                  ...prompts.map((p) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: isDark
                            ? const Color(0xFF0F172A)
                            : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            Navigator.pop(sheetCtx);
                            _open(p.$5());
                          },
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: borderColor),
                            ),
                            child: Row(
                              children: [
                                Icon(p.$3, color: p.$4, size: 22),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.$1,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: textPrimary,
                                        ),
                                      ),
                                      Text(
                                        p.$2,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: p.$4,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_ios_rounded,
                                    size: 14, color: textSecondary),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _openNotificationsSheet({
    required bool isDark,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: borderColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Clinic Notifications',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: _brand.withOpacity(0.14),
                    child: const Icon(Icons.event_available_rounded,
                        color: _brand),
                  ),
                  title: Text(
                    'Queue status is active',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, color: textPrimary),
                  ),
                  subtitle: Text(
                    'Tap Appointments to check live waiting tickets.',
                    style: TextStyle(color: textSecondary, fontSize: 12.5),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _open(const AppointmentsScreen());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openProfileSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDark ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor =
        isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            decoration: BoxDecoration(
              color: sheetBg,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 18),
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: _brand,
                  child: Text(
                    'MM',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Muhammad Moosa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
                Text(
                  'Medical AI Assistant Member',
                  style: TextStyle(fontSize: 13, color: textSecondary),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _open(const PremiumDashboardScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _brand,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Open Premium Dashboard',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}