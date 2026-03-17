import 'package:flutter/material.dart';
import 'login_screen.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Base background color for neumorphism
    const Color bgColor = Color(0xFFE8EEF4);
    const Color teal = Color(0xFF009688);
    const Color indigo = Color(0xFF3F51B5);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // ── App Logo / Icon ──────────────────────────────────────
                _NeuContainer(
                  padding: const EdgeInsets.all(28),
                  borderRadius: 80,
                  child: ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [teal, indigo],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                    child: const Icon(
                      Icons.school_rounded,
                      size: 72,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 36),

                // ── Title ────────────────────────────────────────────────
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [teal, indigo],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds),
                  child: const Text(
                    "Welcome Back",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Choose how you want to continue",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.blueGrey.shade400,
                    letterSpacing: 0.3,
                  ),
                ),

                const SizedBox(height: 56),

                // ── Student Card ─────────────────────────────────────────
                _RoleCard(
                  label: "Student",
                  subtitle: "Learn, grow & explore",
                  icon: Icons.person_rounded,
                  gradientColors: const [Color(0xFF009688), Color(0xFF4DB6AC)],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(role: "student"),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ── Teacher Card ─────────────────────────────────────────
                _RoleCard(
                  label: "Teacher",
                  subtitle: "Teach, inspire & guide",
                  icon: Icons.cast_for_education_rounded,
                  gradientColors: const [Color(0xFF3F51B5), Color(0xFF7986CB)],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(role: "teacher"),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 48),

                // ── Footer ───────────────────────────────────────────────
                Text(
                  "Powered by AI Learning",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey.shade300,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Neumorphic Container ─────────────────────────────────────────────────────
class _NeuContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;

  const _NeuContainer({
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
          // Dark shadow (bottom-right)
          BoxShadow(
            color: Color(0xFFC8D0DA),
            offset: Offset(6, 6),
            blurRadius: 12,
            spreadRadius: 1,
          ),
          // Light shadow (top-left)
          BoxShadow(
            color: Color(0xFFFFFFFF),
            offset: Offset(-6, -6),
            blurRadius: 12,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }
}

// ── Role Card (Neumorphic + Gradient button) ─────────────────────────────────
class _RoleCard extends StatefulWidget {
  final String label;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _RoleCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard> {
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
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EEF4),
          borderRadius: BorderRadius.circular(22),
          boxShadow: _pressed
              ? [
                  // Inset-like effect when pressed
                  const BoxShadow(
                    color: Color(0xFFC8D0DA),
                    offset: Offset(3, 3),
                    blurRadius: 6,
                  ),
                  const BoxShadow(
                    color: Color(0xFFFFFFFF),
                    offset: Offset(-3, -3),
                    blurRadius: 6,
                  ),
                ]
              : [
                  const BoxShadow(
                    color: Color(0xFFC8D0DA),
                    offset: Offset(8, 8),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                  const BoxShadow(
                    color: Color(0xFFFFFFFF),
                    offset: Offset(-8, -8),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
        ),
        child: Row(
          children: [
            // Gradient Icon Circle
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: widget.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: widget.gradientColors.last.withOpacity(0.45),
                    offset: const Offset(0, 6),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                color: Colors.white,
                size: 30,
              ),
            ),

            const SizedBox(width: 20),

            // Labels
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D3748),
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blueGrey.shade400,
                    ),
                  ),
                ],
              ),
            ),

            // Arrow
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: widget.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
