import 'dart:async';
import 'package:flutter/material.dart';

// ───────────────────────── Shared store (one for the whole app) ─────────────────────────

final clinicStore = Store();

// ───────────────────────── Design tokens ─────────────────────────

class _C {
  final Color bg, card, ink, muted, line, brand, brandSoft, warn, warnSoft,
      danger, video, videoSoft;
  const _C(
    this.bg,
    this.card,
    this.ink,
    this.muted,
    this.line,
    this.brand,
    this.brandSoft,
    this.warn,
    this.warnSoft,
    this.danger,
    this.video,
    this.videoSoft,
  );

  static const _light = _C(
    Color(0xFFF4F8F6),
    Colors.white,
    Color(0xFF0B2B2A),
    Color(0xFF5B7270),
    Color(0xFFDCE7E3),
    Color(0xFF0F766E),
    Color(0xFFD5EFE8),
    Color(0xFFE8590C),
    Color(0xFFFFEBDD),
    Color(0xFFC62828),
    Color(0xFF2563EB),
    Color(0xFFDBEAFE),
  );
  static const _dark = _C(
    Color(0xFF0A1514),
    Color(0xFF12211F),
    Color(0xFFEAF5F2),
    Color(0xFF93AAA6),
    Color(0xFF223634),
    Color(0xFF2DD4BF),
    Color(0xFF123B37),
    Color(0xFFFF9A5C),
    Color(0xFF3A2416),
    Color(0xFFFF8A80),
    Color(0xFF60A5FA),
    Color(0xFF1E3A8A),
  );

  static _C of(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? _dark : _light;
}

const _avatarColors = [
  Color(0xFF0F766E),
  Color(0xFF3B82F6),
  Color(0xFF8B5CF6),
  Color(0xFFE5533F),
  Color(0xFFD97706),
  Color(0xFF0891B2),
];

Color _colorFor(String s) =>
    _avatarColors[s.codeUnits.fold<int>(0, (a, b) => a + b) % _avatarColors.length];

String _initialsOf(String name) {
  final parts = name.replaceFirst('Dr. ', '').trim().split(RegExp(r'\s+'));
  return parts.take(2).map((w) => w.isEmpty ? '' : w[0].toUpperCase()).join();
}

const _deptIcons = <String, IconData>{
  'Cardiology': Icons.favorite_rounded,
  'Neurology': Icons.psychology_rounded,
  'Pediatrics': Icons.child_care_rounded,
  'Orthopedics': Icons.accessibility_new_rounded,
  'Dermatology': Icons.face_retouching_natural_rounded,
  'General medicine': Icons.medical_services_rounded,
};

// ───────────────────────── Small shared widgets ─────────────────────────

class _Card extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? borderColor, fill;
  final EdgeInsets padding;
  const _Card({
    required this.child,
    this.onTap,
    this.borderColor,
    this.fill,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return Material(
      color: fill ?? c.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderColor ?? c.line),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color fg, bg;
  final IconData? icon;
  const _Pill(this.text, this.fg, this.bg, {this.icon});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg),
          ),
        ]),
      );
}

class _Avatar extends StatelessWidget {
  final String name;
  final double size;
  const _Avatar(this.name, {this.size = 46});

  @override
  Widget build(BuildContext context) {
    final col = _colorFor(name);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: col.withOpacity(0.15),
        borderRadius: BorderRadius.circular(size * 0.34),
      ),
      child: Text(
        _initialsOf(name),
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: col,
          fontSize: size * 0.34,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 16, color: c.muted),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13.5, height: 1.3, color: c.muted),
          ),
        ),
      ]),
    );
  }
}

/// Centers content and limits width so it looks good on wide browser windows too.
class _Page extends StatelessWidget {
  final List<Widget> children;
  const _Page(this.children);

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: children,
          ),
        ),
      );
}

AppBar _appBar(BuildContext context, String title, {List<Widget>? actions}) {
  final c = _C.of(context);
  return AppBar(
    backgroundColor: c.bg,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    foregroundColor: c.ink,
    title: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w800,
        fontSize: 22,
        letterSpacing: -0.4,
      ),
    ),
    actions: actions,
  );
}

// ───────────────────────── Screens used by the home screen ─────────────────────────

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return ListenableBuilder(
      listenable: clinicStore,
      builder: (context, _) => Scaffold(
        backgroundColor: c.bg,
        appBar: _appBar(context, 'My appointments', actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton.filledTonal(
              tooltip: 'Doctors',
              style: IconButton.styleFrom(
                backgroundColor: c.brandSoft,
                foregroundColor: c.brand,
              ),
              icon: const Icon(Icons.medical_services_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DoctorsScreen()),
              ),
            ),
          ),
        ]),
        body: SafeArea(
          child: AppointmentsPage(
            store: clinicStore,
            onBook: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookScreen()),
            ),
          ),
        ),
      ),
    );
  }
}

