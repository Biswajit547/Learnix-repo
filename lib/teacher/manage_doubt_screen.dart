import 'package:flutter/material.dart';

class ManageDoubtsScreen extends StatefulWidget {
  const ManageDoubtsScreen({super.key});

  @override
  State<ManageDoubtsScreen> createState() => _ManageDoubtsScreenState();
}

class _ManageDoubtsScreenState extends State<ManageDoubtsScreen> {
  static const Color _bg = Color(0xFFF0F4F8);
  static const Color _cardBg = Color(0xFFFFFFFF);
  static const Color _indigo = Color(0xFF3F51B5);
  static const Color _teal = Color(0xFF00897B);
  static const Color _textPrimary = Color(0xFF1A1A2E);
  static const Color _textSub = Color(0xFF6B7280);

  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Pending', 'Answered'];

  final List<Map<String, dynamic>> _doubts = [
    {
      'student': 'Aryan Singh',
      'subject': 'Mathematics',
      'question':
          'I don\'t understand how to apply the chain rule when there are multiple nested functions. Can you explain with an example?',
      'time': '10 min ago',
      'status': 'Pending',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
      'reply': TextEditingController(),
    },
    {
      'student': 'Priya Sharma',
      'subject': 'Physics',
      'question':
          'What is the difference between elastic and inelastic collisions? When is momentum conserved?',
      'time': '25 min ago',
      'status': 'Pending',
      'icon': Icons.bolt_rounded,
      'color': Color(0xFFF57F17),
      'reply': TextEditingController(),
    },
    {
      'student': 'Rohan Mehta',
      'subject': 'Chemistry',
      'question':
          'Why does the boiling point of water increase when salt is dissolved in it?',
      'time': '1 hr ago',
      'status': 'Answered',
      'icon': Icons.science_rounded,
      'color': Color(0xFF00897B),
      'reply': TextEditingController(
          text:
              'This is called boiling point elevation — a colligative property. When salt dissolves, it increases the number of solute particles, which lowers the vapour pressure, requiring more heat to boil.'),
    },
    {
      'student': 'Sneha Nair',
      'subject': 'Biology',
      'question':
          'What is the role of mitochondria in apoptosis (programmed cell death)?',
      'time': '2 hr ago',
      'status': 'Answered',
      'icon': Icons.biotech_rounded,
      'color': Color(0xFF6A1B9A),
      'reply': TextEditingController(
          text:
              'Mitochondria release cytochrome c into the cytoplasm, which activates caspases — the enzymes responsible for executing apoptosis. This is part of the intrinsic pathway.'),
    },
    {
      'student': 'Kiran Patel',
      'subject': 'Mathematics',
      'question':
          'How do I solve definite integrals with trigonometric substitution? I keep getting confused with the limits.',
      'time': '3 hr ago',
      'status': 'Pending',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF3F51B5),
      'reply': TextEditingController(),
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedFilter == 'All') return _doubts;
    return _doubts.where((d) => d['status'] == _selectedFilter).toList();
  }

  int get _pendingCount =>
      _doubts.where((d) => d['status'] == 'Pending').length;

  @override
  void dispose() {
    for (final d in _doubts) {
      (d['reply'] as TextEditingController).dispose();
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
        title: const Text('Manage Doubts',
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
              // ── Stats banner ────────────────────────────────────────
              _statsBanner(),
              const SizedBox(height: 20),

              // ── Filter chips ────────────────────────────────────────
              Row(
                children: _filters.map((f) => _filterChip(f)).toList(),
              ),
              const SizedBox(height: 16),

              // ── Doubt cards ─────────────────────────────────────────
              ..._filtered.map((d) => _doubtCard(d)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statsBanner() {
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
              offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Student Doubts 🙋',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text('$_pendingCount doubts waiting for your reply',
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          // Pending badge
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
              border: Border.all(color: Colors.white30, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$_pendingCount',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
                const Text('Pending',
                    style: TextStyle(color: Colors.white60, fontSize: 9)),
              ],
            ),
          ),
        ],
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

  Widget _doubtCard(Map<String, dynamic> data) {
    final bool isPending = data['status'] == 'Pending';
    final Color color = data['color'] as Color;
    final replyCtrl = data['reply'] as TextEditingController;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: isPending
            ? Border.all(color: Colors.orange.withOpacity(0.4), width: 1.5)
            : Border.all(color: Colors.green.withOpacity(0.3), width: 1.5),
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
          // Header
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: color.withOpacity(0.12),
                child: Text(
                  (data['student'] as String)[0],
                  style: TextStyle(
                      color: color, fontWeight: FontWeight.w800, fontSize: 14),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data['student'] as String,
                        style: const TextStyle(
                            color: _textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13)),
                    Text(data['subject'] as String,
                        style: TextStyle(
                            color: color,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isPending
                          ? Colors.orange.withOpacity(0.1)
                          : Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(data['status'] as String,
                        style: TextStyle(
                            color: isPending ? Colors.orange : Colors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(height: 4),
                  Text(data['time'] as String,
                      style: const TextStyle(color: _textSub, fontSize: 10)),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF0F4F8)),
          const SizedBox(height: 12),

          // Question
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(data['question'] as String,
                style: const TextStyle(
                    color: _textPrimary, fontSize: 13, height: 1.5)),
          ),

          const SizedBox(height: 12),

          // Reply field
          TextField(
            controller: replyCtrl,
            maxLines: isPending ? 3 : null,
            readOnly: !isPending,
            style: const TextStyle(color: _textPrimary, fontSize: 13),
            decoration: InputDecoration(
              hintText: isPending ? 'Type your answer here...' : null,
              hintStyle:
                  TextStyle(color: _textSub.withOpacity(0.5), fontSize: 12),
              filled: true,
              fillColor: isPending ? _bg : Colors.green.withOpacity(0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: _teal, width: 1.5),
              ),
              prefixIcon: Icon(
                isPending
                    ? Icons.edit_note_rounded
                    : Icons.check_circle_outline_rounded,
                color: isPending ? _indigo : Colors.green,
                size: 20,
              ),
              contentPadding: const EdgeInsets.all(12),
            ),
          ),

          if (isPending) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                onPressed: () {
                  if (replyCtrl.text.trim().isEmpty) return;
                  setState(() => data['status'] = 'Answered');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Reply sent successfully!'),
                      backgroundColor: _teal,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                },
                icon: const Icon(Icons.send_rounded,
                    color: Colors.white, size: 16),
                label: const Text('Send Reply',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
