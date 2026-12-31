// ignore_for_file: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../../../models/exam_table_data.dart';
import '../../../models/matching_question_data.dart';
import '../../../models/question_layout_plan.dart';
import '../../../models/question_payload.dart';
import 'shared_table_grid.dart';

/// Builds a [TextMeasureCallback] backed by Flutter's [TextPainter] so
/// [QuestionLayoutPlan] stays pure Dart with zero Flutter UI imports.
TextMeasureCallback buildQuestionTextMeasureCallback({
  required TextDirection textDirection,
  required TextAlign textAlign,
  double lineHeight = 1.45,
}) {
  return (
    String text,
    double maxWidth,
    double fontSize, {
    required bool isBold,
    required bool isItalic,
  }) {
    final safeMaxWidth =
        maxWidth.isFinite && maxWidth > 0 ? maxWidth : 1.0;
    final painter = TextPainter(
      text: TextSpan(
        text: text.isEmpty ? ' ' : text,
        style: TextStyle(
          fontSize: fontSize,
          height: lineHeight,
          fontWeight: isBold ? FontWeight.w800 : FontWeight.normal,
          fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        ),
      ),
      textDirection: textDirection,
      textAlign: textAlign,
    )..layout(maxWidth: safeMaxWidth);
    return (width: painter.width, height: painter.height);
  };
}

/// Derives [PageContentConstraints] from the active render width and page scale.
PageContentConstraints questionContentConstraintsForWidth({
  required double contentWidth,
  required double fullPageUsableHeight,
  double scale = 1.0,
}) {
  final safeScale = scale.isFinite && scale > 0 ? scale : 1.0;
  final safeWidth =
      contentWidth.isFinite && contentWidth > 0 ? contentWidth : 1.0;
  final safeHeight =
      fullPageUsableHeight.isFinite && fullPageUsableHeight > 0
          ? fullPageUsableHeight
          : 500.0 * safeScale;
  final minCenter = safeWidth < 120 * safeScale ? safeWidth : 120 * safeScale;
  return PageContentConstraints(
    contentWidth: safeWidth,
    fullPageUsableHeight: safeHeight,
    verticalGap: 8 * safeScale,
    sideGap: 10 * safeScale,
    minCenterWidth: minCenter,
    attachmentGap: 8 * safeScale,
    cellPadding: 4 * safeScale,
    borderWidth: 0.9 * safeScale,
  );
}

/// Returns a human-readable Arabic message for a [LayoutFitStatus] failure.
String layoutFailureMessage(LayoutFitStatus status) => switch (status) {
      LayoutFitStatus.sideWidthExceeded =>
        'عرض الملحقات الجانبية يتجاوز المساحة المتاحة بجوار نص السؤال.',
      LayoutFitStatus.exceedsFullPage =>
        'محتوى السؤال وملحقاته أطول من المساحة المتاحة في صفحة واحدة.',
      LayoutFitStatus.moveToNextPage =>
        'قد يحتاج السؤال إلى الانتقال إلى الصفحة التالية.',
      LayoutFitStatus.fitsCurrentPage => '',
    };

/// Renders a question's stored content safely for plain text, structured
/// payloads (using [QuestionLayoutPlan.calculate]), and opaque raw payloads.
class QuestionContentView extends StatelessWidget {
  const QuestionContentView({
    super.key,
    required this.content,
    required this.style,
    required this.textDirection,
    required this.textAlign,
    this.scale = 1.0,
    this.fullPageUsableHeight,
    this.formatText,
    this.borderColor = const Color(0xFF475569),
    this.headerColor = const Color(0xFFE2E8F0),
  });

  final String content;
  final TextStyle style;
  final TextDirection textDirection;
  final TextAlign textAlign;
  final double scale;
  final double? fullPageUsableHeight;
  final String Function(String value)? formatText;
  final Color borderColor;
  final Color headerColor;

  static const String opaqueNoticeText = 'محتوى سؤال محفوظ — لا يمكن عرضه';
  String _displayText(String raw) => formatText?.call(raw) ?? raw;

