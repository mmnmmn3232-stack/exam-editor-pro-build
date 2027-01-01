import 'exam_table_data.dart';
import 'matching_question_data.dart';
import 'question_payload.dart';

typedef TextMeasureCallback = ({double width, double height}) Function(
  String text,
  double maxWidth,
  double fontSize, {
  required bool isBold,
  required bool isItalic,
});

class PageContentConstraints {
  const PageContentConstraints({
    required this.contentWidth,
    required this.fullPageUsableHeight,
    required this.verticalGap,
    required this.sideGap,
    required this.minCenterWidth,
    required this.attachmentGap,
    required this.cellPadding,
    required this.borderWidth,
    this.unitScale = 1.0,
  });

  /// Layout units per page point, used to turn millimetres into layout units.
  final double unitScale;

  final double contentWidth, fullPageUsableHeight, verticalGap, sideGap;
  final double minCenterWidth, attachmentGap, cellPadding, borderWidth;
}

enum LayoutFitStatus {
  fitsCurrentPage,
  moveToNextPage,
  exceedsFullPage,
  sideWidthExceeded,
}

sealed class QuestionLayoutResult {
  const QuestionLayoutResult(this.status);
  final LayoutFitStatus status;
}

final class QuestionLayoutSuccess extends QuestionLayoutResult {
  const QuestionLayoutSuccess(super.status, this.plan);
  final QuestionLayoutPlan plan;
}

final class QuestionLayoutFailure extends QuestionLayoutResult {
  const QuestionLayoutFailure(super.status);
}

class TableLayoutPlan {
  const TableLayoutPlan({
    required this.columnWidths,
    required this.rowHeights,
    required this.totalWidth,
    required this.totalHeight,
  });
  final List<double> columnWidths, rowHeights;
  final double totalWidth, totalHeight;
}

class MatchingLayoutPlan {
  const MatchingLayoutPlan({
    required this.headerHeight,
    required this.colAWidth,
    required this.colBWidth,
    required this.rowHeights,
    required this.paragraphHeights,
    required this.totalWidth,
    required this.totalHeight,
    required this.numberWidth,
    required this.columnGap,
    required this.maxColumnGap,
    required this.minColumnGap,
  });
  /// Full width of each numbering cell, and the applied and largest gap.
  final double numberWidth, columnGap, maxColumnGap, minColumnGap;
  final double headerHeight, colAWidth, colBWidth, totalWidth, totalHeight;
  final List<double> rowHeights;
  final List<double> paragraphHeights;
}

class AttachmentLayoutPlan {
  const AttachmentLayoutPlan({
    required this.id,
    required this.slot,
    required this.width,
    required this.height,
    this.tablePlan,
    this.matchingPlan,
  });
  final String id;
  final QuestionAttachmentSlot slot;
  final double width, height;
  final TableLayoutPlan? tablePlan;
  final MatchingLayoutPlan? matchingPlan;
}

class QuestionLayoutPlan {
  const QuestionLayoutPlan({
    required this.topHeight,
    required this.rightWidth,
    required this.rightHeight,
    required this.centerWidth,
    required this.leftWidth,
    required this.leftHeight,
    required this.middleHeight,
    required this.bottomHeight,
    required this.totalHeight,
    required this.attachmentPlans,
  });

  final double topHeight, rightWidth, rightHeight, centerWidth;
  final double leftWidth, leftHeight, middleHeight, bottomHeight, totalHeight;
  final List<AttachmentLayoutPlan> attachmentPlans;

