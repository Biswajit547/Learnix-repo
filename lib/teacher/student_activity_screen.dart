import 'package:flutter/material.dart';

class StudentActivityScreen extends StatefulWidget {
  const StudentActivityScreen({super.key});

  @override
  State<StudentActivityScreen> createState() => _StudentActivityScreenState();
}

class _StudentActivityScreenState extends State<StudentActivityScreen> {
  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Top', 'At Risk'];

  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Aryan Singh',
      'course': 'B.Tech CSE',
      'avgScore': 94,
      'quizzes': 18,
      'attendance': 96,
      'status': 'Top',
    },
    {
      'name': 'Priya Sharma',
      'course': 'B.Tech ECE',
      'avgScore': 88,
      'quizzes': 15,
      'attendance': 91,
      'status': 'Top',
    },
    {
      'name': 'Rohan Mehta',
      'course': 'B.Tech CSE',
      'avgScore': 76,
      'quizzes': 12,
      'attendance': 84,
      'status': 'All',
    },
    {
      'name': 'Sneha Nair',
      'course': 'B.Sc Physics',
      'avgScore': 82,
      'quizzes': 14,
      'attendance': 88,
      'status': 'All',
    },
    {
      'name': 'Kiran Patel',
      'course': 'B.Tech ME',
      'avgScore': 48,
      'quizzes': 6,
      'attendance': 62,
      'status': 'At Risk',
    },
    {
      'name': 'Amit Verma',
      'course': 'B.Tech CSE',
      'avgScore': 41,
      'quizzes': 4,
      'attendance': 55,
      'status': 'At Risk',
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedFilter == 'All') return _students;
    return _students.where((s) => s['status'] == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final int topCount = _students.where((s) => s['status'] == 'Top').length;
    final int riskCount =
        _students.where((s) => s['status'] == 'At Risk').length;
    final double classAvg =
        _students.fold<int>(0, (sum, s) => sum + (s['avgScore'] as int)) /
            _students.length;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: _textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Student Activity',
            style: TextStyle(
                color: _indigo, fontWeight: FontWeight.w700, fontSize: 18)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Banner ──────────────────────────────────────────────
              _banner(classAvg),
              const SizedBox(height: 16),

              // ── Quick stats ─────────────────────────────────────────
              Row(
                children: [
                  Expanded(
                      child: _statCard('Total\nStudents', '${_students.length}',
                          Icons.people_rounded, _indigo)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _statCard('Top\nPerformers', '$topCount',
                          Icons.star_rounded, Colors.amber)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _statCard('At\nRisk', '$riskCount',
                          Icons.warning_rounded, Colors.red)),
                ],
              ),
              const SizedBox(height: 24),

              // ── Subject avg bars ────────────────────────────────────
              _sectionTitle('Class Performance', Icons.bar_chart_rounded),
              const SizedBox(height: 12),
              _performanceCard(),
              const SizedBox(height: 24),

              // ── Students list ───────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionTitle('Students', Icons.person_rounded),
                ],
              ),
              const SizedBox(height: 10),

              // Filter chips
              Row(
                children: _filters.map((f) => _filterChip(f)).toList(),
              ),
              const SizedBox(height: 12),

              ..._filtered.map((s) => _studentCard(s)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _banner(double avg) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF3F51B5), Color(0xFF1A237E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
              color: const Color(0xFF3F51B5).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Track Your Students 📊',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text(
                    'Monitor performance, attendance\nand quiz scores in one place.',
                    style: TextStyle(
                        color: Colors.white70, fontSize: 12, height: 1.5)),
              ],
            ),
          ),
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
              border: Border.all(color: Colors.white30, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${avg.toInt()}%',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900)),
                const Text('Avg',
                    style: TextStyle(color: Colors.white60, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 8),
          Text(value,
              style: TextStyle(
                  color: color, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(label,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: _textSub, fontSize: 9, height: 1.3)),
        ],
      ),
    );
  }

  Widget _performanceCard() {
    final data = [
      {'label': 'Mathematics', 'value': 0.84, 'color': Color(0xFF3F51B5)},
      {'label': 'Physics', 'value': 0.74, 'color': Color(0xFFF57F17)},
      {'label': 'Chemistry', 'value': 0.91, 'color': Color(0xFF00897B)},
      {'label': 'Biology', 'value': 0.67, 'color': Color(0xFF6A1B9A)},
    ];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: data.map((d) {
          final double val = d['value'] as double;
          final Color col = d['color'] as Color;
          final Color barColor = val >= 0.8
              ? Colors.green
              : val >= 0.6
                  ? Colors.orange
                  : Colors.red;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 10,
                          width: 10,
                          decoration:
                              BoxDecoration(color: col, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 8),
                        Text(d['label'] as String,
                            style: const TextStyle(
                                color: _textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13)),
                      ],
                    ),
                    Text('${(val * 100).toInt()}%',
                        style: TextStyle(
                            color: barColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: val,
                    minHeight: 7,
                    backgroundColor: const Color(0xFFF0F4F8),
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _filterChip(String label) {
    final bool selected = _selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? _indigo : _cardBg,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3)),
          ],
        ),
        child: Text(label,
            style: TextStyle(
                color: selected ? Colors.white : _textSub,
                fontWeight: FontWeight.w600,
                fontSize: 13)),
      ),
    );
  }

  Widget _studentCard(Map<String, dynamic> data) {
    final int score = data['avgScore'] as int;
    final Color scoreColor = score >= 80
        ? Colors.green
        : score >= 60
            ? Colors.orange
            : Colors.red;
    final bool atRisk = data['status'] == 'At Risk';
    final bool top = data['status'] == 'Top';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        border: atRisk
            ? Border.all(color: Colors.red.withOpacity(0.3), width: 1.5)
            : top
                ? Border.all(color: Colors.amber.withOpacity(0.4), width: 1.5)
                : null,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: _indigo.withOpacity(0.1),
            child: Text(
              (data['name'] as String)[0],
              style: const TextStyle(
                  color: _indigo, fontWeight: FontWeight.w800, fontSize: 16),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(data['name'] as String,
                        style: const TextStyle(
                            color: _textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                    const SizedBox(width: 6),
                    if (top) const Text('⭐', style: TextStyle(fontSize: 12)),
                    if (atRisk)
                      const Text('⚠️', style: TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(data['course'] as String,
                    style: const TextStyle(color: _textSub, fontSize: 11)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _miniStat(Icons.quiz_rounded, '${data['quizzes']} quizzes',
                        _indigo),
                    const SizedBox(width: 12),
                    _miniStat(Icons.event_available_rounded,
                        '${data['attendance']}% attend', _teal),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$score%',
                  style: TextStyle(
                      color: scoreColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 20)),
              Text('Avg Score',
                  style: const TextStyle(color: _textSub, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniStat(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, size: 11, color: color),
        const SizedBox(width: 3),
        Text(label, style: TextStyle(color: color, fontSize: 10)),
      ],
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
