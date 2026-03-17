import 'package:flutter/material.dart';

class TeacherLiveClassesScreen extends StatefulWidget {
  const TeacherLiveClassesScreen({super.key});

  @override
  State<TeacherLiveClassesScreen> createState() =>
      _TeacherLiveClassesScreenState();
}

class _TeacherLiveClassesScreenState extends State<TeacherLiveClassesScreen> {
  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  bool _isLive = false;

  final List<Map<String, dynamic>> _scheduled = [
    {
      'subject': 'Mathematics',
      'topic': 'Calculus — Derivatives & Integration',
      'time': 'Today, 3:00 PM',
      'duration': '60 min',
      'students': 214,
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
    },
    {
      'subject': 'Physics',
      'topic': 'Electrostatics & Capacitors',
      'time': 'Today, 5:30 PM',
      'duration': '45 min',
      'students': 189,
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
    },
    {
      'subject': 'Chemistry',
      'topic': 'Organic Reactions — Named Reactions',
      'time': 'Tomorrow, 10:00 AM',
      'duration': '90 min',
      'students': 301,
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
    },
  ];

  final List<Map<String, dynamic>> _past = [
    {
      'subject': 'Biology',
      'topic': 'Cell Division — Mitosis & Meiosis',
      'date': 'Yesterday',
      'duration': '55 min',
      'attended': 142,
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF6A1B9A),
    },
    {
      'subject': 'Mathematics',
      'topic': 'Trigonometry — All Formulas',
      'date': '2 days ago',
      'duration': '70 min',
      'attended': 198,
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
    },
  ];

  // Schedule dialog
  void _showScheduleDialog() {
    final subjectCtrl = TextEditingController();
    final topicCtrl = TextEditingController();
    final timeCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.fromLTRB(
            20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(4)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Schedule a Class',
                style: TextStyle(
                    color: Color(0xFF1A1A2E),
                    fontWeight: FontWeight.w800,
                    fontSize: 18)),
            const SizedBox(height: 20),
            _sheetField(subjectCtrl, 'Subject', Icons.menu_book_rounded),
            const SizedBox(height: 14),
            _sheetField(topicCtrl, 'Topic', Icons.topic_rounded),
            const SizedBox(height: 14),
            _sheetField(timeCtrl, 'Date & Time', Icons.calendar_today_rounded),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Class scheduled successfully!'),
                      backgroundColor: _teal,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                },
                child: const Text('Schedule Class',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sheetField(TextEditingController ctrl, String label, IconData icon) {
    return TextField(
      controller: ctrl,
      style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
        prefixIcon: Icon(icon, color: _indigo, size: 20),
        filled: true,
        fillColor: const Color(0xFFF0F4F8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _teal, width: 1.5),
        ),
      ),
    );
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
        title: const Text('Live Classes',
            style: TextStyle(
                color: _indigo, fontWeight: FontWeight.w700, fontSize: 18)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _showScheduleDialog,
              icon: const Icon(Icons.add_rounded, color: _teal, size: 18),
              label: const Text('Schedule',
                  style: TextStyle(
                      color: _teal, fontWeight: FontWeight.w700, fontSize: 13)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Go Live card ──────────────────────────────────────
              _goLiveCard(),
              const SizedBox(height: 24),

              // ── Scheduled ─────────────────────────────────────────
              _sectionTitle('Scheduled Classes', Icons.schedule_rounded),
              const SizedBox(height: 12),
              ..._scheduled.map((s) => _scheduledCard(s)),

              const SizedBox(height: 24),

              // ── Past Classes ──────────────────────────────────────
              _sectionTitle('Past Classes', Icons.history_rounded),
              const SizedBox(height: 12),
              ..._past.map((p) => _pastCard(p)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _goLiveCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: _isLive
              ? [const Color(0xFFB71C1C), const Color(0xFFE53935)]
              : [const Color(0xFF1B5E7B), const Color(0xFF00897B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: (_isLive ? Colors.red : const Color(0xFF00897B))
                .withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (_isLive) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.circle, color: Colors.white, size: 8),
                      SizedBox(width: 6),
                      Text('LIVE',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const Text('342 watching',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ] else
                const Text('Start a Live Session',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
            ],
          ),
          if (_isLive) ...[
            const SizedBox(height: 8),
            const Text('English Literature — Poetry Analysis',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800)),
          ],
          const SizedBox(height: 8),
          Text(
            _isLive
                ? 'Your class is live right now!'
                : 'Go live instantly or schedule a class for later.',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: () => setState(() => _isLive = !_isLive),
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isLive ? Icons.stop_rounded : Icons.videocam_rounded,
                    color: _isLive ? Colors.red : _teal,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isLive ? 'End Class' : 'Go Live Now',
                    style: TextStyle(
                        color: _isLive ? Colors.red : _teal,
                        fontWeight: FontWeight.w700,
                        fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scheduledCard(Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children: [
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
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(data['topic'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: _textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time_rounded,
                        size: 12, color: _textSub),
                    const SizedBox(width: 3),
                    Text(data['time'] as String,
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                    const SizedBox(width: 10),
                    const Icon(Icons.people_rounded, size: 12, color: _textSub),
                    const SizedBox(width: 3),
                    Text('${data['students']} enrolled',
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Start',
                    style: TextStyle(
                        color: _indigo,
                        fontWeight: FontWeight.w700,
                        fontSize: 12)),
              ),
              const SizedBox(height: 6),
              Text(data['duration'] as String,
                  style: const TextStyle(color: _textSub, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pastCard(Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children: [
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
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(data['topic'] as String,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: _textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded,
                        size: 12, color: _textSub),
                    const SizedBox(width: 3),
                    Text(data['date'] as String,
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                    const SizedBox(width: 10),
                    const Icon(Icons.people_rounded, size: 12, color: _textSub),
                    const SizedBox(width: 3),
                    Text('${data['attended']} attended',
                        style: const TextStyle(color: _textSub, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Recording',
                style: TextStyle(
                    color: _teal, fontWeight: FontWeight.w700, fontSize: 11)),
          ),
        ],
      ),
    );
  }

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
}
