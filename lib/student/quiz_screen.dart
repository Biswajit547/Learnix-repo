import 'dart:async';
import 'package:flutter/material.dart';

// ═══════════════════════════════════════════════════════════════
//  ENTRY POINT — Quiz Lobby Screen
// ═══════════════════════════════════════════════════════════════
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  final List<Map<String, dynamic>> _subjects = const [
    {
      'subject': 'Mathematics',
      'questions': 20,
      'duration': '15 min',
      'difficulty': 'Medium',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
      'questions_data': [
        {
          'q': 'What is the derivative of x²?',
          'options': ['x', '2x', 'x²', '2'],
          'answer': 1,
        },
        {
          'q': 'What is ∫2x dx?',
          'options': ['x²', 'x² + C', '2x²', '2x + C'],
          'answer': 1,
        },
        {
          'q': 'sin²θ + cos²θ = ?',
          'options': ['0', '2', '1', 'undefined'],
          'answer': 2,
        },
        {
          'q': 'What is log(1)?',
          'options': ['1', '0', '-1', 'undefined'],
          'answer': 1,
        },
        {
          'q': 'If f(x) = 3x + 2, what is f(4)?',
          'options': ['10', '14', '12', '16'],
          'answer': 1,
        },
      ],
    },
    {
      'subject': 'Physics',
      'questions': 15,
      'duration': '12 min',
      'difficulty': 'Hard',
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
      'questions_data': [
        {
          'q': 'What is the SI unit of force?',
          'options': ['Joule', 'Newton', 'Pascal', 'Watt'],
          'answer': 1,
        },
        {
          'q': 'Speed of light is approximately?',
          'options': ['3×10⁶ m/s', '3×10⁸ m/s', '3×10¹⁰ m/s', '3×10⁴ m/s'],
          'answer': 1,
        },
        {
          'q': 'F = ma is stated by?',
          'options': ['Einstein', 'Newton', 'Galileo', 'Faraday'],
          'answer': 1,
        },
        {
          'q': 'What is the unit of electric charge?',
          'options': ['Volt', 'Ampere', 'Coulomb', 'Ohm'],
          'answer': 2,
        },
        {
          'q': 'Which wave does not need a medium?',
          'options': ['Sound', 'Water', 'Electromagnetic', 'Seismic'],
          'answer': 2,
        },
      ],
    },
    {
      'subject': 'Chemistry',
      'questions': 18,
      'duration': '14 min',
      'difficulty': 'Easy',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
      'questions_data': [
        {
          'q': 'What is the chemical formula of water?',
          'options': ['HO', 'H₂O', 'H₂O₂', 'OH'],
          'answer': 1,
        },
        {
          'q': 'Atomic number of Carbon is?',
          'options': ['4', '6', '8', '12'],
          'answer': 1,
        },
        {
          'q': 'pH of pure water is?',
          'options': ['0', '14', '7', '5'],
          'answer': 2,
        },
        {
          'q': 'Which gas is released during photosynthesis?',
          'options': ['CO₂', 'N₂', 'O₂', 'H₂'],
          'answer': 2,
        },
        {
          'q': 'NaCl is the formula for?',
          'options': ['Sugar', 'Salt', 'Baking soda', 'Vinegar'],
          'answer': 1,
        },
      ],
    },
    {
      'subject': 'Biology',
      'questions': 20,
      'duration': '16 min',
      'difficulty': 'Medium',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF6A1B9A),
      'questions_data': [
        {
          'q': 'What is the powerhouse of the cell?',
          'options': ['Nucleus', 'Ribosome', 'Mitochondria', 'Golgi body'],
          'answer': 2,
        },
        {
          'q': 'DNA stands for?',
          'options': [
            'Deoxyribose Nucleic Acid',
            'Deoxyribonucleic Acid',
            'Diribonucleic Acid',
            'None'
          ],
          'answer': 1,
        },
        {
          'q': 'How many chromosomes do humans have?',
          'options': ['23', '44', '46', '48'],
          'answer': 2,
        },
        {
          'q': 'Which organ produces insulin?',
          'options': ['Liver', 'Kidney', 'Pancreas', 'Stomach'],
          'answer': 2,
        },
        {
          'q': 'Photosynthesis occurs in?',
          'options': ['Mitochondria', 'Chloroplast', 'Nucleus', 'Vacuole'],
          'answer': 1,
        },
      ],
    },
  ];

  final List<Map<String, dynamic>> _leaderboard = const [
    {'name': 'Aryan Singh', 'score': 980, 'badge': '🥇'},
    {'name': 'Priya Sharma', 'score': 940, 'badge': '🥈'},
    {'name': 'Rohan Mehta', 'score': 920, 'badge': '🥉'},
    {'name': 'Sneha Nair', 'score': 890, 'badge': ''},
    {'name': 'Kiran Patel', 'score': 860, 'badge': ''},
  ];

  final List<Map<String, dynamic>> _recentResults = const [
    {
      'subject': 'Physics',
      'score': 14,
      'total': 15,
      'date': 'Today',
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
    },
    {
      'subject': 'Mathematics',
      'score': 17,
      'total': 20,
      'date': 'Yesterday',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
    },
    {
      'subject': 'Chemistry',
      'score': 15,
      'total': 18,
      'date': '3 days ago',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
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
        title: const Text('Quiz',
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
              // ── Header banner ──────────────────────────────────────
              _headerBanner(),
              const SizedBox(height: 24),

              // ── Subject cards ──────────────────────────────────────
              _sectionTitle('Choose a Subject', Icons.menu_book_rounded),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.1,
                ),
                itemCount: _subjects.length,
                itemBuilder: (context, i) =>
                    _subjectCard(context, _subjects[i]),
              ),

              const SizedBox(height: 28),

              // ── Leaderboard ────────────────────────────────────────
              _sectionTitle('Leaderboard', Icons.emoji_events_rounded),
              const SizedBox(height: 12),
              _leaderboardCard(),

              const SizedBox(height: 28),

              // ── Recent Results ─────────────────────────────────────
              _sectionTitle('Recent Results', Icons.history_rounded),
              const SizedBox(height: 12),
              ..._recentResults.map((r) => _resultCard(r)),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header Banner ──────────────────────────────────────────────────────────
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
                Text('Test Your Knowledge ⚡',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text(
                    'Pick a subject and start quizzing.\nChallenge yourself daily!',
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

  // ─── Subject Card ───────────────────────────────────────────────────────────
  Widget _subjectCard(BuildContext context, Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    final String diff = data['difficulty'] as String;
    final Color diffColor = diff == 'Easy'
        ? Colors.green
        : diff == 'Medium'
            ? Colors.orange
            : Colors.red;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => _QuizPlayScreen(
            subject: data['subject'] as String,
            color: color,
            icon: data['icon'] as IconData,
            questions:
                List<Map<String, dynamic>>.from(data['questions_data'] as List),
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 14,
                offset: const Offset(0, 4)),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(data['icon'] as IconData, color: color, size: 22),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: diffColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(diff,
                      style: TextStyle(
                          color: diffColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const Spacer(),
            Text(data['subject'] as String,
                style: const TextStyle(
                    color: _textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14)),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.help_outline_rounded, size: 12, color: _textSub),
                const SizedBox(width: 3),
                Text('${data['questions']} Qs',
                    style: const TextStyle(color: _textSub, fontSize: 11)),
                const SizedBox(width: 8),
                Icon(Icons.timer_rounded, size: 12, color: _textSub),
                const SizedBox(width: 3),
                Text(data['duration'] as String,
                    style: const TextStyle(color: _textSub, fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── Leaderboard Card ───────────────────────────────────────────────────────
  Widget _leaderboardCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: _leaderboard.asMap().entries.map((e) {
          final i = e.key;
          final item = e.value;
          final bool isTop3 = i < 3;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: i != _leaderboard.length - 1
                  ? const Border(
                      bottom: BorderSide(color: Color(0xFFF0F4F8), width: 1))
                  : null,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  child: Text(
                    item['badge'] != '' ? item['badge'] as String : '#${i + 1}',
                    style: TextStyle(
                        fontSize: isTop3 ? 18 : 13,
                        color: _textSub,
                        fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 10),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: _indigo.withOpacity(0.1),
                  child: Text(
                    (item['name'] as String)[0],
                    style: const TextStyle(
                        color: _indigo, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(item['name'] as String,
                      style: const TextStyle(
                          color: _textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14)),
                ),
                Text('${item['score']} pts',
                    style: const TextStyle(
                        color: _indigo,
                        fontWeight: FontWeight.w800,
                        fontSize: 13)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Result Card ────────────────────────────────────────────────────────────
  Widget _resultCard(Map<String, dynamic> data) {
    final Color color = data['color'] as Color;
    final int score = data['score'] as int;
    final int total = data['total'] as int;
    final double pct = score / total;
    final Color scoreColor = pct >= 0.8
        ? Colors.green
        : pct >= 0.5
            ? Colors.orange
            : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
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
                Text(data['subject'] as String,
                    style: const TextStyle(
                        color: _textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 14)),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: pct,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFF0F4F8),
                    valueColor: AlwaysStoppedAnimation<Color>(scoreColor),
                  ),
                ),
                const SizedBox(height: 4),
                Text(data['date'] as String,
                    style: const TextStyle(color: _textSub, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('$score/$total',
                  style: TextStyle(
                      color: scoreColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 18)),
              Text('${(pct * 100).toInt()}%',
                  style: TextStyle(color: scoreColor, fontSize: 11)),
            ],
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

// ═══════════════════════════════════════════════════════════════
//  QUIZ PLAY SCREEN — Questions + Timer + Result
// ═══════════════════════════════════════════════════════════════
class _QuizPlayScreen extends StatefulWidget {
  final String subject;
  final Color color;
  final IconData icon;
  final List<Map<String, dynamic>> questions;

  const _QuizPlayScreen({
    required this.subject,
    required this.color,
    required this.icon,
    required this.questions,
  });

  @override
  State<_QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<_QuizPlayScreen> {
  static const int _secondsPerQ = 20;

  int _currentIndex = 0;
  int _secondsLeft = _secondsPerQ;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;
  bool _finished = false;
  Timer? _timer;

  final List<int?> _userAnswers = [];

  @override
  void initState() {
    super.initState();
    _userAnswers.addAll(List.filled(widget.questions.length, null));
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft <= 1) {
        _handleTimeout();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _handleTimeout() {
    _timer?.cancel();
    setState(() {
      _answered = true;
      _userAnswers[_currentIndex] = -1; // timed out
    });
    Future.delayed(const Duration(seconds: 1), _nextQuestion);
  }

  void _selectOption(int index) {
    if (_answered) return;
    _timer?.cancel();
    final correct = widget.questions[_currentIndex]['answer'] as int;
    setState(() {
      _selectedOption = index;
      _answered = true;
      _userAnswers[_currentIndex] = index;
      if (index == correct) _score++;
    });
    Future.delayed(const Duration(seconds: 1), _nextQuestion);
  }

  void _nextQuestion() {
    if (_currentIndex >= widget.questions.length - 1) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _currentIndex++;
      _secondsLeft = _secondsPerQ;
      _selectedOption = null;
      _answered = false;
    });
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildResultScreen(context);
    return _buildQuizScreen(context);
  }

  // ─── Quiz Question Screen ─────────────────────────────────────────────────
  Widget _buildQuizScreen(BuildContext context) {
    final q = widget.questions[_currentIndex];
    final List<String> options = List<String>.from(q['options'] as List);
    final int correct = q['answer'] as int;
    final double progress = (_currentIndex + 1) / widget.questions.length;
    final double timerProgress = _secondsLeft / _secondsPerQ;
    final Color timerColor = _secondsLeft > 10
        ? Colors.green
        : _secondsLeft > 5
            ? Colors.orange
            : Colors.red;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0F4F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.subject,
            style: const TextStyle(
                color: Color(0xFF1A1A2E),
                fontWeight: FontWeight.w700,
                fontSize: 16)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('${_currentIndex + 1}/${widget.questions.length}',
                  style: TextStyle(
                      color: widget.color,
                      fontWeight: FontWeight.w700,
                      fontSize: 14)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.white,
                  valueColor: AlwaysStoppedAnimation<Color>(widget.color),
                ),
              ),

              const SizedBox(height: 20),

              // Timer ring + score
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Timer
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 64,
                        width: 64,
                        child: CircularProgressIndicator(
                          value: timerProgress,
                          strokeWidth: 5,
                          backgroundColor: Colors.white,
                          valueColor: AlwaysStoppedAnimation<Color>(timerColor),
                        ),
                      ),
                      Text('$_secondsLeft',
                          style: TextStyle(
                              color: timerColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 18)),
                    ],
                  ),

                  // Score chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Colors.amber, size: 18),
                        const SizedBox(width: 6),
                        Text('Score: $_score',
                            style: const TextStyle(
                                color: Color(0xFF1A1A2E),
                                fontWeight: FontWeight.w700,
                                fontSize: 14)),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Question card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                        color: widget.color.withOpacity(0.35),
                        blurRadius: 20,
                        offset: const Offset(0, 8)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text('Question ${_currentIndex + 1}',
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 14),
                    Text(q['q'] as String,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            height: 1.4)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Options
              Expanded(
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: options.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    Color bg = Colors.white;
                    Color border = Colors.transparent;
                    Color textColor = const Color(0xFF1A1A2E);
                    IconData? trailingIcon;

                    if (_answered) {
                      if (i == correct) {
                        bg = Colors.green.shade50;
                        border = Colors.green;
                        textColor = Colors.green.shade700;
                        trailingIcon = Icons.check_circle_rounded;
                      } else if (i == _selectedOption && i != correct) {
                        bg = Colors.red.shade50;
                        border = Colors.red;
                        textColor = Colors.red.shade700;
                        trailingIcon = Icons.cancel_rounded;
                      }
                    } else if (_selectedOption == i) {
                      bg = widget.color.withOpacity(0.08);
                      border = widget.color;
                      textColor = widget.color;
                    }

                    return GestureDetector(
                      onTap: () => _selectOption(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 14),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: border, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 3)),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 28,
                              width: 28,
                              decoration: BoxDecoration(
                                color: border == Colors.transparent
                                    ? const Color(0xFFF0F4F8)
                                    : border.withOpacity(0.15),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                ['A', 'B', 'C', 'D'][i],
                                style: TextStyle(
                                    color: textColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(options[i],
                                  style: TextStyle(
                                      color: textColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14)),
                            ),
                            if (trailingIcon != null)
                              Icon(trailingIcon,
                                  color:
                                      i == correct ? Colors.green : Colors.red,
                                  size: 20),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Result Screen ────────────────────────────────────────────────────────
  Widget _buildResultScreen(BuildContext context) {
    final double pct = _score / widget.questions.length;
    final String emoji = pct == 1.0
        ? '🏆'
        : pct >= 0.8
            ? '🎉'
            : pct >= 0.5
                ? '👍'
                : '😅';
    final String msg = pct == 1.0
        ? 'Perfect Score!'
        : pct >= 0.8
            ? 'Excellent Work!'
            : pct >= 0.5
                ? 'Good Effort!'
                : 'Keep Practicing!';

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Result card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                        color: widget.color.withOpacity(0.4),
                        blurRadius: 24,
                        offset: const Offset(0, 10)),
                  ],
                ),
                child: Column(
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 56)),
                    const SizedBox(height: 12),
                    Text(msg,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Text(widget.subject,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 20),
                    Text('$_score / ${widget.questions.length}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 52,
                            fontWeight: FontWeight.w900)),
                    Text('${(pct * 100).toInt()}% Correct',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Answer review
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 14,
                        offset: const Offset(0, 4)),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Answer Review',
                        style: TextStyle(
                            color: Color(0xFF1A1A2E),
                            fontWeight: FontWeight.w700,
                            fontSize: 16)),
                    const SizedBox(height: 12),
                    ...widget.questions.asMap().entries.map((e) {
                      final userAns = _userAnswers[e.key];
                      final correct = e.value['answer'] as int;
                      final isCorrect = userAns == correct;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isCorrect
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: isCorrect ? Colors.green : Colors.red,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Q${e.key + 1}: ${e.value['q']}',
                                      style: const TextStyle(
                                          color: Color(0xFF1A1A2E),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600)),
                                  if (!isCorrect) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      'Correct: ${(e.value['options'] as List)[correct]}',
                                      style: const TextStyle(
                                          color: Colors.green, fontSize: 12),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Buttons
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: widget.color,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pop(context); // back to lobby
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => _QuizPlayScreen(
                          subject: widget.subject,
                          color: widget.color,
                          icon: widget.icon,
                          questions: widget.questions,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh_rounded, color: Colors.white),
                  label: const Text('Try Again',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16)),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: widget.color, width: 1.5),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_rounded, color: widget.color),
                  label: Text('Back to Subjects',
                      style: TextStyle(
                          color: widget.color,
                          fontWeight: FontWeight.w700,
                          fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
