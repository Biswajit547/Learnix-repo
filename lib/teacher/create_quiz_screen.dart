import 'package:flutter/material.dart';

class CreateQuizScreen extends StatefulWidget {
  const CreateQuizScreen({super.key});

  @override
  State<CreateQuizScreen> createState() => _CreateQuizScreenState();
}

class _CreateQuizScreenState extends State<CreateQuizScreen> {
  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  // Quiz meta controllers
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController();
  final _durationController = TextEditingController(text: '15');

  String _selectedDifficulty = 'Medium';
  final List<String> _difficulties = ['Easy', 'Medium', 'Hard'];

  // Questions list
  final List<Map<String, dynamic>> _questions = [];

  void _addQuestion() {
    setState(() {
      _questions.add({
        'question': TextEditingController(),
        'options': [
          TextEditingController(),
          TextEditingController(),
          TextEditingController(),
          TextEditingController(),
        ],
        'correct': 0, // index of correct option
      });
    });
  }

  void _removeQuestion(int index) {
    setState(() {
      // dispose controllers
      (_questions[index]['question'] as TextEditingController).dispose();
      for (final c in _questions[index]['options'] as List) {
        (c as TextEditingController).dispose();
      }
      _questions.removeAt(index);
    });
  }

  void _publishQuiz() {
    if (_titleController.text.isEmpty || _subjectController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill in Quiz Title and Subject!'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    if (_questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Add at least one question!'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('✅ Quiz "${_titleController.text}" published successfully!'),
        backgroundColor: _teal,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _durationController.dispose();
    for (final q in _questions) {
      (q['question'] as TextEditingController).dispose();
      for (final c in q['options'] as List) {
        (c as TextEditingController).dispose();
      }
    }
    super.dispose();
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
        title: const Text('Create Quiz',
            style: TextStyle(
                color: _indigo, fontWeight: FontWeight.w700, fontSize: 18)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton(
              onPressed: _publishQuiz,
              child: const Text('Publish',
                  style: TextStyle(
                      color: _teal, fontWeight: FontWeight.w700, fontSize: 14)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header banner ─────────────────────────────────────
              _headerBanner(),
              const SizedBox(height: 24),

              // ── Quiz Details Card ─────────────────────────────────
              _sectionTitle('Quiz Details', Icons.info_outline_rounded),
              const SizedBox(height: 12),
              _detailsCard(),

              const SizedBox(height: 28),

              // ── Questions ─────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionTitle('Questions (${_questions.length})',
                      Icons.help_outline_rounded),
                  GestureDetector(
                    onTap: _addQuestion,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _indigo,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.add_rounded,
                              color: Colors.white, size: 16),
                          SizedBox(width: 4),
                          Text('Add Question',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // ── Empty state ───────────────────────────────────────
              if (_questions.isEmpty) _emptyQuestions(),

              // ── Question cards ────────────────────────────────────
              ...List.generate(_questions.length, (i) => _questionCard(i)),

              const SizedBox(height: 28),

              // ── Publish button ────────────────────────────────────
              GestureDetector(
                onTap: _publishQuiz,
                child: Container(
                  width: double.infinity,
                  height: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1B5E7B), Color(0xFF00897B)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00897B).withOpacity(0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.publish_rounded,
                          color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text('Publish Quiz',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header Banner ─────────────────────────────────────────────────────────
  Widget _headerBanner() {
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
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Build a New Quiz ✏️',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text(
                    'Add questions, set options and\npublish to your students instantly.',
                    style: TextStyle(
                        color: Colors.white70, fontSize: 12, height: 1.5)),
              ],
            ),
          ),
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child:
                const Icon(Icons.quiz_rounded, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }

  // ─── Quiz Details Card ─────────────────────────────────────────────────────
  Widget _detailsCard() {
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
          const BoxShadow(
              color: Colors.white, blurRadius: 6, offset: Offset(-2, -2)),
        ],
      ),
      child: Column(
        children: [
          _inputField(
            controller: _titleController,
            label: 'Quiz Title',
            icon: Icons.title_rounded,
            hint: 'e.g. Chapter 5 — Calculus Test',
          ),
          const SizedBox(height: 14),
          _inputField(
            controller: _subjectController,
            label: 'Subject',
            icon: Icons.menu_book_rounded,
            hint: 'e.g. Mathematics',
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _inputField(
                  controller: _durationController,
                  label: 'Duration (min)',
                  icon: Icons.timer_rounded,
                  hint: '15',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 14),
              // Difficulty selector
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('  Difficulty',
                        style: TextStyle(color: _textSub, fontSize: 12)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: _bg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedDifficulty,
                          isExpanded: true,
                          icon: const Icon(Icons.keyboard_arrow_down_rounded,
                              color: _indigo),
                          style: const TextStyle(
                              color: _textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14),
                          dropdownColor: _cardBg,
                          items: _difficulties
                              .map((d) => DropdownMenuItem(
                                    value: d,
                                    child: Text(d),
                                  ))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _selectedDifficulty = v!),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Question Card ─────────────────────────────────────────────────────────
  Widget _questionCard(int index) {
    final q = _questions[index];
    final qCtrl = q['question'] as TextEditingController;
    final options = q['options'] as List<TextEditingController>;
    final List<String> optionLabels = ['A', 'B', 'C', 'D'];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _indigo.withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
          const BoxShadow(
              color: Colors.white, blurRadius: 6, offset: Offset(-2, -2)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: _indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Q${index + 1}',
                    style: const TextStyle(
                        color: _indigo,
                        fontWeight: FontWeight.w800,
                        fontSize: 13)),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _removeQuestion(index),
                child: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.delete_outline_rounded,
                      color: Colors.redAccent, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Question text field
          TextField(
            controller: qCtrl,
            maxLines: 2,
            style: const TextStyle(
                color: _textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
            decoration: InputDecoration(
              hintText: 'Type your question here...',
              hintStyle:
                  TextStyle(color: _textSub.withOpacity(0.6), fontSize: 13),
              filled: true,
              fillColor: _bg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: _indigo, width: 1.5),
              ),
              contentPadding: const EdgeInsets.all(14),
            ),
          ),

          const SizedBox(height: 14),
          const Text('Options  (tap ✓ to mark correct answer)',
              style: TextStyle(
                  color: _textSub, fontSize: 11, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),

          // 4 options
          ...List.generate(4, (oi) {
            final bool isCorrect = q['correct'] == oi;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: isCorrect ? Colors.green.withOpacity(0.07) : _bg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: isCorrect
                        ? Colors.green.withOpacity(0.5)
                        : Colors.transparent),
              ),
              child: Row(
                children: [
                  // Option label
                  Container(
                    height: 44,
                    width: 44,
                    alignment: Alignment.center,
                    child: Text(optionLabels[oi],
                        style: TextStyle(
                            color: isCorrect ? Colors.green : _textSub,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                  ),
                  Expanded(
                    child: TextField(
                      controller: options[oi],
                      style: const TextStyle(color: _textPrimary, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Option ${optionLabels[oi]}',
                        hintStyle: TextStyle(
                            color: _textSub.withOpacity(0.5), fontSize: 12),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  // Correct answer toggle
                  GestureDetector(
                    onTap: () => setState(() => q['correct'] = oi),
                    child: Container(
                      height: 44,
                      width: 44,
                      alignment: Alignment.center,
                      child: Icon(
                        isCorrect
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: isCorrect
                            ? Colors.green
                            : _textSub.withOpacity(0.4),
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─── Empty State ────────────────────────────────────────────────────────────
  Widget _emptyQuestions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: _indigo.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.help_outline_rounded,
                color: _indigo, size: 30),
          ),
          const SizedBox(height: 14),
          const Text('No questions yet',
              style: TextStyle(
                  color: _textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 15)),
          const SizedBox(height: 6),
          const Text('Tap "Add Question" to get started',
              style: TextStyle(color: _textSub, fontSize: 12)),
        ],
      ),
    );
  }

  // ─── Input Field ────────────────────────────────────────────────────────────
  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
          color: _textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: _textSub, fontSize: 13),
        hintStyle: TextStyle(color: _textSub.withOpacity(0.5), fontSize: 12),
        prefixIcon: Icon(icon, color: _indigo, size: 20),
        filled: true,
        fillColor: _bg,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _teal, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.15)),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