class BookScreen extends StatelessWidget {
  final Doctor? doctor;
  final VisitMode initialMode;
  const BookScreen({
    super.key,
    this.doctor,
    this.initialMode = VisitMode.clinic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.of(context).bg,
      appBar: _appBar(context, 'Book appointment'),
      body: SafeArea(
        child: BookingPage(
          store: clinicStore,
          initialDoctor: doctor,
          initialMode: initialMode,
          onDone: () => Navigator.pop(context),
        ),
      ),
    );
  }
}

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: clinicStore,
      builder: (context, _) => Scaffold(
        backgroundColor: _C.of(context).bg,
        appBar: _appBar(context, 'Doctors'),
        body: SafeArea(
          child: DoctorsPage(
            store: clinicStore,
            onBook: (d, mode) => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookScreen(doctor: d, initialMode: mode),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── Models ─────────────────────────

class Doctor {
  final int id, years;
  final String name, dept, degree;
  const Doctor(this.id, this.name, this.dept, this.years, this.degree);
  String get initials =>
      name.replaceFirst('Dr. ', '').split(' ').map((w) => w[0]).join();
}

enum Status { booked, waiting, done, cancelled }

enum VisitMode { clinic, video }

class Appt {
  final int id, age, doctorId, day;
  final String name, phone, gender, dept, reason, time;
  final VisitMode mode;
  Status status;
  int? ticket;

  Appt({
    required this.id,
    required this.name,
    required this.age,
    required this.phone,
    required this.dept,
    required this.doctorId,
    required this.day,
    required this.time,
    this.gender = 'Female',
    this.reason = '',
    this.mode = VisitMode.clinic,
    this.status = Status.booked,
    this.ticket,
  });

  bool get isVideo => mode == VisitMode.video;
}

const departments = <(String, String)>[
  ('Cardiology', 'Heart and blood pressure'),
  ('Neurology', 'Brain and nerves'),
  ('Pediatrics', 'Children’s health'),
  ('Orthopedics', 'Bones and joints'),
  ('Dermatology', 'Skin, hair and nails'),
  ('General medicine', 'Check-ups and common illness'),
];

const doctors = <Doctor>[
  Doctor(1, 'Dr. Ayesha Khan', 'Cardiology', 18, 'MBBS, FCPS'),
  Doctor(2, 'Dr. Imran Shah', 'Cardiology', 12, 'MBBS, MRCP'),
  Doctor(3, 'Dr. Sana Memon', 'Neurology', 15, 'MBBS, FCPS'),
  Doctor(4, 'Dr. Bilal Ahmed', 'Pediatrics', 9, 'MBBS, DCH'),
  Doctor(5, 'Dr. Farah Naz', 'Pediatrics', 14, 'MBBS, FCPS'),
  Doctor(6, 'Dr. Kamran Ali', 'Orthopedics', 20, 'MBBS, MS Ortho'),
  Doctor(7, 'Dr. Hina Soomro', 'Dermatology', 8, 'MBBS, FCPS'),
  Doctor(8, 'Dr. Usman Raza', 'General medicine', 11, 'MBBS'),
  Doctor(9, 'Dr. Zara Qureshi', 'General medicine', 6, 'MBBS'),
];

Doctor doctorById(int id) => doctors.firstWhere((d) => d.id == id);

// ───────────────────────── Store ─────────────────────────

class Store extends ChangeNotifier {
  static final List<String> times = [
    for (var h = 9; h < 17; h++) ...['$h:00', '$h:30'],
  ];

  int _nextId = 10, _nextTicket = 3;

  final List<Appt> appts = [
    Appt(
      id: 1,
      name: 'Nadia Hussain',
      age: 34,
      phone: '0300-1234567',
      dept: 'Cardiology',
      doctorId: 1,
      day: 0,
      time: '9:30',
      reason: 'Chest pain',
      mode: VisitMode.clinic,
      status: Status.waiting,
      ticket: 1,
    ),
    Appt(
      id: 2,
      name: 'Hamza Ali',
      age: 58,
      phone: '0321-7654321',
      dept: 'Cardiology',
      doctorId: 2,
      day: 0,
      time: '10:00',
      reason: 'Online ECG follow-up',
      mode: VisitMode.video,
      status: Status.waiting,
      ticket: 2,
    ),
    Appt(
      id: 3,
      name: 'Sara Baloch',
      age: 6,
      phone: '0333-9988776',
      dept: 'Pediatrics',
      doctorId: 4,
      day: 0,
      time: '11:00',
      reason: 'Fever',
      mode: VisitMode.clinic,
    ),
    Appt(
      id: 4,
      name: 'Ahmed Leghari',
      age: 45,
      phone: '0345-1122334',
      dept: 'Orthopedics',
      doctorId: 6,
      day: 0,
      time: '14:30',
      reason: 'Knee pain',
      mode: VisitMode.clinic,
    ),
    Appt(
      id: 5,
      name: 'Mariam Jatoi',
      age: 29,
      phone: '0312-5566778',
      dept: 'Dermatology',
      doctorId: 7,
      day: 1,
      time: '10:30',
      reason: 'Skin rash consultation',
      mode: VisitMode.video,
    ),
    Appt(
      id: 6,
      name: 'Zubair Khoso',
      age: 41,
      phone: '0301-4455667',
      dept: 'Neurology',
      doctorId: 3,
      day: 1,
      time: '12:00',
      reason: 'Migraine',
      mode: VisitMode.clinic,
    ),
  ];

  static int minutes(String t) {
    final p = t.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }

  bool _taken(int doc, int day, String t) => appts.any((a) =>
      a.doctorId == doc &&
      a.day == day &&
      a.time == t &&
      a.status != Status.cancelled);

  bool slotOk(int doc, int day, String t) {
    if (_taken(doc, day, t)) return false;
    if (day == 0) {
      final n = DateTime.now();
      if (minutes(t) <= n.hour * 60 + n.minute) return false;
    }
    return true;
  }

  int free(int doc, int day) =>
      times.where((t) => slotOk(doc, day, t)).length;

  List<Appt> get waiting =>
      appts.where((a) => a.status == Status.waiting).toList();

  List<Appt> get upcoming =>
      appts.where((a) => a.status == Status.booked).toList()
        ..sort((a, b) => a.day != b.day
            ? a.day.compareTo(b.day)
            : minutes(a.time).compareTo(minutes(b.time)));

  int get seen => appts.where((a) => a.status == Status.done).length;

  Appt book({
    required String name,
    required int age,
    required String phone,
    required String gender,
    required String reason,
    required Doctor doctor,
    required int day,
    required String time,
    VisitMode mode = VisitMode.clinic,
  }) {
    final a = Appt(
      id: _nextId++,
      name: name,
      age: age,
      phone: phone,
      gender: gender,
      reason: reason,
      dept: doctor.dept,
      doctorId: doctor.id,
      day: day,
      time: time,
      mode: mode,
    );
    appts.add(a);
    notifyListeners();
    return a;
  }

  void checkIn(Appt a) {
    a.status = Status.waiting;
    a.ticket = _nextTicket++;
    notifyListeners();
  }

  void finish(Appt a) {
    a.status = Status.done;
    notifyListeners();
  }

  void cancel(Appt a) {
    a.status = Status.cancelled;
    notifyListeners();
  }
}

// ───────────────────────── Helpers ─────────────────────────

String fmtTime(String t) {
  final p = t.split(':');
  final h = int.parse(p[0]);
  return '${h % 12 == 0 ? 12 : h % 12}:${p[1]} ${h < 12 ? 'AM' : 'PM'}';
}

String dayLabel(int n) {
  if (n == 0) return 'Today';
  if (n == 1) return 'Tomorrow';
  final d = DateTime.now().add(Duration(days: n));
  const w = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const m = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${w[d.weekday - 1]}, ${d.day} ${m[d.month - 1]}';
}

void snack(BuildContext c, String msg) {
  ScaffoldMessenger.of(c)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ));
}

// ───────────────────────── Appointments page ─────────────────────────

enum _ModeFilter { all, video, clinic }

class AppointmentsPage extends StatefulWidget {
  final Store store;
  final VoidCallback onBook;
  const AppointmentsPage({
    super.key,
    required this.store,
    required this.onBook,
  });

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  _ModeFilter _filter = _ModeFilter.all;

  List<Appt> _applyFilter(List<Appt> list) {
    if (_filter == _ModeFilter.video) {
      return list.where((a) => a.isVideo).toList();
    }
    if (_filter == _ModeFilter.clinic) {
      return list.where((a) => !a.isVideo).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    final waitingAll = widget.store.waiting;
    final upcomingAll = widget.store.upcoming;
    final waiting = _applyFilter(waitingAll);
    final upcoming = _applyFilter(upcomingAll);
    final videoCount =
        [...waitingAll, ...upcomingAll].where((a) => a.isVideo).length;

    return _Page([
      Row(children: [
        _Stat('${waitingAll.length}', 'Waiting now', Icons.hourglass_top_rounded,
            c.warn, c.warnSoft),
        const SizedBox(width: 10),
        _Stat('$videoCount', 'Video calls', Icons.videocam_rounded, c.video,
            c.videoSoft),
        const SizedBox(width: 10),
        _Stat('${upcomingAll.length}', 'Upcoming', Icons.event_rounded, c.brand,
            c.brandSoft),
        const SizedBox(width: 10),
        _Stat('${widget.store.seen}', 'Seen', Icons.check_circle_rounded,
            const Color(0xFF16A34A), const Color(0xFF16A34A).withOpacity(.12)),
      ]),
      const SizedBox(height: 18),

      // Mode Filter Bar
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: c.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.line),
        ),
        child: Row(children: [
          _filterChip('All visits', _ModeFilter.all, Icons.apps_rounded, c.brand, c),
          _filterChip('Video Call', _ModeFilter.video, Icons.videocam_rounded, c.video, c),
          _filterChip('Clinic Visit', _ModeFilter.clinic, Icons.local_hospital_rounded, c.brand, c),
        ]),
      ),
      const SizedBox(height: 20),

      _Heading('Waiting now', waiting.length, c.warn),
      if (waiting.isEmpty)
        const _Empty(Icons.event_available_rounded, 'No patients are waiting.'),
      for (final a in waiting) ApptCard(a: a, store: widget.store),
      const SizedBox(height: 14),
      _Heading('Coming soon', upcoming.length, c.brand),
      if (upcoming.isEmpty)
        const _Empty(
          Icons.calendar_month_rounded,
          'No upcoming appointments. Tap Book new appointment to add one.',
        ),
      for (final a in upcoming) ApptCard(a: a, store: widget.store),
      const SizedBox(height: 10),
      SizedBox(
        height: 56,
        child: FilledButton.icon(
          onPressed: widget.onBook,
          style: FilledButton.styleFrom(
            backgroundColor: c.brand,
            foregroundColor: c.bg,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Book new appointment'),
        ),
      ),
    ]);
  }

  Widget _filterChip(
      String label, _ModeFilter value, IconData icon, Color accent, _C c) {
    final sel = _filter == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _filter = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: sel ? accent : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: sel ? Colors.white : c.muted),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: sel ? Colors.white : c.ink,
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

class _Stat extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final Color color, soft;
  const _Stat(this.value, this.label, this.icon, this.color, this.soft);

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: c.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.line),
        ),
        child: Column(children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: c.ink,
              height: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, height: 1.2, color: c.muted),
          ),
        ]),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  final String text;
  final int count;
  final Color color;
  const _Heading(this.text, this.count, this.color);

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(
          width: 4,
          height: 20,
          decoration:
              BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: c.ink,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(width: 8),
        _Pill('$count', color, color.withOpacity(.14)),
      ]),
    );
  }
}

