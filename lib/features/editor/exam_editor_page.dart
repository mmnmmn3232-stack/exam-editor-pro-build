import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:pdfx/pdfx.dart' as pdfx;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;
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
import 'exam_management_pages.dart';
import '../../widgets/exam_paper_template.dart';
import '../../widgets/exam_grade_grid.dart';
import 'question_layout.dart';
import 'question_side_panels.dart';
import 'math_symbol_picker.dart';
import 'question_template_picker.dart';
import 'canvas/canvas_viewport_controller.dart';
import 'canvas/page_canvas.dart';

class ExamEditorPage extends StatefulWidget {
  const ExamEditorPage({super.key, required this.document, this.startWithPdfImport = false});
  final ExamDocument document;
  final bool startWithPdfImport;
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
  late String _examLanguage;
  int _pageIndex = 0;
  ExamPage get _page => _pages[_pageIndex];
  bool _saving = false;
  bool _saveQueued = false;
  bool _dirty = false;
  final GlobalKey _paperKey = GlobalKey();
  String? _canvasSelectedElementId;
  late final CanvasViewportController _canvasViewportController;
  CanvasInteractionMode _canvasInteractionMode = CanvasInteractionMode.select;
  final Map<String, Rect> _canvasPreviewRects = <String, Rect>{};

  Rect _canvasRect(ExamElement element) =>
      _canvasPreviewRects[element.id] ??
      Rect.fromLTWH(element.x, element.y, element.width, element.height);

  void _previewCanvasTransform(String id, Rect rect) {
    if (!mounted) return;
    setState(() => _canvasPreviewRects[id] = rect);
  }

  void _commitCanvasTransform(String id, Rect rect) {
    final updated = _page.elements.map((element) {
      if (element.id != id) return element;
      return ExamElement(
        id: element.id,
        type: element.type,
        x: rect.left,
        y: rect.top,
        width: rect.width,
        height: rect.height,
        content: element.content,
        fontSize: element.fontSize,
        isBold: element.isBold,
        isItalic: element.isItalic,
        textAlignment: element.textAlignment,
        sideLabelRight: element.sideLabelRight,
        sideLabelLeft: element.sideLabelLeft,
        questionGroupId: element.questionGroupId,
        segmentIndex: element.segmentIndex,
        segmentCount: element.segmentCount,
      );
    }).toList();
    _canvasPreviewRects.remove(id);
    _setElements(updated);
  }


