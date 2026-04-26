import 'package:flutter/material.dart';
import '../data/practice_tests.dart';
import '../data/study_topics.dart';
import '../models/models.dart';
import 'practice_quiz_screen.dart';
import 'topic_lesson_screen.dart';

const _bg = Color(0xFFF8FAFC);
const _white = Colors.white;
const _border = Color(0xFFE2E8F0);
const _red = Color(0xFFDC2626);
const _sky = Color(0xFF0EA5E9);
const _green = Color(0xFF16A34A);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Map<String, PracticeTestScore> _scores = {};

  int get _totalQuestions =>
      practiceTests.fold(0, (sum, t) => sum + t.questions.length);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 190,
            pinned: true,
            backgroundColor: _white,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: _border),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: _white,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: const Color(0xFFFECACA)),
                              ),
                              child: const Icon(Icons.settings_input_component,
                                  color: _red, size: 26),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'FORTIMANAGER 7.6 ADMIN-01',
                                    style: TextStyle(
                                      color: _red,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Exam Prep & Study',
                                    style: TextStyle(
                                      color: _textPrimary,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '$_totalQuestions exam questions  •  ${studyTopics.length} study topics',
                          style: const TextStyle(
                              color: _textSecondary, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SectionLabel(label: 'PRACTICE EXAM'),
                  const SizedBox(height: 10),
                  ...practiceTests.asMap().entries.map((entry) {
                    final i = entry.key;
                    final test = entry.value;
                    final score = _scores[test.id];
                    return _TestCard(
                      index: i + 1,
                      test: test,
                      bestScore: score,
                      onTap: () => _openTest(test),
                    );
                  }),
                  const SizedBox(height: 18),
                  const _SectionLabel(label: 'STUDY BY TOPIC'),
                  const SizedBox(height: 4),
                  const Text(
                    'Read a short lesson, then answer the questions for that topic.',
                    style: TextStyle(
                        color: _textSecondary, fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  ...studyTopics.map((topic) => _TopicCard(
                        topic: topic,
                        onTap: () => _openTopic(topic),
                      )),
                  const SizedBox(height: 20),
                  _StatsRow(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openTest(PracticeTest test) async {
    final result = await Navigator.push<PracticeTestScore>(
      context,
      MaterialPageRoute(builder: (_) => PracticeQuizScreen(test: test)),
    );
    if (result != null) {
      setState(() {
        final prev = _scores[test.id];
        if (prev == null || result.correct > prev.correct) {
          _scores[test.id] = result;
        }
      });
    }
  }

  void _openTopic(StudyTopic topic) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TopicLessonScreen(topic: topic)),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: _textSecondary,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.4,
      ),
    );
  }
}

class _TestCard extends StatelessWidget {
  final int index;
  final PracticeTest test;
  final PracticeTestScore? bestScore;
  final VoidCallback onTap;

  const _TestCard({
    required this.index,
    required this.test,
    required this.bestScore,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = bestScore;
    final pct = s == null ? null : (s.correct / s.total * 100).round();
    final passed = pct != null && pct >= 70;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _border),
          boxShadow: const [
            BoxShadow(
                color: Color(0x08000000),
                blurRadius: 4,
                offset: Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: const Center(
                child: Icon(Icons.fact_check_outlined,
                    color: _red, size: 22),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    test.title,
                    style: const TextStyle(
                      color: _textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    test.subtitle,
                    style:
                        const TextStyle(color: _textSecondary, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.help_outline, size: 12, color: _sky),
                      const SizedBox(width: 4),
                      Text(
                        '${test.questions.length} questions',
                        style: const TextStyle(
                            color: _sky,
                            fontSize: 11,
                            fontWeight: FontWeight.w500),
                      ),
                      if (s != null) ...[
                        const SizedBox(width: 10),
                        Icon(
                          passed
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          size: 12,
                          color: passed ? _green : _textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Best: ${s.correct}/${s.total} ($pct%)',
                          style: TextStyle(
                            color: passed ? _green : _textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: _textSecondary, size: 14),
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final StudyTopic topic;
  final VoidCallback onTap;
  const _TopicCard({required this.topic, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _border),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: const Center(
                child: Icon(Icons.menu_book_outlined,
                    color: _sky, size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.title,
                    style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    topic.subtitle,
                    style: const TextStyle(
                        color: _textSecondary, fontSize: 11, height: 1.3),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${topic.questionIndices.length} question${topic.questionIndices.length == 1 ? '' : 's'}',
                    style: const TextStyle(
                        color: _sky,
                        fontSize: 10,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: _textSecondary, size: 12),
          ],
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final totalQ =
        practiceTests.fold<int>(0, (s, t) => s + t.questions.length);
    return Row(
      children: [
        _StatChip(
            icon: Icons.fact_check_outlined,
            label: '${practiceTests.length} Exam',
            color: _red),
        const SizedBox(width: 8),
        _StatChip(
            icon: Icons.menu_book_outlined,
            label: '${studyTopics.length} Topics',
            color: _sky),
        const SizedBox(width: 8),
        _StatChip(
            icon: Icons.help_outline,
            label: '$totalQ Qs',
            color: _green),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _StatChip(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _border),
          boxShadow: const [
            BoxShadow(
                color: Color(0x06000000),
                blurRadius: 4,
                offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 5),
            Text(label,
                style: const TextStyle(
                    color: _textPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