class _Empty extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Empty(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        decoration: BoxDecoration(
          border: Border.all(color: c.line, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(children: [
          Icon(icon, size: 30, color: c.muted),
          const SizedBox(height: 8),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(color: c.muted, height: 1.4),
          ),
        ]),
      ),
    );
  }
}

class ApptCard extends StatelessWidget {
  final Appt a;
  final Store store;
  const ApptCard({super.key, required this.a, required this.store});

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    final waiting = a.status == Status.waiting;
    final d = doctorById(a.doctorId);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _Card(
        borderColor: a.isVideo
            ? c.video.withOpacity(.45)
            : (waiting ? c.warn.withOpacity(.5) : null),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            if (waiting)
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.warnSoft,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '#${a.ticket}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: c.warn,
                  ),
                ),
              )
            else
              _Avatar(a.name),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.name,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: c.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${a.age} yrs · ${a.gender}',
                    style: TextStyle(fontSize: 13, color: c.muted),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                a.isVideo
                    ? _Pill('Video Call', c.video, c.videoSoft,
                        icon: Icons.videocam_rounded)
                    : _Pill('Clinic Visit', c.brand, c.brandSoft,
                        icon: Icons.local_hospital_rounded),
                const SizedBox(height: 5),
                waiting
                    ? _Pill('Waiting', c.warn, c.warnSoft,
                        icon: Icons.hourglass_top_rounded)
                    : _Pill('Booked', c.muted, c.line.withOpacity(0.55)),
              ],
            ),
          ]),
          const SizedBox(height: 10),
          _InfoRow(_deptIcons[a.dept] ?? Icons.medical_services_rounded,
              '${a.dept} with ${d.name}'),
          _InfoRow(Icons.schedule_rounded,
              '${dayLabel(a.day)} at ${fmtTime(a.time)}'),
          _InfoRow(Icons.notes_rounded,
              a.reason.isEmpty ? 'No reason given' : a.reason),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
              child: a.isVideo
                  ? FilledButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VideoCallScreen(
                              appt: a,
                              doctor: d,
                              store: store,
                            ),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: c.video,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(46),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      icon: const Icon(Icons.videocam_rounded, size: 20),
                      label: const Text('Start Video Call'),
                    )
                  : (waiting
                      ? FilledButton.icon(
                          onPressed: () {
                            store.finish(a);
                            snack(context, 'Visit finished');
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: c.brand,
                            foregroundColor: c.bg,
                            minimumSize: const Size.fromHeight(46),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          icon: const Icon(Icons.done_all_rounded, size: 20),
                          label: const Text('Call in and finish'),
                        )
                      : FilledButton.tonalIcon(
                          onPressed: () {
                            store.checkIn(a);
                            snack(context, 'Checked in. Ticket #${a.ticket}');
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: c.brandSoft,
                            foregroundColor: c.brand,
                            minimumSize: const Size.fromHeight(46),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          icon: const Icon(Icons.login_rounded, size: 20),
                          label: const Text('Check in'),
                        )),
            ),
            const SizedBox(width: 8),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: c.danger,
                minimumSize: const Size(0, 46),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
              onPressed: () {
                store.cancel(a);
                snack(context, 'Appointment cancelled');
              },
              child: const Text('Cancel'),
            ),
          ]),
        ]),
      ),
    );
  }
}

