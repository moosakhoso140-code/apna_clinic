import 'dart:async';
import 'package:flutter/material.dart';

class DoctorBookingScreen extends StatefulWidget {
  const DoctorBookingScreen({super.key});

  @override
  State<DoctorBookingScreen> createState() => _DoctorBookingScreenState();
}

class _DoctorBookingScreenState extends State<DoctorBookingScreen> {
  static const Color _brand = Color(0xFF10B981);
  static const Color _brandDark = Color(0xFF059669);
  static const Color _videoAccent = Color(0xFF2563EB);

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedSpecialty = 'All';
  String _preferredMode = 'All'; // 'All', 'Video Call', 'Clinic Visit'

  final List<String> _specialties = const [
    'All',
    'Cardio',
    'Neurology',
    'Dental',
    'Pediatrician',
  ];

  final List<Map<String, dynamic>> _doctors = const [
    {
      'name': 'Dr. Martin Wood',
      'initials': 'MW',
      'specialty': 'Cardio Specialist',
      'filterTag': 'Cardio',
      'rating': '4.8',
      'reviews': '134',
      'experience': '8 Years',
      'clinic': 'Pulse Heart Center, Suite 204',
      'videoFee': '\$55',
      'clinicFee': '\$80',
      'nextSlot': 'Today, 2:30 PM',
      'isOnline': true,
      'colors': [Color(0xFFE11D48), Color(0xFFBE123C)],
    },
    {
      'name': 'Dr. Jenny Wilson',
      'initials': 'JW',
      'specialty': 'Neurology Specialist',
      'filterTag': 'Neurology',
      'rating': '4.9',
      'reviews': '152',
      'experience': '6 Years',
      'clinic': 'NeuroCare Institute, Floor 3',
      'videoFee': '\$60',
      'clinicFee': '\$90',
      'nextSlot': 'Today, 4:00 PM',
      'isOnline': true,
      'colors': [Color(0xFF7C3AED), Color(0xFF6D28D9)],
    },
    {
      'name': 'Dr. Robert Fox',
      'initials': 'RF',
      'specialty': 'Dental Specialist',
      'filterTag': 'Dental',
      'rating': '4.7',
      'reviews': '98',
      'experience': '5 Years',
      'clinic': 'SmileCare Dental Studio',
      'videoFee': '\$40',
      'clinicFee': '\$65',
      'nextSlot': 'Tomorrow, 10:00 AM',
      'isOnline': true,
      'colors': [Color(0xFF10B981), Color(0xFF059669)],
    },
    {
      'name': 'Dr. Sarah Jenkins',
      'initials': 'SJ',
      'specialty': 'Pediatrician',
      'filterTag': 'Pediatrician',
      'rating': '4.9',
      'reviews': '210',
      'experience': '10 Years',
      'clinic': 'BrightKids Family Clinic',
      'videoFee': '\$45',
      'clinicFee': '\$70',
      'nextSlot': 'Today, 5:15 PM',
      'isOnline': true,
      'colors': [Color(0xFF0EA5E9), Color(0xFF0284C7)],
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredDoctors {
    return _doctors.where((doc) {
      final matchesSpec = _selectedSpecialty == 'All' ||
          doc['filterTag'] == _selectedSpecialty;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          doc['name'].toString().toLowerCase().contains(q) ||
          doc['specialty'].toString().toLowerCase().contains(q) ||
          doc['clinic'].toString().toLowerCase().contains(q);
      return matchesSpec && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor =
        isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF6F9FC);
    final surfaceColor = isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final borderColor =
        isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);
    final textPrimary =
        isDarkMode ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    final filtered = _filteredDoctors;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: Material(
            color: surfaceColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: borderColor),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pop(context),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: textPrimary,
              ),
            ),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: _brand.withOpacity(0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.calendar_today_rounded,
                size: 18,
                color: _brand,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Appointments & Doctors',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: textPrimary,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBanner(isDarkMode),
                const SizedBox(height: 18),
                _buildModeToggle(
                  isDarkMode: isDarkMode,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildSearchBar(
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildSpecialtyChips(
                  isDarkMode: isDarkMode,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Available Specialists',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _brand.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${filtered.length} ${filtered.length == 1 ? 'Doctor' : 'Doctors'}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _brandDark,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (filtered.isEmpty)
                  _buildEmptyState(
                    surfaceColor: surfaceColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  )
                else
                  _buildResponsiveDoctorGrid(
                    doctors: filtered,
                    isDarkMode: isDarkMode,
                    surfaceColor: surfaceColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroBanner(bool isDarkMode) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDarkMode
              ? const [Color(0xFF065F46), Color(0xFF1E3A8A)]
              : const [_brand, _videoAccent],
        ),
        boxShadow: [
          BoxShadow(
            color: _brand.withOpacity(isDarkMode ? 0.16 : 0.24),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Video Call or In-Clinic Treatment',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose How You Want Care',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Start an instant online video consultation or schedule a manual clinic visit.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.92),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.video_call_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeToggle({
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final modes = const [
      ('All', Icons.apps_rounded, _brand),
      ('Video Call', Icons.videocam_rounded, _videoAccent),
      ('Clinic Visit', Icons.local_hospital_rounded, _brandDark),
    ];

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: modes.map((mode) {
          final selected = _preferredMode == mode.$1;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _preferredMode = mode.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? mode.$3 : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      mode.$2,
                      size: 16,
                      color: selected ? Colors.white : textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        mode.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSearchBar({
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        style: TextStyle(fontSize: 14, color: textPrimary),
        decoration: InputDecoration(
          hintText: 'Search doctor, specialty, or clinic...',
          hintStyle: TextStyle(fontSize: 14, color: textSecondary),
          prefixIcon: Icon(Icons.search_rounded, color: textSecondary),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon:
                      Icon(Icons.close_rounded, size: 18, color: textSecondary),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildSpecialtyChips({
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textSecondary,
  }) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _specialties.map((spec) {
          final isSelected = _selectedSpecialty == spec;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Material(
              color: isSelected ? _brand : surfaceColor,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => setState(() => _selectedSpecialty = spec),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? _brand : borderColor,
                    ),
                  ),
                  child: Text(
                    spec,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : (isDarkMode ? Colors.white70 : textSecondary),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResponsiveDoctorGrid({
    required List<Map<String, dynamic>> doctors,
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 680;
        if (!isWide) {
          return Column(
            children: doctors
                .map(
                  (doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _buildDoctorCard(
                      doc: doc,
                      isDarkMode: isDarkMode,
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

        final rows = <Widget>[];
        for (int i = 0; i < doctors.length; i += 2) {
          final first = doctors[i];
          final second = i + 1 < doctors.length ? doctors[i + 1] : null;
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildDoctorCard(
                      doc: first,
                      isDarkMode: isDarkMode,
                      surfaceColor: surfaceColor,
                      borderColor: borderColor,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: second != null
                        ? _buildDoctorCard(
                            doc: second,
                            isDarkMode: isDarkMode,
                            surfaceColor: surfaceColor,
                            borderColor: borderColor,
                            textPrimary: textPrimary,
                            textSecondary: textSecondary,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
        }
        return Column(children: rows);
      },
    );
  }

  Widget _buildDoctorCard({
    required Map<String, dynamic> doc,
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final name = doc['name'] as String;
    final colors = doc['colors'] as List<Color>;
    final showVideoOnly = _preferredMode == 'Video Call';
    final showClinicOnly = _preferredMode == 'Clinic Visit';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
        boxShadow: isDarkMode
            ? []
            : [
                BoxShadow(
                  color: const Color(0xFF0F172A).withOpacity(0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: colors,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      doc['initials'] as String,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 15,
                      height: 15,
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
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: _brand,
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doc['specialty'] as String,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _brand,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doc['clinic'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Online',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF16A34A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _infoChip(
                icon: Icons.star_rounded,
                iconColor: const Color(0xFFF59E0B),
                label: '${doc['rating']} (${doc['reviews']})',
                isDarkMode: isDarkMode,
                textPrimary: textPrimary,
              ),
              _infoChip(
                icon: Icons.work_outline_rounded,
                iconColor: const Color(0xFF0EA5E9),
                label: '${doc['experience']} exp',
                isDarkMode: isDarkMode,
                textPrimary: textPrimary,
              ),
              _infoChip(
                icon: Icons.schedule_rounded,
                iconColor: _brand,
                label: doc['nextSlot'] as String,
                isDarkMode: isDarkMode,
                textPrimary: textPrimary,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, color: borderColor),
          const SizedBox(height: 12),

          // Dual action buttons: Online Video Call vs Manual Clinic Visit
          if (showVideoOnly)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openTreatmentSheet(
                  context,
                  doc,
                  initialMode: 'video',
                ),
                icon: const Icon(Icons.videocam_rounded, size: 18),
                label: Text(
                  'Video Call (${doc['videoFee']})',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _videoAccent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          else if (showClinicOnly)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openTreatmentSheet(
                  context,
                  doc,
                  initialMode: 'clinic',
                ),
                icon: const Icon(Icons.local_hospital_rounded, size: 17),
                label: Text(
                  'Book Clinic Visit (${doc['clinicFee']})',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _brand,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _openTreatmentSheet(
                      context,
                      doc,
                      initialMode: 'clinic',
                    ),
                    icon: const Icon(Icons.local_hospital_rounded, size: 16),
                    label: Text(
                      'Clinic (${doc['clinicFee']})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: textPrimary,
                      side: BorderSide(color: borderColor),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _openTreatmentSheet(
                      context,
                      doc,
                      initialMode: 'video',
                    ),
                    icon: const Icon(Icons.videocam_rounded, size: 17),
                    label: Text(
                      'Video (${doc['videoFee']})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _videoAccent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _infoChip({
    required IconData icon,
    required Color iconColor,
    required String label,
    required bool isDarkMode,
    required Color textPrimary,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: iconColor),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 42, color: textSecondary),
          const SizedBox(height: 12),
          Text(
            'No matching doctors found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try clearing your search or selecting another specialty.',
            style: TextStyle(fontSize: 13, color: textSecondary),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () {
              _searchController.clear();
              setState(() {
                _searchQuery = '';
                _selectedSpecialty = 'All';
                _preferredMode = 'All';
              });
            },
            child: const Text(
              'Reset Filters',
              style: TextStyle(color: _brand, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  void _openTreatmentSheet(
    BuildContext context,
    Map<String, dynamic> doc, {
    required String initialMode,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDarkMode ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor =
        isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    String mode = initialMode; // 'video' or 'clinic'
    const timeSlots = ['10:00 AM', '12:30 PM', '02:30 PM', '05:15 PM'];
    String selectedSlot = timeSlots[2];
    const days = ['Today', 'Tomorrow', 'Thu'];
    String selectedDay = days[0];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (_, setSheetState) {
            final isVideo = mode == 'video';

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                  decoration: BoxDecoration(
                    color: sheetBg,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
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
                        'Select Treatment Mode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${doc['name']} • ${doc['specialty']}',
                        style: TextStyle(fontSize: 13, color: textSecondary),
                      ),
                      const SizedBox(height: 16),

                      // Two selectable treatment mode cards
                      Row(
                        children: [
                          Expanded(
                            child: _modeOptionCard(
                              title: 'Online Video Call',
                              subtitle: 'Connect live now',
                              fee: doc['videoFee'] as String,
                              icon: Icons.videocam_rounded,
                              accent: _videoAccent,
                              selected: isVideo,
                              isDarkMode: isDarkMode,
                              borderColor: borderColor,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              onTap: () => setSheetState(() => mode = 'video'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _modeOptionCard(
                              title: 'Manual Clinic Visit',
                              subtitle: 'In-person checkup',
                              fee: doc['clinicFee'] as String,
                              icon: Icons.local_hospital_rounded,
                              accent: _brand,
                              selected: !isVideo,
                              isDarkMode: isDarkMode,
                              borderColor: borderColor,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              onTap: () => setSheetState(() => mode = 'clinic'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      if (isVideo)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: _videoAccent.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _videoAccent.withOpacity(0.28),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.wifi_tethering_rounded,
                                color: _videoAccent,
                                size: 22,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  '${doc['name']} is online now. Tapping below will immediately connect your live video consultation.',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: textPrimary,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? const Color(0xFF0F172A)
                                : const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: borderColor),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.location_on_rounded,
                                  size: 18, color: _brand),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  doc['clinic'] as String,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Select Day & Time Slot',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: days.map((d) {
                            final active = selectedDay == d;
                            return ChoiceChip(
                              label: Text(d),
                              selected: active,
                              onSelected: (_) =>
                                  setSheetState(() => selectedDay = d),
                              selectedColor: _brand,
                              backgroundColor: isDarkMode
                                  ? const Color(0xFF0F172A)
                                  : const Color(0xFFF1F5F9),
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: active ? Colors.white : textPrimary,
                              ),
                              side: BorderSide(
                                color: active ? _brand : borderColor,
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: timeSlots.map((slot) {
                            final active = selectedSlot == slot;
                            return ChoiceChip(
                              label: Text(slot),
                              selected: active,
                              onSelected: (_) =>
                                  setSheetState(() => selectedSlot = slot),
                              selectedColor: _brand,
                              backgroundColor: isDarkMode
                                  ? const Color(0xFF0F172A)
                                  : const Color(0xFFF1F5F9),
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: active ? Colors.white : textPrimary,
                              ),
                              side: BorderSide(
                                color: active ? _brand : borderColor,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            if (isVideo) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DoctorVideoCallScreen(doctor: doc),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: _brandDark,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    content: Text(
                                      'Clinic visit booked with ${doc['name']} ($selectedDay at $selectedSlot)!',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                            }
                          },
                          icon: Icon(
                            isVideo
                                ? Icons.video_call_rounded
                                : Icons.event_available_rounded,
                            size: 20,
                          ),
                          label: Text(
                            isVideo
                                ? 'Connect & Start Video Call (${doc['videoFee']})'
                                : 'Confirm Clinic Visit (${doc['clinicFee']})',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isVideo ? _videoAccent : _brand,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _modeOptionCard({
    required String title,
    required String subtitle,
    required String fee,
    required IconData icon,
    required Color accent,
    required bool selected,
    required bool isDarkMode,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? accent.withOpacity(isDarkMode ? 0.16 : 0.08)
              : (isDarkMode ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? accent : borderColor,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: accent, size: 22),
                Text(
                  fee,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11.5, color: textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorVideoCallScreen extends StatefulWidget {
  final Map<String, dynamic> doctor;

  const DoctorVideoCallScreen({super.key, required this.doctor});

  @override
  State<DoctorVideoCallScreen> createState() => _DoctorVideoCallScreenState();
}

class _DoctorVideoCallScreenState extends State<DoctorVideoCallScreen> {
  Timer? _connectTimer;
  Timer? _durationTimer;

  bool _isConnected = false;
  int _elapsedSeconds = 0;
  bool _isMuted = false;
  bool _isCameraOff = false;
  bool _isSpeakerOn = true;

  final TextEditingController _chatController = TextEditingController();
  final List<Map<String, String>> _messages = [];

  @override
  void initState() {
    super.initState();
    _connectTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _isConnected = true;
        _messages.add({
          'sender': 'doctor',
          'text':
              'Hello! I am ${widget.doctor['name']}. How can I help you today?',
        });
      });
      _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _elapsedSeconds++);
      });
    });
  }

  @override
  void dispose() {
    _connectTimer?.cancel();
    _durationTimer?.cancel();
    _chatController.dispose();
    super.dispose();
  }

  String get _formattedDuration {
    final mins = (_elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_elapsedSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _endCall() {
    final durationText = _formattedDuration;
    Navigator.pop(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF0F172A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Text(
            'Video consultation with ${widget.doctor['name']} ended ($durationText).',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.doctor['name'] as String;
    final specialty = widget.doctor['specialty'] as String;
    final initials = widget.doctor['initials'] as String;
    final colors = widget.doctor['colors'] as List<Color>;

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Top call status bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _isConnected
                                    ? const Color(0xFF22C55E)
                                    : const Color(0xFFF59E0B),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _isConnected
                                  ? 'Live • $_formattedDuration'
                                  : 'Connecting...',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lock_rounded,
                                size: 14, color: Color(0xFF10B981)),
                            SizedBox(width: 5),
                            Text(
                              'Encrypted HD',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Doctor video stage + patient PiP preview
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF111827), Color(0xFF1E293B)],
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 112,
                                  height: 112,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(colors: colors),
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors.first.withOpacity(0.4),
                                        blurRadius: 28,
                                        spreadRadius: 4,
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    initials,
                                    style: const TextStyle(
                                      fontSize: 34,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  specialty,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    _isConnected
                                        ? 'Doctor video stream active'
                                        : 'Calling $name...',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF6EE7B7),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Self PiP preview
                          Positioned(
                            right: 16,
                            bottom: 16,
                            child: Container(
                              width: 108,
                              height: 142,
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F172A),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.24),
                                  width: 1.5,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    _isCameraOff
                                        ? Icons.videocam_off_rounded
                                        : Icons.person_rounded,
                                    color: _isCameraOff
                                        ? Colors.redAccent
                                        : Colors.white70,
                                    size: 34,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _isCameraOff ? 'Cam Off' : 'You',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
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
                  ),
                  const SizedBox(height: 18),

                  // Bottom call controls
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _callControlButton(
                          icon: _isMuted
                              ? Icons.mic_off_rounded
                              : Icons.mic_rounded,
                          label: _isMuted ? 'Unmute' : 'Mute',
                          active: _isMuted,
                          onTap: () => setState(() => _isMuted = !_isMuted),
                        ),
                        _callControlButton(
                          icon: _isCameraOff
                              ? Icons.videocam_off_rounded
                              : Icons.videocam_rounded,
                          label: _isCameraOff ? 'Cam Off' : 'Camera',
                          active: _isCameraOff,
                          onTap: () =>
                              setState(() => _isCameraOff = !_isCameraOff),
                        ),
                        _callControlButton(
                          icon: _isSpeakerOn
                              ? Icons.volume_up_rounded
                              : Icons.volume_off_rounded,
                          label: 'Speaker',
                          active: !_isSpeakerOn,
                          onTap: () =>
                              setState(() => _isSpeakerOn = !_isSpeakerOn),
                        ),
                        _callControlButton(
                          icon: Icons.chat_bubble_rounded,
                          label: 'Chat',
                          active: false,
                          onTap: _openInCallChat,
                        ),
                        InkWell(
                          onTap: _endCall,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.call_end_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _callControlButton({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active
                    ? Colors.white
                    : Colors.white.withOpacity(0.12),
              ),
              child: Icon(
                icon,
                size: 20,
                color: active ? const Color(0xFF0F172A) : Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  void _openInCallChat() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (_, setChatState) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(ctx).viewInsets.bottom,
                  ),
                  child: Container(
                    height: 360,
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E293B),
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Consultation Chat • ${widget.doctor['name']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _messages.length,
                            itemBuilder: (_, i) {
                              final msg = _messages[i];
                              final isMe = msg['sender'] == 'me';
                              return Align(
                                alignment: isMe
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 9),
                                  decoration: BoxDecoration(
                                    color: isMe
                                        ? const Color(0xFF2563EB)
                                        : const Color(0xFF0F172A),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    msg['text']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _chatController,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 13.5),
                                decoration: InputDecoration(
                                  hintText: 'Describe symptoms or ask...',
                                  hintStyle:
                                      const TextStyle(color: Colors.white54),
                                  filled: true,
                                  fillColor: const Color(0xFF0F172A),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 10),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              onPressed: () {
                                final text = _chatController.text.trim();
                                if (text.isEmpty) return;
                                _chatController.clear();
                                setChatState(() {
                                  _messages.add({'sender': 'me', 'text': text});
                                  _messages.add({
                                    'sender': 'doctor',
                                    'text':
                                        'Got it, thank you. Let us review that together on the call.',
                                  });
                                });
                              },
                              icon: const Icon(Icons.send_rounded,
                                  color: Color(0xFF10B981)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}