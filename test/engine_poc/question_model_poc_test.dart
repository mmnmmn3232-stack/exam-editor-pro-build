import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';

enum PoCQuestionType { shortAnswer, multipleChoice, trueFalse, essay, fillBlank }

class PoCQuestionOption {
  const PoCQuestionOption({required this.id, required this.text});
  final String id;
  final String text;
  Map<String, Object?> toMap() => {'id': id, 'text': text};
  factory PoCQuestionOption.fromMap(Map<String, dynamic> map) =>
      PoCQuestionOption(id: map['id'] as String, text: map['text'] as String);
}

class PoCQuestionPart {
  const PoCQuestionPart({required this.id, required this.prompt, required this.marks});
  final String id;
  final String prompt;
  final double marks;
  Map<String, Object?> toMap() => {'id': id, 'prompt': prompt, 'marks': marks};
  factory PoCQuestionPart.fromMap(Map<String, dynamic> map) => PoCQuestionPart(
        id: map['id'] as String,
        prompt: map['prompt'] as String,
        marks: (map['marks'] as num).toDouble(),
      );
}

class PoCExamQuestion {
  const PoCExamQuestion({
    required this.id,
    required this.type,
    required this.prompt,
    required this.marks,
    this.options = const [],
    this.parts = const [],
  });

  final String id;
  final PoCQuestionType type;
  final String prompt;
  final double marks;
  final List<PoCQuestionOption> options;
  final List<PoCQuestionPart> parts;

  List<String> validate() {
    final errors = <String>[];
    if (id.trim().isEmpty) errors.add('Question ID is required');
    if (prompt.trim().isEmpty) errors.add('Prompt is required');
    if (marks < 0) errors.add('Marks must be non-negative');
    if (type == PoCQuestionType.multipleChoice && options.length < 2) {
      errors.add('Multiple-choice requires at least two options');
    }
    if (options.map((option) => option.id).toSet().length != options.length) {
      errors.add('Option IDs must be unique');
    }
    if (parts.map((part) => part.id).toSet().length != parts.length) {
      errors.add('Part IDs must be unique');
    }
    if (parts.any((part) => part.marks < 0)) errors.add('Part marks must be non-negative');
    return errors;
  }

  Map<String, Object?> toMap() => {
        'schema_version': 1,
        'id': id,
        'type': type.name,
        'prompt': prompt,
        'marks': marks,
        'options': options.map((option) => option.toMap()).toList(),
        'parts': parts.map((part) => part.toMap()).toList(),
      };

  factory PoCExamQuestion.fromMap(Map<String, dynamic> map) {
    final optionData = map['options'] as List<dynamic>? ?? const [];
    final partData = map['parts'] as List<dynamic>? ?? const [];
    return PoCExamQuestion(
      id: map['id'] as String,
      type: PoCQuestionType.values.byName(map['type'] as String),
      prompt: map['prompt'] as String,
      marks: (map['marks'] as num).toDouble(),
      options: optionData.map((entry) =>
          PoCQuestionOption.fromMap(entry as Map<String, dynamic>)).toList(),
      parts: partData.map((entry) =>
          PoCQuestionPart.fromMap(entry as Map<String, dynamic>)).toList(),
    );
  }
}

void main() {
  test('Question PoC: typed multiple-choice question survives JSON round-trip', () {
    const question = PoCExamQuestion(
      id: 'q-01',
      type: PoCQuestionType.multipleChoice,
      prompt: 'ما عاصمة اليمن؟',
      marks: 2,
      options: [
        PoCQuestionOption(id: 'a', text: 'صنعاء'),
        PoCQuestionOption(id: 'b', text: 'عدن'),
        PoCQuestionOption(id: 'c', text: 'تعز'),
      ],
    );
    expect(question.validate(), isEmpty);
    final decoded = jsonDecode(jsonEncode(question.toMap())) as Map<String, dynamic>;
    final restored = PoCExamQuestion.fromMap(decoded);
    expect(restored.id, question.id);
    expect(restored.type, question.type);
    expect(restored.options.map((o) => o.id), ['a', 'b', 'c']);
    expect(restored.marks, 2);
  });

  test('Question PoC: subpart marks are modeled separately', () {
    const question = PoCExamQuestion(
      id: 'q-02',
      type: PoCQuestionType.shortAnswer,
      prompt: 'أجب عن الآتي:',
      marks: 5,
      parts: [
        PoCQuestionPart(id: 'a', prompt: 'عرّف...', marks: 2),
        PoCQuestionPart(id: 'b', prompt: 'اذكر...', marks: 3),
      ],
    );
    expect(question.validate(), isEmpty);
    expect(question.parts.fold<double>(0, (sum, part) => sum + part.marks), 5);
  });

  test('Question PoC: invalid multiple-choice shape is rejected by validation', () {
    const question = PoCExamQuestion(
      id: 'q-03',
      type: PoCQuestionType.multipleChoice,
      prompt: 'اختر:',
      marks: 1,
      options: [PoCQuestionOption(id: 'a', text: 'واحد')],
    );
    expect(question.validate(), contains('Multiple-choice requires at least two options'));
  });

  test('Question PoC: duplicate option IDs and negative marks are reported', () {
    const question = PoCExamQuestion(
      id: 'q-04',
      type: PoCQuestionType.multipleChoice,
      prompt: 'سؤال',
      marks: -1,
      options: [
        PoCQuestionOption(id: 'x', text: 'أ'),
        PoCQuestionOption(id: 'x', text: 'ب'),
      ],
    );
    expect(question.validate(), contains('Marks must be non-negative'));
    expect(question.validate(), contains('Option IDs must be unique'));
  });
}
