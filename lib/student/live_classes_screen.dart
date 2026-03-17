import 'dart:async';
import 'package:flutter/material.dart';

class LiveClassesScreen extends StatefulWidget {
  const LiveClassesScreen({super.key});

  @override
  State<LiveClassesScreen> createState() => _LiveClassesScreenState();
}

class _LiveClassesScreenState extends State<LiveClassesScreen> {
  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  // Countdown timers for upcoming classes
  late List<Duration> _countdowns;
  Timer? _ticker;

  final List<Map<String, dynamic>> _upcoming = [
    {
      'subject': 'Mathematics',
      'topic': 'Calculus — Derivatives & Integration',
      'teacher': 'Mr. Arjun Sharma',
      'time': '3:00 PM',
      'duration': '60 min',
      'students': 214,
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
      'secondsLeft': 5400, // 1.5 hours
    },
    {
      'subject': 'Physics',
      'topic': 'Electrostatics & Capacitors',
      'teacher': 'Ms. Priya Verma',
      'time': '5:30 PM',
      'duration': '45 min',
      'students': 189,
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
      'secondsLeft': 14400, // 4 hours
    },
    {
      'subject': 'Chemistry',
      'topic': 'Organic Reactions — Named Reactions',
      'teacher': 'Dr. Ravi Kumar',
      'time': 'Tomorrow 10:00 AM',
      'duration': '90 min',
      'students': 301,
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
      'secondsLeft': 72000,
    },
  ];

  final List<Map<String, dynamic>> _recorded = [
    {
      'subject': 'Biology',
      'topic': 'Cell Division — Mitosis & Meiosis',
      'teacher': 'Ms. Sneha Nair',
      'duration': '55 min',
      'date': 'Yesterday',
      'views': '1.2k',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF6A1B9A),
    },
    {
      'subject': 'Mathematics',
      'topic': 'Trigonometry — All Formulas',
      'teacher': 'Mr. Arjun Sharma',
      'duration': '70 min',
      'date': '2 days ago',
      'views': '2.8k',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
    },
    {
      'subject': 'Physics',
      'topic': 'Newton\'s Laws of Motion',
      'teacher': 'Ms. Priya Verma',
      'duration': '50 min',
      'date': '3 days ago',
      'views': '3.1k',
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
    },
    {
      'subject': 'Chemistry',
      'topic': 'Periodic Table & Trends',
      'teacher': 'Dr. Ravi Kumar',
      'duration': '65 min',
      'date': '5 days ago',
      'views': '4.5k',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
    },
  ];

  @override
  void initState() {
    super.initState();
    _countdowns = _upcoming
        .map((e) => Duration(seconds: e['secondsLeft'] as int))
        .toList();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        for (int i = 0; i < _countdowns.length; i++) {
          if (_countdowns[i].inSeconds > 0) {
            _countdowns[i] = _countdowns[i] - const Duration(seconds: 1);
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  String _formatCountdown(Duration d) {
    if (d.inSeconds <= 0) return 'Starting now!';
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (h > 0) return '${h}h ${m}m ${s}s';
    return '${m}m ${s}s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: _textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Live Classes',
          style: TextStyle(
              color: _indigo, fontWeight: FontWeight.w700, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── LIVE NOW BANNER ─────────────────────────────────────
              _liveNowBanner(),

              const SizedBox(height: 28),

              // ── UPCOMING CLASSES ─────────────────────────────────────
              _sectionTitle('Upcoming Classes', Icons.schedule_rounded),
              const SizedBox(height: 12),
              ..._upcoming
                  .asMap()
                  .entries
                  .map((e) => _upcomingCard(e.value, _countdowns[e.key])),

              const SizedBox(height: 28),

              // ── RECORDED CLASSES ─────────────────────────────────────
              _sectionTitle(
                  'Recorded Classes', Icons.play_circle_outline_rounded),
              const SizedBox(height: 12),
              ..._recorded.map((r) => _recordedCard(r)),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Live Now Banner ───────────────────────────────────────────────────────
  Widget _liveNowBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E7B), Color(0xFF00897B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00897B).withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LIVE pill
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _PulsingDot(),
                    const SizedBox(width: 6),
                    const Text('LIVE',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Text('Happening now',
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),

          const SizedBox(height: 14),

          const Text(
            'English Literature\nPoetry & Prose Analysis',
            style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                height: 1.3),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, color: Colors.white, size: 16),
              ),
              const SizedBox(width: 8),
              const Text('Ms. Anita Rao',
                  style: TextStyle(color: Colors.white, fontSize: 13)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.people_rounded, color: Colors.white70, size: 14),
                    SizedBox(width: 4),
                    Text('342 watching',
                        style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF1B5E7B),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
                elevation: 0,
              ),
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded, size: 20),
              label: const Text('Join Live Class',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Upcoming Card ─────────────────────────────────────────────────────────
  Widget _upcomingCard(Map<String, dynamic> data, Duration countdown) {
    final Color color = data['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon box
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(data['icon'] as IconData, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['subject'] as String,
                    style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5)),
                const SizedBox(height: 2),
                Text(data['topic'] as String,
                    style: const TextStyle(
                        color: _textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 13, color: _textSub),
                    const SizedBox(width: 4),
                    Text(data['teacher'] as String,
                        style: const TextStyle(color: _textSub, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _infoBadge(Icons.access_time_rounded,
                        data['time'] as String, _textSub),
                    const SizedBox(width: 8),
                    _infoBadge(Icons.hourglass_bottom_rounded,
                        data['duration'] as String, _textSub),
                    const SizedBox(width: 8),
                    _infoBadge(
                        Icons.people_rounded, '${data['students']}', _textSub),
                  ],
                ),
                const SizedBox(height: 10),
                // Countdown
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer_rounded, size: 13, color: color),
                      const SizedBox(width: 5),
                      Text(
                        'Starts in ${_formatCountdown(countdown)}',
                        style: TextStyle(
                            color: color,
                            fontSize: 12,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bell icon
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded,
                color: _textSub, size: 22),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Reminder set for ${data['subject']}!'),
                  backgroundColor: _teal,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── Recorded Card ─────────────────────────────────────────────────────────
  Widget _recordedCard(Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Thumbnail placeholder
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 64,
              width: 90,
              color: color.withOpacity(0.12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(data['icon'] as IconData, color: color, size: 28),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: color.withOpacity(0.15),
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        data['duration'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: color,
                            fontSize: 10,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['subject'] as String,
                    style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(data['topic'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: _textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 12, color: _textSub),
                    const SizedBox(width: 4),
                    Text(data['teacher'] as String,
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        size: 12, color: _textSub),
                    const SizedBox(width: 4),
                    Text(data['date'] as String,
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                    const SizedBox(width: 10),
                    const Icon(Icons.visibility_rounded,
                        size: 12, color: _textSub),
                    const SizedBox(width: 4),
                    Text('${data['views']} views',
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          // Play button
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.play_arrow_rounded, color: color, size: 22),
          ),
        ],
      ),
    );
  }

  // ─── Section Title ─────────────────────────────────────────────────────────
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: _indigo, size: 20),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(
                color: _textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700)),
      ],
    );
  }

  // ─── Info Badge ────────────────────────────────────────────────────────────
  Widget _infoBadge(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(color: color, fontSize: 11)),
      ],
    );
  }
}

// ─── Pulsing Red Dot ──────────────────────────────────────────────────────────
class _PulsingDot extends StatefulWidget {
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: Container(
        height: 8,
        width: 8,
        decoration:
            const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    );
  }
}