  static QuestionLayoutResult calculate({
    required QuestionPayload payload,
    required PageContentConstraints constraints,
    required double remainingHeight,
    required double fontSize,
    required TextMeasureCallback measureText,
  }) {
    final values = [
      constraints.contentWidth,
      constraints.fullPageUsableHeight,
      constraints.verticalGap,
      constraints.sideGap,
      constraints.minCenterWidth,
      constraints.attachmentGap,
      constraints.cellPadding,
      constraints.borderWidth,
      remainingHeight,
      fontSize,
    ];
    if (values.any((v) => !v.isFinite) ||
        constraints.contentWidth <= 0 ||
        constraints.fullPageUsableHeight <= 0 ||
        constraints.minCenterWidth <= 0 ||
        remainingHeight < 0 ||
        fontSize <= 0 ||
        constraints.verticalGap < 0 ||
        constraints.sideGap < 0 ||
        constraints.attachmentGap < 0 ||
        constraints.cellPadding < 0 ||
        constraints.borderWidth < 0) {
      throw ArgumentError('Layout constraints must be finite and non-negative; dimensions and font size must be positive.');
    }

    double minimumWidth(QuestionAttachment a) {
      final columns = a.kind == QuestionAttachmentKind.table
          ? a.tableData!.columns
          : 2;
      const minimumReadableTextWidth = 24.0;
      final numbering = a.kind == QuestionAttachmentKind.matching
          ? 2 * (_minimumNumberTextWidth + constraints.cellPadding * 2) +
              matchingMinColumnGapMm * layoutUnitsPerMm * constraints.unitScale
          : 0.0;
      return numbering +
          columns *
          (constraints.cellPadding * 2 +
              constraints.borderWidth +
              minimumReadableTextWidth) +
          constraints.borderWidth;
    }

    double preferredWidth(QuestionAttachment a) {
      final strings = a.kind == QuestionAttachmentKind.table
          ? a.tableData!.cells.expand((r) => r).toList()
          : [
              a.matchingData!.headerA,
              a.matchingData!.headerB,
              ...a.matchingData!.itemsA,
              ...a.matchingData!.itemsB,
            ];
      var maxTextWidth = 0.0;
      for (final text in strings) {
        final measured = measureText(
          text,
          constraints.contentWidth,
          fontSize,
          isBold: false,
          isItalic: false,
        );
        if (!measured.width.isFinite || !measured.height.isFinite ||
            measured.width < 0 || measured.height < 0) {
          throw ArgumentError('Text measurement must be finite and non-negative.');
        }
        if (measured.width > maxTextWidth) maxTextWidth = measured.width;
      }
      final columns = a.kind == QuestionAttachmentKind.table
          ? a.tableData!.columns
          : 2;
      final matchingExtra = a.kind == QuestionAttachmentKind.matching
          ? 2 * (_minimumNumberTextWidth + constraints.cellPadding * 2) +
              ((a.matchingData!.columnGapMm ?? 0) > matchingMinColumnGapMm
                      ? a.matchingData!.columnGapMm!
                      : matchingMinColumnGapMm) *
                  layoutUnitsPerMm *
                  constraints.unitScale
          : 0.0;
      final preferred = matchingExtra +
          maxTextWidth * columns +
          constraints.cellPadding * 2 * columns +
          constraints.borderWidth * (columns + 1);
      return preferred
          .clamp(minimumWidth(a),
              constraints.contentWidth > minimumWidth(a)
                  ? constraints.contentWidth
                  : minimumWidth(a))
          .toDouble();
    }

    final attachments = <QuestionAttachmentSlot, List<QuestionAttachment>>{
      for (final slot in QuestionAttachmentSlot.values)
        slot: payload.slots[slot]!,
    };
    double sideMinimum(QuestionAttachmentSlot slot) {
      final items = attachments[slot]!;
      if (items.isEmpty) return 0;
      return items.map(minimumWidth).reduce((a, b) => a > b ? a : b);
    }

    double sidePreferred(QuestionAttachmentSlot slot) {
      final items = attachments[slot]!;
      if (items.isEmpty) return 0;
      return items.map(preferredWidth).reduce((a, b) => a > b ? a : b);
    }

    final rightItems = attachments[QuestionAttachmentSlot.right]!;
    final leftItems = attachments[QuestionAttachmentSlot.left]!;
    final rightMin = sideMinimum(QuestionAttachmentSlot.right);
    final leftMin = sideMinimum(QuestionAttachmentSlot.left);
    final rightPref = sidePreferred(QuestionAttachmentSlot.right);
    final leftPref = sidePreferred(QuestionAttachmentSlot.left);
    final gapR = rightItems.isEmpty ? 0.0 : constraints.sideGap;
    final gapL = leftItems.isEmpty ? 0.0 : constraints.sideGap;
    final budget =
        constraints.contentWidth - constraints.minCenterWidth - gapR - gapL;
    if (budget + 1e-9 < rightMin + leftMin) {
      return const QuestionLayoutFailure(LayoutFitStatus.sideWidthExceeded);
    }

    var rw = rightPref;
    var lw = leftPref;
    final preferredTotal = rw + lw;
    if (preferredTotal > budget) {
      final rightExtra = (rightPref - rightMin)
          .clamp(0.0, double.infinity)
          .toDouble();
      final leftExtra = (leftPref - leftMin)
          .clamp(0.0, double.infinity)
          .toDouble();
      final extraTotal = rightExtra + leftExtra;
      final availableExtra = budget - rightMin - leftMin;
      rw = rightMin +
          (extraTotal == 0 ? 0 : availableExtra * rightExtra / extraTotal);
      lw = leftMin +
          (extraTotal == 0 ? 0 : availableExtra * leftExtra / extraTotal);
    }

    final center = constraints.contentWidth - gapR - gapL - rw - lw;
    if (center + 1e-9 < constraints.minCenterWidth) {
      return const QuestionLayoutFailure(LayoutFitStatus.sideWidthExceeded);
    }

    AttachmentLayoutPlan makePlan(
      QuestionAttachment attachment,
      QuestionAttachmentSlot slot,
      double finalWidth,
    ) {
      final table = attachment.kind == QuestionAttachmentKind.table
          ? _table(attachment.tableData!, finalWidth, constraints, fontSize, measureText)
          : null;
      final matching = attachment.kind == QuestionAttachmentKind.matching
          ? _matching(attachment.matchingData!, finalWidth, constraints, fontSize, measureText)
          : null;
      return AttachmentLayoutPlan(
        id: attachment.id,
        slot: slot,
        width: finalWidth,
        height: table?.totalHeight ?? matching!.totalHeight,
        tablePlan: table,
        matchingPlan: matching,
      );
    }

    final finalPlans = <AttachmentLayoutPlan>[];
    final plansBySlot = <QuestionAttachmentSlot, List<AttachmentLayoutPlan>>{};
    for (final slot in QuestionAttachmentSlot.values) {
      final width = switch (slot) {
        QuestionAttachmentSlot.right => rw,
        QuestionAttachmentSlot.left => lw,
        QuestionAttachmentSlot.top || QuestionAttachmentSlot.bottom =>
          constraints.contentWidth,
      };
      final plans = attachments[slot]!
          .map((a) => makePlan(a, slot, width))
          .toList(growable: false);
      plansBySlot[slot] = plans;
      finalPlans.addAll(plans);
    }

    double stackHeight(List<AttachmentLayoutPlan> plans) =>
        plans.fold<double>(0, (sum, plan) => sum + plan.height) +
        (plans.length > 1
            ? (plans.length - 1) * constraints.attachmentGap
            : 0);
    double stackWidth(List<AttachmentLayoutPlan> plans) => plans.isEmpty
        ? 0
        : plans.map((p) => p.width).reduce((a, b) => a > b ? a : b);

    final topHeight = stackHeight(plansBySlot[QuestionAttachmentSlot.top]!);
    final bottomHeight =
        stackHeight(plansBySlot[QuestionAttachmentSlot.bottom]!);
    final rightHeight = stackHeight(plansBySlot[QuestionAttachmentSlot.right]!);
    final leftHeight = stackHeight(plansBySlot[QuestionAttachmentSlot.left]!);
    final middleText = measureText(
      payload.text,
      center,
      fontSize,
      isBold: false,
      isItalic: false,
    );
    if (!middleText.width.isFinite ||
        !middleText.height.isFinite ||
        middleText.width < 0 ||
        middleText.height < 0) {
      throw ArgumentError('Text measurement must be finite and non-negative.');
    }
    final sideHeight = rightHeight > leftHeight ? rightHeight : leftHeight;
    final middleHeight =
        middleText.height > sideHeight ? middleText.height : sideHeight;
    final totalHeight = topHeight +
        (topHeight > 0 ? constraints.verticalGap : 0) +
        middleHeight +
        (bottomHeight > 0 ? constraints.verticalGap : 0) +
        bottomHeight;

    final plan = QuestionLayoutPlan(
      topHeight: topHeight,
      rightWidth: stackWidth(plansBySlot[QuestionAttachmentSlot.right]!),
      rightHeight: rightHeight,
      centerWidth: center,
      leftWidth: stackWidth(plansBySlot[QuestionAttachmentSlot.left]!),
      leftHeight: leftHeight,
      middleHeight: middleHeight,
      bottomHeight: bottomHeight,
      totalHeight: totalHeight,
      attachmentPlans: List.unmodifiable(finalPlans),
    );
    final status = totalHeight <= remainingHeight
        ? LayoutFitStatus.fitsCurrentPage
        : totalHeight <= constraints.fullPageUsableHeight
            ? LayoutFitStatus.moveToNextPage
            : LayoutFitStatus.exceedsFullPage;
    return QuestionLayoutSuccess(status, plan);
  }
}