// ───────────────────────── Doctors page ─────────────────────────

class DoctorsPage extends StatelessWidget {
  final Store store;
  final void Function(Doctor, VisitMode) onBook;
  const DoctorsPage({super.key, required this.store, required this.onBook});

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    return _Page([
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Text(
          'All doctors — book an online video call or manual clinic visit',
          style: TextStyle(fontSize: 14.5, color: c.muted),
        ),
      ),
      for (final d in doctors)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DoctorCard(
            d: d,
            store: store,
            onBookClinic: () => onBook(d, VisitMode.clinic),
            onBookVideo: () => onBook(d, VisitMode.video),
          ),
        ),
    ]);
  }
}

class DoctorCard extends StatelessWidget {
  final Doctor d;
  final Store store;
  final VoidCallback? onBookClinic, onBookVideo, onTap;
  const DoctorCard({
    super.key,
    required this.d,
    required this.store,
    this.onBookClinic,
    this.onBookVideo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = _C.of(context);
    final f0 = store.free(d.id, 0), f1 = store.free(d.id, 1);
    final ratio = f0 / Store.times.length;
    final barColor = f0 == 0 ? c.warn : (ratio < .3 ? c.warn : c.brand);

    return _Card(
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          _Avatar(d.name, size: 52),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d.name,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${d.dept} · ${d.degree}',
                  style: TextStyle(fontSize: 13, color: c.muted),
                ),
              ],
            ),
          ),
          _Pill('${d.years} yrs', c.brand, c.brandSoft,
              icon: Icons.workspace_premium_rounded),
        ]),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            color: barColor,
            backgroundColor: c.line,
          ),
        ),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(
            f0 > 0 ? '$f0 slots free today' : 'Full today',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: barColor,
            ),
          ),
          Text(
            '$f1 free tomorrow',
            style: TextStyle(fontSize: 12.5, color: c.muted),
          ),
        ]),
        if (onBookClinic != null || onBookVideo != null) ...[
          const SizedBox(height: 14),
          Row(children: [
            if (onBookClinic != null)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onBookClinic,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: c.brand,
                    side: BorderSide(color: c.brand.withOpacity(.5), width: 1.4),
                    minimumSize: const Size.fromHeight(44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  icon: const Icon(Icons.local_hospital_rounded, size: 17),
                  label: const Text('Clinic Visit'),
                ),
              ),
            if (onBookClinic != null && onBookVideo != null)
              const SizedBox(width: 10),
            if (onBookVideo != null)
              Expanded(
                child: FilledButton.icon(
                  onPressed: onBookVideo,
                  style: FilledButton.styleFrom(
                    backgroundColor: c.video,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  icon: const Icon(Icons.videocam_rounded, size: 18),
                  label: const Text('Video Call'),
                ),
              ),
          ]),
        ],
      ]),
    );
  }
}

