import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'dart:ui' as ui;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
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
import 'exam_tools_page.dart';
import '../../widgets/exam_paper_template.dart';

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
          semester: _sheetSettings.semester,
          academicYear: _sheetSettings.academicYear,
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
        semester: _sheetSettings.semester,
        academicYear: _sheetSettings.academicYear,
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
      _dirty = true;
    });
    _save(quiet: true);
  }

  Future<void> _add(String type) async {
    final question = type == 'question';
    final element = ExamElement(
      id: _uuid.v4(), type: type, x: 42,
      y: 275 + _page.elements.length * 62.0,
      width: 500, height: question ? 54 : 42,
      // New elements start blank; no instructional/sample text is inserted.
      content: '',
    );
    _setElements([..._page.elements, element]);
    setState(() => _selectedId = element.id);
    await _edit(element);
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
          _pageIndex = 0;
          _selectedId = null;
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
        _selectedId = null;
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
            content: e.content.isEmpty ? result.text : '${e.content}\n${result.text}', fontSize: e.fontSize)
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
      textAlign: TextAlign.right,
      style: TextStyle(color: Colors.black,
        fontSize: (element.fontSize ?? (element.type == 'question' ? 13 : 12)) * scale));
  }

  Future<void> _edit(ExamElement element) async {
    if (['math', 'chemistry', 'matrix', 'geometry'].contains(element.type)) {
      final result = await Navigator.of(context).push<ExamToolResult>(MaterialPageRoute(
        builder: (_) => ExamToolsPage(initialKind: element.type, initialContent: element.content)));
      if (result == null || result.content == null || !mounted) return;
      _setElements(_page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: result.content!, fontSize: e.fontSize)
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
      ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: value, fontSize: e.fontSize)
      : e).toList());
  }

  Future<void> _manageQuestions() async {
    final questions = _page.elements.where((element) => element.type == 'question').toList();
    final selected = await showModalBottomSheet<ExamElement>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          height: MediaQuery.of(context).size.height * 0.72,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(children: [
            const SizedBox(height: 10),
            Container(width: 42, height: 4,
              decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8))),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
              child: Row(children: [
                const Icon(Icons.format_list_bulleted, color: Color(0xFF6750A4)),
                const SizedBox(width: 10),
                const Expanded(child: Text('إدارة أسئلة الورقة',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold))),
                Text('${questions.length} سؤال',
                  style: const TextStyle(color: Colors.black54)),
              ]),
            ),
            const Divider(height: 1),
            Expanded(
              child: questions.isEmpty
                ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.quiz_outlined, size: 46, color: Colors.black38),
                    SizedBox(height: 10),
                    Text('لا توجد أسئلة في هذه الورقة بعد',
                      style: TextStyle(color: Colors.black54)),
                  ]))
                : ListView.separated(
                    padding: const EdgeInsets.all(14),
                    itemCount: questions.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F7FA),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE4E2EC)),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          Row(children: [
                            CircleAvatar(radius: 15,
                              backgroundColor: const Color(0xFFEAE5F5),
                              child: Text('${index + 1}',
                                style: const TextStyle(color: Color(0xFF514477), fontSize: 12))),
                            const SizedBox(width: 9),
                            const Expanded(child: Text('السؤال',
                              style: TextStyle(fontWeight: FontWeight.bold))),
                            IconButton(
                              tooltip: 'حذف السؤال',
                              onPressed: () {
                                _setElements(_page.elements
                                  .where((element) => element.id != question.id).toList());
                                setSheetState(() => questions.removeWhere(
                                  (element) => element.id == question.id));
                              },
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                            ),
                          ]),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(question.content.trim().isEmpty
                                ? 'سؤال فارغ' : question.content,
                              maxLines: 3, overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 14)),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(height: 42,
                            child: FilledButton.tonalIcon(
                              onPressed: () => Navigator.pop(sheetContext, question),
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              label: const Text('تعديل السؤال'),
                            )),
                        ]),
                      );
                    },
                  ),
            ),
            SafeArea(top: false, child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              child: SizedBox(width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  child: const Text('إغلاق'),
                )),
            )),
          ]),
        ),
      ),
    );
    if (selected != null && mounted) await _edit(selected);
  }

  void _move(ExamElement element, Offset delta, double scale) {
    final page = _page;
    final x = (element.x + delta.dx / scale).clamp(0.0, page.width - element.width);
    final y = (element.y + delta.dy / scale).clamp(0.0, page.height - element.height);
    setState(() {
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, isImportedPdf: page.isImportedPdf, elements: page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: x, y: y, width: e.width, height: e.height, content: e.content, fontSize: e.fontSize)
        : e).toList());
      _dirty = true;
    });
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
          IconButton(
            onPressed: _selectedId == null ? null : _delete,
            tooltip: 'حذف العنصر المحدد',
            icon: const Icon(Icons.delete_outline),
          ),
          IconButton(
            onPressed: _pages.length >= 3 ? null : _addPage,
            tooltip: _pages.length >= 3 ? 'وصلت إلى الحد الأقصى: ثلاث صفحات' : 'إضافة صفحة',
            icon: const Icon(Icons.note_add_outlined),
          ),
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
                          : const SizedBox.shrink())))),
                  if (!_page.isImportedPdf)
                    Positioned.fill(child: ExamPaperTemplate(
                      settings: _sheetSettings,
                      subject: _subject.text,
                      pageNumber: _pageIndex + 1,
                      totalPages: _pages.length,
                      page: _page,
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
            Expanded(child: _tool(Icons.edit_note, 'تعديل الأسئلة', _manageQuestions)),
            const SizedBox(width: 6),
            Expanded(child: _tool(Icons.article_outlined, 'الترويسة', _editSheetSettings)),
          ])),
      ]),
    ),
  );

  Future<void> _editSheetSettings() async {
    final header = TextEditingController(text: _sheetSettings.headerLines.join('\n'));
    final grade = TextEditingController(text: _sheetSettings.gradeLabel);
    final subject = TextEditingController(text: _sheetSettings.subjectLabel);
    final date = TextEditingController(text: _sheetSettings.dateLabel);
    final examTitle = TextEditingController(text: _sheetSettings.examTitle);
    final semester = TextEditingController(text: _sheetSettings.semester);
    final academicYear = TextEditingController(text: _sheetSettings.academicYear);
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
                    controller: semester,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('الفصل الدراسي', 'Semester')),
                  ),
                  TextField(
                    controller: academicYear,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(labelText: AppLocale.text('العام الدراسي', 'Academic year')),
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
              child: Text(AppLocale.text('إضافة الشعار من الاستديو', 'Add logo from gallery')),
            ),
            TextButton(
              onPressed: _restoreDefaultLogo,
              child: Text(AppLocale.text('إزالة الشعار', 'Remove logo')),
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
                  semester: semester.text,
                  academicYear: academicYear.text,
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
    semester.dispose();
    academicYear.dispose();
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