  @override
  Widget build(BuildContext context) {
    final parsed = parseQuestionContent(content);
    return switch (parsed) {
      PlainQuestionText(:final text) => SizedBox(
          width: double.infinity,
          child: Text(
            _displayText(text),
            textDirection: textDirection,
            textAlign: textAlign,
            style: style,
          ),
        ),
      OpaqueQuestionPayload() => _buildOpaqueBadge(),
      StructuredQuestionPayload(:final payload) => LayoutBuilder(
          builder: (context, constraints) {
            final safeScale = scale.isFinite && scale > 0 ? scale : 1.0;
            final availableWidth =
                constraints.hasBoundedWidth && constraints.maxWidth.isFinite
                    ? constraints.maxWidth
                    : 441.0 * safeScale;
            final usableHeight = fullPageUsableHeight ??
                (constraints.hasBoundedHeight && constraints.maxHeight.isFinite
                    ? constraints.maxHeight
                    : 505.0 * safeScale);
            final fontSize = style.fontSize ?? (15.0 * safeScale);
            final layoutConstraints = questionContentConstraintsForWidth(
              contentWidth: availableWidth,
              fullPageUsableHeight: usableHeight,
              scale: safeScale,
            );
            final result = QuestionLayoutPlan.calculate(
              payload: payload,
              constraints: layoutConstraints,
              remainingHeight: usableHeight,
              fontSize: fontSize,
              measureText: buildQuestionTextMeasureCallback(
                textDirection: textDirection,
                textAlign: textAlign,
                lineHeight: style.height ?? 1.45,
              ),
            );
            return switch (result) {
              QuestionLayoutFailure(:final status) =>
                _buildFailureNotice(layoutFailureMessage(status), safeScale),
              QuestionLayoutSuccess(:final plan) => _buildStructured(
                  payload: payload,
                  plan: plan,
                  constraints: layoutConstraints,
                  safeScale: safeScale,
                ),
            };
          },
        ),
    };
  }

  Widget _buildOpaqueBadge() {
    final safeScale = scale.isFinite && scale > 0 ? scale : 1.0;
    return Container(
      key: const ValueKey('opaque-question-badge'),
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 8 * safeScale,
        vertical: 6 * safeScale,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(6 * safeScale),
        border: Border.all(
          color: const Color(0xFFD97706),
          width: 0.9 * safeScale,
        ),
      ),
      child: Text(
        opaqueNoticeText,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: const Color(0xFF92400E),
          fontSize: 11 * safeScale,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildFailureNotice(String message, double safeScale) {
    return Container(
      key: const ValueKey('question-layout-failure-notice'),
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 8 * safeScale,
        vertical: 6 * safeScale,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(6 * safeScale),
        border: Border.all(
          color: const Color(0xFFDC2626),
          width: 0.9 * safeScale,
        ),
      ),
      child: Text(
        message,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: const Color(0xFF991B1B),
          fontSize: 10.5 * safeScale,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStructured({
    required QuestionPayload payload,
    required QuestionLayoutPlan plan,
    required PageContentConstraints constraints,
    required double safeScale,
  }) {
    List<AttachmentLayoutPlan> plansFor(QuestionAttachmentSlot slot) =>
        plan.attachmentPlans.where((p) => p.slot == slot).toList(growable: false);

    final topPlans = plansFor(QuestionAttachmentSlot.top);
    final rightPlans = plansFor(QuestionAttachmentSlot.right);
    final leftPlans = plansFor(QuestionAttachmentSlot.left);
    final bottomPlans = plansFor(QuestionAttachmentSlot.bottom);

    final attachmentsById = <String, QuestionAttachment>{
      for (final slot in QuestionAttachmentSlot.values)
        for (final item in payload.slots[slot]!) item.id: item,
    };

    Widget buildSlotStack(
      List<AttachmentLayoutPlan> slotPlans,
      double? fixedWidth,
    ) {
      if (slotPlans.isEmpty) return const SizedBox.shrink();
      final children = <Widget>[];
      for (var i = 0; i < slotPlans.length; i++) {
        if (i > 0) children.add(SizedBox(height: constraints.attachmentGap));
        final itemPlan = slotPlans[i];
        final attachment = attachmentsById[itemPlan.id]!;
        children.add(
          _buildAttachment(
            attachment: attachment,
            plan: itemPlan,
            constraints: constraints,
            safeScale: safeScale,
          ),
        );
      }
      final column = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      );
      if (fixedWidth != null) {
        return SizedBox(width: fixedWidth, child: column);
      }
      return column;
    }

    final centerText = Text(
      _displayText(payload.text),
      textDirection: textDirection,
      textAlign: textAlign,
      style: style,
    );

    final middleRowChildren = <Widget>[];
    if (leftPlans.isNotEmpty) {
      middleRowChildren.add(buildSlotStack(leftPlans, plan.leftWidth));
      middleRowChildren.add(SizedBox(width: constraints.sideGap));
    }
    middleRowChildren.add(
      Expanded(child: centerText),
    );
    if (rightPlans.isNotEmpty) {
      middleRowChildren.add(SizedBox(width: constraints.sideGap));
      middleRowChildren.add(buildSlotStack(rightPlans, plan.rightWidth));
    }

    final bodyChildren = <Widget>[];
    if (topPlans.isNotEmpty) {
      bodyChildren.add(buildSlotStack(topPlans, null));
      bodyChildren.add(SizedBox(height: constraints.verticalGap));
    }
    bodyChildren.add(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: middleRowChildren,
        ),
      ),
    );
    if (bottomPlans.isNotEmpty) {
      bodyChildren.add(SizedBox(height: constraints.verticalGap));
      bodyChildren.add(buildSlotStack(bottomPlans, null));
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: bodyChildren,
    );
  }

  Widget _buildAttachment({
    required QuestionAttachment attachment,
    required AttachmentLayoutPlan plan,
    required PageContentConstraints constraints,
    required double safeScale,
  }) {
    if (attachment.kind == QuestionAttachmentKind.table &&
        attachment.tableData != null &&
        plan.tablePlan != null) {
      return _QuestionTableView(
        key: ValueKey('question-table-${attachment.id}'),
        table: attachment.tableData!,
        tablePlan: plan.tablePlan!,
        constraints: constraints,
        textStyle: style.copyWith(fontWeight: FontWeight.normal),
        borderColor: borderColor,
        headerColor: headerColor,
        formatText: formatText,
      );
    }

    if (attachment.kind == QuestionAttachmentKind.matching &&
        attachment.matchingData != null &&
        plan.matchingPlan != null) {
      return _MatchingQuestionView(
        key: ValueKey('question-matching-${attachment.id}'),
        matching: attachment.matchingData!,
        matchingPlan: plan.matchingPlan!,
        constraints: constraints,
        textStyle: style,
        borderColor: borderColor,
        headerColor: headerColor,
        textDirection: textDirection,
      );
    }
    return const SizedBox.shrink();
  }
}

class _MatchingQuestionView extends StatelessWidget {
  const _MatchingQuestionView({
    super.key,
    required this.matching,
    required this.matchingPlan,
    required this.constraints,
    required this.textStyle,
    required this.borderColor,
    required this.headerColor,
    required this.textDirection,
  });

