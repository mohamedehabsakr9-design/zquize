import 'package:flutter/material.dart';
import '../models/subject.dart';
import 'home_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  final Subject subject;
  final int score;
  final int total;
  const ResultScreen({super.key, required this.subject, required this.score, required this.total});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  String get _title {
    final pct = widget.score / widget.total;
    if (pct == 1.0) return 'Perfect! 🎉';
    if (pct >= 0.8) return 'Excellent!';
    if (pct >= 0.6) return 'Great job!';
    if (pct >= 0.4) return 'Not bad!';
    if (pct >= 0.2) return 'Good effort!';
    return 'Keep trying!';
  }

  String get _subtitle {
    final pct = widget.score / widget.total;
    if (pct == 1.0) return 'Flawless victory! You got everything right.';
    if (pct >= 0.8) return 'You really know your stuff. Keep it up!';
    if (pct >= 0.6) return 'Solid performance. A little more practice and you\'ll ace it!';
    if (pct >= 0.4) return 'You\'re getting there. Review your notes and try again.';
    return 'Don\'t give up. Review the material and practice more.';
  }

  String get _stars => '⭐' * (widget.score >= 9 ? 5 : widget.score >= 7 ? 4 : widget.score >= 5 ? 3 : widget.score >= 3 ? 2 : 1);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scaleAnim = Tween<double>(begin: 0.5, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final pct = ((widget.score / widget.total) * 100).round();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Gradient result card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF6C3AFF), Color(0xFFFF3A8C)],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      ScaleTransition(
                        scale: _scaleAnim,
                        child: Container(
                          width: 110, height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0x33FFFFFF),
                            border: Border.all(color: const Color(0x80FFFFFF), width: 3),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('${widget.score}', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white)),
                              Text('out of ${widget.total}', style: const TextStyle(fontSize: 13, color: Color(0xBFFFFFFF))),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(_stars, style: const TextStyle(fontSize: 24, letterSpacing: 4)),
                      const SizedBox(height: 10),
                      Text(_title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 6),
                      Text(_subtitle, style: const TextStyle(fontSize: 13, color: Color(0xCCFFFFFF), height: 1.5), textAlign: TextAlign.center),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Breakdown
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE0D8FF), width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(label: 'Correct', value: '${widget.score}', color: const Color(0xFF6C3AFF)),
                      Container(width: 2, height: 36, color: const Color(0xFFF0EAFF)),
                      _StatItem(label: 'Wrong', value: '${widget.total - widget.score}', color: const Color(0xFFFF3A8C)),
                      Container(width: 2, height: 36, color: const Color(0xFFF0EAFF)),
                      _StatItem(label: 'Score', value: '$pct%', color: const Color(0xFF6C3AFF)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Buttons
                SizedBox(
                  width: double.infinity, height: 54,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF6C3AFF), Color(0xFFFF3A8C)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushAndRemoveUntil(context,
                        MaterialPageRoute(builder: (_) => HomeScreen(studentName: 'Student')), (r) => false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent, shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Back to Subjects', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity, height: 54,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => QuizScreen(subject: widget.subject))),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE0D8FF), width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Try Again', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF6C3AFF))),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StatItem({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Color(0xFF999999), fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
