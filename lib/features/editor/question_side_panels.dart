import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../models/exam_document.dart';
import '../../widgets/exam_grade_grid.dart';
import 'question_layout.dart';

/// Paints the two independent, rounded side panels for each logical question.
///
/// Coordinates are in the same 595 x 842 A4 point space used by ExamPage.
class QuestionSidePanels extends StatelessWidget {
  const QuestionSidePanels({
    super.key,
    required this.questions,
    this.questionLabels = const {},
    this.isEnglish = false,
  });

  final List<ExamElement> questions;
  final Map<String, String> questionLabels;
  final bool isEnglish;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: QuestionSidePanelsPainter(
          questions,
          questionLabels: questionLabels,
          isEnglish: isEnglish,
        ),
      );
}

class QuestionSidePanelsPainter extends CustomPainter {
  const QuestionSidePanelsPainter(
    this.questions, {
    this.questionLabels = const {},
    this.isEnglish = false,
  });

  final List<ExamElement> questions;
  final Map<String, String> questionLabels;
  final bool isEnglish;

  static const double pageWidth = 595;
  static const double pageHeight = 842;

  // Calibrated from the supplied filled reference image (307974.jpg).
  static const double leftX = 46.225;
  static const double leftWidth = 23.0;
  static const double rightX = 525.8;
  static const double rightWidth = 23.0;
  static const double verticalBleed = 2.75;
  static const double strokeWidth = 2.2;
  static const double cornerRadius = 7.1;

  // Slim separators sit in the clear gutters between the text column and capsules.
  static const double leftDividerX = 70.0;
  static const double rightDividerX = 522.0;
  static const double questionAreaTop = 264.32;
  static const double questionAreaBottom = 773.56;
  static const double dividerStrokeWidth = 2.2;
  static const double firstQuestionCapsuleCompression = 3.5;

  static const Color fillColor = Color(0xFFE4F2FD);
  static const Color outlineColor = Color(0xFF5B7397);
  static const Color labelColor = Color(0xFF31545E);

  /// Coalesces visual fragments by logical question identity on this page.
  /// A group crossing pages is naturally clipped to the fragments present here.
  static List<ExamElement> logicalGroupsOnPage(
    List<ExamElement> pageQuestions,
  ) {
    final grouped = <String, List<ExamElement>>{};
    for (final question in pageQuestions) {
      if (question.type != 'question') continue;
      final key = question.questionGroupId ?? question.id;
      (grouped[key] ??= <ExamElement>[]).add(question);
    }

    return grouped.values.map((parts) {
      parts.sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
      final first = parts.first;
      final top = parts.map((part) => part.y).reduce((a, b) => a < b ? a : b);
      final bottom = parts
          .map((part) => part.y + part.height)
          .reduce((a, b) => a > b ? a : b);
      String firstLabel(bool right) {
        for (final part in parts) {
          final label = (right ? part.sideLabelRight : part.sideLabelLeft).trim();
          if (label.isNotEmpty) return label;
        }
        return '';
      }

      return ExamElement(
        id: first.questionGroupId ?? first.id,
        type: 'question',
        x: first.x,
        y: top,
        width: first.width,
        height: bottom - top,
        content: parts.map((part) => part.content).join(),
        fontSize: first.fontSize,
        isBold: first.isBold,
        isItalic: first.isItalic,
        textAlignment: first.textAlignment,
        sideLabelRight: firstLabel(true),
        sideLabelLeft: firstLabel(false),
        questionGroupId: first.questionGroupId,
      );
    }).toList()
      ..sort((a, b) => a.y.compareTo(b.y));
  }