  final MatchingQuestionData matching;
  final MatchingLayoutPlan matchingPlan;
  final PageContentConstraints constraints;
  final TextStyle textStyle;
  final Color borderColor;
  final Color headerColor;
  final TextDirection textDirection;

  Widget _cell(String text, {required double minHeight, bool header = false}) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: (minHeight - constraints.borderWidth).clamp(0.0, double.infinity),
      ),
      child: Padding(
        padding: EdgeInsets.all(constraints.cellPadding),
        child: Text(
          text,
          textDirection: textDirection,
          textAlign: TextAlign.start,
          style: textStyle.copyWith(
            fontWeight: header ? FontWeight.w700 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = <TableRow>[
      TableRow(
        decoration: BoxDecoration(color: headerColor),
        children: [
          _cell(matching.headerA, minHeight: matchingPlan.headerHeight, header: true),
          _cell(matching.headerB, minHeight: matchingPlan.headerHeight, header: true),
        ],
      ),
      for (var i = 0; i < matchingPlan.rowHeights.length; i++)
        TableRow(
          children: [
            _cell(
              i < matching.itemsA.length
                  ? '${matching.labelForIndex(i, columnA: true)}. ${matching.itemsA[i]}'
                  : '',
              minHeight: matchingPlan.rowHeights[i],
            ),
            _cell(
              i < matching.itemsB.length
                  ? '${matching.labelForIndex(i, columnA: false)}. ${matching.itemsB[i]}'
                  : '',
              minHeight: matchingPlan.rowHeights[i],
            ),
          ],
        ),
    ];
    return SizedBox(
      width: matchingPlan.totalWidth,
      child: Directionality(
        textDirection: textDirection,
        child: Table(
          columnWidths: {
            0: FixedColumnWidth(matchingPlan.colAWidth + constraints.cellPadding * 2),
            1: FixedColumnWidth(matchingPlan.colBWidth + constraints.cellPadding * 2),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: TableBorder.all(color: borderColor, width: constraints.borderWidth),
          children: rows,
        ),
      ),
    );
  }
}

class _QuestionTableView extends StatelessWidget {
  const _QuestionTableView({
    super.key,
    required this.table,
    required this.tablePlan,
    required this.constraints,
    required this.textStyle,
    required this.borderColor,
    required this.headerColor,
    this.formatText,
  });

  final ExamTableData table;
  final TableLayoutPlan tablePlan;
  final PageContentConstraints constraints;
  final TextStyle textStyle;
  final Color borderColor;
  final Color headerColor;
  final String Function(String value)? formatText;

  @override
  Widget build(BuildContext context) {
    final direction = table.textDirection == 'ltr'
        ? TextDirection.ltr
        : TextDirection.rtl;
    final align = table.textDirection == 'ltr'
        ? TextAlign.left
        : TextAlign.right;
    final widths = [
      for (var c = 0; c < table.columns; c++)
        (c < tablePlan.columnWidths.length ? tablePlan.columnWidths[c] : 24.0) +
            constraints.cellPadding * 2,
    ];
    final rows = <List<Widget>>[
      for (var r = 0; r < table.rows; r++)
        [
          for (var c = 0; c < table.columns; c++)
            Padding(
              padding: EdgeInsets.all(constraints.cellPadding),
              child: Text(
                formatText?.call(table.cells[r][c]) ?? table.cells[r][c],
                textDirection: direction,
                textAlign: align,
                style: textStyle.copyWith(
                  fontWeight: table.hasHeaderRow && r == 0
                      ? FontWeight.w700
                      : FontWeight.normal,
                ),
              ),
            ),
        ],
    ];
    return Directionality(
      textDirection: direction,
      child: SharedTableGrid(
        rows: rows,
        rowMinHeights: [
          for (var r = 0; r < table.rows; r++)
            r < tablePlan.rowHeights.length
                ? (tablePlan.rowHeights[r] - constraints.borderWidth)
                    .clamp(0.0, double.infinity)
                : 0.0,
        ],
        columnWidths: widths,
        width: tablePlan.totalWidth,
        borderColor: borderColor,
        borderWidth: constraints.borderWidth,
        cellBackgrounds: [
          for (var r = 0; r < table.rows; r++)
            [
              for (var c = 0; c < table.columns; c++)
                table.hasHeaderRow && r == 0 ? headerColor : null,
            ],
        ],
      ),
    );
  }
}

class _MatchingQuestionView extends StatelessWidget {
  const _MatchingQuestionView({
    super.key,
    required this.matching,
    required this.matchingPlan,
    required this.constraints,
    required this.textStyle,
    required this.borderColor,
    required this.headerColor,
    required this.textDirection,
  });

  final MatchingQuestionData matching;
  final MatchingLayoutPlan matchingPlan;
  final PageContentConstraints constraints;
  final TextStyle textStyle;
  final Color borderColor;
  final Color headerColor;
  final TextDirection textDirection;

  Widget _cell(
    String text, {
    required double minHeight,
    bool header = false,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: (minHeight - constraints.borderWidth)
            .clamp(0.0, double.infinity),
      ),
      child: Padding(
        padding: EdgeInsets.all(constraints.cellPadding),
        child: Text(
          text,
          textDirection: textDirection,
          textAlign: TextAlign.start,
          style: textStyle.copyWith(
            fontWeight: header ? FontWeight.w700 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = <List<Widget>>[
      [
        _cell(
          matching.headerA,
          minHeight: matchingPlan.headerHeight,
          header: true,
        ),
        _cell(
          matching.headerB,
          minHeight: matchingPlan.headerHeight,
          header: true,
        ),
      ],
      for (var i = 0; i < matchingPlan.rowHeights.length; i++)
        [
          _cell(
            i < matching.itemsA.length
                ? '${matching.labelForIndex(i, columnA: true)}. ${matching.itemsA[i]}'
                : '',
            minHeight: matchingPlan.rowHeights[i],
          ),
          _cell(
            i < matching.itemsB.length
                ? '${matching.labelForIndex(i, columnA: false)}. ${matching.itemsB[i]}'
                : '',
            minHeight: matchingPlan.rowHeights[i],
          ),
        ],
    ];
    return Directionality(
      textDirection: textDirection,
      child: SharedTableGrid(
        rows: rows,
        rowMinHeights: [
          matchingPlan.headerHeight,
          ...matchingPlan.rowHeights,
        ],
        columnGap: constraints.attachmentGap,
        rowGap: constraints.cellPadding,
        borderColor: borderColor,
        borderWidth: constraints.borderWidth,
        cellBackgrounds: [
          [headerColor, headerColor],
          for (var i = 0; i < matchingPlan.rowHeights.length; i++)
            [null, null],
        ],
      ),
    );
  }
}
