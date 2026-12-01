import 'package:flutter/material.dart';

class PremiumDashboardScreen extends StatefulWidget {
  const PremiumDashboardScreen({Key? key}) : super(key: key);

  @override
  State<PremiumDashboardScreen> createState() => _PremiumDashboardScreenState();
}

class _PlanData {
  final String id;
  final String title;
  final String badge;
  final String monthlyPrice;
  final String yearlyPrice;
  final String periodLabel;
  final bool isYearlyOnly;
  final String description;
  final List<String> features;
  final IconData icon;
  final Color accent;
  final bool popular;

  const _PlanData({
    required this.id,
    required this.title,
    required this.badge,
    required this.monthlyPrice,
    required this.yearlyPrice,
    required this.periodLabel,
    required this.isYearlyOnly,
    required this.description,
    required this.features,
    required this.icon,
    required this.accent,
    this.popular = false,
  });
}

class _PremiumDashboardScreenState extends State<PremiumDashboardScreen> {
  static const Color _brand = Color(0xFF10B981);
  static const Color _brandDark = Color(0xFF059669);

  bool _annualBilling = false;
  String? _activePlanId;

  final List<_PlanData> _plans = const [
    _PlanData(
      id: 'basic',
      title: 'Basic Health Plan',
      badge: 'Starter',
      monthlyPrice: '\$10',
      yearlyPrice: '\$8',
      periodLabel: '/month',
      isYearlyOnly: false,
      description: 'Standard AI medical assistance and report scanning.',
      features: [
        '50 AI Queries / month',
        'Medical Document Uploads',
        'Dosage & Medicine Guide Access',
        'Standard Email Support',
      ],
      icon: Icons.health_and_safety_rounded,
      accent: Color(0xFF0EA5E9),
    ),
    _PlanData(
      id: 'pro',
      title: 'Pro Care Plan',
      badge: 'Most Popular',
      monthlyPrice: '\$45',
      yearlyPrice: '\$36',
      periodLabel: '/month',
      isYearlyOnly: false,
      description:
          'Advanced diagnostics, priority doctor booking & voice support.',
      features: [
        'Unlimited AI Health Queries',
        'Priority Doctor Booking',
        'Voice Input & Symptom Analysis',
        '24/7 Priority Care Support',
      ],
      icon: Icons.workspace_premium_rounded,
      accent: _brand,
      popular: true,
    ),
    _PlanData(
      id: 'elite',
      title: 'Ultimate Elite Family',
      badge: 'Best Value',
      monthlyPrice: '\$100',
      yearlyPrice: '\$100',
      periodLabel: '/year',
      isYearlyOnly: true,
      description:
          'Complete family coverage with dedicated specialist consultations.',
      features: [
        'All Pro Care Features Included',
        'Family Access (Up to 5 Members)',
        'Direct Video Consultations',
        'Dedicated AI Health Specialist',
      ],
      icon: Icons.diamond_rounded,
      accent: Color(0xFFF59E0B),
    ),
  ];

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
                color: const Color(0xFFF59E0B).withOpacity(0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                size: 18,
                color: Color(0xFFF59E0B),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Premium Membership',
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
          constraints: const BoxConstraints(maxWidth: 1060),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroBanner(isDarkMode),
                const SizedBox(height: 22),

                // Section title + billing cycle toggle
                LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 620;
                    final titleCol = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Choose Your Care Plan',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Flexible plans from \$10 to \$100 designed for individuals & families.',
                          style: TextStyle(fontSize: 13.5, color: textSecondary),
                        ),
                      ],
                    );

                    final toggle = _buildBillingToggle(
                      isDarkMode: isDarkMode,
                      surfaceColor: surfaceColor,
                      borderColor: borderColor,
                      textPrimary: textPrimary,
                      textSecondary: textSecondary,
                    );

                    if (compact) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          titleCol,
                          const SizedBox(height: 14),
                          toggle,
                        ],
                      );
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: titleCol),
                        const SizedBox(width: 16),
                        toggle,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Responsive 3-column grid on desktop, stacked on mobile
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 860;
                    if (!isWide) {
                      return Column(
                        children: _plans
                            .map(
                              (plan) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _buildPlanCard(
                                  plan: plan,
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

                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (int i = 0; i < _plans.length; i++) ...[
                            Expanded(
                              child: _buildPlanCard(
                                plan: _plans[i],
                                isDarkMode: isDarkMode,
                                surfaceColor: surfaceColor,
                                borderColor: borderColor,
                                textPrimary: textPrimary,
                                textSecondary: textSecondary,
                              ),
                            ),
                            if (i < _plans.length - 1)
                              const SizedBox(width: 18),
                          ],
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _buildTrustStrip(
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
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF065F46)],
        ),
        boxShadow: [
          BoxShadow(
            color: _brand.withOpacity(isDarkMode ? 0.16 : 0.22),
            blurRadius: 24,
            offset: const Offset(0, 10),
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
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBBF24).withOpacity(0.18),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFFBBF24).withOpacity(0.45),
                    ),
                  ),
                  child: const Text(
                    '★ HEALTH PLUS MEMBERSHIP',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFDE68A),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Unlock Full AI Health Power',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Get instant AI symptom analysis, priority specialist bookings, and 24/7 digital health guidance.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Colors.white.withOpacity(0.88),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFFFDE68A),
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillingToggle({
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _togglePill(
            label: 'Monthly',
            selected: !_annualBilling,
            onTap: () => setState(() => _annualBilling = false),
            textPrimary: textPrimary,
            textSecondary: textSecondary,
          ),
          _togglePill(
            label: 'Annual • Save 20%',
            selected: _annualBilling,
            onTap: () => setState(() => _annualBilling = true),
            textPrimary: textPrimary,
            textSecondary: textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _togglePill({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? _brand : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard({
    required _PlanData plan,
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final isCurrent = _activePlanId == plan.id;
    final displayPrice =
        _annualBilling && !plan.isYearlyOnly ? plan.yearlyPrice : plan.monthlyPrice;
    final billingNote = plan.isYearlyOnly
        ? 'Billed annually'
        : (_annualBilling ? 'Billed yearly (20% off)' : 'Billed monthly');

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isCurrent
              ? _brand
              : (plan.popular ? plan.accent : borderColor),
          width: (plan.popular || isCurrent) ? 2 : 1,
        ),
        boxShadow: isDarkMode
            ? []
            : [
                BoxShadow(
                  color: plan.popular
                      ? plan.accent.withOpacity(0.12)
                      : const Color(0xFF0F172A).withOpacity(0.04),
                  blurRadius: plan.popular ? 24 : 16,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top badge + icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: plan.accent.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(plan.icon, size: 22, color: plan.accent),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                    decoration: BoxDecoration(
                      color: plan.popular
                          ? plan.accent
                          : plan.accent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isCurrent ? 'Active Plan' : plan.badge,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: plan.popular ? Colors.white : plan.accent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Text(
                plan.title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                plan.description,
                style: TextStyle(
                  fontSize: 13,
                  color: textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),

              // Price row
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    displayPrice,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Text(
                      plan.periodLabel,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                billingNote,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: plan.accent,
                ),
              ),
              const SizedBox(height: 16),
              Divider(height: 1, color: borderColor),
              const SizedBox(height: 16),

              // Features
              ...plan.features.map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 17,
                        color: plan.accent,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          feature,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // CTA button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isCurrent
                  ? null
                  : () => _openCheckoutSheet(
                        context: context,
                        plan: plan,
                        displayPrice: displayPrice,
                        billingNote: billingNote,
                      ),
              style: ElevatedButton.styleFrom(
                backgroundColor: plan.popular
                    ? _brand
                    : (isDarkMode
                        ? const Color(0xFF0F172A)
                        : const Color(0xFFF1F5F9)),
                foregroundColor: plan.popular ? Colors.white : textPrimary,
                disabledBackgroundColor: _brand.withOpacity(0.16),
                disabledForegroundColor: _brandDark,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: plan.popular || isCurrent
                    ? BorderSide.none
                    : BorderSide(color: borderColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                isCurrent ? 'Current Plan' : 'Choose ${plan.title.split(' ').first}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrustStrip({
    required bool isDarkMode,
    required Color surfaceColor,
    required Color borderColor,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final items = const [
      (Icons.verified_user_rounded, 'Private & Secure', 'Encrypted health data'),
      (Icons.bolt_rounded, 'Instant Access', 'Activated immediately'),
      (Icons.autorenew_rounded, 'Cancel Anytime', 'No hidden lock-in fees'),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final widgets = items
              .map(
                (item) => Row(
                  mainAxisSize: isWide ? MainAxisSize.max : MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: _brand.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(item.$1, size: 18, color: _brand),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.$2,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                            ),
                          ),
                          Text(
                            item.$3,
                            style:
                                TextStyle(fontSize: 11.5, color: textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
              .toList();

          if (!isWide) {
            return Column(
              children: [
                widgets[0],
                const SizedBox(height: 12),
                widgets[1],
                const SizedBox(height: 12),
                widgets[2],
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: widgets[0]),
              const SizedBox(width: 12),
              Expanded(child: widgets[1]),
              const SizedBox(width: 12),
              Expanded(child: widgets[2]),
            ],
          );
        },
      ),
    );
  }

  void _openCheckoutSheet({
    required BuildContext context,
    required _PlanData plan,
    required String displayPrice,
    required String billingNote,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final sheetBg = isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final textPrimary =
        isDarkMode ? const Color(0xFFF8FAFC) : const Color(0xFF0F172A);
    final textSecondary =
        isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor =
        isDarkMode ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

    showModalBottomSheet(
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
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: plan.accent.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(plan.icon, color: plan.accent, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plan.title,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: textPrimary,
                              ),
                            ),
                            Text(
                              '$displayPrice${plan.periodLabel} • $billingNote',
                              style:
                                  TextStyle(fontSize: 13, color: textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? const Color(0xFF0F172A)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Included Benefits',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...plan.features.map(
                          (f) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Icon(Icons.check_rounded,
                                    size: 16, color: plan.accent),
                                const SizedBox(width: 8),
                                Text(
                                  f,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(sheetCtx);
                        setState(() => _activePlanId = plan.id);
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
                                '${plan.title} ($displayPrice${plan.periodLabel}) activated!',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _brand,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Confirm & Upgrade ($displayPrice${plan.periodLabel})',
                        style: const TextStyle(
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
  }
}