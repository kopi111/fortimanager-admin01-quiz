import 'package:flutter/material.dart';
import '../models/models.dart';

const _bg = Color(0xFFF8FAFC);
const _white = Colors.white;
const _border = Color(0xFFE2E8F0);
const _red = Color(0xFFDC2626);
const _sky = Color(0xFF0EA5E9);
const _green = Color(0xFF16A34A);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);

class PracticeQuizScreen extends StatefulWidget {
  final PracticeTest test;
  const PracticeQuizScreen({super.key, required this.test});

  @override
  State<PracticeQuizScreen> createState() => _PracticeQuizScreenState();
}

class _PracticeQuizScreenState extends State<PracticeQuizScreen> {
  int _current = 0;
  final Set<int> _selected = {};
  bool _answered = false;
  int _correctCount = 0;

  PracticeQuestion get _q => widget.test.questions[_current];
  bool get _isLast => _current == widget.test.questions.length - 1;
  int get _required => _q.correctIndices.length;

  void _tap(int index) {
    if (_answered) return;
    setState(() {
      if (_q.isMultiSelect) {
        if (_selected.contains(index)) {
          _selected.remove(index);
        } else if (_selected.length < _required) {
          _selected.add(index);
        }
      } else {
        _selected
          ..clear()
          ..add(index);
      }
    });
  }

  void _submit() {
    setState(() {
      _answered = true;
      if (_isCorrect()) _correctCount++;
    });
  }

  bool _isCorrect() {
    final correct = _q.correctIndices.toSet();
    return correct.length == _selected.length && correct.containsAll(_selected);
  }