// ───────────────────────── Booking page ─────────────────────────

class BookingPage extends StatefulWidget {
  final Store store;
  final Doctor? initialDoctor;
  final VisitMode initialMode;
  final VoidCallback onDone;
  const BookingPage({
    super.key,
    required this.store,
    this.initialDoctor,
    this.initialMode = VisitMode.clinic,
    required this.onDone,
  });
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int step = 1, day = 0;
  String? dept, time;
  Doctor? doctor;
  late VisitMode mode;
  String gender = 'Female';
  final formKey = GlobalKey<FormState>();
  final nameC = TextEditingController(),
      ageC = TextEditingController(),
      phoneC = TextEditingController(),
      reasonC = TextEditingController();

  @override
  void initState() {
    super.initState();
    mode = widget.initialMode;
    final d = widget.initialDoctor;
    if (d != null) {
      doctor = d;
      dept = d.dept;
      step = 3;
    }
  }

  @override
  void dispose() {
    nameC.dispose();
    ageC.dispose();
    phoneC.dispose();
    reasonC.dispose();
    super.dispose();
  }

  void save({bool startCallNow = false}) {
    if (!formKey.currentState!.validate()) return;
    if (!widget.store.slotOk(doctor!.id, day, time!)) {
      snack(context, 'That time was just taken. Pick another.');
      setState(() {
        step = 3;
        time = null;
      });
      return;
    }
    final booked = widget.store.book(
      name: nameC.text.trim(),
      age: int.parse(ageC.text),
      phone: phoneC.text.trim(),
      gender: gender,
      reason: reasonC.text.trim(),
      doctor: doctor!,
      day: day,
      time: time!,
      mode: mode,
    );

    if (startCallNow && mode == VisitMode.video) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => VideoCallScreen(
            appt: booked,
            doctor: doctor!,
            store: widget.store,
          ),
        ),
      );
    } else {
      snack(
        context,
        mode == VisitMode.video
            ? 'Video call booked for ${nameC.text.trim()}'
            : 'Clinic visit booked for ${nameC.text.trim()}',
      );
      widget.onDone();
    }
  }

  InputDecoration _dec(_C c, String label, IconData icon) {
    OutlineInputBorder b(Color col, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: col, width: w),
        );
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: c.muted),
      filled: true,
      fillColor: c.card,
      border: b(c.line),
      enabledBorder: b(c.line),
      focusedBorder: b(c.brand, 1.8),
      errorBorder: b(c.danger),
      focusedErrorBorder: b(c.danger, 1.8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _Page([
      _stepper(),
      const SizedBox(height: 22),
      if (step == 1) _deptStep(),
      if (step == 2) _doctorStep(),
      if (step == 3) _timeStep(),
      if (step == 4) _patientStep(),
    ]);
  }

  Widget _stepper() {
    const names = ['Department', 'Doctor', 'Mode & Time', 'Patient'];
    final c = _C.of(context);
    return Column(children: [
      Row(children: [
        for (var i = 0; i < 4; i++)
          Expanded(
            child: Column(children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i + 1 <= step ? c.brand : c.card,
                  border: Border.all(
                      color: i + 1 <= step ? c.brand : c.line, width: 1.5),
                ),
                child: i + 1 < step
                    ? Icon(Icons.check_rounded, size: 18, color: c.bg)
                    : Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: i + 1 == step ? c.bg : c.muted,
                        ),
                      ),
              ),
              const SizedBox(height: 6),
              Text(
                names[i],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight:
                      i + 1 == step ? FontWeight.w800 : FontWeight.w500,
                  color: i + 1 == step ? c.ink : c.muted,
                ),
              ),
            ]),
          ),
      ]),
      const SizedBox(height: 14),
      ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: LinearProgressIndicator(
          value: step / 4,
          minHeight: 5,
          color: c.brand,
          backgroundColor: c.line,
        ),
      ),
    ]);
  }

  Widget _title(String t, [String? sub]) {
    final c = _C.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          t,
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: c.ink,
            letterSpacing: -0.4,
          ),
        ),
        if (sub != null) ...[
          const SizedBox(height: 3),
          Text(sub, style: TextStyle(fontSize: 14, color: c.muted)),
        ],
      ]),
    );
  }

  Widget _back(int to) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => setState(() => step = to),
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Back'),
          ),
        ),
      );

  Widget _deptStep() {
    final c = _C.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _title('Which department?', 'Pick the area that fits the visit.'),
      for (final d in departments)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _Card(
            onTap: () => setState(() {
              dept = d.$1;
              step = 2;
            }),
            child: Row(children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: c.brandSoft,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _deptIcons[d.$1] ?? Icons.medical_services_rounded,
                  color: c.brand,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.$1,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${d.$2} · ${doctors.where((x) => x.dept == d.$1).length} doctors',
                      style: TextStyle(fontSize: 13, color: c.muted),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: c.muted),
            ]),
          ),
        ),
    ]);
  }

  Widget _doctorStep() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Choose a doctor', dept),
          for (final d in doctors.where((x) => x.dept == dept))
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DoctorCard(
                d: d,
                store: widget.store,
                onTap: () => setState(() {
                  doctor = d;
                  time = null;
                  step = 3;
                }),
              ),
            ),
          _back(1),
        ],
      );

  Widget _timeStep() {
    final d = doctor!, c = _C.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _title('Treatment mode & time', 'with ${d.name}'),

      // Online Video Call vs Manual Clinic Visit cards
      Row(children: [
        Expanded(
          child: _modeChoice(
            title: 'Online Video Call',
            subtitle: 'Connect live online',
            icon: Icons.videocam_rounded,
            accent: c.video,
            soft: c.videoSoft,
            selected: mode == VisitMode.video,
            c: c,
            onTap: () => setState(() => mode = VisitMode.video),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _modeChoice(
            title: 'Manual Clinic Visit',
            subtitle: 'In-person checkup',
            icon: Icons.local_hospital_rounded,
            accent: c.brand,
            soft: c.brandSoft,
            selected: mode == VisitMode.clinic,
            c: c,
            onTap: () => setState(() => mode = VisitMode.clinic),
          ),
        ),
      ]),
      const SizedBox(height: 18),

      // Day selector
      SizedBox(
        height: 74,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, n) {
            final sel = day == n;
            return InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => setState(() {
                day = n;
                time = null;
              }),
              child: Container(
                width: 112,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: sel ? c.brand : c.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: sel ? c.brand : c.line),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dayLabel(n),
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                        color: sel ? c.bg : c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${widget.store.free(d.id, n)} free',
                      style: TextStyle(
                        fontSize: 12,
                        color: sel ? c.bg.withOpacity(.85) : c.muted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 18),

      // Time slots
      Wrap(spacing: 10, runSpacing: 10, children: [
        for (final t in Store.times) _slot(d, t, c),
      ]),
      const SizedBox(height: 22),
      Row(children: [
        OutlinedButton.icon(
          onPressed: () => setState(() => step = 2),
          style: OutlinedButton.styleFrom(
            foregroundColor: c.ink,
            minimumSize: const Size(0, 50),
            side: BorderSide(color: c.line, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.arrow_back_rounded, size: 18),
          label: const Text('Back'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(
            onPressed: time == null ? null : () => setState(() => step = 4),
            style: FilledButton.styleFrom(
              backgroundColor: mode == VisitMode.video ? c.video : c.brand,
              foregroundColor: mode == VisitMode.video ? Colors.white : c.bg,
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: const Text('Continue'),
          ),
        ),
      ]),
    ]);
  }

  Widget _modeChoice({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
    required Color soft,
    required bool selected,
    required _C c,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? soft : c.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? accent : c.line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accent, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: c.ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: c.muted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _slot(Doctor d, String t, _C c) {
    final ok = widget.store.slotOk(d.id, day, t);
    final sel = time == t;
    final activeColor = mode == VisitMode.video ? c.video : c.brand;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: ok ? () => setState(() => time = t) : null,
      child: Container(
        width: 96,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: sel ? activeColor : (ok ? c.card : Colors.transparent),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: sel ? activeColor : c.line),
        ),
        child: Text(
          fmtTime(t),
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: sel
                ? (mode == VisitMode.video ? Colors.white : c.bg)
                : (ok ? c.ink : c.muted.withOpacity(.55)),
            decoration: ok ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
    );
  }

  Widget _patientStep() {
    final d = doctor!, c = _C.of(context);
    final isVideo = mode == VisitMode.video;
    return Form(
      key: formKey,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _title('Patient details'),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isVideo ? c.videoSoft : c.brandSoft,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(children: [
            _Avatar(d.name, size: 46),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: c.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${isVideo ? 'Online Video Call' : 'Manual Clinic Visit'} · ${dayLabel(day)} at ${fmtTime(time!)}',
                    style: TextStyle(fontSize: 13, color: c.muted),
                  ),
                ],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 18),
        TextFormField(
          controller: nameC,
          textCapitalization: TextCapitalization.words,
          decoration: _dec(c, 'Patient name', Icons.person_outline_rounded),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Enter the patient’s name' : null,
        ),
        const SizedBox(height: 14),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: TextFormField(
              controller: ageC,
              keyboardType: TextInputType.number,
              decoration: _dec(c, 'Age', Icons.cake_outlined),
              validator: (v) {
                final n = int.tryParse(v ?? '');
                return (n == null || n < 0 || n > 120)
                    ? 'Enter a valid age'
                    : null;
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: gender,
              decoration: _dec(c, 'Gender', Icons.wc_rounded),
              borderRadius: BorderRadius.circular(14),
              items: const ['Female', 'Male', 'Other']
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => setState(() => gender = v!),
            ),
          ),
        ]),
        const SizedBox(height: 14),
        TextFormField(
          controller: phoneC,
          keyboardType: TextInputType.phone,
          decoration: _dec(c, 'Phone', Icons.phone_outlined),
          validator: (v) =>
              (v == null || v.trim().length < 7) ? 'Enter a phone number' : null,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: reasonC,
          maxLines: 3,
          decoration: _dec(c, 'Reason for visit', Icons.notes_rounded),
        ),
        const SizedBox(height: 22),
        if (isVideo) ...[
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => save(startCallNow: true),
              style: FilledButton.styleFrom(
                backgroundColor: c.video,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: const Icon(Icons.videocam_rounded),
              label: const Text('Book & Start Video Call Now'),
            ),
          ),
          const SizedBox(height: 10),
        ],
        Row(children: [
          OutlinedButton.icon(
            onPressed: () => setState(() => step = 3),
            style: OutlinedButton.styleFrom(
              foregroundColor: c.ink,
              minimumSize: const Size(0, 52),
              side: BorderSide(color: c.line, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Back'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.icon(
              onPressed: () => save(startCallNow: false),
              style: FilledButton.styleFrom(
                backgroundColor: isVideo ? c.card : c.brand,
                foregroundColor: isVideo ? c.video : c.bg,
                side: isVideo ? BorderSide(color: c.video, width: 1.4) : null,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: Text(
                isVideo ? 'Schedule for Later' : 'Confirm Clinic Visit',
              ),
            ),
          ),
        ]),
      ]),
    );
  }
}

