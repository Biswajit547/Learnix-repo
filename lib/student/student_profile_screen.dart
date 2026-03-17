import 'package:adaptive_learning_app/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';


import 'ai_tutor_screen.dart';
import 'doubt_screen.dart';
import 'live_classes_screen.dart';
import 'progress_screen.dart';
import 'quiz_screen.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  static const Color _bgColor = Color(0xFFE8EEF4);
  static const Color _shadowDark = Color(0xFFC8D0DA);
  static const Color _shadowLight = Color(0xFFFFFFFF);
  static const Color _teal = Color(0xFF009688);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _textPrimary = Color(0xFF2D3748);
  static const Color _textSub = Color(0xFF718096);

  final _nameController = TextEditingController(text: 'John Student');
  final _emailController = TextEditingController(text: 'student@email.com');
  final _courseController = TextEditingController(text: 'B.Tech CSE');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _courseController.dispose();
    super.dispose();
  }

  static const List<Map<String, dynamic>> _features = [
    {
      'title': 'AI Tutor',
      'icon': Icons.smart_toy_rounded,
      'c1': Color(0xFF009688),
      'c2': Color(0xFF4DB6AC),
    },
    {
      'title': 'Live Classes',
      'icon': Icons.video_call_rounded,
      'c1': Color(0xFF3F51B5),
      'c2': Color(0xFF7986CB),
    },
    {
      'title': 'Doubts',
      'icon': Icons.help_outline_rounded,
      'c1': Color(0xFF0097A7),
      'c2': Color(0xFF4DD0E1),
    },
    {
      'title': 'Quiz',
      'icon': Icons.quiz_rounded,
      'c1': Color(0xFF5C6BC0),
      'c2': Color(0xFF9FA8DA),
    },
    {
      'title': 'Progress',
      'icon': Icons.bar_chart_rounded,
      'c1': Color(0xFF00796B),
      'c2': Color(0xFF80CBC4),
    },
  ];

  static const List<Widget> _screens = [
    AiTutorScreen(),
    LiveClassesScreen(),
    DoubtScreen(),
    QuizScreen(),
    ProgressScreen(),
  ];

  final List<Map<String, String>> _stats = [
    {'label': 'Quizzes', 'value': '24'},
    {'label': 'Classes', 'value': '18'},
    {'label': 'Doubts', 'value': '9'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Gradient Header ──────────────────────────────────────
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 210,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [_teal, _indigo],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_rounded,
                                  color: Colors.white),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              'My Profile',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 56),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -52,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 104,
                        width: 104,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: _bgColor,
                          boxShadow: [
                            BoxShadow(
                                color: _shadowDark,
                                blurRadius: 16,
                                offset: Offset(6, 6)),
                            BoxShadow(
                                color: _shadowLight,
                                blurRadius: 16,
                                offset: Offset(-6, -6)),
                          ],
                        ),
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [_teal, _indigo],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Icon(Icons.person_rounded,
                              color: Colors.white, size: 46),
                        ),
                      ),
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          gradient:
                              const LinearGradient(colors: [_teal, _indigo]),
                          shape: BoxShape.circle,
                          border: Border.all(color: _bgColor, width: 2),
                        ),
                        child: const Icon(Icons.camera_alt_rounded,
                            color: Colors.white, size: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 66),

            // ── Name / course / email ─────────────────────────────
            Text(
              _nameController.text,
              style: const TextStyle(
                  color: _textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(_courseController.text,
                style: const TextStyle(color: _textSub, fontSize: 14)),
            const SizedBox(height: 2),
            Text(_emailController.text,
                style: const TextStyle(color: _textSub, fontSize: 13)),

            const SizedBox(height: 24),

            // ── Stats Row ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _NeuBox(
                padding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                borderRadius: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _stats.map((s) {
                    return Column(
                      children: [
                        ShaderMask(
                          shaderCallback: (b) => const LinearGradient(
                            colors: [_teal, _indigo],
                          ).createShader(b),
                          child: Text(
                            s['value']!,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(s['label']!,
                            style:
                                const TextStyle(color: _textSub, fontSize: 12)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ── Quick Access ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_teal, _indigo],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Quick Access",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _textPrimary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _features.length,
                itemBuilder: (context, i) {
                  final f = _features[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => _screens[i])),
                    child: Container(
                      width: 90,
                      margin: const EdgeInsets.only(right: 14),
                      decoration: BoxDecoration(
                        color: _bgColor,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [
                          BoxShadow(
                              color: _shadowDark,
                              offset: Offset(5, 5),
                              blurRadius: 10),
                          BoxShadow(
                              color: _shadowLight,
                              offset: Offset(-5, -5),
                              blurRadius: 10),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [f['c1'] as Color, f['c2'] as Color],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(13),
                              boxShadow: [
                                BoxShadow(
                                  color: (f['c1'] as Color).withOpacity(0.35),
                                  offset: const Offset(0, 4),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: Icon(f['icon'] as IconData,
                                color: Colors.white, size: 22),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            f['title'] as String,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // ── Edit Profile ──────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_teal, _indigo],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _textPrimary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Form Fields ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _NeuTextField(
                    controller: _nameController,
                    label: 'Full Name',
                    icon: Icons.person_outline_rounded,
                    accentColor: _teal,
                  ),
                  const SizedBox(height: 16),
                  _NeuTextField(
                    controller: _emailController,
                    label: 'Email Address',
                    icon: Icons.email_outlined,
                    accentColor: _indigo,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  _NeuTextField(
                    controller: _courseController,
                    label: 'Course / Class',
                    icon: Icons.school_outlined,
                    accentColor: _teal,
                  ),

                  const SizedBox(height: 28),

                  // Save Button
                  _GradientButton(
                    label: "Save Changes",
                    colors: const [_teal, _indigo],
                    onTap: () {
                      setState(() {});
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Row(
                            children: [
                              Icon(Icons.check_circle_outline,
                                  color: Colors.white),
                              SizedBox(width: 10),
                              Text('Profile saved successfully!',
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          backgroundColor: _teal,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // Logout Button
                  _NeuBox(
                    padding: EdgeInsets.zero,
                    borderRadius: 16,
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const LoginScreen(role: "student"),
                            ),
                            (route) => false,
                          );
                        },
                        style: TextButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout_rounded,
                                color: Colors.redAccent, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Logout',
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Neumorphic Box ────────────────────────────────────────────────────────────
class _NeuBox extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;

  const _NeuBox({
    required this.child,
    required this.padding,
    this.borderRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF4),
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
              color: Color(0xFFC8D0DA),
              offset: Offset(8, 8),
              blurRadius: 16,
              spreadRadius: 1),
          BoxShadow(
              color: Color(0xFFFFFFFF),
              offset: Offset(-8, -8),
              blurRadius: 16,
              spreadRadius: 1),
        ],
      ),
      child: child,
    );
  }
}

// ── Neumorphic Text Field ─────────────────────────────────────────────────────
class _NeuTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color accentColor;
  final TextInputType keyboardType;

  const _NeuTextField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.accentColor,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF4),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
              color: Color(0xFFC8D0DA), offset: Offset(5, 5), blurRadius: 10),
          BoxShadow(
              color: Color(0xFFFFFFFF), offset: Offset(-5, -5), blurRadius: 10),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.w600,
            fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF718096), fontSize: 13),
          prefixIcon: Icon(icon, color: accentColor, size: 20),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: accentColor, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.withOpacity(0.15)),
          ),
          filled: true,
          fillColor: const Color(0xFFE8EEF4),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}

// ── Gradient Button ───────────────────────────────────────────────────────────
class _GradientButton extends StatefulWidget {
  final String label;
  final List<Color> colors;
  final VoidCallback onTap;

  const _GradientButton({
    required this.label,
    required this.colors,
    required this.onTap,
  });

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton> {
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
        duration: const Duration(milliseconds: 120),
        width: double.infinity,
        height: 54,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.colors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: _pressed
              ? []
              : [
                  BoxShadow(
                    color: widget.colors.first.withOpacity(0.45),
                    offset: const Offset(0, 6),
                    blurRadius: 16,
                  ),
                ],
        ),
        alignment: Alignment.center,
        child: Text(
          widget.label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
