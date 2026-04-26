class PracticeQuestion {
  final String question;
  final List<String> options;
  final List<int> correctIndices;
  final String explanation;
  final List<String> optionRationales;

  const PracticeQuestion({
    required this.question,
    required this.options,
    required this.correctIndices,
    required this.explanation,
    this.optionRationales = const [],
  });

  bool get isMultiSelect => correctIndices.length > 1;
  bool get hasPerOptionRationale =>
      optionRationales.length == options.length;
}

class PracticeTest {
  final String id;
  final String title;
  final String subtitle;
  final List<PracticeQuestion> questions;

  const PracticeTest({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.questions,
  });
}

class PracticeTestScore {
  final int total;
  final int correct;
  const PracticeTestScore(this.total, this.correct);
}

class StudyTopic {
  final String id;
  final String title;
  final String subtitle;
  final String lesson;
  final List<int> questionIndices;

  const StudyTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.lesson,
    required this.questionIndices,
  });
}
