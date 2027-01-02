import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';
import 'package:professional_exam_editor/models/matching_question_data.dart';
import 'package:professional_exam_editor/models/question_layout_plan.dart';
import 'package:professional_exam_editor/models/question_payload.dart';

void main() {
  const constraints = PageContentConstraints(
    contentWidth: 600,
    fullPageUsableHeight: 700,
    verticalGap: 8,
    sideGap: 6,
    minCenterWidth: 120,
    attachmentGap: 4,
    cellPadding: 4,
    borderWidth: 1,
  );

  ({double width, double height}) measure(
    String text,
    double maxWidth,
    double fontSize, {
    required bool isBold,
    required bool isItalic,
  }) {
    final width = (text.length * fontSize * (isBold ? 0.65 : 0.55))
        .clamp(1.0, maxWidth)
        .toDouble();
    return (width: width, height: (text.length * fontSize * 0.5 / maxWidth).ceil() * fontSize + 10);
  }

  QuestionAttachment table(String id, {String text = 'short'}) =>
      QuestionAttachment(
        id: id,
        kind: QuestionAttachmentKind.table,
        tableData: ExamTableData(
          columns: 2,
          rows: 1,
          hasHeaderRow: true,
          cells: [[text, text]],
        ),
      );

  QuestionAttachment matching(String id) => QuestionAttachment(
        id: id,
        kind: QuestionAttachmentKind.matching,
        matchingData: MatchingQuestionData(
          headerA: 'A',
          headerB: 'B',
          itemsA: const ['one', 'two'],
          itemsB: const ['uno'],
        ),
      );

  QuestionLayoutPlan planFor(
    QuestionPayload payload, {
    PageContentConstraints c = constraints,
  }) =>
      (QuestionLayoutPlan.calculate(
        payload: payload,
        constraints: c,
        remainingHeight: 700,
        fontSize: 12,
        measureText: measure,
      ) as QuestionLayoutSuccess).plan;

  test('table height measurement ignores per-cell bold and italic metadata', () {
    final measuredStyles = <({bool bold, bool italic})>[];
    final payload = QuestionPayload(text: 'q').addAttachment(
      QuestionAttachmentSlot.top,
      QuestionAttachment(
        id: 'formatted-table',
        kind: QuestionAttachmentKind.table,
        tableData: ExamTableData(
          columns: 2,
          rows: 1,
          hasHeaderRow: false,
          cells: const [['a', 'b']],
          cellBold: const [[true, false]],
          cellItalic: const [[true, true]],
        ),
      ),
    );

    QuestionLayoutPlan.calculate(
      payload: payload,
      constraints: constraints,
      remainingHeight: 700,
      fontSize: 12,
      measureText: (
        String text,
        double maxWidth,
        double fontSize, {
        required bool isBold,
        required bool isItalic,
      }) {
        measuredStyles.add((bold: isBold, italic: isItalic));
        return (width: 10.0, height: 20.0);
      },
    );

    expect(
      measuredStyles,
      everyElement((bold: false, italic: false)),
    );
  });

  test('allocates width with no side, right, left and both sides', () {
    expect(planFor(QuestionPayload(text: 'q')).centerWidth, 600);
    final right = planFor(
      QuestionPayload(text: 'q').addAttachment(QuestionAttachmentSlot.right, table('r')),
    );
    expect(right.rightWidth, greaterThan(0));
    expect(right.centerWidth, greaterThanOrEqualTo(constraints.minCenterWidth));

    final left = planFor(
      QuestionPayload(text: 'q').addAttachment(QuestionAttachmentSlot.left, table('l')),
    );
    expect(left.leftWidth, greaterThan(0));

    final both = planFor(
      QuestionPayload(text: 'q')
          .addAttachment(QuestionAttachmentSlot.right, table('r'))
          .addAttachment(QuestionAttachmentSlot.left, table('l')),
    );
    expect(both.rightWidth, greaterThan(0));
    expect(both.leftWidth, greaterThan(0));
    expect(both.centerWidth, greaterThanOrEqualTo(constraints.minCenterWidth));
  });

  test('side table layout is recalculated at its compressed final width', () {
    const narrow = PageContentConstraints(
      contentWidth: 200,
      fullPageUsableHeight: 700,
      verticalGap: 8,
      sideGap: 6,
      minCenterWidth: 120,
      attachmentGap: 4,
      cellPadding: 4,
      borderWidth: 1,
    );
    final plan = planFor(
      QuestionPayload(text: 'q').addAttachment(
        QuestionAttachmentSlot.right,
        table('compressed', text: 'a very long table cell value'),
      ),
      c: narrow,
    );
    final tablePlan = plan.attachmentPlans.single.tablePlan!;
    expect(plan.rightWidth, lessThan(200));
    expect(tablePlan.totalWidth, closeTo(plan.rightWidth, 1e-9));
    expect(plan.attachmentPlans.single.width, closeTo(plan.rightWidth, 1e-9));
  });

  test('multiple right attachments stack vertically without doubling side width', () {
    final payload = QuestionPayload(text: 'q')
        .addAttachment(QuestionAttachmentSlot.right, table('r1'))
        .addAttachment(QuestionAttachmentSlot.right, table('r2'));
    final plan = planFor(payload);
    final rightPlans = plan.attachmentPlans
        .where((p) => p.slot == QuestionAttachmentSlot.right)
        .toList();
    expect(rightPlans, hasLength(2));
    expect(plan.rightWidth, closeTo(rightPlans.first.width, 1e-9));
    expect(rightPlans[1].width, closeTo(plan.rightWidth, 1e-9));
    expect(
      plan.rightHeight,
      closeTo(rightPlans[0].height + constraints.attachmentGap + rightPlans[1].height, 1e-9),
    );
  });

  test('plans top and bottom attachments at full content width', () {
    final plan = planFor(
      QuestionPayload(text: 'q')
          .addAttachment(QuestionAttachmentSlot.top, table('top'))
          .addAttachment(QuestionAttachmentSlot.bottom, matching('bottom')),
    );
    expect(plan.attachmentPlans[0].tablePlan!.totalWidth, constraints.contentWidth);
    expect(plan.attachmentPlans[1].matchingPlan!.totalWidth, constraints.contentWidth);
    expect(plan.topHeight, greaterThan(0));
    expect(plan.bottomHeight, greaterThan(0));
    expect(plan.totalHeight, greaterThan(0));
  });

  test('rejects side attachments when the center minimum cannot be preserved', () {
    const narrow = PageContentConstraints(
      contentWidth: 180,
      fullPageUsableHeight: 700,
      verticalGap: 8,
      sideGap: 6,
      minCenterWidth: 120,
      attachmentGap: 4,
      cellPadding: 4,
      borderWidth: 1,
    );
    final payload = QuestionPayload(text: 'q').addAttachment(
      QuestionAttachmentSlot.right,
      QuestionAttachment(
        id: 'wide',
        kind: QuestionAttachmentKind.table,
        tableData: ExamTableData(
          columns: 5,
          rows: 1,
          hasHeaderRow: true,
          cells: const [['a', 'b', 'c', 'd', 'e']],
        ),
      ),
    );
    expect(
      QuestionLayoutPlan.calculate(
        payload: payload,
        constraints: narrow,
        remainingHeight: 700,
        fontSize: 12,
        measureText: measure,
      ).status,
      LayoutFitStatus.sideWidthExceeded,
    );
  });

  test('rejects negative and non-finite layout constraints', () {
    PageContentConstraints withValue(String field, double value) =>
        PageContentConstraints(
          contentWidth: field == 'contentWidth' ? value : 600,
          fullPageUsableHeight: field == 'fullPageUsableHeight' ? value : 700,
          verticalGap: field == 'verticalGap' ? value : 8,
          sideGap: field == 'sideGap' ? value : 6,
          minCenterWidth: field == 'minCenterWidth' ? value : 120,
          attachmentGap: field == 'attachmentGap' ? value : 4,
          cellPadding: field == 'cellPadding' ? value : 4,
          borderWidth: field == 'borderWidth' ? value : 1,
        );

    for (final field in [
      'verticalGap',
      'sideGap',
      'attachmentGap',
      'cellPadding',
      'borderWidth',
    ]) {
      expect(
        () => QuestionLayoutPlan.calculate(
          payload: QuestionPayload(text: 'q'),
          constraints: withValue(field, -1),
          remainingHeight: 700,
          fontSize: 12,
          measureText: measure,
        ),
        throwsArgumentError,
        reason: '$field must reject negative values',
      );
    }
    for (final field in [
      'contentWidth',
      'fullPageUsableHeight',
      'verticalGap',
      'sideGap',
      'minCenterWidth',
      'attachmentGap',
      'cellPadding',
      'borderWidth',
    ]) {
      expect(
        () => QuestionLayoutPlan.calculate(
          payload: QuestionPayload(text: 'q'),
          constraints: withValue(field, double.infinity),
          remainingHeight: 700,
          fontSize: 12,
          measureText: measure,
        ),
        throwsArgumentError,
        reason: '$field must be finite',
      );
    }
  });

  test('returns current page, next page or full-page overflow', () {
    QuestionLayoutResult run(double remaining, double full) =>
        QuestionLayoutPlan.calculate(
          payload: QuestionPayload(text: 'question'),
          constraints: PageContentConstraints(
            contentWidth: 600,
            fullPageUsableHeight: full,
            verticalGap: 8,
            sideGap: 6,
            minCenterWidth: 120,
            attachmentGap: 4,
            cellPadding: 4,
            borderWidth: 1,
          ),
          remainingHeight: remaining,
          fontSize: 12,
          measureText: measure,
        );
    expect(run(1000, 700).status, LayoutFitStatus.fitsCurrentPage);
    expect(run(1, 700).status, LayoutFitStatus.moveToNextPage);
    expect(run(1, 10).status, LayoutFitStatus.exceedsFullPage);
  });

  test('pure model source files do not import Flutter UI libraries', () {
    for (final path in [
      'lib/models/exam_table_data.dart',
      'lib/models/question_payload.dart',
      'lib/models/matching_question_data.dart',
      'lib/models/question_layout_plan.dart',
    ]) {
      final source = File(path).readAsStringSync();
      expect(source, isNot(contains('package:flutter/material.dart')));
      expect(source, isNot(contains('package:flutter/widgets.dart')));
      expect(source, isNot(contains('package:flutter/painting.dart')));
    }
  });
}