  @override
  void initState() {
    super.initState();
    _canvasViewportController = CanvasViewportController();
    _title = TextEditingController(text: widget.document.title)..addListener(_changed);
    _subject = TextEditingController(text: widget.document.subject)..addListener(_changed);
    _titleFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _subjectFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _pages = List<ExamPage>.of(widget.document.pages);
    _sheetSettings = widget.document.sheetSettings;
    _examLanguage = widget.document.examLanguage;
    _migrateLegacyQuestionGrades();
    if (widget.startWithPdfImport) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _importPdf(replaceCurrentPage: true);
      });
    }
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
    _canvasViewportController.dispose();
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
    examLanguage: _examLanguage,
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
          semester: _sheetSettings.semester,
          academicYear: _sheetSettings.academicYear,
          instruction: _sheetSettings.instruction,
          examTime: _sheetSettings.examTime,
          gradeQuestionTitle: _sheetSettings.gradeQuestionTitle,
          gradeTotalTitle: _sheetSettings.gradeTotalTitle,
          gradeQuestionMarkTitle: _sheetSettings.gradeQuestionMarkTitle,
          gradeObtainedMarkTitle: _sheetSettings.gradeObtainedMarkTitle,
          questionGrades: _sheetSettings.questionGrades,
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
        semester: _sheetSettings.semester,
        academicYear: _sheetSettings.academicYear,
        instruction: _sheetSettings.instruction,
        examTime: _sheetSettings.examTime,
          gradeQuestionTitle: _sheetSettings.gradeQuestionTitle,
          gradeTotalTitle: _sheetSettings.gradeTotalTitle,
          gradeQuestionMarkTitle: _sheetSettings.gradeQuestionMarkTitle,
          gradeObtainedMarkTitle: _sheetSettings.gradeObtainedMarkTitle,
        questionGrades: _sheetSettings.questionGrades,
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

  Future<String> _buildEmbeddedProjectPayload() async {
    final documentMap = _document().toMap();
    final documentJson = jsonDecode(documentMap['document_json']! as String)
        as Map<String, dynamic>;
    final assets = <String, String>{};
    final pages = documentJson['pages'] as List<dynamic>? ?? const [];
    for (final rawPage in pages) {
      final page = rawPage as Map<String, dynamic>;
      final elements = page['elements'] as List<dynamic>? ?? const [];
      for (final rawElement in elements) {
        final element = rawElement as Map<String, dynamic>;
        final type = element['type']?.toString();
        final path = element['content']?.toString() ?? '';
        if ((type == 'image' || type == 'pdf_background') &&
            path.isNotEmpty && !assets.containsKey(path)) {
          final file = File(path);
          if (await file.exists()) {
            assets[path] = base64Encode(await file.readAsBytes());
          }
        }
      }
    }
    // A custom school logo is stored in sheet_settings rather than as a
    // page element, so it must be embedded separately for portable recovery.
    final logoPath = _sheetSettings.logoPath;
    if (logoPath != null && logoPath.isNotEmpty && !assets.containsKey(logoPath)) {
      final logoFile = File(logoPath);
      if (await logoFile.exists()) {
        assets[logoPath] = base64Encode(await logoFile.readAsBytes());
      }
    }
    return jsonEncode({
      'format': 'exam-editor-project',
      'version': 1,
      'document': documentMap,
      'assets': assets,
    });
  }

  Future<ExamDocument?> _restoreEmbeddedProject(List<int> pdfBytes) async {
    final sourceDocument = sfpdf.PdfDocument(inputBytes: pdfBytes);
    try {
      for (var index = 0; index < sourceDocument.attachments.count; index++) {
        final attachment = sourceDocument.attachments[index];
        if (attachment.fileName != 'exam_editor_project.json') continue;
        final payload = jsonDecode(utf8.decode(attachment.data))
            as Map<String, dynamic>;
        if (payload['format'] != 'exam-editor-project' ||
            payload['version'] != 1) {
          continue;
        }

        final documentMap = Map<String, Object?>.from(
          payload['document'] as Map,
        );
        final documentJson = jsonDecode(
          documentMap['document_json']! as String,
        ) as Map<String, dynamic>;
        final assets = Map<String, dynamic>.from(
          payload['assets'] as Map? ?? const {},
        );
        final root = await getApplicationDocumentsDirectory();
        final assetRoot = Directory(p.join(
          root.path,
          'ProfessionalExamEditor',
          'RestoredAssets',
          _uuid.v4(),
        ));
        await assetRoot.create(recursive: true);

        final pages = documentJson['pages'] as List<dynamic>? ?? const [];
        for (final rawPage in pages) {
          final page = rawPage as Map<String, dynamic>;
          final elements = page['elements'] as List<dynamic>? ?? const [];
          for (final rawElement in elements) {
            final element = rawElement as Map<String, dynamic>;
            final oldPath = element['content']?.toString() ?? '';
            final encoded = assets[oldPath];
            if (encoded is String &&
                (element['type'] == 'image' ||
                 element['type'] == 'pdf_background')) {
              final extension = p.extension(oldPath).isEmpty
                  ? '.bin'
                  : p.extension(oldPath);
              final restoredFile = File(p.join(
                assetRoot.path,
                '${_uuid.v4()}$extension',
              ));
              await restoredFile.writeAsBytes(
                base64Decode(encoded),
                flush: true,
              );
              element['content'] = restoredFile.path;
            }
          }
        }

        // Restore the custom logo path as well; it lives in sheet_settings,
        // not in the page element list.
        final sheetSettings = documentJson['sheet_settings'] as Map<String, dynamic>?;
        final oldLogoPath = sheetSettings?['logo_path']?.toString();
        final encodedLogo = oldLogoPath == null ? null : assets[oldLogoPath];
        if (sheetSettings != null &&
            oldLogoPath != null &&
            encodedLogo is String) {
          final extension = p.extension(oldLogoPath).isEmpty
              ? '.img'
              : p.extension(oldLogoPath);
          final restoredLogo = File(p.join(
            assetRoot.path,
            'school_logo_${_uuid.v4()}$extension',
          ));
          await restoredLogo.writeAsBytes(base64Decode(encodedLogo), flush: true);
          sheetSettings['logo_path'] = restoredLogo.path;
        }

        documentMap['document_json'] = jsonEncode(documentJson);
        return ExamDocument.fromMap(documentMap);
      }
      return null;
    } finally {
      sourceDocument.dispose();
    }
  }

  Future<void> _exportPdf({bool printAfter = false}) async {
    if (_saving) return;
    final originalPage = _pageIndex;
    final pdf = pw.Document();
    try {
      for (var index = 0; index < _pages.length; index++) {
        if (!mounted) return;
        if (_pageIndex != index) {
          setState(() { _pageIndex = index; });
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
      final visualBytes = await pdf.save();
      final projectPayload = await _buildEmbeddedProjectPayload();
      final portablePdf = sfpdf.PdfDocument(inputBytes: visualBytes);
      late final List<int> bytes;
      try {
        portablePdf.attachments.add(sfpdf.PdfAttachment(
          'exam_editor_project.json',
          utf8.encode(projectPayload),
          description: 'Editable exam project data for Exam Editor',
          mimeType: 'application/json',
        ));
        bytes = await portablePdf.save();
      } finally {
        portablePdf.dispose();
      }
      final root = await getApplicationDocumentsDirectory();
      final folder = Directory(p.join(root.path, 'ProfessionalExamEditor', 'Exports'));
      await folder.create(recursive: true);
      final file = File(p.join(folder.path, 'exam_${DateTime.now().millisecondsSinceEpoch}.pdf'));
      await file.writeAsBytes(bytes, flush: true);
      if (!mounted) return;
      if (printAfter) {
        await Printing.layoutPdf(onLayout: (_) async => Uint8List.fromList(bytes), name: 'exam.pdf');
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
      _canvasPreviewRects.clear();
      _dirty = true;
    });
    _save(quiet: true);
  }

  Future<void> _add(String type) async {
    final question = type == 'question';
    final previousQuestions = _page.elements.where((item) => item.type == 'question').toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    final nextY = previousQuestions.isEmpty ? _questionStartY
        : previousQuestions.last.y + previousQuestions.last.height + _questionGap;
    final element = ExamElement(
      id: _uuid.v4(), type: type, x: question ? 58 : 42,
      y: question ? nextY : _questionStartY + _page.elements.length * 62.0,
      width: question ? _questionWidth : 500, height: question ? 54 : 42,
      fontSize: question ? 18 : null,
      textAlignment: question && _examLanguage == 'en' ? 'left' : 'right',
      content: '',
    );
    if (question) {
      // Do not persist an empty placeholder. _edit performs the complete
      // three-page reflow and commits only after capacity validation.
      await _edit(element);
    } else {
      _setElements([..._page.elements, element]);
      await _edit(element);
    }
  }


  Future<void> _importPdf({bool replaceCurrentPage = false}) async {
    try {
      final picked = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: false,
      );
      if (picked == null || picked.files.single.path == null || !mounted) return;

      final source = File(picked.files.single.path!);
      final root = await getApplicationDocumentsDirectory();
      final importRoot = Directory(p.join(root.path, 'ProfessionalExamEditor', 'ImportedPdf'));
      final originals = Directory(p.join(importRoot.path, 'Originals'));
      final pageImages = Directory(p.join(importRoot.path, 'PageImages'));
      await originals.create(recursive: true);
      await pageImages.create(recursive: true);

      // Keep an app-owned copy of the original PDF for traceability and recovery.
      final storedPdf = File(p.join(originals.path, '${_uuid.v4()}.pdf'));
      await source.copy(storedPdf.path);
      final pdfBytes = await storedPdf.readAsBytes();

      // PDFs exported by this editor carry a portable editable project payload.
      // Restore that model and its embedded image assets before attempting
      // generic third-party PDF extraction.
      final embeddedProject = await _restoreEmbeddedProject(pdfBytes);
      if (embeddedProject != null) {
        if (embeddedProject.pages.length > 3) {
          throw StateError('الحد الأقصى للاستيراد هو ثلاث صفحات.');
        }
        if (!mounted) return;
        setState(() {
          _pages = List<ExamPage>.of(embeddedProject.pages);
          _title.text = embeddedProject.title;
          _subject.text = embeddedProject.subject;
          _sheetSettings = embeddedProject.sheetSettings;
          _examLanguage = embeddedProject.examLanguage;
          _pageIndex = 0;
          
          _dirty = true;
        });
        await _save(quiet: true);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تمت استعادة مشروع الامتحان وعناصره من ملف PDF.')),
          );
        }
        return;
      }

      final textDocument = sfpdf.PdfDocument(inputBytes: pdfBytes);
      final renderedDocument = await pdfx.PdfDocument.openFile(storedPdf.path);
      final availablePageSlots = replaceCurrentPage ? 3 : 3 - _pages.length;
      if (renderedDocument.pagesCount > availablePageSlots) {
        await renderedDocument.close();
        textDocument.dispose();
        throw StateError('لا يمكن استيراد هذا الملف؛ الحد الأقصى للامتحان ثلاث صفحات، والمتاح حاليًا $availablePageSlots.');
      }
      final importedPages = <ExamPage>[];
      var pagesWithText = 0;
      var pagesWithoutText = 0;

      try {
        for (var pageIndex = 0; pageIndex < renderedDocument.pagesCount; pageIndex++) {
          final page = await renderedDocument.getPage(pageIndex + 1);
          try {
            final extractedLines = sfpdf.PdfTextExtractor(textDocument)
                .extractTextLines(
              startPageIndex: pageIndex,
              endPageIndex: pageIndex,
            );
            final scaleX = 595.0 / page.width;
            final scaleY = 842.0 / page.height;
            final elements = <ExamElement>[];
            final textBounds = <Rect>[];

            for (final line in extractedLines) {
              final value = line.text.trim();
              if (value.isEmpty) continue;
              final bounds = line.bounds;
              textBounds.add(bounds);
              final x = (bounds.left * scaleX).clamp(0.0, 594.0).toDouble();
              final y = (bounds.top * scaleY).clamp(0.0, 840.0).toDouble();
              final width = (bounds.width * scaleX)
                  .clamp(8.0, 595.0 - x)
                  .toDouble();
              final height = (bounds.height * scaleY)
                  .clamp(12.0, 100.0)
                  .toDouble();

              elements.add(ExamElement(
                id: _uuid.v4(),
                type: 'text',
                x: x,
                y: y,
                width: width,
                height: height,
                content: value,
                fontSize: (bounds.height * scaleY * 0.82).clamp(7.0, 28.0).toDouble(),
              ));
            }

            if (elements.isEmpty) {
              pagesWithoutText++;
            }

            // Every PDF page is retained. Pages without extractable text remain
            // as a complete visual background; no OCR is attempted.
            // For text-bearing pages, mask extracted text and restore it as
            // independent editable elements above the original artwork.
            final renderWidth = (page.width * 2).round();
            final renderHeight = (page.height * 2).round();
            final rendered = await page.render(
              width: renderWidth.toDouble(),
              height: renderHeight.toDouble(),
              format: pdfx.PdfPageImageFormat.png,
            );
            if (rendered == null) {
              throw StateError('تعذر تصوير الصفحة ${pageIndex + 1}؛ أُلغي الاستيراد لحماية محتوى الملف.');
            }
            {
              final codec = await ui.instantiateImageCodec(rendered.bytes);
              final frame = await codec.getNextFrame();
              final sourceImage = frame.image;
              final recorder = ui.PictureRecorder();
              final canvas = Canvas(recorder);
              canvas.drawImageRect(
                sourceImage,
                Rect.fromLTWH(0, 0, sourceImage.width.toDouble(), sourceImage.height.toDouble()),
                Rect.fromLTWH(0, 0, renderWidth.toDouble(), renderHeight.toDouble()),
                Paint(),
              );
              final mask = Paint()..color = Colors.white;
              for (final bounds in textBounds) {
                final rect = Rect.fromLTRB(
                  (bounds.left * 2 - 1).clamp(0.0, renderWidth.toDouble()).toDouble(),
                  (bounds.top * 2 - 0.5).clamp(0.0, renderHeight.toDouble()).toDouble(),
                  (bounds.right * 2 + 1).clamp(0.0, renderWidth.toDouble()).toDouble(),
                  (bounds.bottom * 2 + 0.5).clamp(0.0, renderHeight.toDouble()).toDouble(),
                );
                canvas.drawRect(rect, mask);
              }
              final picture = recorder.endRecording();
              final composed = await picture.toImage(renderWidth, renderHeight);
              final pngData = await composed.toByteData(format: ui.ImageByteFormat.png);
              sourceImage.dispose();
              composed.dispose();
              codec.dispose();
              if (pngData != null) {
                final backgroundFile = File(p.join(pageImages.path, '${_uuid.v4()}.png'));
                await backgroundFile.writeAsBytes(
                  pngData.buffer.asUint8List(),
                  flush: true,
                );
                elements.insert(0, ExamElement(
                  id: _uuid.v4(),
                  type: 'pdf_background',
                  x: 0,
                  y: 0,
                  width: 595,
                  height: 842,
                  content: backgroundFile.path,
                ));
              }
            }

            if (elements.any((element) => element.type == 'text')) {
              pagesWithText++;
            }
            importedPages.add(ExamPage(
              width: 595,
              height: 842,
              isImportedPdf: true,
              elements: elements,
            ));
          } finally {
            await page.close();
          }
        }
      } finally {
        textDocument.dispose();
        await renderedDocument.close();
      }

      if (!mounted) return;
      if (importedPages.length != renderedDocument.pagesCount) {
        throw StateError('لم يتم الاحتفاظ بجميع صفحات PDF؛ أُلغي الاستيراد لتجنب فقد المحتوى.');
      }

      setState(() {
        if (replaceCurrentPage) {
          _pages = importedPages;
          _pageIndex = 0;
        } else {
          _pages.insertAll(_pageIndex + 1, importedPages);
          _pageIndex++;
        }
        
        _dirty = true;
      });
      await _save(quiet: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'تم استيراد جميع الصفحات وعددها ${importedPages.length}. '
              'الصفحات ذات النص الرقمي: $pagesWithText، '
              'والصفحات المحفوظة كخلفية دون OCR: $pagesWithoutText.',
            ),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر استيراد ملف PDF: $error')),
      );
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
    final alignment = element.textAlignment == 'center' ? TextAlign.center
        : element.textAlignment == 'left' ||
            (element.type == 'question' && _examLanguage == 'en')
            ? TextAlign.left : TextAlign.right;
    final style = TextStyle(color: Colors.black,
      fontSize: (element.fontSize ?? (element.type == 'question' ? 15 : 12)) * scale,
      fontWeight: element.isBold ? FontWeight.w800 : FontWeight.normal,
      fontStyle: element.isItalic ? FontStyle.italic : FontStyle.normal,
      height: element.type == 'question' ? 1.45 : 1.2);
    if (element.type == 'question') {
      // The paired cyan capsules are painted independently at page level.
      // Keep the question text in the clear central column between them.
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 14 * scale),
        child: SizedBox(
          width: double.infinity,
          child: Text(
            element.content,
            textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
            textAlign: alignment,
            style: style,
          ),
        ),
      );
    }
    return Text(element.content, textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
      textAlign: alignment, style: style);
  }

  // Questions begin immediately below the measured lower instruction strip
  // and stop before the measured footer band.
  static const double _questionStartY = 265.5;
  static const double _questionBottomY = 770.737;
  static const double _questionGap = 18.0;
  static const double _questionWidth = 475.0;

  double _measureQuestionHeight(String value, double fontSize, {
    required bool isBold, required bool isItalic,
    required String questionNumberLabel,
    String sideLabelRight = '', String sideLabelLeft = '',
  }) {
    final textDirection = _examLanguage == 'en'
        ? TextDirection.ltr : TextDirection.rtl;
    final contentHeight = QuestionLayout.measureHeight(
      value,
      fontSize,
      maxWidth: _questionWidth - 34,
      isBold: isBold,
      isItalic: isItalic,
      textDirection: textDirection,
      textAlign: _examLanguage == 'en' ? TextAlign.left : TextAlign.right,
    );
    final rightHeight = QuestionLayout.measureVerticalLabelHeight(
      sideLabelRight, textDirection: textDirection);
    final leftHeight = QuestionLayout.measureVerticalLabelHeight(
      sideLabelLeft, textDirection: textDirection);
    final numberHeight = QuestionLayout.measureVerticalLabelHeight(
      questionNumberLabel, textDirection: textDirection);
    final sideHeight = [rightHeight, leftHeight, numberHeight]
        .reduce((a, b) => a > b ? a : b);
    return contentHeight > sideHeight ? contentHeight : sideHeight;
  }

  /// Keeps each logical question intact on a single A4 page.
  /// Questions keep their complete text; height is measured without a line cap.
  List<ExamElement> _buildQuestionSegments({
    required String groupId,
    required String content,
    required double fontSize,
    required bool isBold,
    required bool isItalic,
    required String alignment,
    required String questionNumberLabel,
    String sideLabelRight = '', String sideLabelLeft = '',
  }) {
    final height = _measureQuestionHeight(content, fontSize,
      isBold: isBold, isItalic: isItalic,
      questionNumberLabel: questionNumberLabel,
      sideLabelRight: sideLabelRight, sideLabelLeft: sideLabelLeft);
    final maxHeight = _questionBottomY - _questionStartY - 8;
    if (height > maxHeight) {
      throw StateError('نص السؤال أطول من المساحة المتاحة في صفحة واحدة؛ اختصر السؤال أو قلّل حجم الخط.');
    }
    return [ExamElement(
      id: _uuid.v4(), type: 'question', x: 58, y: _questionStartY,
      width: _questionWidth, height: height,
      content: content, fontSize: fontSize, isBold: isBold,
      isItalic: isItalic, textAlignment: alignment,
      sideLabelRight: sideLabelRight, sideLabelLeft: sideLabelLeft,
      questionGroupId: groupId, segmentIndex: 0, segmentCount: 1,
    )];
  }

  List<ExamElement> _logicalQuestions() {
    final questions = <ExamElement>[];
    for (final page in _pages) {
      final pageQuestions = page.elements
          .where((element) => element.type == 'question').toList()
        ..sort((a, b) => a.y.compareTo(b.y));
      questions.addAll(pageQuestions);
    }
    return QuestionSidePanelsPainter.logicalQuestions(questions);
  }

  String _logicalQuestionId(ExamElement question) =>
      question.questionGroupId ?? question.id;

  List<ExamElement> _logicalQuestionsOnPage(int pageIndex) =>
      QuestionSidePanelsPainter.logicalGroupsOnPage(
        _pages[pageIndex].elements
            .where((element) => element.type == 'question')
            .toList(),
      );

  List<String> _questionIdsForPage(int pageIndex) {
    final seen = <String>{};
    for (var index = 0; index < pageIndex; index++) {
      for (final question in _logicalQuestionsOnPage(index)) {
        seen.add(_logicalQuestionId(question));
      }
    }
    return _logicalQuestionsOnPage(pageIndex)
        .map(_logicalQuestionId)
        .where((id) => seen.add(id))
        .toList();
  }

  List<int> _questionOrdinalsForPage(int pageIndex) {
    final seen = <String>{};
    for (var index = 0; index < pageIndex; index++) {
      for (final question in _logicalQuestionsOnPage(index)) {
        seen.add(_logicalQuestionId(question));
      }
    }
    final precedingCount = seen.length;
    return List<int>.generate(
      _questionIdsForPage(pageIndex).length,
      (index) => precedingCount + index + 1,
    );
  }

  String? _normalizeIntegerGrade(String raw) {
    const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    final normalized = raw.trim().replaceAllMapped(
      RegExp('[٠-٩]'),
      (match) => arabicDigits.indexOf(match.group(0)!).toString(),
    );
    return RegExp(r'^\d+

  void _migrateLegacyQuestionGrades() {
    final legacyGrades = _sheetSettings.questionGrades;
    final questions = _logicalQuestions();
    final gradeTextById = <String, String>{
      for (final question in questions)
        if (_normalizeIntegerGrade(question.sideLabelLeft) != null)
          _logicalQuestionId(question):
              _normalizeIntegerGrade(question.sideLabelLeft)!,
    };

    for (var index = 0;
        index < questions.length && index < legacyGrades.length;
        index++) {
      final grade = legacyGrades[index];
      if (grade != null) {
        gradeTextById.putIfAbsent(
          _logicalQuestionId(questions[index]),
          () => grade.toString(),
        );
      }
    }

    final firstElementById = <String, ExamElement>{};
    for (final page in _pages) {
      for (final element in page.elements) {
        if (element.type != 'question') continue;
        final id = element.questionGroupId ?? element.id;
        final current = firstElementById[id];
        if (current == null || element.segmentIndex < current.segmentIndex) {
          firstElementById[id] = element;
        }
      }
    }

    var changed = false;
    _pages = _pages.map((page) {
      final elements = page.elements.map((element) {
        if (element.type != 'question') return element;
        final id = element.questionGroupId ?? element.id;
        final isFirstSegment = firstElementById[id]?.id == element.id;
        final nextGrade = isFirstSegment ? gradeTextById[id] ?? '' : '';
        if (nextGrade == element.sideLabelLeft) return element;
        changed = true;
        return ExamElement(
          id: element.id,
          type: element.type,
          x: element.x,
          y: element.y,
          width: element.width,
          height: element.height,
          content: element.content,
          fontSize: element.fontSize,
          isBold: element.isBold,
          isItalic: element.isItalic,
          textAlignment: element.textAlignment,
          sideLabelRight: element.sideLabelRight,
          sideLabelLeft: nextGrade,
          questionGroupId: element.questionGroupId,
          segmentIndex: element.segmentIndex,
          segmentCount: element.segmentCount,
        );
      }).toList();
      return ExamPage(
        width: page.width,
        height: page.height,
        isImportedPdf: page.isImportedPdf,
        elements: elements,
      );
    }).toList();

    if (legacyGrades.isNotEmpty) {
      // Retain any legacy tail that has no corresponding logical question yet.
      // Never discard an old grade merely because the current document has
      // fewer questions than the legacy positional array.
      final remainingLegacy = legacyGrades.skip(questions.length).toList();
      _sheetSettings = _sheetSettings.copyWithQuestionGrades(remainingLegacy);
      changed = true;
    }
    if (!changed) return;

    _dirty = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _save(quiet: true);
    });
  }

  Future<void> _edit(ExamElement element) async {
    final groupId = element.questionGroupId ?? element.id;
    final existingParts = _pages.expand((page) => page.elements)
        .where((item) => item.type == 'question' &&
          (item.questionGroupId ?? item.id) == groupId).toList()
      ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
    final source = existingParts.isEmpty ? element : existingParts.first;
    final initialText = existingParts.isEmpty
        ? element.content : existingParts.map((part) => part.content).join();
    final previousCanvasMode = _canvasInteractionMode;
    setState(() => _canvasInteractionMode = CanvasInteractionMode.textEditing);
    final result = await Navigator.of(context).push<_QuestionEditResult>(
      MaterialPageRoute(builder: (_) => _QuestionEditorPage(
        initialText: initialText,
        initialFontSize: source.fontSize ?? 15,
        initialBold: source.isBold,
        initialItalic: source.isItalic,
        initialAlignment: source.textAlignment,
        initialSideLabelLeft: source.sideLabelLeft,
        isEnglish: _examLanguage == 'en',
        title: 'تحرير السؤال',
      )),
    );
    if (!mounted) return;
    setState(() => _canvasInteractionMode = previousCanvasMode);
    if (result == null) return;

    final allGroups = _logicalQuestions();
    final orderedGroups = <ExamElement>[];
    var inserted = false;
    for (final question in allGroups) {
      if ((question.questionGroupId ?? question.id) == groupId) {
        orderedGroups.add(ExamElement(
          id: groupId, type: 'question', x: 58, y: question.y,
          width: _questionWidth, height: 0, content: result.text,
          fontSize: result.fontSize, isBold: result.isBold,
          isItalic: result.isItalic, textAlignment: result.textAlignment,
          sideLabelLeft: result.sideLabelLeft,
          questionGroupId: groupId,
        ));
        inserted = true;
      } else {
        orderedGroups.add(question);
      }
    }
    if (!inserted) {
      orderedGroups.add(ExamElement(
        id: groupId, type: 'question', x: 58, y: _questionStartY,
        width: _questionWidth, height: 0, content: result.text,
        fontSize: result.fontSize, isBold: result.isBold,
        isItalic: result.isItalic, textAlignment: result.textAlignment,
        questionGroupId: groupId,
      ));
    }

    // Reflow all logical questions in reading order across the three A4 pages.
    final rebuilt = List<List<ExamElement>>.generate(
      _pages.length, (index) => _pages[index].elements
          .where((item) => item.type != 'question').toList());
    var pageIndex = 0;
    var cursorY = _questionStartY;
    var questionsOnPage = 0;
    for (var questionIndex = 0; questionIndex < orderedGroups.length; questionIndex++) {
      final question = orderedGroups[questionIndex];
      final ordinalLabel = QuestionSidePanelsPainter.questionNumberLabel(
        questionIndex + 1, isEnglish: _examLanguage == 'en');
      List<ExamElement> segments;
      try {
        segments = _buildQuestionSegments(
          groupId: question.questionGroupId ?? question.id,
          content: question.content,
          fontSize: question.fontSize ?? 15,
          isBold: question.isBold, isItalic: question.isItalic,
          alignment: question.textAlignment,
          questionNumberLabel: ordinalLabel,
          sideLabelLeft: question.sideLabelLeft,
        );
      } on StateError catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message)),
        );
        return;
      }
      for (final segment in segments) {
        // The score grid has seven question slots plus the overall-total slot.
        // Seven is a page capacity ceiling, not a fixed allocation: shorter
        // pages keep their unused slots blank.
        if ((questionsOnPage >= ExamGradeGridLayout.maxQuestionSlotsPerPage ||
             cursorY + segment.height > _questionBottomY) &&
            cursorY > _questionStartY) {
          pageIndex++;
          cursorY = _questionStartY;
          questionsOnPage = 0;
        }
        if (pageIndex >= rebuilt.length) {
          if (pageIndex >= 3) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تجاوزت الأسئلة مساحة الصفحات الثلاث؛ لم يُحفظ التعديل ولم يُحذف أي محتوى.')),
            );
            return;
          }
          rebuilt.add(<ExamElement>[]);
        }
        rebuilt[pageIndex].add(ExamElement(
          id: segment.id, type: segment.type, x: segment.x, y: cursorY,
          width: segment.width, height: segment.height, content: segment.content,
          fontSize: segment.fontSize, isBold: segment.isBold,
          isItalic: segment.isItalic, textAlignment: segment.textAlignment,
          sideLabelRight: segment.sideLabelRight,
          sideLabelLeft: segment.segmentIndex == 0 ? segment.sideLabelLeft : '',
          questionGroupId: segment.questionGroupId,
          segmentIndex: segment.segmentIndex, segmentCount: segment.segmentCount,
        ));
        cursorY += segment.height + _questionGap;
        questionsOnPage++;
      }
    }
    setState(() {
      _pages = List.generate(rebuilt.length, (index) {
        final old = index < _pages.length ? _pages[index] : const ExamPage();
        return ExamPage(width: old.width, height: old.height,
          isImportedPdf: old.isImportedPdf, elements: rebuilt[index]);
      });
      _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Future<void> _manageQuestions() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamQuestionsPage(
        questions: _logicalQuestions(),
        onEdit: (question) => _edit(question),
        onDelete: (question) {
          final groupId = question.questionGroupId ?? question.id;
          setState(() {
            _pages = _pages.map((page) => ExamPage(
              width: page.width, height: page.height,
              isImportedPdf: page.isImportedPdf,
              elements: page.elements.where((element) =>
                element.type != 'question' ||
                (element.questionGroupId ?? element.id) != groupId).toList(),
            )).toList();
            _dirty = true;
          });
          _save(quiet: true);
        },
        onAdd: () => _add('question'),
      ),
    ));
    if (mounted) setState(() {});
  }

  void _addPage() {
    if (_pages.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الحد الأقصى للامتحان ثلاث صفحات.')),
      );
      return;
    }
    setState(() {
      _pages.add(const ExamPage());
      _pageIndex = _pages.length - 1;
      
      _dirty = true;
    });
    _save(quiet: true);
  }


  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() { _pageIndex = index; });
  }

  Future<void> _deleteCurrentPage() async {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب أن يحتوي الامتحان على ورقة واحدة على الأقل.')),
      );
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الصفحة'),
        content: Text('هل تريد حذف الورقة ${_pageIndex + 1} وجميع محتوياتها؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('إلغاء')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _pages.removeAt(_pageIndex);
      _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      _dirty = true;
    });
    await _save(quiet: true);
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
          PopupMenuButton<String>(
            tooltip: 'تصدير أو طباعة',
            icon: const Icon(Icons.ios_share_outlined),
            onSelected: (action) {
              if (action == 'pdf') _exportPdf();
              if (action == 'print') _exportPdf(printAfter: true);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'pdf', child: ListTile(
                leading: Icon(Icons.picture_as_pdf, color: Colors.red),
                title: Text('تصدير PDF'), contentPadding: EdgeInsets.zero)),
              PopupMenuItem(value: 'print', child: ListTile(
                leading: Icon(Icons.print_outlined),
                title: Text('طباعة'), contentPadding: EdgeInsets.zero)),
            ],
          ),
          IconButton(tooltip: AppLocale.text('حفظ', 'Save'),
            onPressed: _saving ? null : () => _save(), icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: Column(children: [
        Container(color: Colors.white, child: Row(children: [
          const Spacer(),
          IconButton(onPressed: _deleteCurrentPage, tooltip: 'حذف الصفحة الحالية',
            icon: const Icon(Icons.delete_outline, color: Colors.red)),
          IconButton(
            onPressed: _pages.length >= 3 ? null : _addPage,
            tooltip: _pages.length >= 3 ? 'وصلت إلى الحد الأقصى: ثلاث صفحات' : 'إضافة صفحة',
            icon: const Icon(Icons.note_add_outlined),
          ),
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
        ])),
        Expanded(
          child: PageCanvas(
            pageSize: Size(_page.width, _page.height),
            elements: _page.elements.map((element) => CanvasElementGeometry(
              id: element.id,
              rect: Rect.fromLTWH(element.x, element.y, element.width, element.height),
              locked: element.type == 'pdf_background',
            )).toList(),
            selectedElementId: _canvasSelectedElementId,
            controller: _canvasViewportController,
            interactionMode: _canvasInteractionMode,
            onSelectionChanged: (id) => setState(() => _canvasSelectedElementId = id),
            onTransformPreview: _previewCanvasTransform,
            onTransformCommit: _commitCanvasTransform,
            child: RepaintBoundary(
              key: _paperKey,
              child: SizedBox(
                width: _page.width,
                height: _page.height,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black87, width: 1.2),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 9,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      if (!_page.isImportedPdf && _sheetSettings.showWatermark)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Center(
                              child: Opacity(
                                opacity: _sheetSettings.watermarkOpacity.clamp(0.015, 0.18),
                                child: _sheetSettings.logoPath != null &&
                                        File(_sheetSettings.logoPath!).existsSync()
                                    ? Image.file(
                                        File(_sheetSettings.logoPath!),
                                        width: 205 * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                                        height: 205 * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                                        fit: BoxFit.contain,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        ),
                      if (!_page.isImportedPdf)
                        Positioned.fill(
                          child: ExamPaperTemplate(
                            settings: _sheetSettings,
                            subject: _subject.text,
                            pageNumber: _pageIndex + 1,
                            totalPages: _pages.length,
                            page: _page,
                            isEnglish: _examLanguage == 'en',
                            questionOrdinals: _questionOrdinalsForPage(_pageIndex),
                            questionIds: _questionIdsForPage(_pageIndex),
                            questionGradesById: _questionGradesById,
                          ),
                        ),
                      if (!_page.isImportedPdf)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: QuestionSidePanels(
                              questions: _page.elements
                                  .where((element) => element.type == 'question')
                                  .toList(),
                              isEnglish: _examLanguage == 'en',
                              questionLabels:
                                  QuestionSidePanelsPainter.questionLabelsForPage(
                                _pages,
                                _pageIndex,
                                isEnglish: _examLanguage == 'en',
                              ),
                            ),
                          ),
                        ),
                      for (final element in _page.elements)
                        Positioned(
                          left: _canvasRect(element).left,
                          top: _canvasRect(element).top,
                          width: _canvasRect(element).width,
                          height: _canvasRect(element).height,
                          child: Container(
                            alignment: element.type == 'question' && _examLanguage == 'en'
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(),
                            child: element.type == 'image'
                                ? Image.file(
                                    File(element.content),
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.broken_image_outlined,
                                      color: Colors.red,
                                    ),
                                  )
                                : _elementContent(element, 1.0),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
          child: Row(children: [
            Expanded(child: _tool(Icons.quiz_outlined, 'إدارة الأسئلة', _manageQuestions)),
            const SizedBox(width: 8),
            Expanded(child: _tool(Icons.tune, 'تنسيق الورقة', _editSheetSettings)),
          ])),
      ]),
    ),
  );

  Future<void> _editSheetSettings() async {
    final result = await Navigator.of(context).push<ExamSheetSettings>(
      MaterialPageRoute(
        builder: (_) => ExamSheetSettingsPage(
          initial: _sheetSettings,
          onPickLogo: _pickExamLogo,
          onRemoveLogo: _restoreDefaultLogo,
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _sheetSettings = ExamSheetSettings(
        headerLines: result.headerLines,
        gradeLabel: result.gradeLabel,
        subjectLabel: result.subjectLabel,
        dateLabel: result.dateLabel,
        examTitle: result.examTitle,
        semester: result.semester,
        academicYear: result.academicYear,
        instruction: result.instruction,
        examTime: result.examTime,
        gradeQuestionTitle: result.gradeQuestionTitle,
        gradeTotalTitle: result.gradeTotalTitle,
        gradeQuestionMarkTitle: result.gradeQuestionMarkTitle,
        gradeObtainedMarkTitle: result.gradeObtainedMarkTitle,
        questionGrades: result.questionGrades,
        studentNameLabel: result.studentNameLabel,
        managerName: result.managerName,
        teacherName: result.teacherName,
        logoPath: _sheetSettings.logoPath,
        showWatermark: result.showWatermark,
        watermarkOpacity: result.watermarkOpacity,
        watermarkScale: result.watermarkScale,
      );
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Widget _tool(IconData icon, String label, VoidCallback action) =>
    OutlinedButton.icon(onPressed: action, icon: Icon(icon, size: 18), label: Text(label));
}

 


class _QuestionEditResult {
  const _QuestionEditResult(
    this.text,
    this.fontSize,
    this.isBold,
    this.isItalic,
    this.textAlignment,
    this.sideLabelLeft,
  );
  final String text;
  final double fontSize;
  final bool isBold;
  final bool isItalic;
  final String textAlignment;
  final String sideLabelLeft;
}

class _QuestionEditorPage extends StatefulWidget {
  const _QuestionEditorPage({
    required this.initialText,
    required this.initialFontSize,
    required this.initialBold,
    required this.initialItalic,
    required this.initialAlignment,
    required this.initialSideLabelLeft,
    required this.isEnglish,
    required this.title,
  });
  final String initialText;
  final double initialFontSize;
  final bool initialBold;
  final bool initialItalic;
  final String initialAlignment;
  final String initialSideLabelLeft;
  final bool isEnglish;
  final String title;
  @override
  State<_QuestionEditorPage> createState() => _QuestionEditorPageState();
}

class _QuestionEditorPageState extends State<_QuestionEditorPage> {
  late final TextEditingController _controller;
  late double _fontSize;
  late bool _isBold;
  late bool _isItalic;
  late String _alignment;
  late final TextEditingController _leftSideController;
  TextAlign get _textAlign => _alignment == 'center' ? TextAlign.center
      : _alignment == 'left' ? TextAlign.left : TextAlign.right;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
    _fontSize = widget.initialFontSize.clamp(12.0, 28.0).toDouble();
    _isBold = widget.initialBold;
    _isItalic = widget.initialItalic;
    _alignment = widget.isEnglish && widget.initialAlignment == 'right'
        ? 'left' : widget.initialAlignment;
    _leftSideController = TextEditingController(text: widget.initialSideLabelLeft);
  }
  @override
  void dispose() { _controller.dispose(); _leftSideController.dispose(); super.dispose(); }
  void _save() {
    Navigator.of(context).pop(_QuestionEditResult(
      _controller.text, _fontSize, _isBold, _isItalic, _alignment,
      _leftSideController.text));
  }

  Future<void> _insertMathSymbol() async {
    final symbol = await showMathSymbolPicker(context);
    if (symbol == null || !mounted) return;
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final updated = value.text.replaceRange(start, end, symbol);
    _controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + symbol.length),
    );
  }

  Future<void> _insertQuestionTemplate() async {
    final template = await showQuestionTemplatePicker(context);
    if (template == null || !mounted) return;
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final prefix = template.startsWith('أ') || template.startsWith('ب') ||
        template.startsWith('ج') || template.startsWith('د') ||
        template.startsWith('١') || template.startsWith('٢') ||
        template.startsWith('٣') || template.startsWith('٤')
        ? '' : (start > 0 && value.text.substring(0, start).endsWith('\n') ? '' : '\n');
    final insertion = '$prefix$template';
    final updated = value.text.replaceRange(start, end, insertion);
    _controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
    child: Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(tooltip: 'إلغاء', onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close)),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.check), label: const Text('حفظ')),
          ),
        ],
      ),
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
          child: Row(children: [
            Expanded(child: TextField(controller: _leftSideController,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center, textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
              decoration: InputDecoration(labelText: widget.isEnglish ? 'Grade' : 'الدرجة',
                isDense: true, border: const OutlineInputBorder()))),
          ]),
        ),
        Container(
          margin: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE1E6EF))),
          child: Row(children: [
            const Icon(Icons.text_fields, color: Color(0xFF53657D)),
            const SizedBox(width: 10), const Text('حجم الخط'), const Spacer(),
            IconButton(onPressed: _fontSize <= 12 ? null : () => setState(() => _fontSize = (_fontSize - 1).clamp(12, 28).toDouble()),
              icon: const Icon(Icons.remove)),
            Text(_fontSize.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(onPressed: _fontSize >= 28 ? null : () => setState(() => _fontSize = (_fontSize + 1).clamp(12, 28).toDouble()),
              icon: const Icon(Icons.add)),
          ]),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE1E6EF))),
          child: Row(children: [
            IconButton(tooltip: 'عريض', color: _isBold ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _isBold = !_isBold), icon: const Icon(Icons.format_bold)),
            IconButton(tooltip: 'مائل', color: _isItalic ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _isItalic = !_isItalic), icon: const Icon(Icons.format_italic)),
            IconButton(
              tooltip: 'قوالب ونماذج الأسئلة',
              onPressed: _insertQuestionTemplate,
              icon: const Icon(Icons.playlist_add),
            ),
            IconButton(
              tooltip: 'الرموز الرياضية',
              onPressed: _insertMathSymbol,
              icon: const Icon(Icons.functions),
            ),
            const VerticalDivider(width: 12),
            IconButton(tooltip: 'محاذاة لليمين', color: _alignment == 'right' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'right'), icon: const Icon(Icons.format_align_right)),
            IconButton(tooltip: 'توسيط', color: _alignment == 'center' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'center'), icon: const Icon(Icons.format_align_center)),
            IconButton(tooltip: 'محاذاة لليسار', color: _alignment == 'left' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'left'), icon: const Icon(Icons.format_align_left)),
          ]),
        ),
        Expanded(child: Container(
          margin: const EdgeInsets.fromLTRB(14, 4, 14, 14), padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFD9E1EC)),
            boxShadow: const [BoxShadow(color: Color(0x120D1B2A), blurRadius: 18, offset: Offset(0, 5))]),
          child: TextField(
            controller: _controller, autofocus: true, expands: true, minLines: null, maxLines: null,
            keyboardType: TextInputType.multiline, textInputAction: TextInputAction.newline,
            textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl, textAlign: _textAlign,
            textAlignVertical: TextAlignVertical.top, scrollPadding: const EdgeInsets.all(24),
            style: TextStyle(fontSize: _fontSize, height: 1.55, color: const Color(0xFF172033),
              fontWeight: _isBold ? FontWeight.w800 : FontWeight.normal,
              fontStyle: _isItalic ? FontStyle.italic : FontStyle.normal),
            decoration: InputDecoration(hintText: widget.isEnglish ? 'Enter question text...' : 'اكتب نص السؤال هنا...',
              border: InputBorder.none, contentPadding: EdgeInsets.zero),
          ),
        )),
        Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: SizedBox(width: double.infinity,
            child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined),
              label: const Text('حفظ السؤال')))),
      ])),
    ),
  );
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
).hasMatch(normalized) ? normalized : null;
  }

  Map<String, int?> get _questionGradesById => {
    for (final question in _logicalQuestions())
      _logicalQuestionId(question):
          int.tryParse(_normalizeIntegerGrade(question.sideLabelLeft) ?? ''),
  };

  void _migrateLegacyQuestionGrades() {
    final legacyGrades = _sheetSettings.questionGrades;
    final questions = _logicalQuestions();
    final gradeTextById = <String, String>{
      for (final question in questions)
        if (question.sideLabelLeft.trim().isNotEmpty)
          _logicalQuestionId(question): question.sideLabelLeft.trim(),
    };

    for (var index = 0;
        index < questions.length && index < legacyGrades.length;
        index++) {
      final grade = legacyGrades[index];
      if (grade != null) {
        gradeTextById.putIfAbsent(
          _logicalQuestionId(questions[index]),
          () => grade.toString(),
        );
      }
    }

    final firstElementById = <String, ExamElement>{};
    for (final page in _pages) {
      for (final element in page.elements) {
        if (element.type != 'question') continue;
        final id = element.questionGroupId ?? element.id;
        final current = firstElementById[id];
        if (current == null || element.segmentIndex < current.segmentIndex) {
          firstElementById[id] = element;
        }
      }
    }

    var changed = false;
    _pages = _pages.map((page) {
      final elements = page.elements.map((element) {
        if (element.type != 'question') return element;
        final id = element.questionGroupId ?? element.id;
        final isFirstSegment = firstElementById[id]?.id == element.id;
        final nextGrade = isFirstSegment ? gradeTextById[id] ?? '' : '';
        if (nextGrade == element.sideLabelLeft) return element;
        changed = true;
        return ExamElement(
          id: element.id,
          type: element.type,
          x: element.x,
          y: element.y,
          width: element.width,
          height: element.height,
          content: element.content,
          fontSize: element.fontSize,
          isBold: element.isBold,
          isItalic: element.isItalic,
          textAlignment: element.textAlignment,
          sideLabelRight: element.sideLabelRight,
          sideLabelLeft: nextGrade,
          questionGroupId: element.questionGroupId,
          segmentIndex: element.segmentIndex,
          segmentCount: element.segmentCount,
        );
      }).toList();
      return ExamPage(
        width: page.width,
        height: page.height,
        isImportedPdf: page.isImportedPdf,
        elements: elements,
      );
    }).toList();

    if (legacyGrades.isNotEmpty) {
      // Retain any legacy tail that has no corresponding logical question yet.
      // Never discard an old grade merely because the current document has
      // fewer questions than the legacy positional array.
      final remainingLegacy = legacyGrades.skip(questions.length).toList();
      _sheetSettings = _sheetSettings.copyWithQuestionGrades(remainingLegacy);
      changed = true;
    }
    if (!changed) return;

    _dirty = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _save(quiet: true);
    });
  }

  Future<void> _edit(ExamElement element) async {
    final groupId = element.questionGroupId ?? element.id;
    final existingParts = _pages.expand((page) => page.elements)
        .where((item) => item.type == 'question' &&
          (item.questionGroupId ?? item.id) == groupId).toList()
      ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
    final source = existingParts.isEmpty ? element : existingParts.first;
    final initialText = existingParts.isEmpty
        ? element.content : existingParts.map((part) => part.content).join();
    final previousCanvasMode = _canvasInteractionMode;
    setState(() => _canvasInteractionMode = CanvasInteractionMode.textEditing);
    final result = await Navigator.of(context).push<_QuestionEditResult>(
      MaterialPageRoute(builder: (_) => _QuestionEditorPage(
        initialText: initialText,
        initialFontSize: source.fontSize ?? 15,
        initialBold: source.isBold,
        initialItalic: source.isItalic,
        initialAlignment: source.textAlignment,
        initialSideLabelLeft: source.sideLabelLeft,
        isEnglish: _examLanguage == 'en',
        title: 'تحرير السؤال',
      )),
    );
    if (!mounted) return;
    setState(() => _canvasInteractionMode = previousCanvasMode);
    if (result == null) return;

    final allGroups = _logicalQuestions();
    final orderedGroups = <ExamElement>[];
    var inserted = false;
    for (final question in allGroups) {
      if ((question.questionGroupId ?? question.id) == groupId) {
        orderedGroups.add(ExamElement(
          id: groupId, type: 'question', x: 58, y: question.y,
          width: _questionWidth, height: 0, content: result.text,
          fontSize: result.fontSize, isBold: result.isBold,
          isItalic: result.isItalic, textAlignment: result.textAlignment,
          sideLabelLeft: result.sideLabelLeft,
          questionGroupId: groupId,
        ));
        inserted = true;
      } else {
        orderedGroups.add(question);
      }
    }
    if (!inserted) {
      orderedGroups.add(ExamElement(
        id: groupId, type: 'question', x: 58, y: _questionStartY,
        width: _questionWidth, height: 0, content: result.text,
        fontSize: result.fontSize, isBold: result.isBold,
        isItalic: result.isItalic, textAlignment: result.textAlignment,
        questionGroupId: groupId,
      ));
    }

    // Reflow all logical questions in reading order across the three A4 pages.
    final rebuilt = List<List<ExamElement>>.generate(
      _pages.length, (index) => _pages[index].elements
          .where((item) => item.type != 'question').toList());
    var pageIndex = 0;
    var cursorY = _questionStartY;
    var questionsOnPage = 0;
    for (var questionIndex = 0; questionIndex < orderedGroups.length; questionIndex++) {
      final question = orderedGroups[questionIndex];
      final ordinalLabel = QuestionSidePanelsPainter.questionNumberLabel(
        questionIndex + 1, isEnglish: _examLanguage == 'en');
      List<ExamElement> segments;
      try {
        segments = _buildQuestionSegments(
          groupId: question.questionGroupId ?? question.id,
          content: question.content,
          fontSize: question.fontSize ?? 15,
          isBold: question.isBold, isItalic: question.isItalic,
          alignment: question.textAlignment,
          questionNumberLabel: ordinalLabel,
          sideLabelLeft: question.sideLabelLeft,
        );
      } on StateError catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message)),
        );
        return;
      }
      for (final segment in segments) {
        // The score grid has seven question slots plus the overall-total slot.
        // Seven is a page capacity ceiling, not a fixed allocation: shorter
        // pages keep their unused slots blank.
        if ((questionsOnPage >= ExamGradeGridLayout.maxQuestionSlotsPerPage ||
             cursorY + segment.height > _questionBottomY) &&
            cursorY > _questionStartY) {
          pageIndex++;
          cursorY = _questionStartY;
          questionsOnPage = 0;
        }
        if (pageIndex >= rebuilt.length) {
          if (pageIndex >= 3) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تجاوزت الأسئلة مساحة الصفحات الثلاث؛ لم يُحفظ التعديل ولم يُحذف أي محتوى.')),
            );
            return;
          }
          rebuilt.add(<ExamElement>[]);
        }
        rebuilt[pageIndex].add(ExamElement(
          id: segment.id, type: segment.type, x: segment.x, y: cursorY,
          width: segment.width, height: segment.height, content: segment.content,
          fontSize: segment.fontSize, isBold: segment.isBold,
          isItalic: segment.isItalic, textAlignment: segment.textAlignment,
          sideLabelRight: segment.sideLabelRight,
          sideLabelLeft: segment.segmentIndex == 0 ? segment.sideLabelLeft : '',
          questionGroupId: segment.questionGroupId,
          segmentIndex: segment.segmentIndex, segmentCount: segment.segmentCount,
        ));
        cursorY += segment.height + _questionGap;
        questionsOnPage++;
      }
    }
    setState(() {
      _pages = List.generate(rebuilt.length, (index) {
        final old = index < _pages.length ? _pages[index] : const ExamPage();
        return ExamPage(width: old.width, height: old.height,
          isImportedPdf: old.isImportedPdf, elements: rebuilt[index]);
      });
      _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Future<void> _manageQuestions() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamQuestionsPage(
        questions: _logicalQuestions(),
        onEdit: (question) => _edit(question),
        onDelete: (question) {
          final groupId = question.questionGroupId ?? question.id;
          setState(() {
            _pages = _pages.map((page) => ExamPage(
              width: page.width, height: page.height,
              isImportedPdf: page.isImportedPdf,
              elements: page.elements.where((element) =>
                element.type != 'question' ||
                (element.questionGroupId ?? element.id) != groupId).toList(),
            )).toList();
            _dirty = true;
          });
          _save(quiet: true);
        },
        onAdd: () => _add('question'),
      ),
    ));
    if (mounted) setState(() {});
  }

  void _addPage() {
    if (_pages.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الحد الأقصى للامتحان ثلاث صفحات.')),
      );
      return;
    }
    setState(() {
      _pages.add(const ExamPage());
      _pageIndex = _pages.length - 1;
      
      _dirty = true;
    });
    _save(quiet: true);
  }


  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() { _pageIndex = index; });
  }

  Future<void> _deleteCurrentPage() async {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب أن يحتوي الامتحان على ورقة واحدة على الأقل.')),
      );
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الصفحة'),
        content: Text('هل تريد حذف الورقة ${_pageIndex + 1} وجميع محتوياتها؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('إلغاء')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _pages.removeAt(_pageIndex);
      _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      _dirty = true;
    });
    await _save(quiet: true);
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
          PopupMenuButton<String>(
            tooltip: 'تصدير أو طباعة',
            icon: const Icon(Icons.ios_share_outlined),
            onSelected: (action) {
              if (action == 'pdf') _exportPdf();
              if (action == 'print') _exportPdf(printAfter: true);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'pdf', child: ListTile(
                leading: Icon(Icons.picture_as_pdf, color: Colors.red),
                title: Text('تصدير PDF'), contentPadding: EdgeInsets.zero)),
              PopupMenuItem(value: 'print', child: ListTile(
                leading: Icon(Icons.print_outlined),
                title: Text('طباعة'), contentPadding: EdgeInsets.zero)),
            ],
          ),
          IconButton(tooltip: AppLocale.text('حفظ', 'Save'),
            onPressed: _saving ? null : () => _save(), icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: Column(children: [
        Container(color: Colors.white, child: Row(children: [
          const Spacer(),
          IconButton(onPressed: _deleteCurrentPage, tooltip: 'حذف الصفحة الحالية',
            icon: const Icon(Icons.delete_outline, color: Colors.red)),
          IconButton(
            onPressed: _pages.length >= 3 ? null : _addPage,
            tooltip: _pages.length >= 3 ? 'وصلت إلى الحد الأقصى: ثلاث صفحات' : 'إضافة صفحة',
            icon: const Icon(Icons.note_add_outlined),
          ),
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
        ])),
        Expanded(
          child: PageCanvas(
            pageSize: Size(_page.width, _page.height),
            elements: _page.elements.map((element) => CanvasElementGeometry(
              id: element.id,
              rect: Rect.fromLTWH(element.x, element.y, element.width, element.height),
              locked: element.type == 'pdf_background',
            )).toList(),
            selectedElementId: _canvasSelectedElementId,
            controller: _canvasViewportController,
            interactionMode: _canvasInteractionMode,
            onSelectionChanged: (id) => setState(() => _canvasSelectedElementId = id),
            onTransformPreview: _previewCanvasTransform,
            onTransformCommit: _commitCanvasTransform,
            child: RepaintBoundary(
              key: _paperKey,
              child: SizedBox(
                width: _page.width,
                height: _page.height,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black87, width: 1.2),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 9,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      if (!_page.isImportedPdf && _sheetSettings.showWatermark)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: Center(
                              child: Opacity(
                                opacity: _sheetSettings.watermarkOpacity.clamp(0.015, 0.18),
                                child: _sheetSettings.logoPath != null &&
                                        File(_sheetSettings.logoPath!).existsSync()
                                    ? Image.file(
                                        File(_sheetSettings.logoPath!),
                                        width: 205 * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                                        height: 205 * _sheetSettings.watermarkScale.clamp(0.4, 1.2),
                                        fit: BoxFit.contain,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        ),
                      if (!_page.isImportedPdf)
                        Positioned.fill(
                          child: ExamPaperTemplate(
                            settings: _sheetSettings,
                            subject: _subject.text,
                            pageNumber: _pageIndex + 1,
                            totalPages: _pages.length,
                            page: _page,
                            isEnglish: _examLanguage == 'en',
                            questionOrdinals: _questionOrdinalsForPage(_pageIndex),
                            questionIds: _questionIdsForPage(_pageIndex),
                            questionGradesById: _questionGradesById,
                          ),
                        ),
                      if (!_page.isImportedPdf)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: QuestionSidePanels(
                              questions: _page.elements
                                  .where((element) => element.type == 'question')
                                  .toList(),
                              isEnglish: _examLanguage == 'en',
                              questionLabels:
                                  QuestionSidePanelsPainter.questionLabelsForPage(
                                _pages,
                                _pageIndex,
                                isEnglish: _examLanguage == 'en',
                              ),
                            ),
                          ),
                        ),
                      for (final element in _page.elements)
                        Positioned(
                          left: _canvasRect(element).left,
                          top: _canvasRect(element).top,
                          width: _canvasRect(element).width,
                          height: _canvasRect(element).height,
                          child: Container(
                            alignment: element.type == 'question' && _examLanguage == 'en'
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(),
                            child: element.type == 'image'
                                ? Image.file(
                                    File(element.content),
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.broken_image_outlined,
                                      color: Colors.red,
                                    ),
                                  )
                                : _elementContent(element, 1.0),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(color: Colors.white, padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
          child: Row(children: [
            Expanded(child: _tool(Icons.quiz_outlined, 'إدارة الأسئلة', _manageQuestions)),
            const SizedBox(width: 8),
            Expanded(child: _tool(Icons.tune, 'تنسيق الورقة', _editSheetSettings)),
          ])),
      ]),
    ),
  );

  Future<void> _editSheetSettings() async {
    final result = await Navigator.of(context).push<ExamSheetSettings>(
      MaterialPageRoute(
        builder: (_) => ExamSheetSettingsPage(
          initial: _sheetSettings,
          onPickLogo: _pickExamLogo,
          onRemoveLogo: _restoreDefaultLogo,
        ),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _sheetSettings = ExamSheetSettings(
        headerLines: result.headerLines,
        gradeLabel: result.gradeLabel,
        subjectLabel: result.subjectLabel,
        dateLabel: result.dateLabel,
        examTitle: result.examTitle,
        semester: result.semester,
        academicYear: result.academicYear,
        instruction: result.instruction,
        examTime: result.examTime,
        gradeQuestionTitle: result.gradeQuestionTitle,
        gradeTotalTitle: result.gradeTotalTitle,
        gradeQuestionMarkTitle: result.gradeQuestionMarkTitle,
        gradeObtainedMarkTitle: result.gradeObtainedMarkTitle,
        questionGrades: result.questionGrades,
        studentNameLabel: result.studentNameLabel,
        managerName: result.managerName,
        teacherName: result.teacherName,
        logoPath: _sheetSettings.logoPath,
        showWatermark: result.showWatermark,
        watermarkOpacity: result.watermarkOpacity,
        watermarkScale: result.watermarkScale,
      );
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Widget _tool(IconData icon, String label, VoidCallback action) =>
    OutlinedButton.icon(onPressed: action, icon: Icon(icon, size: 18), label: Text(label));
}

 


class _QuestionEditResult {
  const _QuestionEditResult(
    this.text,
    this.fontSize,
    this.isBold,
    this.isItalic,
    this.textAlignment,
    this.sideLabelLeft,
  );
  final String text;
  final double fontSize;
  final bool isBold;
  final bool isItalic;
  final String textAlignment;
  final String sideLabelLeft;
}

class _QuestionEditorPage extends StatefulWidget {
  const _QuestionEditorPage({
    required this.initialText,
    required this.initialFontSize,
    required this.initialBold,
    required this.initialItalic,
    required this.initialAlignment,
    required this.initialSideLabelLeft,
    required this.isEnglish,
    required this.title,
  });
  final String initialText;
  final double initialFontSize;
  final bool initialBold;
  final bool initialItalic;
  final String initialAlignment;
  final String initialSideLabelLeft;
  final bool isEnglish;
  final String title;
  @override
  State<_QuestionEditorPage> createState() => _QuestionEditorPageState();
}

class _QuestionEditorPageState extends State<_QuestionEditorPage> {
  late final TextEditingController _controller;
  late double _fontSize;
  late bool _isBold;
  late bool _isItalic;
  late String _alignment;
  late final TextEditingController _leftSideController;
  TextAlign get _textAlign => _alignment == 'center' ? TextAlign.center
      : _alignment == 'left' ? TextAlign.left : TextAlign.right;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
    _fontSize = widget.initialFontSize.clamp(12.0, 28.0).toDouble();
    _isBold = widget.initialBold;
    _isItalic = widget.initialItalic;
    _alignment = widget.isEnglish && widget.initialAlignment == 'right'
        ? 'left' : widget.initialAlignment;
    _leftSideController = TextEditingController(text: widget.initialSideLabelLeft);
  }
  @override
  void dispose() { _controller.dispose(); _leftSideController.dispose(); super.dispose(); }
  void _save() {
    Navigator.of(context).pop(_QuestionEditResult(
      _controller.text, _fontSize, _isBold, _isItalic, _alignment,
      _leftSideController.text));
  }

  Future<void> _insertMathSymbol() async {
    final symbol = await showMathSymbolPicker(context);
    if (symbol == null || !mounted) return;
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final updated = value.text.replaceRange(start, end, symbol);
    _controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + symbol.length),
    );
  }

  Future<void> _insertQuestionTemplate() async {
    final template = await showQuestionTemplatePicker(context);
    if (template == null || !mounted) return;
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final prefix = template.startsWith('أ') || template.startsWith('ب') ||
        template.startsWith('ج') || template.startsWith('د') ||
        template.startsWith('١') || template.startsWith('٢') ||
        template.startsWith('٣') || template.startsWith('٤')
        ? '' : (start > 0 && value.text.substring(0, start).endsWith('\n') ? '' : '\n');
    final insertion = '$prefix$template';
    final updated = value.text.replaceRange(start, end, insertion);
    _controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
    child: Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(tooltip: 'إلغاء', onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close)),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.check), label: const Text('حفظ')),
          ),
        ],
      ),
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
          child: Row(children: [
            Expanded(child: TextField(controller: _leftSideController,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center, textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
              decoration: InputDecoration(labelText: widget.isEnglish ? 'Grade' : 'الدرجة',
                isDense: true, border: const OutlineInputBorder()))),
          ]),
        ),
        Container(
          margin: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE1E6EF))),
          child: Row(children: [
            const Icon(Icons.text_fields, color: Color(0xFF53657D)),
            const SizedBox(width: 10), const Text('حجم الخط'), const Spacer(),
            IconButton(onPressed: _fontSize <= 12 ? null : () => setState(() => _fontSize = (_fontSize - 1).clamp(12, 28).toDouble()),
              icon: const Icon(Icons.remove)),
            Text(_fontSize.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(onPressed: _fontSize >= 28 ? null : () => setState(() => _fontSize = (_fontSize + 1).clamp(12, 28).toDouble()),
              icon: const Icon(Icons.add)),
          ]),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE1E6EF))),
          child: Row(children: [
            IconButton(tooltip: 'عريض', color: _isBold ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _isBold = !_isBold), icon: const Icon(Icons.format_bold)),
            IconButton(tooltip: 'مائل', color: _isItalic ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _isItalic = !_isItalic), icon: const Icon(Icons.format_italic)),
            IconButton(
              tooltip: 'قوالب ونماذج الأسئلة',
              onPressed: _insertQuestionTemplate,
              icon: const Icon(Icons.playlist_add),
            ),
            IconButton(
              tooltip: 'الرموز الرياضية',
              onPressed: _insertMathSymbol,
              icon: const Icon(Icons.functions),
            ),
            const VerticalDivider(width: 12),
            IconButton(tooltip: 'محاذاة لليمين', color: _alignment == 'right' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'right'), icon: const Icon(Icons.format_align_right)),
            IconButton(tooltip: 'توسيط', color: _alignment == 'center' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'center'), icon: const Icon(Icons.format_align_center)),
            IconButton(tooltip: 'محاذاة لليسار', color: _alignment == 'left' ? Colors.indigo : Colors.blueGrey,
              onPressed: () => setState(() => _alignment = 'left'), icon: const Icon(Icons.format_align_left)),
          ]),
        ),
        Expanded(child: Container(
          margin: const EdgeInsets.fromLTRB(14, 4, 14, 14), padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFD9E1EC)),
            boxShadow: const [BoxShadow(color: Color(0x120D1B2A), blurRadius: 18, offset: Offset(0, 5))]),
          child: TextField(
            controller: _controller, autofocus: true, expands: true, minLines: null, maxLines: null,
            keyboardType: TextInputType.multiline, textInputAction: TextInputAction.newline,
            textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl, textAlign: _textAlign,
            textAlignVertical: TextAlignVertical.top, scrollPadding: const EdgeInsets.all(24),
            style: TextStyle(fontSize: _fontSize, height: 1.55, color: const Color(0xFF172033),
              fontWeight: _isBold ? FontWeight.w800 : FontWeight.normal,
              fontStyle: _isItalic ? FontStyle.italic : FontStyle.normal),
            decoration: InputDecoration(hintText: widget.isEnglish ? 'Enter question text...' : 'اكتب نص السؤال هنا...',
              border: InputBorder.none, contentPadding: EdgeInsets.zero),
          ),
        )),
        Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: SizedBox(width: double.infinity,
            child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined),
              label: const Text('حفظ السؤال')))),
      ])),
    ),
  );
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
