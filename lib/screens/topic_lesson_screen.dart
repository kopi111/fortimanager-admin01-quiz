import 'package:flutter/material.dart';
import '../data/practice_tests.dart';
import '../models/models.dart';
import 'practice_quiz_screen.dart';

const _bg = Color(0xFFF8FAFC);
const _white = Colors.white;
const _border = Color(0xFFE2E8F0);
const _red = Color(0xFFDC2626);
const _sky = Color(0xFF0EA5E9);
const _textPrimary = Color(0xFF0F172A);
const _textSecondary = Color(0xFF64748B);

class TopicLessonScreen extends StatelessWidget {
  final StudyTopic topic;
  const TopicLessonScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final mainTest = practiceTests.first;
    final topicQuestions = topic.questionIndices
        .map((i) => mainTest.questions[i])
        .toList(growable: false);

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _white,
        foregroundColor: _textPrimary,
        title: const Text('Study Topic', style: TextStyle(fontSize: 15)),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _border),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: const Text(
                'LESSON',
                style: TextStyle(
                    color: _red,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              topic.title,
              style: const TextStyle(
                color: _textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              topic.subtitle,
              style: const TextStyle(
                  color: _textSecondary, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _border),
              ),
              child: MarkdownText(
                text: topic.lesson.trim(),
                defaultColor: _textPrimary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.quiz_outlined, color: _sky, size: 18),
                const SizedBox(width: 6),
                Text(
                  '${topicQuestions.length} question${topicQuestions.length == 1 ? '' : 's'} on this topic',
                  style: const TextStyle(
                      color: _sky, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: topicQuestions.isEmpty
                    ? null
                    : () => _startTopicQuiz(context, topicQuestions),
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text(
                  'Start Topic Quiz',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startTopicQuiz(
      BuildContext context, List<PracticeQuestion> questions) {
    final test = PracticeTest(
      id: 'topic_${topic.id}',
      title: topic.title,
      subtitle: topic.subtitle,
      questions: questions,
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PracticeQuizScreen(test: test)),
    );
  }
}
