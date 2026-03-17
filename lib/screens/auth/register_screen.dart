import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterScreen extends StatefulWidget {
  final String role;

  const RegisterScreen({super.key, required this.role});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  // ── Role-based colors ────────────────────────────────────────────────────
  Color get _primaryColor => widget.role == "student"
      ? const Color(0xFF009688)
      : const Color(0xFF3F51B5);

  Color get _secondaryColor => widget.role == "student"
      ? const Color(0xFF4DB6AC)
      : const Color(0xFF7986CB);

  static const Color _bgColor = Color(0xFFE8EEF4);

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      try {
        // 🔥 Create user in Firebase Auth
        UserCredential userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        String uid = userCredential.user!.uid;

        // 🔥 Save user data in Firestore
        await FirebaseFirestore.instance.collection("users").doc(uid).set({
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "role": widget.role,
          "createdAt": Timestamp.now(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: _primaryColor,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            content: const Row(
              children: [
                Icon(Icons.check_circle_outline, color: Colors.white),
                SizedBox(width: 10),
                Text("Registered Successfully!",
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        );

        Navigator.pop(context);
      } on FirebaseAuthException catch (e) {
        String message = "Something went wrong";

        if (e.code == 'email-already-in-use') {
          message = "Email already in use";
        } else if (e.code == 'weak-password') {
          message = "Password is too weak";
        } else if (e.code == 'invalid-email') {
          message = "Invalid email address";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 10),
                Text(message, style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final bool isStudent = widget.role == "student";

    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 44),

              // ── Top Icon ───────────────────────────────────────────────
              Center(
                child: _NeuBox(
                  borderRadius: 80,
                  padding: const EdgeInsets.all(26),
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [_primaryColor, _secondaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(
                      isStudent
                          ? Icons.person_add_rounded
                          : Icons.workspace_premium_rounded,
                      size: 36,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ── Title ──────────────────────────────────────────────────
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [_primaryColor, _secondaryColor],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(bounds),
                child: Text(
                  "${widget.role[0].toUpperCase()}${widget.role.substring(1)} Register",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.4,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                isStudent
                    ? "Create your learner account 🎓"
                    : "Create your educator account 📚",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blueGrey.shade400,
                ),
              ),

              const SizedBox(height: 40),

              // ── Form Card ──────────────────────────────────────────────
              _NeuBox(
                borderRadius: 28,
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Name
                      _FieldLabel("Full Name"),
                      const SizedBox(height: 8),
                      _NeuTextField(
                        controller: nameController,
                        hint: "John Doe",
                        icon: Icons.badge_outlined,
                        accentColor: _primaryColor,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Name is required";
                          if (value.trim().length < 2)
                            return "Enter a valid name";
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Email
                      _FieldLabel("Email Address"),
                      const SizedBox(height: 8),
                      _NeuTextField(
                        controller: emailController,
                        hint: "you@example.com",
                        icon: Icons.email_outlined,
                        accentColor: _primaryColor,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Email is required";
                          if (!value.contains("@"))
                            return "Enter a valid email";
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Password
                      _FieldLabel("Password"),
                      const SizedBox(height: 8),
                      _NeuTextField(
                        controller: passwordController,
                        hint: "••••••••",
                        icon: Icons.lock_outline_rounded,
                        accentColor: _primaryColor,
                        obscureText: _obscurePassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.blueGrey.shade400,
                            size: 20,
                          ),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Password is required";
                          if (value.length < 6) return "Minimum 6 characters";
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Confirm Password
                      _FieldLabel("Confirm Password"),
                      const SizedBox(height: 8),
                      _NeuTextField(
                        controller: confirmPasswordController,
                        hint: "••••••••",
                        icon: Icons.lock_outline_rounded,
                        accentColor: _primaryColor,
                        obscureText: _obscureConfirm,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirm
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.blueGrey.shade400,
                            size: 20,
                          ),
                          onPressed: () => setState(
                              () => _obscureConfirm = !_obscureConfirm),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Please confirm password";
                          if (value != passwordController.text)
                            return "Passwords do not match";
                          return null;
                        },
                      ),

                      const SizedBox(height: 32),

                      // Register Button
                      _GradientButton(
                        label: "Create Account",
                        colors: [_primaryColor, _secondaryColor],
                        onTap: _register,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ── Login link ─────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                        color: Colors.blueGrey.shade400, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: _primaryColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ── Go Back ────────────────────────────────────────────────
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_back_ios_rounded,
                        size: 14, color: Colors.blueGrey.shade400),
                    const SizedBox(width: 4),
                    Text(
                      "Go Back",
                      style: TextStyle(
                        color: Colors.blueGrey.shade400,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Field Label ──────────────────────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF4A5568),
        letterSpacing: 0.3,
      ),
    );
  }
}

// ── Neumorphic Box ───────────────────────────────────────────────────────────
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
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Color(0xFFFFFFFF),
            offset: Offset(-8, -8),
            blurRadius: 16,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }
}

// ── Neumorphic Text Field ────────────────────────────────────────────────────
class _NeuTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color accentColor;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _NeuTextField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.accentColor,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF4),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFC8D0DA),
            offset: Offset(5, 5),
            blurRadius: 10,
          ),
          BoxShadow(
            color: Color(0xFFFFFFFF),
            offset: Offset(-5, -5),
            blurRadius: 10,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        style: const TextStyle(
          color: Color(0xFF2D3748),
          fontSize: 15,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.blueGrey.shade300, fontSize: 14),
          prefixIcon: Icon(icon, color: accentColor, size: 20),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: const Color(0xFFE8EEF4),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          errorStyle: const TextStyle(fontSize: 11),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}

// ── Gradient Button ──────────────────────────────────────────────────────────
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
          borderRadius: BorderRadius.circular(14),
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
        child: Center(
          child: Text(
            widget.label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