// ───────────────────────── Live Video Call Screen ─────────────────────────

class VideoCallScreen extends StatefulWidget {
  final Appt appt;
  final Doctor doctor;
  final Store store;

  const VideoCallScreen({
    super.key,
    required this.appt,
    required this.doctor,
    required this.store,
  });

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  Timer? _connectTimer;
  Timer? _durationTimer;
  bool _connected = false;
  int _seconds = 0;
  bool _muted = false;
  bool _cameraOff = false;
  bool _speakerOn = true;

  final TextEditingController _chatC = TextEditingController();
  final List<Map<String, String>> _messages = [];

  @override
  void initState() {
    super.initState();
    _connectTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        _connected = true;
        _messages.add({
          'sender': 'doctor',
          'text':
              'Hello ${widget.appt.name}, I am ${widget.doctor.name}. Let us discuss your symptoms.',
        });
      });
      _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() => _seconds++);
      });
    });
  }

  @override
  void dispose() {
    _connectTimer?.cancel();
    _durationTimer?.cancel();
    _chatC.dispose();
    super.dispose();
  }

  String get _duration {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _endAndComplete() {
    widget.store.finish(widget.appt);
    final callTime = _duration;
    Navigator.pop(context);
    snack(
      context,
      'Video consultation with ${widget.doctor.name} completed ($callTime)',
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.doctor;
    final col = _colorFor(d.name);

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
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
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _connected
                                ? const Color(0xFF22C55E)
                                : const Color(0xFFF59E0B),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _connected ? 'Live • $_duration' : 'Connecting...',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ]),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(mainAxisSize: MainAxisSize.min, children: [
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
                      ]),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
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
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Stack(children: [
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 112,
                              height: 112,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: col,
                                boxShadow: [
                                  BoxShadow(
                                    color: col.withOpacity(0.42),
                                    blurRadius: 28,
                                    spreadRadius: 4,
                                  ),
                                ],
                              ),
                              child: Text(
                                _initialsOf(d.name),
                                style: const TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              d.name,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${d.dept} · ${d.degree}',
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
                                _connected
                                    ? 'Patient: ${widget.appt.name}'
                                    : 'Connecting to ${d.name}...',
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
                      Positioned(
                        right: 16,
                        bottom: 16,
                        child: Container(
                          width: 108,
                          height: 140,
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
                                _cameraOff
                                    ? Icons.videocam_off_rounded
                                    : Icons.person_rounded,
                                color: _cameraOff
                                    ? Colors.redAccent
                                    : Colors.white70,
                                size: 34,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _cameraOff ? 'Cam Off' : widget.appt.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _ctrl(
                        _muted ? Icons.mic_off_rounded : Icons.mic_rounded,
                        _muted ? 'Unmute' : 'Mute',
                        _muted,
                        () => setState(() => _muted = !_muted),
                      ),
                      _ctrl(
                        _cameraOff
                            ? Icons.videocam_off_rounded
                            : Icons.videocam_rounded,
                        _cameraOff ? 'Cam Off' : 'Camera',
                        _cameraOff,
                        () => setState(() => _cameraOff = !_cameraOff),
                      ),
                      _ctrl(
                        _speakerOn
                            ? Icons.volume_up_rounded
                            : Icons.volume_off_rounded,
                        'Speaker',
                        !_speakerOn,
                        () => setState(() => _speakerOn = !_speakerOn),
                      ),
                      _ctrl(
                        Icons.chat_bubble_rounded,
                        'Chat',
                        false,
                        _openChat,
                      ),
                      InkWell(
                        onTap: _endAndComplete,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF4444),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(Icons.call_end_rounded,
                              color: Colors.white, size: 24),
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _ctrl(IconData icon, String label, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? Colors.white : Colors.white.withOpacity(0.12),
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
        ]),
      ),
    );
  }

  void _openChat() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (_, setChatState) => Center(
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
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Column(children: [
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
                    'Video Chat • ${widget.doctor.name}',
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
                  Row(children: [
                    Expanded(
                      child: TextField(
                        controller: _chatC,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13.5),
                        decoration: InputDecoration(
                          hintText: 'Message the doctor...',
                          hintStyle: const TextStyle(color: Colors.white54),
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
                        final text = _chatC.text.trim();
                        if (text.isEmpty) return;
                        _chatC.clear();
                        setChatState(() {
                          _messages.add({'sender': 'me', 'text': text});
                          _messages.add({
                            'sender': 'doctor',
                            'text':
                                'Thank you, I have noted that down for your consultation.',
                          });
                        });
                      },
                      icon: const Icon(Icons.send_rounded,
                          color: Color(0xFF2DD4BF)),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}