  void _next() {
    if (_isLast) {
      _showResults();
      return;
    }
    setState(() {
      _current++;
      _selected.clear();
      _answered = false;
    });
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        final total = widget.test.questions.length;
        final pct = (_correctCount / total * 100).round();
        final passed = pct >= 70;
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: _white,
          title: Row(
            children: [
              Icon(
                passed ? Icons.emoji_events : Icons.assignment_turned_in,
                color: passed ? _green : _red,
              ),
              const SizedBox(width: 10),
              Text(passed ? 'Passed' : 'Not passed',
                  style: const TextStyle(
                      color: _textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.test.title,
                  style: const TextStyle(color: _textSecondary, fontSize: 13)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: passed
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('$pct%',
                        style: TextStyle(
                            color: passed ? _green : _red,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                  ),
                  const SizedBox(width: 10),
                  Text('$_correctCount / $total correct',
                      style: const TextStyle(
                          color: _textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Passing mark: 70%',
                style: TextStyle(color: _textSecondary, fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                Navigator.pop(
                    context, PracticeTestScore(total, _correctCount));
              },
              child: const Text('Done', style: TextStyle(color: _red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.test.questions.length;
    final progress = (_current + 1) / total;
    final canSubmit = !_answered && _selected.length == _required;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _white,
        foregroundColor: _textPrimary,
        title: Text(widget.test.title, style: const TextStyle(fontSize: 15)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _border),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: Text(
                  '${_current + 1} / $total',
                  style: const TextStyle(
                      color: _sky, fontWeight: FontWeight.w600, fontSize: 13),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: progress,
            backgroundColor: _border,
            valueColor: const AlwaysStoppedAnimation<Color>(_red),
            minHeight: 3,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFFECACA)),
                        ),
                        child: Text(
                          _q.isMultiSelect ? 'Choose $_required' : 'Single answer',
                          style: const TextStyle(
                              color: _red, fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFBBF7D0)),
                        ),
                        child: Text(
                          'Score $_correctCount',
                          style: const TextStyle(
                              color: _green,
                              fontSize: 11,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _q.question,
                    style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ..._q.options.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final text = entry.value;
                    final isCorrect = _q.correctIndices.contains(idx);
                    final isPicked = _selected.contains(idx);

                    _OptionState state;
                    if (_answered) {
                      if (isCorrect) {
                        state = _OptionState.correct;
                      } else if (isPicked) {
                        state = _OptionState.wrong;
                      } else {
                        state = _OptionState.neutral;
                      }
                    } else {
                      state = _OptionState.neutral;
                    }

                    final rationale = (_answered && _q.hasPerOptionRationale)
                        ? _q.optionRationales[idx]
                        : null;

                    return _OptionTile(
                      label: String.fromCharCode(65 + idx),
                      text: text,
                      state: state,
                      selected: isPicked,
                      rationale: rationale,
                      onTap: () => _tap(idx),
                    );
                  }),
                  if (_answered) ...[
                    const SizedBox(height: 14),
                    _ExplanationCard(
                      correct: _isCorrect(),
                      explanation: _q.explanation,
                      correctLetters: _q.correctIndices
                          .map((i) => String.fromCharCode(65 + i))
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Container(
            color: _white,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _answered
                        ? _next
                        : (canSubmit ? _submit : null),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _red,
                      disabledBackgroundColor: _border,
                      foregroundColor: Colors.white,
                      disabledForegroundColor: _textSecondary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: Text(
                      _answered
                          ? (_isLast ? 'See Results' : 'Next Question')
                          : (_q.isMultiSelect
                              ? 'Submit ($_required required)'
                              : 'Submit Answer'),
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _OptionState { neutral, correct, wrong }

class _OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final _OptionState state;
  final bool selected;
  final String? rationale;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.text,
    required this.state,
    required this.selected,
    required this.rationale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    Color bgColor;
    Color labelBg;
    Color labelText;

    switch (state) {
      case _OptionState.correct:
        borderColor = _green;
        bgColor = const Color(0xFFF0FDF4);
        labelBg = const Color(0xFFDCFCE7);
        labelText = _green;
        break;
      case _OptionState.wrong:
        borderColor = _red;
        bgColor = const Color(0xFFFEF2F2);
        labelBg = const Color(0xFFFEE2E2);
        labelText = _red;
        break;
      case _OptionState.neutral:
        borderColor = selected ? _sky : _border;
        bgColor = selected ? const Color(0xFFEFF6FF) : _white;
        labelBg = selected ? const Color(0xFFDBEAFE) : const Color(0xFFF1F5F9);
        labelText = selected ? _sky : _textSecondary;
    }

    final rationaleColor = state == _OptionState.correct ? _green : _red;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: borderColor,
              width: state != _OptionState.neutral ? 1.5 : 1),
          boxShadow: const [
            BoxShadow(
                color: Color(0x06000000), blurRadius: 4, offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: labelBg,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Text(label,
                        style: TextStyle(
                            color: labelText,
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(
                        color: _textPrimary, fontSize: 14, height: 1.4),
                  ),
                ),
                if (state == _OptionState.correct)
                  const Icon(Icons.check_circle, color: _green, size: 20),
                if (state == _OptionState.wrong)
                  const Icon(Icons.cancel, color: _red, size: 20),
              ],
            ),
            if (rationale != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: state == _OptionState.correct
                      ? const Color(0xFFECFDF5)
                      : const Color(0xFFFFF1F2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: state == _OptionState.correct
                        ? const Color(0xFFA7F3D0)
                        : const Color(0xFFFECDD3),
                  ),
                ),
                child: MarkdownText(
                  text: rationale!,
                  defaultColor: rationaleColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ExplanationCard extends StatelessWidget {
  final bool correct;
  final String explanation;
  final List<String> correctLetters;

  const _ExplanationCard({
    required this.correct,
    required this.explanation,
    required this.correctLetters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: correct ? const Color(0xFFF0FDF4) : const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: correct ? const Color(0xFFBBF7D0) : const Color(0xFFFECACA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                correct ? Icons.check_circle_outline : Icons.highlight_off,
                color: correct ? _green : _red,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                correct ? 'Correct!' : 'Incorrect',
                style: TextStyle(
                  color: correct ? _green : _red,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Answer: ${correctLetters.join(', ')}',
                style: const TextStyle(
                  color: _textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            explanation,
            style:
                const TextStyle(color: _textSecondary, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }
}

// Tiny inline-bold renderer: splits on ** and bolds the enclosed segments.
class MarkdownText extends StatelessWidget {
  final String text;
  final Color defaultColor;
  final double fontSize;

  const MarkdownText({
    super.key,
    required this.text,
    required this.defaultColor,
    this.fontSize = 12.5,
  });

  @override
  Widget build(BuildContext context) {
    final parts = text.split('**');
    final spans = <TextSpan>[];
    for (var i = 0; i < parts.length; i++) {
      final part = parts[i];
      if (part.isEmpty) continue;
      final isBold = i.isOdd;
      spans.add(TextSpan(
        text: part,
        style: TextStyle(
          color: defaultColor,
          fontSize: fontSize,
          height: 1.5,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        ),
      ));
    }
    return RichText(
      text: TextSpan(
        children: spans,
        style: TextStyle(color: defaultColor, fontSize: fontSize),
      ),
    );
  }
}
