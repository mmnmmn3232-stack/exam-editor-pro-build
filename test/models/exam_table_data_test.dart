import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_table_data.dart';

void main() {
  ExamTableData createTable({List<List<int?>>? backgrounds}) => ExamTableData(
        columns: 2,
        rows: 2,
        hasHeaderRow: true,
        cells: const [
          ['A', 'B'],
          ['1', '2'],
        ],
        cellBackgrounds: backgrounds,
      );

  test('round-trips table data and keeps cells immutable', () {
    final table = createTable();
    expect(ExamTableData.tryDecode(table.encode())!.toMap(), table.toMap());
    expect(() => table.cells[0][0] = 'changed', throwsUnsupportedError);
  });

  test('defaults cell backgrounds to null', () {
    expect(createTable().cellBackgrounds, [
      [null, null],
      [null, null],
    ]);
  });

  test('round-trips cell backgrounds through JSON', () {
    final table = createTable(backgrounds: [
      [0xFFFFF3CD, null],
      [null, 0xFF112233],
    ]);
    final decoded = ExamTableData.tryDecode(table.encode());

    expect(decoded, isNotNull);
    expect(decoded!.cellBackgrounds, [
      [0xFFFFF3CD, null],
      [null, 0xFF112233],
    ]);
    expect(decoded.cells, table.cells);
  });

  test('decodes legacy payloads without cell background field', () {
    final decoded = ExamTableData.tryDecode(
      '{"version":1,"columns":2,"rows":1,"has_header_row":true,'
      '"cells":[["A","B"]],"text_direction":"rtl"}',
    );

    expect(decoded, isNotNull);
    expect(decoded!.cellBackgrounds, [
      [null, null],
    ]);
  });

  test('rejects invalid dimensions, cells, direction and background matrix', () {
    expect(
      () => ExamTableData(
        columns: 1,
        rows: 1,
        hasHeaderRow: false,
        cells: const [['x']],
      ),
      throwsArgumentError,
    );
    expect(
      () => ExamTableData(
        columns: 2,
        rows: 2,
        hasHeaderRow: false,
        cells: const [['a', 'b']],
      ),
      throwsArgumentError,
    );
    expect(
      () => ExamTableData(
        columns: 2,
        rows: 1,
        hasHeaderRow: false,
        cells: const [['a', 'b']],
        textDirection: 'auto',
      ),
      throwsArgumentError,
    );
    expect(
      () => createTable(backgrounds: [
        [0xFFFFF3CD],
        [null, null],
      ]),
      throwsArgumentError,
    );
  });

  test('copyWith preserves or replaces backgrounds', () {
    final table = createTable(backgrounds: [
      [0xFFFFF3CD, null],
      [null, null],
    ]);

    expect(table.copyWith().cellBackgrounds, table.cellBackgrounds);
    expect(
      table.copyWith(cellBackgrounds: [
        [null, null],
        [null, 0xFF112233],
      ]).cellBackgrounds[1][1],
      0xFF112233,
    );
  });
}
