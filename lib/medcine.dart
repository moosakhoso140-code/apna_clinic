import 'package:flutter/material.dart';

class MedicineScreen extends StatefulWidget {
  const MedicineScreen({Key? key}) : super(key: key);

  @override
  State<MedicineScreen> createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {
  static const Color _accentColor = Color(0xFF0D9488);
  static const Color _accentDark = Color(0xFF0F766E);

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  final Set<String> _savedMedicines = <String>{};

  final List<String> _categories = const [
    'All',
    'Pain & Fever',
    'Antibiotic',
    'Anti-inflammatory',
    'Acid Reflux',
    'Allergy',
  ];

  final List<Map<String, dynamic>> _medicines = const [
    {
      'name': 'Paracetamol (Panadol)',
      'generic': 'Acetaminophen',
      'category': 'Pain & Fever',
      'form': 'Tablet • 500 mg',
      'rxRequired': 'false',
      'timing': 'With or without food',
      'maxDaily': '4,000 mg / 24h',
      'storage': 'Cool, dry place (< 25°C)',
      'dosage': '500 mg–1000 mg every 4–6 hours as needed (max 8 tablets/day).',
      'uses':
          'Relieves mild to moderate pain (headache, toothache, muscle aches) and reduces fever.',
      'warnings':
          'Avoid combining with other paracetamol-containing cold/flu medicines or alcohol. Consult a doctor if you have liver disease.',
      'interactions': 'Warfarin (high doses), alcohol, carbamazepine.',
      'sideEffects':
          'Nausea, mild stomach discomfort, or headache in rare cases. Seek urgent help for skin rash or yellowing eyes.',
      'colors': [Color(0xFF0D9488), Color(0xFF0F766E)],
      'icon': Icons.medication_rounded,
    },
    {
      'name': 'Amoxicillin',
      'generic': 'Amoxicillin Trihydrate',
      'category': 'Antibiotic',
      'form': 'Capsule • 250 mg',
      'rxRequired': 'true',
      'timing': 'Every 8 hours (any meal)',
      'maxDaily': '1,500 mg / 24h',
      'storage': 'Tightly closed (< 25°C)',
      'dosage': '250 mg–500 mg 3 times daily for 5–7 days as prescribed.',
      'uses':
          'Treats bacterial infections such as chest, ear, throat, urinary, and dental infections.',
      'warnings':
          'Do not use if allergic to penicillin or cephalosporins. Always complete the full prescribed course even if you feel better.',
      'interactions': 'Methotrexate, oral anticoagulants, probenecid.',
      'sideEffects':
          'Diarrhea, mild skin rash, or nausea. Stop and seek care immediately if breathing trouble or swelling occurs.',
      'colors': [Color(0xFF0284C7), Color(0xFF0369A1)],
      'icon': Icons.vaccines_rounded,
    },
    {
      'name': 'Ibuprofen',
      'generic': 'Ibuprofen (NSAID)',
      'category': 'Anti-inflammatory',
      'form': 'Tablet • 400 mg',
      'rxRequired': 'false',
      'timing': 'Take after meals',
      'maxDaily': '1,200 mg OTC / 24h',
      'storage': 'Dry place away from light',
      'dosage': '400 mg every 6–8 hours after food with a full glass of water.',
      'uses':
          'Reduces inflammation, swelling, joint stiffness, menstrual cramps, and dental or muscle pain.',
      'warnings':
          'Avoid if you have stomach ulcers, severe kidney/heart issues, or are in the third trimester of pregnancy.',
      'interactions': 'Aspirin, blood thinners, SSRIs, ACE inhibitors.',
      'sideEffects':
          'Stomach upset, heartburn, or dizziness. Seek care if you notice black stools or persistent stomach pain.',
      'colors': [Color(0xFF7C3AED), Color(0xFF6D28D9)],
      'icon': Icons.healing_rounded,
    },
    {
      'name': 'Omeprazole',
      'generic': 'Omeprazole (PPI)',
      'category': 'Acid Reflux',
      'form': 'Delayed Capsule • 20 mg',
      'rxRequired': 'false',
      'timing': '30 min before breakfast',
      'maxDaily': '40 mg / 24h',
      'storage': 'Keep away from moisture',
      'dosage': '20 mg once daily 30–60 minutes before your morning meal.',
      'uses':
          'Treats acid reflux (GERD), frequent heartburn, indigestion, and stomach ulcers.',
      'warnings':
          'Swallow capsule whole; do not crush or chew. Consult a doctor if symptoms persist beyond 14 days.',
      'interactions': 'Clopidogrel, ketoconazole, digoxin, methotrexate.',
      'sideEffects':
          'Mild headache, abdominal pain, bloating, or gas. Long-term use may lower magnesium or vitamin B12.',
      'colors': [Color(0xFFEA580C), Color(0xFFC2410C)],
      'icon': Icons.local_pharmacy_rounded,
    },
    {
      'name': 'Cetirizine (Zyrtec)',
      'generic': 'Cetirizine Hydrochloride',
      'category': 'Allergy',
      'form': 'Tablet • 10 mg',
      'rxRequired': 'false',
      'timing': 'Evening or as needed',
      'maxDaily': '10 mg / 24h',
      'storage': 'Room temperature (< 30°C)',
      'dosage': '10 mg once daily with water.',
      'uses':
          'Relieves sneezing, runny nose, itchy/watery eyes, and skin hives caused by seasonal or dust allergies.',
      'warnings':
          'May cause mild drowsiness in some people—use caution before driving or operating machinery.',
      'interactions': 'Alcohol, sedatives, sleeping pills.',
      'sideEffects': 'Mild drowsiness, dry mouth, or slight fatigue.',
      'colors': [Color(0xFF10B981), Color(0xFF059669)],
      'icon': Icons.air_rounded,
    },
    {
      'name': 'Azithromycin',
      'generic': 'Azithromycin Dihydrate',
      'category': 'Antibiotic',
      'form': 'Tablet • 500 mg',
      'rxRequired': 'true',
      'timing': 'Once daily (same time)',
      'maxDaily': '500 mg / 24h',
      'storage': 'Store below 25°C',
      'dosage': '500 mg once daily for 3–5 days, strictly as prescribed.',
      'uses':
          'Treats respiratory tract, sinus, throat, and certain skin bacterial infections.',
      'warnings':
          'Prescription-only antibiotic. Inform your doctor if you have liver problems or irregular heart rhythm.',
      'interactions': 'Antacids (separate by 2 hours), warfarin, digoxin.',
      'sideEffects': 'Mild nausea, stomach cramping, or loose stools.',
      'colors': [Color(0xFFE11D48), Color(0xFFBE123C)],
      'icon': Icons.science_rounded,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredMedicines {
    return _medicines.where((med) {
      final matchesCategory =
          _selectedCategory == 'All' || med['category'] == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          med['name'].toString().toLowerCase().contains(q) ||
          med['generic'].toString().toLowerCase().contains(q) ||
          med['category'].toString().toLowerCase().contains(q) ||
          med['uses'].toString().toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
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

    final filtered = _filteredMedicines;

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
                color: _accentColor.withOpacity(0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.medication_outlined,
                size: 18,
                color: _accentColor,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Medicine Guide',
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
                _buildSearchBar(
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildCategoryChips(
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
                      'Available Medicines & Prescriptions',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _accentColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${filtered.length} ${filtered.length == 1 ? 'Item' : 'Items'}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _accentDark,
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
                  _buildResponsiveMedicineGrid(
                    medicines: filtered,
                    isDarkMode: isDarkMode,
                    surfaceColor: surfaceColor,
                    borderColor: borderColor,
                    textPrimary: textPrimary,
                    textSecondary: textSecondary,
                  ),
                const SizedBox(height: 18),
                _buildDisclaimerCard(isDarkMode),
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
              ? const [Color(0xFF115E59), Color(0xFF0F766E)]
              : const [_accentColor, _accentDark],
        ),
        boxShadow: [
          BoxShadow(
            color: _accentColor.withOpacity(isDarkMode ? 0.18 : 0.25),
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
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Pharmacy & Safety Info',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Safe Medication & Dosage Guide',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Check recommended dosages, meal timing, drug interactions & safety warnings.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.9),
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
              Icons.local_pharmacy_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
        ],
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
          hintText: 'Search medicine, generic name, or symptom...',
          hintStyle: TextStyle(fontSize: 14, color: textSecondary),
          prefixIcon: Icon(Icons.search_rounded, color: textSecondary),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.close_rounded, size: 18, color: textSecondary),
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

  Widget _buildCategoryChips({
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textSecondary,
  }) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((category) {
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Material(
              color: isSelected ? _accentColor : surfaceColor,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => setState(() => _selectedCategory = category),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? _accentColor : borderColor,
                    ),
                  ),
                  child: Text(
                    category,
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

  Widget _buildResponsiveMedicineGrid({
    required List<Map<String, dynamic>> medicines,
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
            children: medicines
                .map(
                  (med) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _buildMedicineCard(
                      med: med,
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
        for (int i = 0; i < medicines.length; i += 2) {
          final first = medicines[i];
          final second = i + 1 < medicines.length ? medicines[i + 1] : null;
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildMedicineCard(
                      med: first,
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
                        ? _buildMedicineCard(
                            med: second,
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

  Widget _buildMedicineCard({
    required Map<String, dynamic> med,
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final name = med['name'] as String;
    final isSaved = _savedMedicines.contains(name);
    final isRx = med['rxRequired'] == 'true';
    final colors = med['colors'] as List<Color>;

    return Material(
      color: surfaceColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MedicineDetailScreen(medicine: med),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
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
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: colors,
                      ),
                    ),
                    child: Icon(
                      med['icon'] as IconData,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Generic: ${med['generic']}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: textSecondary),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _accentColor.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                med['category'] as String,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: _accentColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: (isRx
                                        ? const Color(0xFFF59E0B)
                                        : const Color(0xFF22C55E))
                                    .withOpacity(0.14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                isRx ? 'Rx Required' : 'OTC',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: isRx
                                      ? const Color(0xFFD97706)
                                      : const Color(0xFF16A34A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: isSaved ? 'Remove bookmark' : 'Save medicine',
                    onPressed: () {
                      setState(() {
                        if (isSaved) {
                          _savedMedicines.remove(name);
                        } else {
                          _savedMedicines.add(name);
                        }
                      });
                    },
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 20,
                      color: isSaved ? _accentColor : textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                med['uses'] as String,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  color: textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildMetaChip(
                    icon: Icons.medication_liquid_rounded,
                    label: med['form'] as String,
                    isDarkMode: isDarkMode,
                    textPrimary: textPrimary,
                  ),
                  _buildMetaChip(
                    icon: Icons.schedule_rounded,
                    label: med['timing'] as String,
                    isDarkMode: isDarkMode,
                    textPrimary: textPrimary,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Divider(height: 1, color: borderColor),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Max: ${med['maxDaily']}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: textSecondary,
                    ),
                  ),
                  const Row(
                    children: [
                      Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _accentColor,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 16,
                        color: _accentColor,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetaChip({
    required IconData icon,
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
          Icon(icon, size: 14, color: _accentColor),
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

  Widget _buildDisclaimerCard(bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDarkMode
            ? const Color(0xFF1E293B)
            : const Color(0xFFFEF3C7).withOpacity(0.65),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDarkMode
              ? const Color(0xFF92400E)
              : const Color(0xFFFDE68A),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: Color(0xFFD97706),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Medical Disclaimer: This guide is for general reference only. Always consult a licensed doctor or pharmacist before starting, stopping, or changing any medication.',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: isDarkMode
                    ? const Color(0xFFFDE68A)
                    : const Color(0xFF92400E),
              ),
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
            'No matching medicines found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try searching by medicine name, generic ingredient, or category.',
            style: TextStyle(fontSize: 13, color: textSecondary),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () {
              _searchController.clear();
              setState(() {
                _searchQuery = '';
                _selectedCategory = 'All';
              });
            },
            child: const Text(
              'Reset Filters',
              style: TextStyle(
                color: _accentColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MedicineDetailScreen extends StatelessWidget {
  final Map<String, dynamic> medicine;

  const MedicineDetailScreen({Key? key, required this.medicine})
      : super(key: key);

  static const Color _accentColor = Color(0xFF0D9488);
  static const Color _accentDark = Color(0xFF0F766E);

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

    final name = (medicine['name'] ?? 'Medicine') as String;
    final generic = (medicine['generic'] ?? 'Standard Formulation') as String;
    final category = (medicine['category'] ?? 'General') as String;
    final form = (medicine['form'] ?? 'Standard Dose') as String;
    final timing = (medicine['timing'] ?? 'As directed') as String;
    final maxDaily = (medicine['maxDaily'] ?? 'Follow prescription') as String;
    final storage = (medicine['storage'] ?? 'Cool, dry place') as String;
    final dosage = (medicine['dosage'] ?? '') as String;
    final uses = (medicine['uses'] ?? '') as String;
    final warnings = (medicine['warnings'] ??
            'Consult a healthcare professional before use if pregnant, nursing, or managing chronic conditions.')
        as String;
    final interactions = (medicine['interactions'] ??
            'Check with your pharmacist before combining with other prescriptions or supplements.')
        as String;
    final sideEffects = (medicine['sideEffects'] ?? '') as String;
    final isRx = medicine['rxRequired'] == 'true';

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
        title: Text(
          'Medicine Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isDarkMode
                          ? const [Color(0xFF115E59), Color(0xFF0F766E)]
                          : const [_accentColor, _accentDark],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _pillBadge(category),
                          _pillBadge(isRx ? 'Rx Required' : 'Over-the-Counter'),
                          _pillBadge(form),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Active Ingredient: $generic',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Quick Facts Row
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 600;
                    final cards = [
                      _quickFactCard(
                        icon: Icons.restaurant_rounded,
                        title: 'When to Take',
                        value: timing,
                        surfaceColor: surfaceColor,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textSecondary: textSecondary,
                      ),
                      _quickFactCard(
                        icon: Icons.speed_rounded,
                        title: 'Max Daily Limit',
                        value: maxDaily,
                        surfaceColor: surfaceColor,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textSecondary: textSecondary,
                      ),
                      _quickFactCard(
                        icon: Icons.thermostat_rounded,
                        title: 'Storage',
                        value: storage,
                        surfaceColor: surfaceColor,
                        borderColor: borderColor,
                        textPrimary: textPrimary,
                        textSecondary: textSecondary,
                      ),
                    ];

                    if (!isWide) {
                      return Column(
                        children: cards
                            .map((c) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: c,
                                ))
                            .toList(),
                      );
                    }

                    return Row(
                      children: [
                        Expanded(child: cards[0]),
                        const SizedBox(width: 12),
                        Expanded(child: cards[1]),
                        const SizedBox(width: 12),
                        Expanded(child: cards[2]),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

                _buildDetailSection(
                  icon: Icons.medication_rounded,
                  iconColor: _accentColor,
                  title: 'Recommended Dosage',
                  content: dosage,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildDetailSection(
                  icon: Icons.check_circle_outline_rounded,
                  iconColor: const Color(0xFF10B981),
                  title: 'Primary Uses',
                  content: uses,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildDetailSection(
                  icon: Icons.warning_amber_rounded,
                  iconColor: const Color(0xFFF59E0B),
                  title: 'Warnings & Precautions',
                  content: warnings,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildDetailSection(
                  icon: Icons.sync_problem_rounded,
                  iconColor: const Color(0xFF6366F1),
                  title: 'Drug Interactions',
                  content: interactions,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 14),
                _buildDetailSection(
                  icon: Icons.report_problem_outlined,
                  iconColor: const Color(0xFFEF4444),
                  title: 'Possible Side Effects',
                  content: sideEffects,
                  surfaceColor: surfaceColor,
                  borderColor: borderColor,
                  textPrimary: textPrimary,
                  textSecondary: textSecondary,
                ),
                const SizedBox(height: 22),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _openReminderSheet(context, name, timing),
                    icon: const Icon(Icons.alarm_add_rounded, size: 20),
                    label: const Text(
                      'Set Daily Dose Reminder',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accentColor,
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
      ),
    );
  }

  Widget _pillBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _quickFactCard({
    required IconData icon,
    required String title,
    required String value,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: _accentColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: _accentColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 11.5, color: textSecondary),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String content,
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: iconColor),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              color: textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  void _openReminderSheet(
      BuildContext context, String medName, String timing) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDarkMode ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor =
        isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    const schedules = ['08:00 AM', '02:00 PM', '08:00 PM', '10:00 PM'];
    String selectedTime = schedules[0];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (_, setSheetState) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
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
                      const SizedBox(height: 18),
                      Text(
                        'Set Dose Reminder',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$medName • $timing',
                        style: TextStyle(fontSize: 13, color: textSecondary),
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: schedules.map((time) {
                          final active = selectedTime == time;
                          return ChoiceChip(
                            label: Text(time),
                            selected: active,
                            onSelected: (_) =>
                                setSheetState(() => selectedTime = time),
                            selectedColor: _accentColor,
                            backgroundColor: isDarkMode
                                ? const Color(0xFF0F172A)
                                : const Color(0xFFF1F5F9),
                            labelStyle: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: active ? Colors.white : textPrimary,
                            ),
                            side: BorderSide(
                              color: active ? _accentColor : borderColor,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: _accentDark,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                content: Text(
                                  'Reminder set for $medName at $selectedTime!',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _accentColor,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Save Reminder',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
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
}