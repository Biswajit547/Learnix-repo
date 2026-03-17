import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  // ── Weekly activity data (quiz scores out of 20 per day)
  static const List<Map<String, dynamic>> _weeklyData = [
    {'day': 'Mon', 'score': 14, 'max': 20},
    {'day': 'Tue', 'score': 18, 'max': 20},
    {'day': 'Wed', 'score': 10, 'max': 20},
    {'day': 'Thu', 'score': 20, 'max': 20},
    {'day': 'Fri', 'score': 16, 'max': 20},
    {'day': 'Sat', 'score': 19, 'max': 20},
    {'day': 'Sun', 'score': 13, 'max': 20},
  ];

  static const List<Map<String, dynamic>> _subjects = [
    {
      'name': 'Mathematics',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
      'progress': 0.82,
      'quizzes': 12,
      'avgScore': '84%',
    },
    {
      'name': 'Physics',
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
      'progress': 0.74,
      'quizzes': 9,
      'avgScore': '74%',
    },
    {
      'name': 'Chemistry',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
      'progress': 0.91,
      'quizzes': 11,
      'avgScore': '91%',
    },
    {
      'name': 'Biology',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF6A1B9A),
      'progress': 0.67,
      'quizzes': 7,
      'avgScore': '67%',
    },
  ];

  static const List<Map<String, dynamic>> _achievements = [
    {
      'title': 'First Quiz',
      'desc': 'Completed your first quiz',
      'icon': Icons.star_rounded,
      'color': Color(0xFFFFC107),
      'earned': true,
    },
    {
      'title': 'Perfect Score',
      'desc': 'Got 100% in any quiz',
      'icon': Icons.emoji_events_rounded,
      'color': Color(0xFF3F51B5),
      'earned': true,
    },
    {
      'title': '7-Day Streak',
      'desc': 'Studied 7 days in a row',
      'icon': Icons.local_fire_department_rounded,
      'color': Color(0xFFFF5722),
      'earned': true,
    },
    {
      'title': 'Quiz Master',
      'desc': 'Complete 50 quizzes',
      'icon': Icons.military_tech_rounded,
      'color': Color(0xFF6B7280),
      'earned': false,
    },
    {
      'title': 'Top Scorer',
      'desc': 'Rank #1 on leaderboard',
      'icon': Icons.leaderboard_rounded,
      'color': Color(0xFF6B7280),
      'earned': false,
    },
    {
      'title': 'Speed Demon',
      'desc': 'Answer 10 Qs under 5s each',
      'icon': Icons.speed_rounded,
      'color': Color(0xFF6B7280),
      'earned': false,
    },
  ];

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
        title: const Text('Progress',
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
              // ── 1. Overview Stats ────────────────────────────────────
              _overviewBanner(),
              const SizedBox(height: 24),

              // ── 2. Quick stat cards row ──────────────────────────────
              Row(
                children: [
                  Expanded(
                      child: _statCard(
                          'Quizzes\nTaken', '39', Icons.quiz_rounded, _indigo)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _statCard(
                          'Study\nStreak',
                          '7 🔥',
                          Icons.local_fire_department_rounded,
                          Color(0xFFFF5722))),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _statCard(
                          'Avg\nScore', '79%', Icons.percent_rounded, _teal)),
                ],
              ),

              const SizedBox(height: 28),

              // ── 3. Weekly Activity Chart ─────────────────────────────
              _sectionTitle('Weekly Activity', Icons.bar_chart_rounded),
              const SizedBox(height: 12),
              _weeklyChart(),

              const SizedBox(height: 28),

              // ── 4. Subject-wise Progress ─────────────────────────────
              _sectionTitle('Subject Progress', Icons.menu_book_rounded),
              const SizedBox(height: 12),
              ..._subjects.map((s) => _subjectCard(s)),

              const SizedBox(height: 28),

              // ── 5. Achievements ──────────────────────────────────────
              _sectionTitle('Achievements', Icons.emoji_events_rounded),
              const SizedBox(height: 12),
              _achievementsGrid(),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Overview Banner ───────────────────────────────────────────────────────
  Widget _overviewBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Your Progress 📈',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text(
                    'You\'re in the top 15% of students\nthis week. Keep it up!',
                    style: TextStyle(
                        color: Colors.white70, fontSize: 12, height: 1.5)),
                const SizedBox(height: 14),
                // Overall progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: 0.79,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(height: 6),
                const Text('Overall: 79% across all subjects',
                    style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Big score circle
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
              border: Border.all(color: Colors.white30, width: 2),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('79%',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
                Text('Overall',
                    style: TextStyle(color: Colors.white60, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Stat Card ─────────────────────────────────────────────────────────────
  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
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
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value,
              style: TextStyle(
                  color: color, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(label,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: _textSub, fontSize: 10, height: 1.3)),
        ],
      ),
    );
  }

  // ─── Weekly Bar Chart ──────────────────────────────────────────────────────
  Widget _weeklyChart() {
    return Container(
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('This Week',
                  style: TextStyle(
                      color: _textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 13)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _teal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Avg 15.7 / 20',
                    style: TextStyle(
                        color: _teal,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _weeklyData.map((d) {
                final double pct = (d['score'] as int) / (d['max'] as int);
                final bool isToday = d['day'] == 'Thu'; // highlight Thursday
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('${d['score']}',
                        style: TextStyle(
                            color: isToday ? _indigo : _textSub,
                            fontSize: 10,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      height: 80 * pct,
                      width: 28,
                      decoration: BoxDecoration(
                        color: isToday ? _indigo : _indigo.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(d['day'] as String,
                        style: TextStyle(
                            color: isToday ? _indigo : _textSub,
                            fontSize: 11,
                            fontWeight:
                                isToday ? FontWeight.w700 : FontWeight.w400)),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Subject Progress Card ─────────────────────────────────────────────────
  Widget _subjectCard(Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    final double progress = data['progress'] as double;
    final Color progColor = progress >= 0.8
        ? Colors.green
        : progress >= 0.6
            ? Colors.orange
            : Colors.red;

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
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(data['icon'] as IconData, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(data['name'] as String,
                        style: const TextStyle(
                            color: _textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14)),
                    Text(data['avgScore'] as String,
                        style: TextStyle(
                            color: progColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: const Color(0xFFF0F4F8),
                    valueColor: AlwaysStoppedAnimation<Color>(progColor),
                  ),
                ),
                const SizedBox(height: 6),
                Text('${data['quizzes']} quizzes completed',
                    style: const TextStyle(color: _textSub, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Achievements Grid ─────────────────────────────────────────────────────
  Widget _achievementsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: _achievements.length,
      itemBuilder: (context, i) {
        final a = _achievements[i];
        final bool earned = a['earned'] as bool;
        final Color color = a['color'] as Color;
        return Container(
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(16),
            border: earned
                ? Border.all(color: color.withOpacity(0.4), width: 1.5)
                : null,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3)),
            ],
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: earned
                          ? color.withOpacity(0.15)
                          : const Color(0xFFF0F4F8),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      a['icon'] as IconData,
                      color: earned ? color : _textSub.withOpacity(0.4),
                      size: 24,
                    ),
                  ),
                  if (earned)
                    Container(
                      height: 14,
                      width: 14,
                      decoration: const BoxDecoration(
                          color: Colors.green, shape: BoxShape.circle),
                      child:
                          const Icon(Icons.check, color: Colors.white, size: 9),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(a['title'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: earned ? _textPrimary : _textSub,
                      fontWeight: FontWeight.w700,
                      fontSize: 11)),
              const SizedBox(height: 2),
              Text(a['desc'] as String,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: _textSub, fontSize: 9)),
            ],
          ),
        );
      },
    );
  }

  // ─── Section Title ──────────────────────────────────────────────────────────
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
