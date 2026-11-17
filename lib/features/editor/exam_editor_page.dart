import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdfx/pdfx.dart' as pdfx;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;
import 'package:flutter_tesseract_ocr/flutter_tesseract_ocr.dart';
import 'package:image/image.dart' as img;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/rendering.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../app/app_locale.dart';
import '../../data/exam_database.dart';
import '../../models/exam_document.dart';
import 'exam_tools_page.dart';

class ExamEditorPage extends StatefulWidget {
  const ExamEditorPage({super.key, required this.document});
  final ExamDocument document;
  @override
  State<ExamEditorPage> createState() => _ExamEditorPageState();
}

class _ExamEditorPageState extends State<ExamEditorPage> {
  static const _uuid = Uuid();
  late final TextEditingController _title;
  late final TextEditingController _subject;
  late final FocusNode _titleFocus;
  late final FocusNode _subjectFocus;
  late List<ExamPage> _pages;
  late ExamSheetSettings _sheetSettings;
  String? _selectedId;
  int _pageIndex = 0;
  ExamPage get _page => _pages[_pageIndex];
  bool _saving = false;
  bool _saveQueued = false;
  bool _dirty = false;
  final GlobalKey _paperKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.document.title)..addListener(_changed);
    _subject = TextEditingController(text: widget.document.subject)..addListener(_changed);
    _titleFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _subjectFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _pages = List<ExamPage>.of(widget.document.pages);
    _sheetSettings = widget.document.sheetSettings;
  }

  void _changed() {
    if (mounted) setState(() => _dirty = true);
  }

  void _saveMetadataOnBlur() {
    if (!_titleFocus.hasFocus && !_subjectFocus.hasFocus && _dirty) {
      _save(quiet: true);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _subject.dispose();
    _titleFocus.dispose();
    _subjectFocus.dispose();
    super.dispose();
  }

  ExamDocument _document() => ExamDocument(
    id: widget.document.id,
    title: _title.text.trim().isEmpty ? 'امتحان بدون عنوان' : _title.text.trim(),
    subject: _subject.text.trim(),
    createdAt: widget.document.createdAt,
    schemaVersion: widget.document.schemaVersion,
    pages: _pages,
    sheetSettings: _sheetSettings,
  );

  Future<void> _save({bool quiet = false}) async {
    if (_saving) {
      _saveQueued = true;
      return;
    }
    _saveQueued = false;
    setState(() => _saving = true);
    try {
      await ExamDatabase.instance.save(_document());
      if (!mounted) { return; }
      setState(() { _saving = false; _dirty = _saveQueued; });
      if (!quiet && !_saveQueued) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocale.text('تم حفظ الامتحان على الجهاز', 'Exam saved on this device'))),
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${AppLocale.text('تعذر الحفظ', 'Could not save')}: $error')),
      );
    }
    if (mounted && _saveQueued) {
      _saveQueued = false;
      await _save(quiet: true);
    }
  }


  Future<void> _pickExamLogo() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 95,
      );
      if (picked == null || !mounted) return;
      final root = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(root.path, 'ProfessionalExamEditor', 'Branding'));
      await folder.create(recursive: true);
      final extension = p.extension(picked.path).isEmpty ? '.png' : p.extension(picked.path);
      final stored = await File(picked.path).copy(
        p.join(folder.path, 'school_logo$extension'),
      );
      setState(() {
        _sheetSettings = ExamSheetSettings(
          headerLines: _sheetSettings.headerLines,
          gradeLabel: _sheetSettings.gradeLabel,
          subjectLabel: _sheetSettings.subjectLabel,
          dateLabel: _sheetSettings.dateLabel,
          examTitle: _sheetSettings.examTitle,
          instruction: _sheetSettings.instruction,
          examTime: _sheetSettings.examTime,
          studentNameLabel: _sheetSettings.studentNameLabel,
          managerName: _sheetSettings.managerName,
          teacherName: _sheetSettings.teacherName,
          logoPath: stored.path,
          showWatermark: _sheetSettings.showWatermark,
          watermarkOpacity: _sheetSettings.watermarkOpacity,
          watermarkScale: _sheetSettings.watermarkScale,
        );
        _dirty = true;
      });
      await _save(quiet: true);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر استبدال الشعار: $error')),
      );
    }
  }

  Future<void> _restoreDefaultLogo() async {
    setState(() {
      _sheetSettings = ExamSheetSettings(
        headerLines: _sheetSettings.headerLines,
        gradeLabel: _sheetSettings.gradeLabel,
        subjectLabel: _sheetSettings.subjectLabel,
        dateLabel: _sheetSettings.dateLabel,
        examTitle: _sheetSettings.examTitle,
        instruction: _sheetSettings.instruction,
        examTime: _sheetSettings.examTime,
        studentNameLabel: _sheetSettings.studentNameLabel,
        managerName: _sheetSettings.managerName,
        teacherName: _sheetSettings.teacherName,
        logoPath: null,
        showWatermark: _sheetSettings.showWatermark,
        watermarkOpacity: _sheetSettings.watermarkOpacity,
        watermarkScale: _sheetSettings.watermarkScale,
      );
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Future<void> _exportPdf({bool printAfter = false}) async {
    if (_saving) return;
    final originalPage = _pageIndex;
    final pdf = pw.Document();
    try {
      for (var index = 0; index < _pages.length; index++) {
        if (!mounted) return;
        if (_pageIndex != index) {
          setState(() { _pageIndex = index; _selectedId = null; });
          await WidgetsBinding.instance.endOfFrame;
        }
        final object = _paperKey.currentContext?.findRenderObject();
        if (object is! RenderRepaintBoundary) throw StateError('تعذر تجهيز صفحة الامتحان');
        // Export at approximately 300 DPI regardless of the on-screen preview scale.
        // The capture remains a raster page, but fine text and diagrams retain
        // substantially more detail when printed or zoomed.
        final pixelRatio = (2480.0 / object.size.width).clamp(1.0, 10.0).toDouble();
        final image = await object.toImage(pixelRatio: pixelRatio);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        if (data == null) throw StateError('تعذر تحويل الصفحة');
        final png = data.buffer.asUint8List();
        pdf.addPage(pw.Page(pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.zero,
          build: (_) => pw.Center(child: pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.contain))));
      }
      final bytes = await pdf.save();
      final root = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(root.path, 'ProfessionalExamEditor', 'Exports'));
      await folder.create(recursive: true);
      final file = File(p.join(folder.path, 'exam_${DateTime.now().millisecondsSinceEpoch}.pdf'));
      await file.writeAsBytes(bytes, flush: true);
      if (!mounted) return;
      if (printAfter) {
        await Printing.layoutPdf(onLayout: (_) async => bytes, name: 'exam.pdf');
      } else {
        await Share.shareXFiles([XFile(file.path)], text: 'نسخة PDF من الامتحان');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('تم حفظ PDF: ${file.path}')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تعذر تصدير PDF: $e')),
        );
      }
    } finally {
      if (mounted && _pageIndex != originalPage) setState(() => _pageIndex = originalPage);
    }
  }

  void _setElements(List<ExamElement> elements) {
    setState(() {
      final page = _page;
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, isImportedPdf: page.isImportedPdf, elements: elements);
      _dirty = true;
    });
    _save(quiet: true);
  }

  Future<void> _add(String type) async {
    final question = type == 'question';
    final count = _page.elements.where((e) => e.type == 'question').length + 1;
    final element = ExamElement(
      id: _uuid.v4(), type: type, x: 42,
      y: 275 + _page.elements.length * 62.0,
      width: 500, height: question ? 54 : 42,
      content: question ? 'السؤال $count: اكتب نص السؤال هنا' : 'اكتب النص هنا',
    );
    _setElements([..._page.elements, element]);
    setState(() => _selectedId = element.id);
    await _edit(element);
  }


  // Enhance scanned pages and split ruled exam tables into row regions before OCR.
  // This keeps a question and its answer choices together as one editable block.
  List<_OcrRegion> _buildArabicOcrRegions(Uint8List sourceBytes) {
    final decoded = img.decodeImage(sourceBytes);
    if (decoded == null) return const [];
    final enhanced = img.adjustColor(
      img.grayscale(decoded),
      contrast: 1.28,
      brightness: 1.04,
    );
    final width = enhanced.width;
    final height = enhanced.height;
    final left = (width * 0.015).round();
    final right = (width * 0.985).round();
    final step = (width ~/ 650).clamp(1, 6).toInt();
    final sampledWidth = ((right - left) / step).ceil();
    final horizontalRuleThreshold = (sampledWidth * 0.72).round();
    final ruleRows = <int>[];

    // A real table rule spans most of the printable width; text strokes do not.
    for (var y = 0; y < height; y++) {
      var darkSamples = 0;
      for (var x = left; x < right; x += step) {
        if (enhanced.getPixel(x, y).r < 155) darkSamples++;
      }
      if (darkSamples >= horizontalRuleThreshold) ruleRows.add(y);
    }

    final ruleGroups = <List<int>>[];
    for (final y in ruleRows) {
      if (ruleGroups.isEmpty || y - ruleGroups.last.last > 5) {
        ruleGroups.add([y]);
      } else {
        ruleGroups.last.add(y);
      }
    }
    final boundaries = ruleGroups
        .map((group) => ((group.first + group.last) / 2).round())
        .toList();
    final regions = <_OcrRegion>[];

    if (boundaries.length >= 3) {
      for (var i = 0; i < boundaries.length - 1; i++) {
        final top = (boundaries[i] + 3).clamp(0, height - 1).toInt();
        final bottom = (boundaries[i + 1] - 3).clamp(0, height).toInt();
        if (bottom - top < 24) continue;
        regions.add(_OcrRegion(
          top: top,
          bottom: bottom,
          image: img.copyCrop(
            enhanced,
            x: 0,
            y: top,
            width: width,
            height: bottom - top,
          ),
        ));
      }
    }

    // For unruled pages, use horizontal ink projection to form paragraph bands.
    if (regions.isEmpty) {
      final contentThreshold = (sampledWidth * 0.0022).round().clamp(3, 24).toInt();
      final contentRows = <int>[];
      for (var y = 0; y < height; y += 2) {
        var darkSamples = 0;
        for (var x = left; x < right; x += step) {
          if (enhanced.getPixel(x, y).r < 175) darkSamples++;
        }
        if (darkSamples >= contentThreshold) contentRows.add(y);
      }
      final bands = <List<int>>[];
      for (final y in contentRows) {
        if (bands.isEmpty || y - bands.last.last > 26) {
          bands.add([y]);
        } else {
          bands.last.add(y);
        }
      }
      for (final band in bands) {
        final top = (band.first - 8).clamp(0, height - 1).toInt();
        final bottom = (band.last + 9).clamp(top + 1, height).toInt();
        if (bottom - top < 16) continue;
        regions.add(_OcrRegion(
          top: top,
          bottom: bottom,
          image: img.copyCrop(
            enhanced,
            x: 0,
            y: top,
            width: width,
            height: bottom - top,
          ),
        ));
      }
    }

    if (regions.isEmpty) {
      regions.add(_OcrRegion(
        top: 0,
        bottom: height,
        image: enhanced,
      ));
    }
    return regions;
  }

  bool _looksLikeQuestionPrompt(String value) {
    return RegExp(r'[-–—_]{2,}').hasMatch(value) ||
        value.trim().endsWith('؟') || value.trim().endsWith('?');
  }


    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom, allowedExtensions: ['pdf'], withData: false,
      );
      if (picked == null || picked.files.single.path == null || !mounted) return;

      final source = File(picked.files.single.path!);
      final root = await getApplicationDocumentsDirectory();
      final appRoot = Directory(p.join(root.path, 'ProfessionalExamEditor'));
      final originals = Directory(p.join(appRoot.path, 'ImportedPdf', 'Originals'));
      final pageImages = Directory(p.join(appRoot.path, 'ImportedPdf', 'PageImages'));
      await originals.create(recursive: true);
      await pageImages.create(recursive: true);

      // Keep an app-owned copy of the source PDF; never depend on the
      // temporary path returned by Android's document picker.
      final storedPdf = File(p.join(originals.path, '${_uuid.v4()}.pdf'));
      await source.copy(storedPdf.path);

      final pdfBytes = await storedPdf.readAsBytes();
      final textDocument = sfpdf.PdfDocument(inputBytes: pdfBytes);
      final renderedDocument = await pdfx.PdfDocument.openFile(storedPdf.path);
      final sourcePageCount = renderedDocument.pagesCount;
      final importedPages = <ExamPage>[];
      var pagesWithExtractedText = 0;
      var pagesWithOcrText = 0;
      var pagesWithImageFallback = 0;
      try {
        for (var pageIndex = 0; pageIndex < renderedDocument.pagesCount; pageIndex++) {
          final page = await renderedDocument.getPage(pageIndex + 1);
          try {
            final lines = sfpdf.PdfTextExtractor(textDocument).extractTextLines(
              startPageIndex: pageIndex,
              endPageIndex: pageIndex,
            );
            final scaleX = 595.0 / page.width;
            final scaleY = 842.0 / page.height;
            final elements = <ExamElement>[];

            for (final line in lines) {
              final value = line.text.trim();
              if (value.isEmpty) continue;
              final bounds = line.bounds;
              final x = (bounds.left * scaleX).clamp(0.0, 590.0).toDouble();
              final y = (bounds.top * scaleY).clamp(0.0, 837.0).toDouble();
              final availableWidth = (595.0 - x).clamp(1.0, 595.0).toDouble();
              final width = (bounds.width * scaleX).clamp(1.0, availableWidth).toDouble();
              final height = (bounds.height * scaleY).clamp(16.0, 100.0).toDouble();
              elements.add(ExamElement(
                id: _uuid.v4(),
                type: 'text',
                x: x,
                y: y,
                width: width,
                height: height,
                content: value,
              ));
            }

            if (elements.isNotEmpty) {
              pagesWithExtractedText++;
              importedPages.add(ExamPage(isImportedPdf: true, elements: elements));
              continue;
            }

            // Scanned PDFs need Arabic OCR. Render each page to a high-resolution
            // image, then convert recognized lines into editable text elements.
            final rendered = await page.render(
              width: page.width * (300.0 / 72.0),
              height: page.height * (300.0 / 72.0),
              format: pdfx.PdfPageImageFormat.png,
            );

            if (rendered != null) {
              // Preserve the source page as an app-owned visual reference/fallback.
              final imageFile = File(p.join(pageImages.path, '${_uuid.v4()}.png'));
              await imageFile.writeAsBytes(rendered.bytes, flush: true);
              final regions = _buildArabicOcrRegions(rendered.bytes);
              final ocrElements = <ExamElement>[];
              final recognizedBlocks = <_RecognizedOcrBlock>[];
              final scaleY = 842.0 / (page.height * (300.0 / 72.0));

              for (final region in regions) {
                final cropFile = File(p.join(pageImages.path, 'ocr_${_uuid.v4()}.png'));
                try {
                  await cropFile.writeAsBytes(img.encodePng(region.image), flush: true);
                  final recognizedText = await FlutterTesseractOcr.extractText(
                    cropFile.path,
                    language: 'ara',
                    args: const {
                      'psm': '6',
                      'preserve_interword_spaces': '1',
                    },
                  );
                  final value = recognizedText
                      .replaceAll('\r', '')
                      .trim();
                  if (value.isEmpty) continue;

                  recognizedBlocks.add(_RecognizedOcrBlock(
                    top: region.top,
                    bottom: region.bottom,
                    text: value,
                  ));
                } catch (ocrError) {
                  debugPrint('Arabic OCR failed for PDF page ${pageIndex + 1}: $ocrError');
                } finally {
                  if (await cropFile.exists()) await cropFile.delete();
                }
              }

              // Join a prompt row to the immediately following options row.
              // This is common in school exam tables where the prompt and A/B/C/D
              // cells occupy two separate ruled bands in the source scan.
              for (var blockIndex = 0; blockIndex < recognizedBlocks.length; blockIndex++) {
                final block = recognizedBlocks[blockIndex];
                var content = block.text;
                var bottom = block.bottom;
                if (_looksLikeQuestionPrompt(block.text) &&
                    blockIndex + 1 < recognizedBlocks.length &&
                    !_looksLikeQuestionPrompt(recognizedBlocks[blockIndex + 1].text)) {
                  final options = recognizedBlocks[++blockIndex];
                  content = '${block.text}\n${options.text}';
                  bottom = options.bottom;
                }
                final top = block.top * scaleY;
                final regionHeight = ((bottom - block.top) * scaleY + 8)
                    .clamp(24.0, 180.0)
                    .toDouble();
                ocrElements.add(ExamElement(
                  id: _uuid.v4(),
                  type: 'text',
                  x: 28,
                  y: top.clamp(0.0, 830.0).toDouble(),
                  width: 539,
                  height: regionHeight,
                  content: content,
                ));
              }

              if (ocrElements.isNotEmpty) {
                pagesWithOcrText++;
                importedPages.add(ExamPage(
                  isImportedPdf: true,
                  elements: ocrElements,
                ));
              } else {
                // Retain the original scan only if OCR produced no editable text.
                pagesWithImageFallback++;
                importedPages.add(ExamPage(
                  isImportedPdf: true,
                  elements: [
                    ExamElement(
                      id: _uuid.v4(),
                      type: 'pdf_background',
                      x: 0,
                      y: 0,
                      width: 595,
                      height: 842,
                      content: imageFile.path,
                    ),
                  ],
                ));
              }
            }
          } finally {
            await page.close();
          }
        }
      } finally {
        textDocument.dispose();
        await renderedDocument.close();
      }

      if (importedPages.isEmpty || !mounted) return;
      setState(() {
        _pages.insertAll(_pageIndex + 1, importedPages);
        _pageIndex++;
        _selectedId = null;
        _dirty = true;
      });
      await _save(quiet: true);
      if (mounted) {
        final message = 'تم استيراد $sourcePageCount صفحة: $pagesWithExtractedText صفحة بنص PDF، '
            '$pagesWithOcrText صفحة بنص مستخرج عبر OCR عربي، و'
            '$pagesWithImageFallback صفحة كصورة احتياطية لتعذر التعرف على نصها.';
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر استيراد ملف PDF: $error')),
      );
    }
  }

  Future<void> _addImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 92,
      );
      if (picked == null || !mounted) return;
      final documents = await getApplicationDocumentsDirectory();
      final assets = Directory(p.join(documents.path, 'ProfessionalExamEditor', 'Assets', 'Images'));
      await assets.create(recursive: true);
      final extension = p.extension(picked.path).isEmpty ? '.jpg' : p.extension(picked.path);
      final stored = await File(picked.path).copy(
        p.join(assets.path, '${_uuid.v4()}$extension'),
      );
      final image = ExamElement(
        id: _uuid.v4(),
        type: 'image',
        x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 230,
        height: 150,
        content: stored.path,
      );
      _setElements([..._page.elements, image]);
      setState(() => _selectedId = image.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${AppLocale.text('تعذر إدراج الصورة', 'Could not insert image')}: $error')),
      );
    }
  }

  Future<void> _openExamTools() async {
    final result = await Navigator.of(context).push<ExamToolResult>(
      MaterialPageRoute(builder: (_) => const ExamToolsPage()),
    );
    if (result == null || !mounted) return;
    if (result.kind != null && result.content != null) {
      final element = ExamElement(id: _uuid.v4(), type: result.kind!, x: 42,
        y: 275 + _page.elements.length * 62.0, width: 500,
        height: result.kind == 'matrix' ? 150 : result.kind == 'geometry' ? 220 : 76, content: result.content!);
      _setElements([..._page.elements, element]);
      setState(() => _selectedId = element.id);
      return;
    }
    if (result.imageBytes != null) {
      final root = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(root.path, 'ProfessionalExamEditor', 'Assets', 'Generated'));
      await folder.create(recursive: true);
      final file = File(p.join(folder.path, '${_uuid.v4()}.png'));
      await file.writeAsBytes(result.imageBytes!, flush: true);
      final image = ExamElement(
        id: _uuid.v4(), type: 'image', x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 300, height: 210, content: file.path,
      );
      _setElements([..._page.elements, image]);
      setState(() => _selectedId = image.id);
      return;
    }
    if (result.text.trim().isEmpty) return;
    final selected = _page.elements.where((e) => e.id == _selectedId);
    if (selected.isNotEmpty && selected.first.type != 'image') {
      final target = selected.first;
      _setElements(_page.elements.map((e) => e.id == target.id
        ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y,
            width: e.width, height: e.height,
            content: e.content.isEmpty ? result.text : '${e.content}\n${result.text}')
        : e).toList());
    } else {
      final element = ExamElement(
        id: _uuid.v4(), type: 'question', x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 500, height: 72, content: result.text,
      );
      _setElements([..._page.elements, element]);
      setState(() => _selectedId = element.id);
    }
  }

  Widget _elementContent(ExamElement element, double scale) {
    if (element.type == 'pdf_background') {
      return Image.file(File(element.content), fit: BoxFit.fill,
        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.picture_as_pdf, color: Colors.red)));
    }
    if (element.type == 'geometry') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final sourceWidth = (data['canvas_width'] as num?)?.toDouble() ?? 400;
        final sourceHeight = (data['canvas_height'] as num?)?.toDouble() ?? 260;
        final shapes = (data['shapes'] as List<dynamic>? ?? const []).map((raw) {
          final item = raw as Map<String, dynamic>;
          return _GeometryShape(item['kind']?.toString() ?? 'line', Rect.fromLTWH(
            (item['left'] as num).toDouble(), (item['top'] as num).toDouble(),
            (item['width'] as num).toDouble(), (item['height'] as num).toDouble()));
        }).toList();
        return CustomPaint(painter: _GeometryElementPainter(shapes, sourceWidth, sourceHeight));
      } catch (_) { return const SizedBox.shrink(); }
    }
    if (element.type == 'math') {
      return Center(child: Math.tex(element.content, textStyle: TextStyle(fontSize: 19 * scale, color: Colors.black),
        onErrorFallback: (_) => Text(element.content, textDirection: TextDirection.ltr)));
    }
    if (element.type == 'chemistry') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final left = (data['reactants'] as List<dynamic>? ?? const []).map((v) => v as Map<String, dynamic>);
        final right = (data['products'] as List<dynamic>? ?? const []).map((v) => v as Map<String, dynamic>);
        final slash = String.fromCharCode(92);
        final arrow = data['arrow'] == '${slash}rightleftharpoons' ? '⇌' : data['arrow'] == '${slash}longrightarrow' ? '⟶' : '→';
        String part(Map<String, dynamic> value) => '${value['coefficient'] == '1' ? '' : value['coefficient'] ?? ''}${value['formula'] ?? ''}';
        return Center(child: SingleChildScrollView(scrollDirection: Axis.horizontal,
          child: Text('${left.map(part).join(' + ')} $arrow ${right.map(part).join(' + ')}', textDirection: TextDirection.ltr,
            style: TextStyle(fontSize: 17 * scale, color: Colors.black))));
      } catch (_) { return Text(element.content, style: TextStyle(color: Colors.black, fontSize: 10 * scale)); }
    }
    if (element.type == 'matrix') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final rows = data['rows'] as int, columns = data['columns'] as int;
        final cells = data['cells'] as List<dynamic>;
        return Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('[', style: TextStyle(fontSize: 54 * scale, color: Colors.black)),
          Table(defaultColumnWidth: const IntrinsicColumnWidth(), children: List.generate(rows, (r) => TableRow(
            children: List.generate(columns, (c) => Padding(padding: EdgeInsets.all(4 * scale),
              child: Text(cells[r * columns + c].toString(), textAlign: TextAlign.center, textDirection: TextDirection.ltr,
                style: TextStyle(fontSize: 14 * scale, color: Colors.black))))))),
          Text(']', style: TextStyle(fontSize: 54 * scale, color: Colors.black)),
        ]));
      } catch (_) { return Text(element.content, style: TextStyle(color: Colors.black, fontSize: 10 * scale)); }
    }
    return Text(element.content, textDirection: TextDirection.rtl,
      style: TextStyle(color: Colors.black, fontSize: (element.type == 'question' ? 13 : 12) * scale));
  }

  Future<void> _edit(ExamElement element) async {
    if (['math', 'chemistry', 'matrix', 'geometry'].contains(element.type)) {
      final result = await Navigator.of(context).push<ExamToolResult>(MaterialPageRoute(
        builder: (_) => ExamToolsPage(initialKind: element.type, initialContent: element.content)));
      if (result == null || result.content == null || !mounted) return;
      _setElements(_page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: result.content!)
        : e).toList());
      return;
    }
    final controller = TextEditingController(text: element.content);
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(element.type == 'question' ? AppLocale.text('تحرير السؤال', 'Edit question') : AppLocale.text('تحرير النص', 'Edit text')),
        content: TextField(
          controller: controller, autofocus: true, minLines: 2, maxLines: 6,
          textDirection: _page.isImportedPdf
              ? TextDirection.rtl
              : (AppLocale.languageCode.value == 'en' ? TextDirection.ltr : TextDirection.rtl),
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocale.text('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: Text(AppLocale.text('تطبيق', 'Apply'))),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    _setElements(_page.elements.map((e) => e.id == element.id
      ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: value)
      : e).toList());
  }

  void _move(ExamElement element, Offset delta, double scale) {
    final page = _page;
    final x = (element.x + delta.dx / scale).clamp(0.0, page.width - element.width);
    final y = (element.y + delta.dy / scale).clamp(0.0, page.height - element.height);
    setState(() {
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, isImportedPdf: page.isImportedPdf, elements: page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: x, y: y, width: e.width, height: e.height, content: e.content)
        : e).toList());
      _dirty = true;
    });
  }

  void _addPage() {
    setState(() {
      _pages.add(const ExamPage());
      _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _deletePage() {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocale.text('يجب أن يحتوي الامتحان على صفحة واحدة على الأقل', 'An exam must contain at least one page'))),
      );
      return;
    }
    setState(() {
      _pages.removeAt(_pageIndex);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() { _pageIndex = index; _selectedId = null; });
  }

  void _delete() {
    final id = _selectedId;
    if (id == null) return;
    _setElements(_page.elements.where((e) => e.id != id).toList());
    setState(() => _selectedId = null);
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: AppLocale.languageCode.value == 'en' ? TextDirection.ltr : TextDirection.rtl,
    child: Scaffold(
      backgroundColor: const Color(0xFFF0F1F3),
      appBar: AppBar(
        backgroundColor: Colors.white, foregroundColor: Colors.black87, elevation: 1,
        title: Text(_title.text.isEmpty ? AppLocale.text('امتحان', 'Exam') : _title.text,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        actions: [
          IconButton(tooltip: 'تصدير PDF', onPressed: () => _exportPdf(), icon: const Icon(Icons.picture_as_pdf, color: Colors.red)),
          IconButton(tooltip: 'طباعة', onPressed: () => _exportPdf(printAfter: true), icon: const Icon(Icons.print_outlined)),
          IconButton(tooltip: AppLocale.text('حفظ', 'Save'), onPressed: _saving ? null : () => _save(),
            icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: Column(children: [
        Container(color: Colors.white, child: Row(children: [
          IconButton(onPressed: _delete, icon: const Icon(Icons.delete_outline)),
          IconButton(onPressed: _editSheetSettings, icon: const Icon(Icons.settings_outlined)),
          IconButton(onPressed: () {
            final selected = _page.elements.where((e) => e.id == _selectedId);
            if (selected.isNotEmpty) _edit(selected.first);
          }, icon: const Icon(Icons.text_format)),
          IconButton(onPressed: _addImage, icon: const Icon(Icons.image_outlined)),
          IconButton(onPressed: _importPdf, tooltip: 'استيراد امتحان PDF من الهاتف', icon: const Icon(Icons.picture_as_pdf_outlined)),
          IconButton(onPressed: _openExamTools, tooltip: 'أدوات الرياضيات والكيمياء والهندسة والمصفوفات', icon: const Icon(Icons.functions)),
          IconButton(onPressed: _addPage, icon: const Icon(Icons.note_add_outlined)),
          IconButton(onPressed: _deletePage, tooltip: 'حذف الصفحة', icon: const Icon(Icons.delete_sweep_outlined)),
          const Spacer(),
          if (_dirty) const Padding(padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('غير محفوظ', style: TextStyle(color: Colors.deepOrange, fontSize: 11))),
        ])),
        Container(height: 38, color: const Color(0xFFE00000), child: Row(children: [
          for (var index = 0; index < _pages.length; index++)
            Expanded(child: InkWell(
              onTap: () => _selectPage(index),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(
                    color: _pageIndex == index ? Colors.white : Colors.transparent,
                    width: 3,
                  )),
                ),
                child: Text('الورقة ${index + 1}',
                  style: TextStyle(color: Colors.white,
                    fontWeight: _pageIndex == index ? FontWeight.bold : FontWeight.normal)),
              ),
            )),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: _addPage,
            color: Colors.white,
            icon: const Icon(Icons.add),
            tooltip: 'إضافة صفحة',
          ),
        ])),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          final scale = ((constraints.maxWidth - 24) / 595).clamp(0.45, 1.0);
          return SingleChildScrollView(padding: const EdgeInsets.all(12),
            child: Center(child: SizedBox(width: 595 * scale, height: 842 * scale,
              child: RepaintBoundary(
                key: _paperKey,
                child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.black87, width: 1.2),
                  boxShadow: const [BoxShadow(color: Color(0x22000000), blurRadius: 9, offset: Offset(0, 3))]),
                child: Stack(children: [
                  if (!_page.isImportedPdf && _sheetSettings.showWatermark)
                    Positioned.fill(child: IgnorePointer(child: Center(
                      child: Opacity(
                        opacity: _sheetSettings.watermarkOpacity.clamp(0.015, 0.18),
                        child: _sheetSettings.logoPath != null && File(_sheetSettings.logoPath!).existsSync()
                          ? Image.file(File(_sheetSettings.logoPath!),
                              width: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                              height: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2), fit: BoxFit.contain)
                          : Image.asset('assets/images/school_logo.jpg',
                              width: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                              height: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2), fit: BoxFit.contain))))),
                  if (!_page.isImportedPdf) Positioned.fill(child: Padding(
                    padding: EdgeInsets.fromLTRB(10 * scale, 8 * scale, 10 * scale, 8 * scale),
                    child: Column(children: [
                      _buildExamHeading(scale),
                      const Spacer(),
                      Container(height: 1.2 * scale, color: Colors.black),
                      Padding(padding: EdgeInsets.only(top: 4 * scale), child: Row(children: [
                        Expanded(child: Text('اسم المعلم: ${_sheetSettings.teacherName}',
                          style: TextStyle(color: Colors.black, fontSize: 8 * scale))),
                        Expanded(child: Text(_pageIndex < _pages.length - 1
                          ? 'للأسئلة بقية في الورقة التالية <<<' : 'انتهت الأسئلة، مع تمنياتنا لكم بالتوفيق',
                          textAlign: TextAlign.end, style: TextStyle(color: const Color(0xFFB32626),
                            fontSize: 8 * scale, fontWeight: FontWeight.bold))),
                      ])),
                    ]),
                  )),
                  for (final element in _page.elements)
                    Positioned(left: element.x * scale, top: element.y * scale,
                      width: element.width * scale, height: element.height * scale,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedId = element.id),
                        onDoubleTap: element.type == 'image' || element.type == 'pdf_background' ? null : () => _edit(element),
                        onPanUpdate: element.type == 'pdf_background' ? null : (details) => _move(element, details.delta, scale),
                        onPanEnd: (_) => _save(quiet: true),
                        child: Container(
                          alignment: Alignment.centerRight, padding: EdgeInsets.all(5 * scale),
                          decoration: BoxDecoration(
                            color: _selectedId == element.id ? const Color(0xFFEAF3FF) : Colors.transparent,
                            border: Border.all(color: _selectedId == element.id ? Colors.blue : Colors.transparent)),
                          child: element.type == 'image'
                            ? Image.file(File(element.content), fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined, color: Colors.red))
                            : _elementContent(element, scale),
                        ),
                      )),
                ]),
              ),
              ),
            )),
          );
        })),
        Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
          child: Row(children: [
            Expanded(child: _tool(Icons.add, 'إنشاء سؤال', () => _add('question'))),
            const SizedBox(width: 6),
            Expanded(child: _tool(Icons.edit_note, 'تعديل الأسئلة', () {
              final selected = _page.elements.where((e) => e.id == _selectedId);
              if (selected.isNotEmpty) _edit(selected.first);
            })),
            const SizedBox(width: 6),
            Expanded(child: _tool(Icons.article_outlined, 'الترويسة', _editSheetSettings)),
          ])),
      ]),
    ),
  );

  Widget _buildExamHeading(double scale) {
    final ink = Colors.black87;
    final small = TextStyle(
      color: ink,
      fontSize: 8.2 * scale,
      height: 1.35,
      fontWeight: FontWeight.w600,
    );
    final logoPath = _sheetSettings.logoPath;
    final logoFile = logoPath == null ? null : File(logoPath);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * scale),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1.5 * scale),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 5 * scale),
            child: Text(
              'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF80601F),
                fontSize: 13 * scale,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5 * scale,
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _sheetSettings.headerLines.map((line) => Text(
                    line,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                    style: small,
                  )).toList(),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (logoFile != null && logoFile.existsSync())
                      Image.file(
                        logoFile,
                        width: 66 * scale,
                        height: 48 * scale,
                        fit: BoxFit.contain,
                      )
                    else
                      Image.asset(
                        'assets/images/school_logo.jpg',
                        width: 66 * scale,
                        height: 48 * scale,
                        fit: BoxFit.contain,
                      ),
                    SizedBox(height: 5 * scale),
                    Text(
                      _sheetSettings.examTitle.trim().isEmpty
                          ? 'اختبار مادة ${_subject.text}'
                          : _sheetSettings.examTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: ink,
                        fontSize: 10 * scale,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${_sheetSettings.gradeLabel} ................', style: small),
                    Text('${_sheetSettings.subjectLabel} ${_subject.text}', style: small),
                    Text('${_sheetSettings.dateLabel} .... / .... / ....', style: small),
                    Text(_sheetSettings.examTime, style: small),
                    Text('${_sheetSettings.studentNameLabel} ................', style: small),
                    Text('مدير المدرسة: ${_sheetSettings.managerName}', style: small),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Container(height: 1.2 * scale, color: Colors.black),
          Padding(
        padding: EdgeInsets.only(top: 5 * scale),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            _sheetSettings.instruction,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: ink,
              fontSize: 9 * scale,
              fontWeight: FontWeight.w600,
            ),
          ),
          ),
          ),
        ],
      ),
    );
  }

  Future<void> _editSheetSettings() async {
    final header = TextEditingController(text: _sheetSettings.headerLines.join('\n'));
    final grade = TextEditingController(text: _sheetSettings.gradeLabel);
    final subject = TextEditingController(text: _sheetSettings.subjectLabel);
    final date = TextEditingController(text: _sheetSettings.dateLabel);
    final examTitle = TextEditingController(text: _sheetSettings.examTitle);
    final instruction = TextEditingController(text: _sheetSettings.instruction);
    final examTime = TextEditingController(text: _sheetSettings.examTime);
    final studentNameLabel = TextEditingController(text: _sheetSettings.studentNameLabel);
    final managerName = TextEditingController(text: _sheetSettings.managerName);
    final teacherName = TextEditingController(text: _sheetSettings.teacherName);
    var showWatermark = _sheetSettings.showWatermark;
    var watermarkOpacity = _sheetSettings.watermarkOpacity;
    var watermarkScale = _sheetSettings.watermarkScale;
    final result = await showDialog<ExamSheetSettings>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(AppLocale.text('تنسيق ورقة الامتحان', 'Exam sheet layout')),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: header,
                    minLines: 3,
                    maxLines: 5,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      labelText: AppLocale.text('الترويسة اليمنى (كل سطر منفصل)', 'Right header (one line per row)'),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(controller: grade, decoration: InputDecoration(labelText: AppLocale.text('حقل الصف', 'Grade field'))),
                  TextField(controller: subject, decoration: InputDecoration(labelText: AppLocale.text('حقل المادة', 'Subject field'))),
                  TextField(controller: date, decoration: InputDecoration(labelText: AppLocale.text('حقل التاريخ', 'Date field'))),
                  const SizedBox(height: 10),
                  TextField(
                    controller: examTitle,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('عنوان الاختبار', 'Exam heading')),
                  ),
                  TextField(
                    controller: instruction,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('تعليمات الإجابة', 'Answer instructions')),
                  ),
                  TextField(
                    controller: examTime,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('زمن الاختبار', 'Exam duration')),
                  ),
                  TextField(
                    controller: studentNameLabel,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('تسمية حقل الطالب', 'Student name label')),
                  ),
                  TextField(
                    controller: managerName,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('مدير المدرسة', 'School principal')),
                  ),
                  TextField(
                    controller: teacherName,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('اسم المعلم', 'Teacher name')),
                  ),
                  const SizedBox(height: 18),
                  const Divider(),
                  StatefulBuilder(
                    builder: (context, setWatermarkState) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(AppLocale.text('إظهار العلامة المائية', 'Show watermark')),
                          value: showWatermark,
                          onChanged: (value) => setWatermarkState(() => showWatermark = value),
                        ),
                        Text(AppLocale.text('شفافية العلامة المائية', 'Watermark opacity')),
                        Slider(
                          value: watermarkOpacity.clamp(0.01, 0.30),
                          min: 0.01,
                          max: 0.30,
                          divisions: 29,
                          label: '${(watermarkOpacity * 100).round()}%',
                          onChanged: showWatermark
                              ? (value) => setWatermarkState(() => watermarkOpacity = value)
                              : null,
                        ),
                        Text(AppLocale.text('حجم العلامة المائية', 'Watermark size')),
                        Slider(
                          value: watermarkScale.clamp(0.4, 1.5),
                          min: 0.4,
                          max: 1.5,
                          divisions: 22,
                          label: '${(watermarkScale * 100).round()}%',
                          onChanged: showWatermark
                              ? (value) => setWatermarkState(() => watermarkScale = value)
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: _pickExamLogo,
              child: Text(AppLocale.text('استبدال الشعار', 'Replace logo')),
            ),
            TextButton(
              onPressed: _restoreDefaultLogo,
              child: Text(AppLocale.text('استعادة الافتراضي', 'Restore default')),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(AppLocale.text('إلغاء', 'Cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                ExamSheetSettings(
                  headerLines: header.text.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                  gradeLabel: grade.text,
                  subjectLabel: subject.text,
                  dateLabel: date.text,
                  examTitle: examTitle.text,
                  instruction: instruction.text,
                  examTime: examTime.text,
                  studentNameLabel: studentNameLabel.text,
                  managerName: managerName.text,
                  teacherName: teacherName.text,
                  logoPath: _sheetSettings.logoPath,
                  showWatermark: showWatermark,
                  watermarkOpacity: watermarkOpacity,
                  watermarkScale: watermarkScale,
                ),
              ),
              child: Text(AppLocale.text('حفظ التعديلات', 'Save changes')),
            ),
          ],
        ),
      ),
    );
    header.dispose();
    grade.dispose();
    subject.dispose();
    date.dispose();
    examTitle.dispose();
    instruction.dispose();
    examTime.dispose();
    studentNameLabel.dispose();
    managerName.dispose();
    teacherName.dispose();
    if (result == null || !mounted) return;
    setState(() {
      _sheetSettings = result;
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Widget _tool(IconData icon, String label, VoidCallback action) =>
    OutlinedButton.icon(onPressed: action, icon: Icon(icon, size: 18), label: Text(label));
}

 
class _RecognizedOcrBlock {
  const _RecognizedOcrBlock({required this.top, required this.bottom, required this.text});
  final int top;
  final int bottom;
  final String text;
}

class _OcrRegion {
  const _OcrRegion({required this.top, required this.bottom, required this.image});
  final int top;
  final int bottom;
  final img.Image image;
}

class _GeometryShape {
  const _GeometryShape(this.kind, this.rect);
  final String kind;
  final Rect rect;
}

class _GeometryElementPainter extends CustomPainter {
  const _GeometryElementPainter(this.shapes, this.sourceWidth, this.sourceHeight);
  final List<_GeometryShape> shapes;
  final double sourceWidth, sourceHeight;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / sourceWidth, size.height / sourceHeight);
    final pen = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 2.2;
    for (final shape in shapes) {
      final r = shape.rect;
      switch (shape.kind) {
        case 'line': canvas.drawLine(r.topLeft, r.bottomRight, pen); break;
        case 'circle': canvas.drawOval(r, pen); break;
        case 'triangle':
          final path = Path()..moveTo(r.center.dx, r.top)..lineTo(r.right, r.bottom)..lineTo(r.left, r.bottom)..close();
          canvas.drawPath(path, pen); break;
        default: canvas.drawRect(r, pen);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GeometryElementPainter old) => true;
}
).hasMatch(value);
  }

  Future<void> _importPdf() async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom, allowedExtensions: ['pdf'], withData: false,
      );
      if (picked == null || picked.files.single.path == null || !mounted) return;

      final source = File(picked.files.single.path!);
      final root = await getApplicationDocumentsDirectory();
      final appRoot = Directory(p.join(root.path, 'ProfessionalExamEditor'));
      final originals = Directory(p.join(appRoot.path, 'ImportedPdf', 'Originals'));
      final pageImages = Directory(p.join(appRoot.path, 'ImportedPdf', 'PageImages'));
      await originals.create(recursive: true);
      await pageImages.create(recursive: true);

      // Keep an app-owned copy of the source PDF; never depend on the
      // temporary path returned by Android's document picker.
      final storedPdf = File(p.join(originals.path, '${_uuid.v4()}.pdf'));
      await source.copy(storedPdf.path);

      final pdfBytes = await storedPdf.readAsBytes();
      final textDocument = sfpdf.PdfDocument(inputBytes: pdfBytes);
      final renderedDocument = await pdfx.PdfDocument.openFile(storedPdf.path);
      final sourcePageCount = renderedDocument.pagesCount;
      final importedPages = <ExamPage>[];
      var pagesWithExtractedText = 0;
      var pagesWithOcrText = 0;
      var pagesWithImageFallback = 0;
      try {
        for (var pageIndex = 0; pageIndex < renderedDocument.pagesCount; pageIndex++) {
          final page = await renderedDocument.getPage(pageIndex + 1);
          try {
            final lines = sfpdf.PdfTextExtractor(textDocument).extractTextLines(
              startPageIndex: pageIndex,
              endPageIndex: pageIndex,
            );
            final scaleX = 595.0 / page.width;
            final scaleY = 842.0 / page.height;
            final elements = <ExamElement>[];

            for (final line in lines) {
              final value = line.text.trim();
              if (value.isEmpty) continue;
              final bounds = line.bounds;
              final x = (bounds.left * scaleX).clamp(0.0, 590.0).toDouble();
              final y = (bounds.top * scaleY).clamp(0.0, 837.0).toDouble();
              final availableWidth = (595.0 - x).clamp(1.0, 595.0).toDouble();
              final width = (bounds.width * scaleX).clamp(1.0, availableWidth).toDouble();
              final height = (bounds.height * scaleY).clamp(16.0, 100.0).toDouble();
              elements.add(ExamElement(
                id: _uuid.v4(),
                type: 'text',
                x: x,
                y: y,
                width: width,
                height: height,
                content: value,
              ));
            }

            if (elements.isNotEmpty) {
              pagesWithExtractedText++;
              importedPages.add(ExamPage(isImportedPdf: true, elements: elements));
              continue;
            }

            // Scanned PDFs need Arabic OCR. Render each page to a high-resolution
            // image, then convert recognized lines into editable text elements.
            final rendered = await page.render(
              width: page.width * (300.0 / 72.0),
              height: page.height * (300.0 / 72.0),
              format: pdfx.PdfPageImageFormat.png,
            );

            if (rendered != null) {
              // Preserve the source page as an app-owned visual reference/fallback.
              final imageFile = File(p.join(pageImages.path, '${_uuid.v4()}.png'));
              await imageFile.writeAsBytes(rendered.bytes, flush: true);
              final regions = _buildArabicOcrRegions(rendered.bytes);
              final ocrElements = <ExamElement>[];
              final recognizedBlocks = <_RecognizedOcrBlock>[];
              final scaleY = 842.0 / (page.height * (300.0 / 72.0));

              for (final region in regions) {
                final cropFile = File(p.join(pageImages.path, 'ocr_${_uuid.v4()}.png'));
                try {
                  await cropFile.writeAsBytes(img.encodePng(region.image), flush: true);
                  final recognizedText = await FlutterTesseractOcr.extractText(
                    cropFile.path,
                    language: 'ara',
                    args: const {
                      'psm': '6',
                      'preserve_interword_spaces': '1',
                    },
                  );
                  final value = recognizedText
                      .replaceAll('\r', '')
                      .trim();
                  if (value.isEmpty) continue;

                  recognizedBlocks.add(_RecognizedOcrBlock(
                    top: region.top,
                    bottom: region.bottom,
                    text: value,
                  ));
                } catch (ocrError) {
                  debugPrint('Arabic OCR failed for PDF page ${pageIndex + 1}: $ocrError');
                } finally {
                  if (await cropFile.exists()) await cropFile.delete();
                }
              }

              // Join a prompt row to the immediately following options row.
              // This is common in school exam tables where the prompt and A/B/C/D
              // cells occupy two separate ruled bands in the source scan.
              for (var blockIndex = 0; blockIndex < recognizedBlocks.length; blockIndex++) {
                final block = recognizedBlocks[blockIndex];
                var content = block.text;
                var bottom = block.bottom;
                if (_looksLikeQuestionPrompt(block.text) &&
                    blockIndex + 1 < recognizedBlocks.length &&
                    !_looksLikeQuestionPrompt(recognizedBlocks[blockIndex + 1].text)) {
                  final options = recognizedBlocks[++blockIndex];
                  content = '${block.text}\n${options.text}';
                  bottom = options.bottom;
                }
                final top = block.top * scaleY;
                final regionHeight = ((bottom - block.top) * scaleY + 8)
                    .clamp(24.0, 180.0)
                    .toDouble();
                ocrElements.add(ExamElement(
                  id: _uuid.v4(),
                  type: 'text',
                  x: 28,
                  y: top.clamp(0.0, 830.0).toDouble(),
                  width: 539,
                  height: regionHeight,
                  content: content,
                ));
              }

              if (ocrElements.isNotEmpty) {
                pagesWithOcrText++;
                importedPages.add(ExamPage(
                  isImportedPdf: true,
                  elements: ocrElements,
                ));
              } else {
                // Retain the original scan only if OCR produced no editable text.
                pagesWithImageFallback++;
                importedPages.add(ExamPage(
                  isImportedPdf: true,
                  elements: [
                    ExamElement(
                      id: _uuid.v4(),
                      type: 'pdf_background',
                      x: 0,
                      y: 0,
                      width: 595,
                      height: 842,
                      content: imageFile.path,
                    ),
                  ],
                ));
              }
            }
          } finally {
            await page.close();
          }
        }
      } finally {
        textDocument.dispose();
        await renderedDocument.close();
      }

      if (importedPages.isEmpty || !mounted) return;
      setState(() {
        _pages.insertAll(_pageIndex + 1, importedPages);
        _pageIndex++;
        _selectedId = null;
        _dirty = true;
      });
      await _save(quiet: true);
      if (mounted) {
        final message = 'تم استيراد $sourcePageCount صفحة: $pagesWithExtractedText صفحة بنص PDF، '
            '$pagesWithOcrText صفحة بنص مستخرج عبر OCR عربي، و'
            '$pagesWithImageFallback صفحة كصورة احتياطية لتعذر التعرف على نصها.';
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر استيراد ملف PDF: $error')),
      );
    }
  }

  Future<void> _addImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 92,
      );
      if (picked == null || !mounted) return;
      final documents = await getApplicationDocumentsDirectory();
      final assets = Directory(p.join(documents.path, 'ProfessionalExamEditor', 'Assets', 'Images'));
      await assets.create(recursive: true);
      final extension = p.extension(picked.path).isEmpty ? '.jpg' : p.extension(picked.path);
      final stored = await File(picked.path).copy(
        p.join(assets.path, '${_uuid.v4()}$extension'),
      );
      final image = ExamElement(
        id: _uuid.v4(),
        type: 'image',
        x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 230,
        height: 150,
        content: stored.path,
      );
      _setElements([..._page.elements, image]);
      setState(() => _selectedId = image.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${AppLocale.text('تعذر إدراج الصورة', 'Could not insert image')}: $error')),
      );
    }
  }

  Future<void> _openExamTools() async {
    final result = await Navigator.of(context).push<ExamToolResult>(
      MaterialPageRoute(builder: (_) => const ExamToolsPage()),
    );
    if (result == null || !mounted) return;
    if (result.kind != null && result.content != null) {
      final element = ExamElement(id: _uuid.v4(), type: result.kind!, x: 42,
        y: 275 + _page.elements.length * 62.0, width: 500,
        height: result.kind == 'matrix' ? 150 : result.kind == 'geometry' ? 220 : 76, content: result.content!);
      _setElements([..._page.elements, element]);
      setState(() => _selectedId = element.id);
      return;
    }
    if (result.imageBytes != null) {
      final root = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(root.path, 'ProfessionalExamEditor', 'Assets', 'Generated'));
      await folder.create(recursive: true);
      final file = File(p.join(folder.path, '${_uuid.v4()}.png'));
      await file.writeAsBytes(result.imageBytes!, flush: true);
      final image = ExamElement(
        id: _uuid.v4(), type: 'image', x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 300, height: 210, content: file.path,
      );
      _setElements([..._page.elements, image]);
      setState(() => _selectedId = image.id);
      return;
    }
    if (result.text.trim().isEmpty) return;
    final selected = _page.elements.where((e) => e.id == _selectedId);
    if (selected.isNotEmpty && selected.first.type != 'image') {
      final target = selected.first;
      _setElements(_page.elements.map((e) => e.id == target.id
        ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y,
            width: e.width, height: e.height,
            content: e.content.isEmpty ? result.text : '${e.content}\n${result.text}')
        : e).toList());
    } else {
      final element = ExamElement(
        id: _uuid.v4(), type: 'question', x: 42,
        y: 275 + _page.elements.length * 62.0,
        width: 500, height: 72, content: result.text,
      );
      _setElements([..._page.elements, element]);
      setState(() => _selectedId = element.id);
    }
  }

  Widget _elementContent(ExamElement element, double scale) {
    if (element.type == 'pdf_background') {
      return Image.file(File(element.content), fit: BoxFit.fill,
        errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.picture_as_pdf, color: Colors.red)));
    }
    if (element.type == 'geometry') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final sourceWidth = (data['canvas_width'] as num?)?.toDouble() ?? 400;
        final sourceHeight = (data['canvas_height'] as num?)?.toDouble() ?? 260;
        final shapes = (data['shapes'] as List<dynamic>? ?? const []).map((raw) {
          final item = raw as Map<String, dynamic>;
          return _GeometryShape(item['kind']?.toString() ?? 'line', Rect.fromLTWH(
            (item['left'] as num).toDouble(), (item['top'] as num).toDouble(),
            (item['width'] as num).toDouble(), (item['height'] as num).toDouble()));
        }).toList();
        return CustomPaint(painter: _GeometryElementPainter(shapes, sourceWidth, sourceHeight));
      } catch (_) { return const SizedBox.shrink(); }
    }
    if (element.type == 'math') {
      return Center(child: Math.tex(element.content, textStyle: TextStyle(fontSize: 19 * scale, color: Colors.black),
        onErrorFallback: (_) => Text(element.content, textDirection: TextDirection.ltr)));
    }
    if (element.type == 'chemistry') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final left = (data['reactants'] as List<dynamic>? ?? const []).map((v) => v as Map<String, dynamic>);
        final right = (data['products'] as List<dynamic>? ?? const []).map((v) => v as Map<String, dynamic>);
        final slash = String.fromCharCode(92);
        final arrow = data['arrow'] == '${slash}rightleftharpoons' ? '⇌' : data['arrow'] == '${slash}longrightarrow' ? '⟶' : '→';
        String part(Map<String, dynamic> value) => '${value['coefficient'] == '1' ? '' : value['coefficient'] ?? ''}${value['formula'] ?? ''}';
        return Center(child: SingleChildScrollView(scrollDirection: Axis.horizontal,
          child: Text('${left.map(part).join(' + ')} $arrow ${right.map(part).join(' + ')}', textDirection: TextDirection.ltr,
            style: TextStyle(fontSize: 17 * scale, color: Colors.black))));
      } catch (_) { return Text(element.content, style: TextStyle(color: Colors.black, fontSize: 10 * scale)); }
    }
    if (element.type == 'matrix') {
      try {
        final data = jsonDecode(element.content) as Map<String, dynamic>;
        final rows = data['rows'] as int, columns = data['columns'] as int;
        final cells = data['cells'] as List<dynamic>;
        return Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('[', style: TextStyle(fontSize: 54 * scale, color: Colors.black)),
          Table(defaultColumnWidth: const IntrinsicColumnWidth(), children: List.generate(rows, (r) => TableRow(
            children: List.generate(columns, (c) => Padding(padding: EdgeInsets.all(4 * scale),
              child: Text(cells[r * columns + c].toString(), textAlign: TextAlign.center, textDirection: TextDirection.ltr,
                style: TextStyle(fontSize: 14 * scale, color: Colors.black))))))),
          Text(']', style: TextStyle(fontSize: 54 * scale, color: Colors.black)),
        ]));
      } catch (_) { return Text(element.content, style: TextStyle(color: Colors.black, fontSize: 10 * scale)); }
    }
    return Text(element.content, textDirection: TextDirection.rtl,
      style: TextStyle(color: Colors.black, fontSize: (element.type == 'question' ? 13 : 12) * scale));
  }

  Future<void> _edit(ExamElement element) async {
    if (['math', 'chemistry', 'matrix', 'geometry'].contains(element.type)) {
      final result = await Navigator.of(context).push<ExamToolResult>(MaterialPageRoute(
        builder: (_) => ExamToolsPage(initialKind: element.type, initialContent: element.content)));
      if (result == null || result.content == null || !mounted) return;
      _setElements(_page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: result.content!)
        : e).toList());
      return;
    }
    final controller = TextEditingController(text: element.content);
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(element.type == 'question' ? AppLocale.text('تحرير السؤال', 'Edit question') : AppLocale.text('تحرير النص', 'Edit text')),
        content: TextField(
          controller: controller, autofocus: true, minLines: 2, maxLines: 6,
          textDirection: AppLocale.languageCode.value == 'en' ? TextDirection.ltr : TextDirection.rtl,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLocale.text('إلغاء', 'Cancel'))),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: Text(AppLocale.text('تطبيق', 'Apply'))),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    _setElements(_page.elements.map((e) => e.id == element.id
      ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: value)
      : e).toList());
  }

  void _move(ExamElement element, Offset delta, double scale) {
    final page = _page;
    final x = (element.x + delta.dx / scale).clamp(0.0, page.width - element.width);
    final y = (element.y + delta.dy / scale).clamp(0.0, page.height - element.height);
    setState(() {
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, isImportedPdf: page.isImportedPdf, elements: page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: x, y: y, width: e.width, height: e.height, content: e.content)
        : e).toList());
      _dirty = true;
    });
  }

  void _addPage() {
    setState(() {
      _pages.add(const ExamPage());
      _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _deletePage() {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocale.text('يجب أن يحتوي الامتحان على صفحة واحدة على الأقل', 'An exam must contain at least one page'))),
      );
      return;
    }
    setState(() {
      _pages.removeAt(_pageIndex);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() { _pageIndex = index; _selectedId = null; });
  }

  void _delete() {
    final id = _selectedId;
    if (id == null) return;
    _setElements(_page.elements.where((e) => e.id != id).toList());
    setState(() => _selectedId = null);
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: AppLocale.languageCode.value == 'en' ? TextDirection.ltr : TextDirection.rtl,
    child: Scaffold(
      backgroundColor: const Color(0xFFF0F1F3),
      appBar: AppBar(
        backgroundColor: Colors.white, foregroundColor: Colors.black87, elevation: 1,
        title: Text(_title.text.isEmpty ? AppLocale.text('امتحان', 'Exam') : _title.text,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
        actions: [
          IconButton(tooltip: 'تصدير PDF', onPressed: () => _exportPdf(), icon: const Icon(Icons.picture_as_pdf, color: Colors.red)),
          IconButton(tooltip: 'طباعة', onPressed: () => _exportPdf(printAfter: true), icon: const Icon(Icons.print_outlined)),
          IconButton(tooltip: AppLocale.text('حفظ', 'Save'), onPressed: _saving ? null : () => _save(),
            icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: Column(children: [
        Container(color: Colors.white, child: Row(children: [
          IconButton(onPressed: _delete, icon: const Icon(Icons.delete_outline)),
          IconButton(onPressed: _editSheetSettings, icon: const Icon(Icons.settings_outlined)),
          IconButton(onPressed: () {
            final selected = _page.elements.where((e) => e.id == _selectedId);
            if (selected.isNotEmpty) _edit(selected.first);
          }, icon: const Icon(Icons.text_format)),
          IconButton(onPressed: _addImage, icon: const Icon(Icons.image_outlined)),
          IconButton(onPressed: _importPdf, tooltip: 'استيراد امتحان PDF من الهاتف', icon: const Icon(Icons.picture_as_pdf_outlined)),
          IconButton(onPressed: _openExamTools, tooltip: 'أدوات الرياضيات والكيمياء والهندسة والمصفوفات', icon: const Icon(Icons.functions)),
          IconButton(onPressed: _addPage, icon: const Icon(Icons.note_add_outlined)),
          IconButton(onPressed: _deletePage, tooltip: 'حذف الصفحة', icon: const Icon(Icons.delete_sweep_outlined)),
          const Spacer(),
          if (_dirty) const Padding(padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text('غير محفوظ', style: TextStyle(color: Colors.deepOrange, fontSize: 11))),
        ])),
        Container(height: 38, color: const Color(0xFFE00000), child: Row(children: [
          for (var index = 0; index < _pages.length; index++)
            Expanded(child: InkWell(
              onTap: () => _selectPage(index),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(
                    color: _pageIndex == index ? Colors.white : Colors.transparent,
                    width: 3,
                  )),
                ),
                child: Text('الورقة ${index + 1}',
                  style: TextStyle(color: Colors.white,
                    fontWeight: _pageIndex == index ? FontWeight.bold : FontWeight.normal)),
              ),
            )),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: _addPage,
            color: Colors.white,
            icon: const Icon(Icons.add),
            tooltip: 'إضافة صفحة',
          ),
        ])),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          final scale = ((constraints.maxWidth - 24) / 595).clamp(0.45, 1.0);
          return SingleChildScrollView(padding: const EdgeInsets.all(12),
            child: Center(child: SizedBox(width: 595 * scale, height: 842 * scale,
              child: RepaintBoundary(
                key: _paperKey,
                child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.black87, width: 1.2),
                  boxShadow: const [BoxShadow(color: Color(0x22000000), blurRadius: 9, offset: Offset(0, 3))]),
                child: Stack(children: [
                  if (!_page.isImportedPdf && _sheetSettings.showWatermark)
                    Positioned.fill(child: IgnorePointer(child: Center(
                      child: Opacity(
                        opacity: _sheetSettings.watermarkOpacity.clamp(0.015, 0.18),
                        child: _sheetSettings.logoPath != null && File(_sheetSettings.logoPath!).existsSync()
                          ? Image.file(File(_sheetSettings.logoPath!),
                              width: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                              height: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2), fit: BoxFit.contain)
                          : Image.asset('assets/images/school_logo.jpg',
                              width: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                              height: 205 * scale * _sheetSettings.watermarkScale.clamp(0.4, 1.2), fit: BoxFit.contain))))),
                  if (!_page.isImportedPdf) Positioned.fill(child: Padding(
                    padding: EdgeInsets.fromLTRB(10 * scale, 8 * scale, 10 * scale, 8 * scale),
                    child: Column(children: [
                      _buildExamHeading(scale),
                      const Spacer(),
                      Container(height: 1.2 * scale, color: Colors.black),
                      Padding(padding: EdgeInsets.only(top: 4 * scale), child: Row(children: [
                        Expanded(child: Text('اسم المعلم: ${_sheetSettings.teacherName}',
                          style: TextStyle(color: Colors.black, fontSize: 8 * scale))),
                        Expanded(child: Text(_pageIndex < _pages.length - 1
                          ? 'للأسئلة بقية في الورقة التالية <<<' : 'انتهت الأسئلة، مع تمنياتنا لكم بالتوفيق',
                          textAlign: TextAlign.end, style: TextStyle(color: const Color(0xFFB32626),
                            fontSize: 8 * scale, fontWeight: FontWeight.bold))),
                      ])),
                    ]),
                  )),
                  for (final element in _page.elements)
                    Positioned(left: element.x * scale, top: element.y * scale,
                      width: element.width * scale, height: element.height * scale,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedId = element.id),
                        onDoubleTap: element.type == 'image' || element.type == 'pdf_background' ? null : () => _edit(element),
                        onPanUpdate: element.type == 'pdf_background' ? null : (details) => _move(element, details.delta, scale),
                        onPanEnd: (_) => _save(quiet: true),
                        child: Container(
                          alignment: Alignment.centerRight, padding: EdgeInsets.all(5 * scale),
                          decoration: BoxDecoration(
                            color: _selectedId == element.id ? const Color(0xFFEAF3FF) : Colors.transparent,
                            border: Border.all(color: _selectedId == element.id ? Colors.blue : Colors.transparent)),
                          child: element.type == 'image'
                            ? Image.file(File(element.content), fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined, color: Colors.red))
                            : _elementContent(element, scale),
                        ),
                      )),
                ]),
              ),
              ),
            )),
          );
        })),
        Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
          child: Row(children: [
            Expanded(child: _tool(Icons.add, 'إنشاء سؤال', () => _add('question'))),
            const SizedBox(width: 6),
            Expanded(child: _tool(Icons.edit_note, 'تعديل الأسئلة', () {
              final selected = _page.elements.where((e) => e.id == _selectedId);
              if (selected.isNotEmpty) _edit(selected.first);
            })),
            const SizedBox(width: 6),
            Expanded(child: _tool(Icons.article_outlined, 'الترويسة', _editSheetSettings)),
          ])),
      ]),
    ),
  );

  Widget _buildExamHeading(double scale) {
    final ink = Colors.black87;
    final small = TextStyle(
      color: ink,
      fontSize: 8.2 * scale,
      height: 1.35,
      fontWeight: FontWeight.w600,
    );
    final logoPath = _sheetSettings.logoPath;
    final logoFile = logoPath == null ? null : File(logoPath);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12 * scale),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1.5 * scale),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 5 * scale),
            child: Text(
              'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF80601F),
                fontSize: 13 * scale,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5 * scale,
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _sheetSettings.headerLines.map((line) => Text(
                    line,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                    style: small,
                  )).toList(),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (logoFile != null && logoFile.existsSync())
                      Image.file(
                        logoFile,
                        width: 66 * scale,
                        height: 48 * scale,
                        fit: BoxFit.contain,
                      )
                    else
                      Image.asset(
                        'assets/images/school_logo.jpg',
                        width: 66 * scale,
                        height: 48 * scale,
                        fit: BoxFit.contain,
                      ),
                    SizedBox(height: 5 * scale),
                    Text(
                      _sheetSettings.examTitle.trim().isEmpty
                          ? 'اختبار مادة ${_subject.text}'
                          : _sheetSettings.examTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: ink,
                        fontSize: 10 * scale,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${_sheetSettings.gradeLabel} ................', style: small),
                    Text('${_sheetSettings.subjectLabel} ${_subject.text}', style: small),
                    Text('${_sheetSettings.dateLabel} .... / .... / ....', style: small),
                    Text(_sheetSettings.examTime, style: small),
                    Text('${_sheetSettings.studentNameLabel} ................', style: small),
                    Text('مدير المدرسة: ${_sheetSettings.managerName}', style: small),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Container(height: 1.2 * scale, color: Colors.black),
          Padding(
        padding: EdgeInsets.only(top: 5 * scale),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            _sheetSettings.instruction,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: ink,
              fontSize: 9 * scale,
              fontWeight: FontWeight.w600,
            ),
          ),
          ),
          ),
        ],
      ),
    );
  }

  Future<void> _editSheetSettings() async {
    final header = TextEditingController(text: _sheetSettings.headerLines.join('\n'));
    final grade = TextEditingController(text: _sheetSettings.gradeLabel);
    final subject = TextEditingController(text: _sheetSettings.subjectLabel);
    final date = TextEditingController(text: _sheetSettings.dateLabel);
    final examTitle = TextEditingController(text: _sheetSettings.examTitle);
    final instruction = TextEditingController(text: _sheetSettings.instruction);
    final examTime = TextEditingController(text: _sheetSettings.examTime);
    final studentNameLabel = TextEditingController(text: _sheetSettings.studentNameLabel);
    final managerName = TextEditingController(text: _sheetSettings.managerName);
    final teacherName = TextEditingController(text: _sheetSettings.teacherName);
    var showWatermark = _sheetSettings.showWatermark;
    var watermarkOpacity = _sheetSettings.watermarkOpacity;
    var watermarkScale = _sheetSettings.watermarkScale;
    final result = await showDialog<ExamSheetSettings>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(AppLocale.text('تنسيق ورقة الامتحان', 'Exam sheet layout')),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: header,
                    minLines: 3,
                    maxLines: 5,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      labelText: AppLocale.text('الترويسة اليمنى (كل سطر منفصل)', 'Right header (one line per row)'),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(controller: grade, decoration: InputDecoration(labelText: AppLocale.text('حقل الصف', 'Grade field'))),
                  TextField(controller: subject, decoration: InputDecoration(labelText: AppLocale.text('حقل المادة', 'Subject field'))),
                  TextField(controller: date, decoration: InputDecoration(labelText: AppLocale.text('حقل التاريخ', 'Date field'))),
                  const SizedBox(height: 10),
                  TextField(
                    controller: examTitle,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('عنوان الاختبار', 'Exam heading')),
                  ),
                  TextField(
                    controller: instruction,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('تعليمات الإجابة', 'Answer instructions')),
                  ),
                  TextField(
                    controller: examTime,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('زمن الاختبار', 'Exam duration')),
                  ),
                  TextField(
                    controller: studentNameLabel,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('تسمية حقل الطالب', 'Student name label')),
                  ),
                  TextField(
                    controller: managerName,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('مدير المدرسة', 'School principal')),
                  ),
                  TextField(
                    controller: teacherName,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('اسم المعلم', 'Teacher name')),
                  ),
                  const SizedBox(height: 18),
                  const Divider(),
                  StatefulBuilder(
                    builder: (context, setWatermarkState) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(AppLocale.text('إظهار العلامة المائية', 'Show watermark')),
                          value: showWatermark,
                          onChanged: (value) => setWatermarkState(() => showWatermark = value),
                        ),
                        Text(AppLocale.text('شفافية العلامة المائية', 'Watermark opacity')),
                        Slider(
                          value: watermarkOpacity.clamp(0.01, 0.30),
                          min: 0.01,
                          max: 0.30,
                          divisions: 29,
                          label: '${(watermarkOpacity * 100).round()}%',
                          onChanged: showWatermark
                              ? (value) => setWatermarkState(() => watermarkOpacity = value)
                              : null,
                        ),
                        Text(AppLocale.text('حجم العلامة المائية', 'Watermark size')),
                        Slider(
                          value: watermarkScale.clamp(0.4, 1.5),
                          min: 0.4,
                          max: 1.5,
                          divisions: 22,
                          label: '${(watermarkScale * 100).round()}%',
                          onChanged: showWatermark
                              ? (value) => setWatermarkState(() => watermarkScale = value)
                              : null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: _pickExamLogo,
              child: Text(AppLocale.text('استبدال الشعار', 'Replace logo')),
            ),
            TextButton(
              onPressed: _restoreDefaultLogo,
              child: Text(AppLocale.text('استعادة الافتراضي', 'Restore default')),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(AppLocale.text('إلغاء', 'Cancel')),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                ExamSheetSettings(
                  headerLines: header.text.split('\n').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                  gradeLabel: grade.text,
                  subjectLabel: subject.text,
                  dateLabel: date.text,
                  examTitle: examTitle.text,
                  instruction: instruction.text,
                  examTime: examTime.text,
                  studentNameLabel: studentNameLabel.text,
                  managerName: managerName.text,
                  teacherName: teacherName.text,
                  logoPath: _sheetSettings.logoPath,
                  showWatermark: showWatermark,
                  watermarkOpacity: watermarkOpacity,
                  watermarkScale: watermarkScale,
                ),
              ),
              child: Text(AppLocale.text('حفظ التعديلات', 'Save changes')),
            ),
          ],
        ),
      ),
    );
    header.dispose();
    grade.dispose();
    subject.dispose();
    date.dispose();
    examTitle.dispose();
    instruction.dispose();
    examTime.dispose();
    studentNameLabel.dispose();
    managerName.dispose();
    teacherName.dispose();
    if (result == null || !mounted) return;
    setState(() {
      _sheetSettings = result;
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Widget _tool(IconData icon, String label, VoidCallback action) =>
    OutlinedButton.icon(onPressed: action, icon: Icon(icon, size: 18), label: Text(label));
}

 
class _OcrRegion {
  const _OcrRegion({required this.top, required this.bottom, required this.image});
  final int top;
  final int bottom;
  final img.Image image;
}

class _GeometryShape {
  const _GeometryShape(this.kind, this.rect);
  final String kind;
  final Rect rect;
}

class _GeometryElementPainter extends CustomPainter {
  const _GeometryElementPainter(this.shapes, this.sourceWidth, this.sourceHeight);
  final List<_GeometryShape> shapes;
  final double sourceWidth, sourceHeight;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / sourceWidth, size.height / sourceHeight);
    final pen = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 2.2;
    for (final shape in shapes) {
      final r = shape.rect;
      switch (shape.kind) {
        case 'line': canvas.drawLine(r.topLeft, r.bottomRight, pen); break;
        case 'circle': canvas.drawOval(r, pen); break;
        case 'triangle':
          final path = Path()..moveTo(r.center.dx, r.top)..lineTo(r.right, r.bottom)..lineTo(r.left, r.bottom)..close();
          canvas.drawPath(path, pen); break;
        default: canvas.drawRect(r, pen);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GeometryElementPainter old) => true;
}