  /// Rebuilds the editor's logical-question list without dropping per-question
  /// side-panel values when another question is added or edited.
  static List<ExamElement> logicalQuestions(Iterable<ExamElement> source) {
    final grouped = <String, List<ExamElement>>{};
    for (final question in source) {
      if (question.type != 'question') continue;
      final key = question.questionGroupId ?? question.id;
      (grouped[key] ??= <ExamElement>[]).add(question);
    }

    return grouped.entries.map((entry) {
      final parts = entry.value
        ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
      final first = parts.first;
      String firstLabel(bool right) {
        for (final part in parts) {
          final label = (right ? part.sideLabelRight : part.sideLabelLeft).trim();
          if (label.isNotEmpty) return label;
        }
        return '';
      }

      return ExamElement(
        id: entry.key,
        type: 'question',
        x: first.x,
        y: first.y,
        width: first.width,
        height: parts.fold<double>(0, (sum, part) => sum + part.height),
        content: parts.map((part) => part.content).join(),
        fontSize: first.fontSize,
        isBold: first.isBold,
        isItalic: first.isItalic,
        textAlignment: first.textAlignment,
        sideLabelRight: firstLabel(true),
        sideLabelLeft: firstLabel(false),
        questionGroupId: entry.key,
      );
    }).toList();
  }

  static const List<String> _arabicOrdinals = [
    'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس',
    'السادس', 'السابع', 'الثامن', 'التاسع', 'العاشر',
    'الحادي عشر', 'الثاني عشر', 'الثالث عشر', 'الرابع عشر',
    'الخامس عشر', 'السادس عشر', 'السابع عشر', 'الثامن عشر',
    'التاسع عشر', 'العشرون',
  ];

  /// Resolves numbering across pages while leaving continued-question labels blank.
  /// A logical question receives its ordinal only on the page where it first appears.
  static Map<String, String> questionLabelsForPage(
    List<ExamPage> pages,
    int pageIndex, {
    bool isEnglish = false,
  }) {
    final ordinals = <String, int>{};
    final labels = <String, String>{};
    for (var index = 0; index <= pageIndex && index < pages.length; index++) {
      final groups = logicalGroupsOnPage(
        pages[index].elements
            .where((element) => element.type == 'question')
            .toList(),
      );
      final previouslySeen = ordinals.keys.toSet();
      for (final question in groups) {
        final id = question.questionGroupId ?? question.id;
        final isContinuation = previouslySeen.contains(id);
        final ordinal = ordinals.putIfAbsent(id, () => ordinals.length + 1);
        if (index == pageIndex) {
          labels[id] = isContinuation ? '' : questionNumberLabel(ordinal, isEnglish: isEnglish);
        }
      }
    }
    return labels;
  }

  /// Generates the right capsule label from the question's reading-order index.
  static String questionNumberLabel(int number, {bool isEnglish = false}) {
    if (number < 1) throw ArgumentError.value(number, 'number');
    if (isEnglish) {
      const englishOrdinals = [
        'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight',
        'Nine', 'Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen',
        'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen', 'Twenty',
      ];
      return number <= englishOrdinals.length
          ? 'Question ${englishOrdinals[number - 1]}'
          : 'Question $number';
    }
    if (number <= _arabicOrdinals.length) {
      return 'السؤال ${_arabicOrdinals[number - 1]}';
    }
    final digits = number.toString().split('').map((digit) {
      const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
      return arabicDigits[int.parse(digit)];
    }).join();
    return 'السؤال رقم $digits';
  }

  /// Formats the numeric grade capsule independently from the question-number capsule.
  /// The stored value remains an integer string; wording is presentation-only.
  static String formatGradeCapsule(String rawGrade, {bool isEnglish = false}) =>
      ExamGradeGridLayout.formatGradeLabel(rawGrade, isEnglish: isEnglish);

  int get visibleGroupCount => logicalGroupsOnPage(questions).length;

