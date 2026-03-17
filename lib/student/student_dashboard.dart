import 'package:adaptive_learning_app/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';

import 'ai_tutor_screen.dart';
import 'doubt_screen.dart';
import 'live_classes_screen.dart';
import 'progress_screen.dart';
import 'quiz_screen.dart';
import 'student_profile_screen.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  static const Color _bgColor = Color(0xFFE8EEF4);
  static const Color _shadowDark = Color(0xFFC8D0DA);
  static const Color _shadowLight = Color(0xFFFFFFFF);
  static const Color _teal = Color(0xFF009688);
  static const Color _indigo = Color(0xFF3F51B5);

  static const List<Map<String, dynamic>> _cards = [
    {
      'title': 'AI Tutor',
      'subtitle': 'Ask anything instantly',
      'icon': Icons.smart_toy_rounded,
      'c1': Color(0xFF009688),
      'c2': Color(0xFF4DB6AC),
    },
    {
      'title': 'Manage Doubts',
      'subtitle': 'Ask & clear doubts',
      'icon': Icons.help_outline_rounded,
      'c1': Color(0xFF0097A7),
      'c2': Color(0xFF4DD0E1),
    },
    {
      'title': 'Live Classes',
      'subtitle': 'Join ongoing classes',
      'icon': Icons.video_call_rounded,
      'c1': Color(0xFF3F51B5),
      'c2': Color(0xFF7986CB),
    },
    {
      'title': 'Quiz',
      'subtitle': 'Test your skill',
      'icon': Icons.quiz_rounded,
      'c1': Color(0xFF5C6BC0),
      'c2': Color(0xFF9FA8DA),
    },
    {
      'title': 'Progress',
      'subtitle': 'Track improvement',
      'icon': Icons.bar_chart_rounded,
      'c1': Color(0xFF00796B),
      'c2': Color(0xFF80CBC4),
    },
    {
      'title': 'Profile',
      'subtitle': 'Your account',
      'icon': Icons.person_rounded,
      'c1': Color(0xFF283593),
      'c2': Color(0xFF7986CB),
    },
  ];

  static const List<Widget> _screens = [
    AiTutorScreen(),
    DoubtScreen(),
    LiveClassesScreen(),
    QuizScreen(),
    ProgressScreen(),
    StudentProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      drawer: _buildDrawer(context),
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeBanner(),
              const SizedBox(height: 16),
              const Text(
                "Manage your learning",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A5568),
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: GridView.builder(
                  itemCount: _cards.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.08,
                  ),
                  itemBuilder: (context, index) {
                    final card = _cards[index];
                    return _NeuDashCard(
                      title: card['title'],
                      subtitle: card['subtitle'],
                      icon: card['icon'],
                      c1: card['c1'],
                      c2: card['c2'],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => _screens[index]),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: _bgColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: Builder(
        builder: (ctx) => GestureDetector(
          onTap: () => Scaffold.of(ctx).openDrawer(),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _bgColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                    color: _shadowDark, offset: Offset(3, 3), blurRadius: 6),
                BoxShadow(
                    color: _shadowLight, offset: Offset(-3, -3), blurRadius: 6),
              ],
            ),
            child: const Icon(Icons.menu_rounded,
                color: Color(0xFF2D3748), size: 22),
          ),
        ),
      ),
      title: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [_teal, _indigo],
        ).createShader(bounds),
        child: const Text(
          "Student Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 12, top: 10, bottom: 10),
          decoration: BoxDecoration(
            color: _bgColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                  color: _shadowDark, offset: Offset(3, 3), blurRadius: 6),
              BoxShadow(
                  color: _shadowLight, offset: Offset(-3, -3), blurRadius: 6),
            ],
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            icon: const Icon(Icons.notifications_outlined,
                color: Color(0xFF2D3748), size: 22),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_teal, _indigo],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFF80CBC4),
            offset: Offset(0, 8),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child:
                const Icon(Icons.school_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello, Student! 👋",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Learn, grow and achieve your goals!",
                  style: TextStyle(color: Colors.white70, fontSize: 12.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: _bgColor,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 56, 24, 28),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_teal, _indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                  ),
                  child: const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person_rounded,
                        color: Colors.white, size: 32),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Student",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "student@email.com",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                _drawerTile(context, Icons.smart_toy_rounded, "AI Tutor",
                    const Color(0xFF009688), const AiTutorScreen()),
                _drawerTile(context, Icons.video_call_rounded, "Live Classes",
                    const Color(0xFF3F51B5), const LiveClassesScreen()),
                _drawerTile(context, Icons.help_outline_rounded, "Doubts",
                    const Color(0xFF0097A7), const DoubtScreen()),
                _drawerTile(context, Icons.quiz_rounded, "Quiz",
                    const Color(0xFF5C6BC0), const QuizScreen()),
                _drawerTile(context, Icons.bar_chart_rounded, "Progress",
                    const Color(0xFF00796B), const ProgressScreen()),
                _drawerTile(context, Icons.person_rounded, "Profile",
                    const Color(0xFF283593), const StudentProfileScreen()),
                const SizedBox(height: 8),
                Divider(color: Colors.blueGrey.shade200, thickness: 1),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: _bgColor,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(
                          color: _shadowDark,
                          offset: Offset(3, 3),
                          blurRadius: 6),
                      BoxShadow(
                          color: _shadowLight,
                          offset: Offset(-3, -3),
                          blurRadius: 6),
                    ],
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.logout_rounded,
                          color: Colors.redAccent, size: 20),
                    ),
                    title: const Text(
                      "Logout",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.redAccent,
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(role: "student"),
                        ),
                        (route) => false,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerTile(BuildContext context, IconData icon, String title,
      Color accent, Widget screen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: _shadowDark, offset: Offset(3, 3), blurRadius: 6),
          BoxShadow(color: _shadowLight, offset: Offset(-3, -3), blurRadius: 6),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: accent, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF2D3748),
          ),
        ),
        trailing: Icon(Icons.chevron_right_rounded,
            color: Colors.blueGrey.shade300, size: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }
}

// ── Neumorphic Dashboard Card ─────────────────────────────────────────────────
class _NeuDashCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color c1;
  final Color c2;
  final VoidCallback onTap;

  const _NeuDashCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.c1,
    required this.c2,
    required this.onTap,
  });

  @override
  State<_NeuDashCard> createState() => _NeuDashCardState();
}

class _NeuDashCardState extends State<_NeuDashCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 130),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EEF4),
          borderRadius: BorderRadius.circular(22),
          boxShadow: _pressed
              ? [
                  const BoxShadow(
                      color: Color(0xFFC8D0DA),
                      offset: Offset(3, 3),
                      blurRadius: 6),
                  const BoxShadow(
                      color: Color(0xFFFFFFFF),
                      offset: Offset(-3, -3),
                      blurRadius: 6),
                ]
              : [
                  const BoxShadow(
                      color: Color(0xFFC8D0DA),
                      offset: Offset(8, 8),
                      blurRadius: 16,
                      spreadRadius: 1),
                  const BoxShadow(
                      color: Color(0xFFFFFFFF),
                      offset: Offset(-8, -8),
                      blurRadius: 16,
                      spreadRadius: 1),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [widget.c1, widget.c2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: widget.c1.withOpacity(0.4),
                    offset: const Offset(0, 4),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Icon(widget.icon, color: Colors.white, size: 22),
            ),
            const Spacer(),
            Text(
              widget.title,
              style: const TextStyle(
                color: Color(0xFF2D3748),
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.subtitle,
              style: TextStyle(color: Colors.blueGrey.shade400, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
