import 'dart:async';
import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../models/question.dart';
import '../data/questions_data.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final Subject subject;
  const QuizScreen({super.key, required this.subject});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Question> _questions;
  int _currentIndex = 0;
  int _score = 0;
  int _selectedIndex = -1;
  bool _answered = false;
  int _timeLeft = 15;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _questions = allQuestions[widget.subject.id]!;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _timeLeft = 15);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() => _timeLeft--);
      if (_timeLeft <= 0) {
        t.cancel();
        if (!_answered) _selectAnswer(-1);
      }
    });
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    _timer?.cancel();
    final correct = _questions[_currentIndex].correctIndex;
    setState(() { _answered = true; _selectedIndex = index; if (index == correct) _score++; });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      if (_currentIndex + 1 >= _questions.length) {
        Navigator.pushReplacement(context, MaterialPageRoute(
          builder: (_) => ResultScreen(subject: widget.subject, score: _score, total: _questions.length),
        ));
      } else {
        setState(() { _currentIndex++; _answered = false; _selectedIndex = -1; });
        _startTimer();
      }
    });
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  Color _optionBg(int index) {
    if (!_answered) return Colors.white;
    if (index == _questions[_currentIndex].correctIndex) return const Color(0xFFE8FFF5);
    if (index == _selectedIndex) return const Color(0xFFFFF0F3);
    return Colors.white;
  }

  Color _optionBorder(int index) {
    if (!_answered) return const Color(0xFFE0D8FF);
    if (index == _questions[_currentIndex].correctIndex) return const Color(0xFF00BFA5);
    if (index == _selectedIndex) return const Color(0xFFFF3A8C);
    return const Color(0xFFE0D8FF);
  }

  Color _optionText(int index) {
    if (!_answered) return const Color(0xFF1a1a2e);
    if (index == _questions[_currentIndex].correctIndex) return const Color(0xFF007A68);
    if (index == _selectedIndex) return const Color(0xFFCC0055);
    return const Color(0xFF999999);
  }

  Color _labelBg(int index) {
    if (!_answered) return const Color(0xFFF5F3FF);
    if (index == _questions[_currentIndex].correctIndex) return const Color(0xFF00BFA5);
    if (index == _selectedIndex) return const Color(0xFFFF3A8C);
    return const Color(0xFFF5F3FF);
  }

  Color _labelText(int index) {
    if (_answered && (index == _questions[_currentIndex].correctIndex || index == _selectedIndex)) return Colors.white;
    return const Color(0xFF6C3AFF);
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentIndex];
    final labels = ['A', 'B', 'C', 'D'];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () { _timer?.cancel(); Navigator.pop(context); },
                    child: Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F3FF),
                        border: Border.all(color: const Color(0xFFE0D8FF), width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back, color: Color(0xFF6C3AFF), size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(widget.subject.name, style: const TextStyle(color: Color(0xFF1a1a2e), fontSize: 15, fontWeight: FontWeight.w700))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _timeLeft <= 5 ? const Color(0xFFFFF0F3) : const Color(0xFFF5F3FF),
                      border: Border.all(color: _timeLeft <= 5 ? const Color(0xFFFF3A8C) : const Color(0xFFE0D8FF), width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('${_timeLeft}s',
                      style: TextStyle(color: _timeLeft <= 5 ? const Color(0xFFFF3A8C) : const Color(0xFF6C3AFF), fontSize: 14, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),

            // Progress
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
              child: Column(
                children: [
                  const Divider(height: 1, color: Color(0xFFF0EAFF)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Question ${_currentIndex + 1} of ${_questions.length}',
                        style: const TextStyle(color: Color(0xFF888888), fontSize: 11, fontWeight: FontWeight.w600)),
                      Text('Score: $_score',
                        style: const TextStyle(color: Color(0xFF6C3AFF), fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: const Color(0xFFF0EAFF),
                      valueColor: AlwaysStoppedAnimation<Color>(widget.subject.color),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),

            // Questions
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('QUESTION ${_currentIndex + 1} OF 10',
                      style: TextStyle(color: widget.subject.color, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                    const SizedBox(height: 10),
                    Text(q.question, style: const TextStyle(color: Color(0xFF1a1a2e), fontSize: 18, fontWeight: FontWeight.w600, height: 1.4)),
                    const SizedBox(height: 22),
                    ...List.generate(q.options.length, (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GestureDetector(
                        onTap: () => _selectAnswer(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: _optionBg(i),
                            border: Border.all(color: _optionBorder(i), width: 2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 26, height: 26,
                                decoration: BoxDecoration(color: _labelBg(i), borderRadius: BorderRadius.circular(7)),
                                child: Center(child: Text(labels[i], style: TextStyle(color: _labelText(i), fontSize: 11, fontWeight: FontWeight.w700))),
                              ),
                              const SizedBox(width: 12),
                              Expanded(child: Text(q.options[i], style: TextStyle(color: _optionText(i), fontSize: 14, fontWeight: FontWeight.w500))),
                            ],
                          ),
                        ),
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