/// A page point is 1/72 inch, and the exam page is 595 x 842 points (A4).
const double layoutUnitsPerMm = 72 / 25.4;

const double _minimumNumberTextWidth = 18.0;

/// Narrowest gap between the matching columns: room for the two joining dots.
/// Also applied to saved questions with a smaller (or no) gap.
const double matchingMinColumnGapMm = 8;

/// Exposes the exact matching-table geometry used by the saved-question renderer
/// so the editor can lay out editable cells against the same plan.
MatchingLayoutPlan calculateMatchingLayoutPlan({
  required MatchingQuestionData data,
  required double width,
  required PageContentConstraints constraints,
  required double fontSize,
  required TextMeasureCallback measureText,
  /// Puts a gap that was never set (null) in the middle of its range.
  bool centerUnsetGap = false,
}) => _matching(data, width, constraints, fontSize, measureText,
    centerUnsetGap: centerUnsetGap);

/// Table-only layout, so the editor sizes cells like the question renderer.
TableLayoutPlan calculateTableLayout({
  required ExamTableData table,
  required double width,
  required PageContentConstraints constraints,
  required double fontSize,
  required TextMeasureCallback measureText,
}) => _table(table, width, constraints, fontSize, measureText);

TableLayoutPlan _table(
  ExamTableData table,
  double width,
  PageContentConstraints constraints,
  double fontSize,
  TextMeasureCallback measure,
) {
  final cellWidth = (width -
          constraints.cellPadding * 2 * table.columns -
          constraints.borderWidth * (table.columns + 1)) /
      table.columns;
  final heights = <double>[];
  for (var row = 0; row < table.rows; row++) {
    var maxHeight = 0.0;
    for (var column = 0; column < table.columns; column++) {
      final measured = measure(
        table.cells[row][column],
        cellWidth,
        fontSize,
        isBold: table.cellBold[row][column] ||
            (table.hasHeaderRow && row == 0),
        isItalic: table.cellItalic[row][column],
      );
      if (measured.height > maxHeight) maxHeight = measured.height;
    }
    heights.add(maxHeight + constraints.cellPadding * 2 + constraints.borderWidth);
  }
  return TableLayoutPlan(
    columnWidths: List.filled(table.columns, cellWidth),
    rowHeights: heights,
    totalWidth: width,
    totalHeight: heights.fold<double>(constraints.borderWidth, (a, b) => a + b),
  );
}