  /// Returns the measured page-space rectangle for one side of a question.
  /// Its height follows the question, but never falls below the label height.
  static Rect panelRectFor(
    ExamElement question, {
    required bool right,
    bool isFirstQuestion = false,
  }) {
    final labelHeight = math.max(
      QuestionLayout.measureVerticalLabelHeight(question.sideLabelRight),
      QuestionLayout.measureVerticalLabelHeight(question.sideLabelLeft),
    ).toDouble();
    final fullHeight = question.height + verticalBleed * 2;
    final compressedHeight = fullHeight -
        (isFirstQuestion ? firstQuestionCapsuleCompression : 0.0);
    final minimumHeight = labelHeight + verticalBleed * 2;
    final height = math.max(compressedHeight, minimumHeight).toDouble();
    // Compress symmetrically around the original center so both edges
    // clear the frame without shifting the capsule down into the question. 
    final centerY = question.y + question.height / 2;

    return Rect.fromLTWH(
      right ? rightX : leftX,
      centerY - height / 2,
      right ? rightWidth : leftWidth,
      height,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    canvas.save();
    canvas.scale(size.width / pageWidth, size.height / pageHeight);

    final groups = logicalGroupsOnPage(questions);
    final dividerPaint = Paint()
      ..color = const Color(0xFFA93DCA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = dividerStrokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // The capsule rails meet the question frame at both ends. Two quadratic
    // bends at each junction create the paired rounded transitions (8 total).
    canvas.drawPath(_dividerRailPath(leftDividerX + 1.5), dividerPaint);
    canvas.drawPath(_dividerRailPath(rightDividerX + 1.5), dividerPaint);

    for (var index = 0; index < groups.length; index++) {
      final source = groups[index];
      final gradeLabel = formatGradeCapsule(
        source.sideLabelLeft,
        isEnglish: isEnglish,
      );
      final question = ExamElement(
        id: source.id,
        type: source.type,
        x: source.x,
        y: source.y,
        width: source.width,
        height: source.height,
        content: source.content,
        fontSize: source.fontSize,
        isBold: source.isBold,
        isItalic: source.isItalic,
        textAlignment: source.textAlignment,
        sideLabelRight: isEnglish
            ? gradeLabel
            : questionLabels[source.questionGroupId ?? source.id] ??
                questionNumberLabel(index + 1, isEnglish: false),
        sideLabelLeft: isEnglish
            ? questionLabels[source.questionGroupId ?? source.id] ??
                questionNumberLabel(index + 1, isEnglish: true)
            : gradeLabel,
        questionGroupId: source.questionGroupId,
      );

      _paintPanel(
        canvas,
        panelRectFor(question, right: false, isFirstQuestion: index == 0),
        question.sideLabelLeft.trim(),
      );
      _paintPanel(
        canvas,
        panelRectFor(question, right: true, isFirstQuestion: index == 0),
        question.sideLabelRight,
      );
    }

    canvas.restore();
  }

  static Path _dividerRailPath(double x) {
    final direction = x < pageWidth / 2 ? -1.0 : 1.0;
    return Path()
      ..moveTo(x + direction * 10.0, questionAreaTop)
      ..quadraticBezierTo(
        x + direction * 4.0, questionAreaTop, x + direction * 2.0,
        questionAreaTop + 4.0,
      )
      ..quadraticBezierTo(
        x, questionAreaTop + 7.0, x, questionAreaTop + 10.0,
      )
      ..lineTo(x, questionAreaBottom - 10.0)
      ..quadraticBezierTo(
        x, questionAreaBottom - 7.0, x + direction * 2.0,
        questionAreaBottom - 4.0,
      )
      ..quadraticBezierTo(
        x + direction * 4.0, questionAreaBottom,
        x + direction * 10.0, questionAreaBottom,
      );
  }

  void _paintPanel(Canvas canvas, Rect outerRect, String label) {
    final innerRect = outerRect.deflate(strokeWidth / 2);
    final radius = Radius.circular(
      math.min(cornerRadius, innerRect.width / 2).toDouble(),
    );
    final capsule = RRect.fromRectAndRadius(innerRect, radius);

    canvas.drawRRect(
      capsule,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(
      capsule,
      Paint()
        ..color = outlineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    if (label.isEmpty) return;

    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: labelColor,
          fontSize: 9.5,
          height: 1.05,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
      textAlign: TextAlign.center,
      maxLines: 1,
    )..layout();

    // Rotate the complete Arabic label, rather than stacking its characters.
    canvas.save();
    canvas.translate(outerRect.center.dx, outerRect.center.dy);
    canvas.rotate(-math.pi / 2);
    textPainter.paint(
      canvas,
      Offset(-textPainter.width / 2, -textPainter.height / 2),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant QuestionSidePanelsPainter oldDelegate) =>
      oldDelegate.questions != questions ||
      oldDelegate.questionLabels != questionLabels ||
      oldDelegate.isEnglish != isEnglish;
}