MatchingLayoutPlan _matching(
  MatchingQuestionData data,
  double width,
  PageContentConstraints constraints,
  double fontSize,
  TextMeasureCallback measure, {
  bool centerUnsetGap = false,
}) {
  final count = data.itemsA.length > data.itemsB.length
      ? data.itemsA.length
      : data.itemsB.length;
  double textWidth(String text, {bool bold = false}) => measure(
        text,
        100000,
        fontSize,
        isBold: bold,
        isItalic: false,
      ).width;

  var labelWidth = _minimumNumberTextWidth;
  for (var i = 0; i < count; i++) {
    for (final columnA in [true, false]) {
      final measured =
          textWidth('${data.labelForIndex(i, columnA: columnA)}.') + 1;
      if (measured > labelWidth) labelWidth = measured;
    }
  }
  final numberWidth = labelWidth + constraints.cellPadding * 2;

  // The gap may grow only while the longest word still fits on one line.
  var longestWord = 24.0;
  void consider(String text, MatchingCellSpacing spacing, {bool bold = false}) {
    for (final word in text.split(RegExp(r'\s+'))) {
      if (word.isEmpty) continue;
      final needed =
          textWidth(word, bold: bold) + spacing.left + spacing.right + 1;
      if (needed > longestWord) longestWord = needed;
    }
  }

  consider(data.headerA, data.headerSpacingA, bold: true);
  consider(data.headerB, data.headerSpacingB, bold: true);
  for (var i = 0; i < data.itemsA.length; i++) {
    consider(data.itemsA[i], data.cellSpacingA[i]);
  }
  for (var i = 0; i < data.itemsB.length; i++) {
    consider(data.itemsB[i], data.cellSpacingB[i]);
  }
  final room = width -
      numberWidth * 2 -
      (longestWord + constraints.cellPadding * 2) * 2;
  // The dots need their gap even when the words no longer fit whole.
  final widest = width - numberWidth * 2 - constraints.cellPadding * 4 - 2;
  final wantedMin =
      matchingMinColumnGapMm * layoutUnitsPerMm * constraints.unitScale;
  final minGap = wantedMin < widest ? wantedMin : (widest > 0 ? widest : 0.0);
  final maxGap = room > minGap ? room : minGap;
  final unset = data.columnGapMm == null && centerUnsetGap;
  final requested = unset
      ? (minGap + maxGap) / 2
      : (data.columnGapMm ?? 0) * layoutUnitsPerMm * constraints.unitScale;
  final gap = requested.clamp(minGap, maxGap).toDouble();
  final available = (width - numberWidth * 2 - gap) / 2 -
      constraints.cellPadding * 2;
  final cellWidth = available > 1 ? available : 1.0;
  double measuredCellHeight(String text, MatchingCellSpacing spacing,
      {required bool bold}) {
    final availableWidth = (cellWidth - spacing.left - spacing.right)
        .clamp(1.0, double.infinity);
    return measure(
      text,
      availableWidth,
      fontSize,
      isBold: bold,
      isItalic: false,
    ).height + spacing.top + spacing.bottom;
  }
  final headerA = measuredCellHeight(data.headerA, data.headerSpacingA, bold: true);
  final headerB = measuredCellHeight(data.headerB, data.headerSpacingB, bold: true);
  final headerHeight = (headerA > headerB ? headerA : headerB) +
      constraints.cellPadding * 2 + constraints.borderWidth;
  final rows = <double>[];
  for (var i = 0; i < count; i++) {
    final a = i < data.itemsA.length
        ? measuredCellHeight(data.itemsA[i], data.cellSpacingA[i], bold: false)
        : 0.0;
    final b = i < data.itemsB.length
        ? measuredCellHeight(data.itemsB[i], data.cellSpacingB[i], bold: false)
        : 0.0;
    rows.add((a > b ? a : b) +
        constraints.cellPadding * 2 + constraints.borderWidth);
  }
  final paragraphHeights = data.paragraphsBelow
      .map((paragraph) => measure(
            paragraph,
            width,
            fontSize,
            isBold: false,
            isItalic: false,
          ).height)
      .toList(growable: false);
  final paragraphTotal = paragraphHeights.isEmpty
      ? 0.0
      : constraints.verticalGap +
          paragraphHeights.fold<double>(0, (sum, value) => sum + value);
  return MatchingLayoutPlan(
    headerHeight: headerHeight,
    colAWidth: cellWidth,
    colBWidth: cellWidth,
    numberWidth: numberWidth,
    columnGap: gap,
    maxColumnGap: maxGap,
    minColumnGap: minGap,
    rowHeights: rows,
    paragraphHeights: paragraphHeights,
    totalWidth: width,
    totalHeight: headerHeight +
        rows.fold<double>(constraints.borderWidth, (a, b) => a + b) +
        paragraphTotal,
  );
}
