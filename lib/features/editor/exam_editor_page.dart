import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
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
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import '../../data/app_storage.dart';
import '../../data/exam_database.dart';
import '../../core/admission/document_core_admission.dart';
import '../../core/admission/value_objects.dart';
import '../../core/history/command_history.dart';
import '../../models/exam_document.dart';
import '../../models/page_geometry.dart';
import '../../models/page_hit_test.dart';
import '../../models/page_transform.dart';
import '../../models/question_layout_plan.dart';
import '../../models/question_payload.dart';
import 'exam_management_pages.dart';
import 'element_move_command.dart';
import 'element_resize_command.dart';
import 'editor_bounds_policy.dart';
import '../../widgets/exam_paper_template.dart';
import 'question_layout.dart';
import 'question_side_panels.dart';
import 'question_template_picker.dart';
import 'document_save_queue.dart';
import 'widgets/noon_content_editor_shell.dart';
import 'widgets/question_attachments_sheet.dart';
import 'widgets/question_content_view.dart';
import '../../widgets/exam_grade_grid.dart';

({double x, double y, double width, double height}) clampImportedPdfTextBounds({
  required double x, required double y, required double width, required double height,
}) {
  final safeX = (x.isFinite ? x : 0.0).clamp(0.0, 587.0).toDouble();
  final safeY = (y.isFinite ? y : 0.0).clamp(0.0, 840.0).toDouble();
  final maxWidth = math.max(8.0, 595.0 - safeX);
  final safeWidth = (width.isFinite ? width : 8.0).clamp(8.0, maxWidth).toDouble();
  final safeHeight = (height.isFinite ? height : 12.0).clamp(12.0, 100.0).toDouble();
  return (x: safeX, y: safeY, width: safeWidth, height: safeHeight);
}

class ExamEditorPage extends StatefulWidget {
  const ExamEditorPage({super.key, required this.document, this.startWithPdfImport = false});
  final ExamDocument document;
  final bool startWithPdfImport;
  @override
  State<ExamEditorPage> createState() => _ExamEditorPageState();
}

class _ExamEditorPageState extends State<ExamEditorPage> with WidgetsBindingObserver {
  static const _uuid = Uuid();
  late final TextEditingController _title;
  late final TextEditingController _subject;
  late final FocusNode _titleFocus;
  late final FocusNode _subjectFocus;
  late List<ExamPage> _pages;
  late CommandHistoryController<List<ExamPage>> _history;
  late ExamSheetSettings _sheetSettings;
  late String _examLanguage;
  int _pageIndex = 0;
  ExamPage get _page => _pages[_pageIndex];
  int get _questionCount {
    final groupIds = <String>{};
    var ungroupedCount = 0;
    for (final element in _pages.expand((page) => page.elements)) {
      if (element.type != 'question') {
        continue;
      }
      final groupId = element.questionGroupId;
      if (groupId == null || groupId.isEmpty) {
        ungroupedCount++;
      } else {
        groupIds.add(groupId);
      }
    }
    return groupIds.length + ungroupedCount;
  }
  bool _saving = false;
  bool _saveQueued = false;
  bool _dirty = false;
  int _documentChangeGeneration = 0;
  final DocumentSaveQueue _documentSaveQueue = DocumentSaveQueue();
  bool _customLogoExists = false;
  bool _zoomMode = false;
  bool _zoomCanPan = false;
  bool _zoomInitialCenterPending = false;
  bool _zoomReady = false;
  Size? _zoomViewportSize;
  int _zoomCenteredPageIndex = -1;
  PageSize? _zoomCenteredPageSize;
  final TransformationController _zoomController = TransformationController();
  final GlobalKey _paperKey = GlobalKey();
  SelectedElementRef? _selectedElement;
  bool _showEditAction = false;
  final Set<int> _activePointers = <int>{};
  int? _dragPointerId;
  bool _dragLockedUntilRelease = false;
  Offset? _dragDeltaPage;
  ResizeCorner? _resizeCorner;
  ResizedBounds? _resizePreviewBounds;
  Offset? _resizeDeltaPage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _title = TextEditingController(text: widget.document.title)..addListener(_changed);
    _subject = TextEditingController(text: widget.document.subject)..addListener(_changed);
    _titleFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _subjectFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _pages = List<ExamPage>.of(widget.document.pages);
    _resetHistory();
    // The printed heading is derived from the document's type/period metadata.
    // The full document title remains unchanged for the home list and PDF filename.
    final initialSettings = widget.document.sheetSettings;
    _sheetSettings = initialSettings.copyWith(
      examTitle: buildPaperExamTitle(
        documentType: widget.document.documentType,
        semester: initialSettings.semester,
        academicYear: initialSettings.academicYear,
        testMonth: widget.document.testMonth ?? '',
        fallbackTitle: widget.document.title,
      ),
    );
    _examLanguage = widget.document.examLanguage;
    _refreshCustomLogoAvailability(_sheetSettings.logoPath);
    if (widget.startWithPdfImport) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _importPdf(replaceCurrentPage: true);
      });
    }
  }

  Future<void> _refreshCustomLogoAvailability(String? path) async {
    final normalizedPath = path?.trim();
    final exists = normalizedPath != null && normalizedPath.isNotEmpty
        ? await File(normalizedPath).exists()
        : false;
    if (!mounted || _sheetSettings.logoPath?.trim() != normalizedPath) return;
    if (_customLogoExists != exists) {
      setState(() => _customLogoExists = exists);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      _cancelInteractionPreview();
      _activePointers.clear();
      _dragLockedUntilRelease = false;
    }
    if (state == AppLifecycleState.paused && _dirty) {
      _save(quiet: true);
    }
  }

  void _cancelInteractionPreview() {
    if (_dragDeltaPage == null && _dragPointerId == null && _resizeCorner == null && _resizePreviewBounds == null && _resizeDeltaPage == null) return;
    void clear() {
      _dragDeltaPage = null;
      _dragPointerId = null;
      _resizeCorner = null;
      _resizePreviewBounds = null;
      _resizeDeltaPage = null;
    }
    if (mounted) {
      setState(clear);
    } else {
      clear();
    }
  }

  void _onCanvasPointerDown(PointerDownEvent event, double scale) {
    _activePointers.add(event.pointer);
    if (_activePointers.length > 1) {
      _cancelInteractionPreview();
      _dragLockedUntilRelease = true;
      return;
    }
    final pageId = _page.id;
    if (pageId == null || !scale.isFinite || scale <= 0 ||
        _selectedElement?.pageId != pageId || _dragLockedUntilRelease) {
      return;
    }
    final elementMatches = _page.elements.where(
      (element) => element.id == _selectedElement?.elementId,
    );
    if (elementMatches.isEmpty) return;
    final element = elementMatches.first;
    if (!isFreelyEditableElementType(element.type)) return;
    final camera = CameraState(fitScale: scale, zoomFactor: 1, tx: 0, ty: 0);
    final qualifiedPoint = viewportPointToPageQualified(
      ViewportPoint(event.localPosition.dx, event.localPosition.dy),
      camera,
      PageId(pageId),
    );
    final effectiveScale = scale *
        (_zoomMode ? _zoomController.value.getMaxScaleOnAxis() : 1.0);
    final corner = hitTestResizeHandle(
      x: element.x, y: element.y, width: element.width, height: element.height,
      pointX: qualifiedPoint.point.xNpp,
      pointY: qualifiedPoint.point.yNpp,
      effectiveScale: effectiveScale,
      minLogicalScreenPx: 24.0,
    );
    if (corner != null) {
      _dragPointerId = event.pointer;
      _resizeCorner = corner;
      _resizePreviewBounds = (
        x: element.x, y: element.y, width: element.width, height: element.height,
      );
      _resizeDeltaPage = Offset.zero;
      _dragDeltaPage = null;
      return;
    }
    final hit = hitTestPageElements(
      elements: _page.elements,
      qualifiedPoint: qualifiedPoint,
      effectiveScale: effectiveScale,
    );
    if (hit == _selectedElement) {
      _dragPointerId = event.pointer;
      _dragDeltaPage = Offset.zero;
      _resizeCorner = null;
      _resizePreviewBounds = null;
      _resizeDeltaPage = null;
    }
  }

  void _onCanvasPointerMove(PointerMoveEvent event, double scale) {
    if (event.pointer != _dragPointerId || _dragLockedUntilRelease ||
        _selectedElement?.pageId != _page.id || !scale.isFinite || scale <= 0) {
      return;
    }
    final selected = _selectedElement;
    if (selected == null) return;
    if (_resizeCorner != null) {
      final matches = _page.elements.where((element) => element.id == selected.elementId);
      if (matches.isEmpty) return;
      final element = matches.first;
      final minSize = minSizeForElementType(element.type);
      final nextDelta = (_resizeDeltaPage ?? Offset.zero) +
          Offset(event.localDelta.dx / scale, event.localDelta.dy / scale);
      final proposedBounds = computeResizedBounds(
        x: element.x, y: element.y, width: element.width, height: element.height,
        corner: _resizeCorner!, deltaX: nextDelta.dx, deltaY: nextDelta.dy,
        minWidth: minSize.minWidth, minHeight: minSize.minHeight,
      );
      final bounds = clampEditableElementBounds(
        x: proposedBounds.x, y: proposedBounds.y,
        width: proposedBounds.width, height: proposedBounds.height,
        bounds: editableBodyBoundsForPage(_page, _sheetSettings),
        minWidth: minSize.minWidth, minHeight: minSize.minHeight,
      );
      setState(() {
        _resizeDeltaPage = nextDelta;
        _resizePreviewBounds = bounds;
      });
      return;
    }
    setState(() {
      _dragDeltaPage = (_dragDeltaPage ?? Offset.zero) +
          Offset(event.localDelta.dx / scale, event.localDelta.dy / scale);
    });
  }

  void _onCanvasPointerUp(PointerUpEvent event) {
    final selected = _selectedElement;
    final isActivePointer = event.pointer == _dragPointerId;
    final canCommit = isActivePointer && !_dragLockedUntilRelease &&
        selected?.pageId == _page.id;
    final resizeCorner = _resizeCorner;
    final resizeBounds = _resizePreviewBounds;
    final delta = _dragDeltaPage ?? Offset.zero;
    _activePointers.remove(event.pointer);

    if (canCommit && resizeCorner != null && resizeBounds != null && selected != null) {
      final matches = _page.elements.where((element) => element.id == selected.elementId);
      if (matches.isNotEmpty) {
        final original = matches.first;
        final bodyBounds = editableBodyBoundsForPage(_page, _sheetSettings);
        final bounded = clampEditableElementBounds(
          x: resizeBounds.x, y: resizeBounds.y,
          width: resizeBounds.width, height: resizeBounds.height,
          bounds: bodyBounds,
          minWidth: minSizeForElementType(original.type).minWidth,
          minHeight: minSizeForElementType(original.type).minHeight,
        );
        if (overlapsAnyElement(page: _page, candidate: bounded, ignoredElementId: original.id)) {
          _cancelInteractionPreview();
        } else {
          final changed = bounded.x != original.x || bounded.y != original.y ||
              bounded.width != original.width || bounded.height != original.height;
          if (changed) {
            final command = buildElementResizeCommand(
              pageId: selected.pageId,
              elementId: selected.elementId,
              originalX: original.x,
              originalY: original.y,
              originalWidth: original.width,
              originalHeight: original.height,
              resizedBounds: bounded,
              editableBounds: bodyBounds,
              operationId: _uuid.v4(),
              documentId: widget.document.id,
              expectedBaseRevision: _history.revision,
            );
            final result = _history.execute(command);
            if (result.isAccepted) {
              setState(() {
                _pages = List<ExamPage>.of(result.state!);
                _dirty = true;
              });
              _cancelInteractionPreview();
              _save(quiet: true);
            } else {
              _cancelInteractionPreview();
            }
          } else {
            _cancelInteractionPreview();
          }
        }
      } else {
        _cancelInteractionPreview();
      }
    } else if (canCommit && resizeCorner == null && selected != null && delta != Offset.zero) {
      final matches = _page.elements.where((element) => element.id == selected.elementId);
      if (matches.isEmpty) {
        _cancelInteractionPreview();
      } else {
        final original = matches.first;
        final bodyBounds = editableBodyBoundsForPage(_page, _sheetSettings);
        final bounded = clampEditableElementBounds(
          x: original.x + delta.dx, y: original.y + delta.dy,
          width: original.width, height: original.height,
          bounds: bodyBounds,
        );
        if (bounded.x == original.x && bounded.y == original.y) {
          _cancelInteractionPreview();
        } else if (overlapsAnyElement(page: _page, candidate: bounded, ignoredElementId: original.id)) {
          _cancelInteractionPreview();
        } else {
          final command = buildElementMoveCommand(
            pageId: selected.pageId,
            elementId: selected.elementId,
            deltaX: bounded.x - original.x,
            deltaY: bounded.y - original.y,
            editableBounds: bodyBounds,
            operationId: _uuid.v4(),
            documentId: widget.document.id,
            expectedBaseRevision: _history.revision,
          );
          final result = _history.execute(command);
          if (result.isAccepted) {
            setState(() {
              _pages = List<ExamPage>.of(result.state!);
              _dirty = true;
            });
            _cancelInteractionPreview();
            _save(quiet: true);
          } else {
            _cancelInteractionPreview();
          }
        }
      }
    } else {
      _cancelInteractionPreview();
    }
    if (_activePointers.isEmpty && mounted) {
      setState(() => _dragLockedUntilRelease = false);
    }
  }

  void _onCanvasPointerCancel(PointerCancelEvent event) {
    _activePointers.remove(event.pointer);
    _cancelInteractionPreview();
    _dragLockedUntilRelease = true;
    if (_activePointers.isEmpty && mounted) {
      setState(() => _dragLockedUntilRelease = false);
    }
  }

  String _examText(String arabic, String english) =>
      _examLanguage == 'en' ? english : arabic;

  void _resetHistory() {
    _cancelInteractionPreview();
    _selectedElement = null;
    _showEditAction = false;
    _history = CommandHistoryController<List<ExamPage>>(
      initialState: List<ExamPage>.of(_pages),
      documentId: DocumentId(widget.document.id),
      initialRevision: Revision(0),
      admission: DocumentCoreAdmission(),
      engineValidationsFor: (pages) => [validatePagesForAdmission(pages)],
      requiredEngineIdsFor: (_) => ['E1'],
      persistState: (pages, revision) => _persistPagesSnapshot(pages),
    );
  }

  void _undo() {
    final result = _history.undo();
    if (!result.isAccepted) return;
    setState(() {
      _pages = List<ExamPage>.of(result.state!);
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _redo() {
    final result = _history.redo();
    if (!result.isAccepted) return;
    setState(() {
      _pages = List<ExamPage>.of(result.state!);
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _changed() {
    _documentChangeGeneration++;
    if (mounted) setState(() => _dirty = true);
  }

  void _saveMetadataOnBlur() {
    if (!_titleFocus.hasFocus && !_subjectFocus.hasFocus && _dirty) {
      _save(quiet: true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_dirty) {
      // Resolve the snapshot when this queued write actually runs. A commit
      // may still be updating the history state while dispose is enqueuing it.
      unawaited(
        _documentSaveQueue.run(() => ExamDatabase.instance.save(_document()))
            .catchError((Object _) {}),
      );
    }
    _title.dispose();
    _subject.dispose();
    _titleFocus.dispose();
    _subjectFocus.dispose();
    _zoomController.dispose();
    super.dispose();
  }

  ExamDocument _document({List<ExamPage>? pages}) => ExamDocument(
    id: widget.document.id,
    title: _title.text.trim().isEmpty ? 'امتحان بدون عنوان' : _title.text.trim(),
    subject: _subject.text.trim(),
    createdAt: widget.document.createdAt,
    schemaVersion: widget.document.schemaVersion,
    grade: widget.document.grade,
    pages: pages ?? _history.state,
    sheetSettings: _sheetSettings,
    examLanguage: _examLanguage,
    documentType: widget.document.documentType,
    testMonth: widget.document.testMonth,
  );

  Future<void> _persistPagesSnapshot(List<ExamPage> pages) =>
      _documentSaveQueue.run(
        () => ExamDatabase.instance.save(_document(pages: pages)),
      );

  Future<void> _save({bool quiet = false}) async {
    // Defer ordinary snapshots while an S2 candidate is staged or committing.
    // The attachments flow flushes the latest document after it closes.
    if (_history.hasStagedChanges || _history.isCommitting) {
      _saveQueued = true;
      return;
    }
    if (_saving) {
      _saveQueued = true;
      return;
    }
    _saveQueued = false;
    final saveGeneration = _documentChangeGeneration;
    setState(() => _saving = true);
    try {
      await _documentSaveQueue.run(
        () => ExamDatabase.instance.save(_document()),
      );
      if (!mounted) { return; }
      setState(() {
        _saving = false;
        final changedDuringSave =
            _documentChangeGeneration != saveGeneration;
        _dirty = _saveQueued || changedDuringSave;
        if (changedDuringSave) _saveQueued = true;
      });
      if (!quiet && !_saveQueued) {
        ScaffoldMessenger.of(context).showSnackBar(
          _noticeSnackBar(content: Text(_examText('تم حفظ الامتحان على الجهاز', 'Exam saved on this device'))),
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        _noticeSnackBar(content: Text('${_examText('تعذر الحفظ', 'Could not save')}: $error')),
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
      final storage = await AppStorage.create();
      final folder = await storage.ensureBrandingDirectory();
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
        examDate: _sheetSettings.examDate,
          examTitle: _sheetSettings.examTitle,
          semester: _sheetSettings.semester,
          academicYear: _sheetSettings.academicYear,
          instruction: _sheetSettings.instruction,
          examTime: _sheetSettings.examTime,
          lowerStripQuestionLabel: _sheetSettings.lowerStripQuestionLabel,
          lowerStripGradeLabel: _sheetSettings.lowerStripGradeLabel,
          gradeQuestionTitle: _sheetSettings.gradeQuestionTitle,
          gradeTotalTitle: _sheetSettings.gradeTotalTitle,
          gradeQuestionMarkTitle: _sheetSettings.gradeQuestionMarkTitle,
          gradeObtainedMarkTitle: _sheetSettings.gradeObtainedMarkTitle,

          questionGrades: _sheetSettings.questionGrades,
          studentNameLabel: _sheetSettings.studentNameLabel,
          managerName: _sheetSettings.managerName,
          teacherName: _sheetSettings.teacherName,
          logoPath: stored.path,
          showDefaultLogo: false,
          showWatermark: _sheetSettings.showWatermark,
          watermarkOpacity: _sheetSettings.watermarkOpacity,
          watermarkScale: _sheetSettings.watermarkScale,
        );
        _dirty = true;
      });
      _refreshCustomLogoAvailability(_sheetSettings.logoPath);
      await _save(quiet: true);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        _noticeSnackBar(content: Text('تعذر استبدال الشعار: $error')),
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
          examDate: _sheetSettings.examDate,
        examTitle: _sheetSettings.examTitle,
        semester: _sheetSettings.semester,
        academicYear: _sheetSettings.academicYear,
        instruction: _sheetSettings.instruction,
        examTime: _sheetSettings.examTime,
        lowerStripQuestionLabel: _sheetSettings.lowerStripQuestionLabel,
        lowerStripGradeLabel: _sheetSettings.lowerStripGradeLabel,
          gradeQuestionTitle: _sheetSettings.gradeQuestionTitle,
          gradeTotalTitle: _sheetSettings.gradeTotalTitle,
          gradeQuestionMarkTitle: _sheetSettings.gradeQuestionMarkTitle,
          gradeObtainedMarkTitle: _sheetSettings.gradeObtainedMarkTitle,

          questionGrades: _sheetSettings.questionGrades,
        studentNameLabel: _sheetSettings.studentNameLabel,
        managerName: _sheetSettings.managerName,
        teacherName: _sheetSettings.teacherName,
        // Switching to the default logo must preserve the last custom logo.
        logoPath: _sheetSettings.logoPath,
        showDefaultLogo: true,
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
        final storage = await AppStorage.create();
        final assetRoot = await storage.ensureRestoredAssetsDirectory(_uuid.v4());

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
          setState(() {
      _pageIndex = index;
      if (_selectedElement?.pageId != _page.id) {
        _selectedElement = null;
        _showEditAction = false;
      }
    });
          await WidgetsBinding.instance.endOfFrame;
        }
        // Capture only after the selected page and all structured attachments
        // have completed their frame; this prevents stale/partial PDF pages.
        await WidgetsBinding.instance.endOfFrame;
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
      if (!mounted) return;
      // Keep the exam title intact; sanitize only the destination filename.
      final safeDocumentName = _title.text
          .trim()
          .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]'), '_')
          .replaceAll(RegExp(r'\s+'), ' ')
          .replaceAll(RegExp(r'[. ]+$'), '')
          .trim();
      final pdfFileBaseName =
          safeDocumentName.isEmpty ? 'امتحان' : safeDocumentName;
      if (printAfter) {
        // Printing is independent from export: send the generated PDF bytes
        // directly to Android's print service without creating a user file.
        await Printing.layoutPdf(
          onLayout: (_) async => Uint8List.fromList(bytes),
          name: '$pdfFileBaseName.pdf',
        );
      } else {
        // Android's system document picker (SAF) lets the user choose a
        // visible destination. Never write the final PDF into app-private
        // Documents/Support storage.
        final savedLocation = await FilePicker.platform.saveFile(
          dialogTitle: 'حفظ نسخة PDF من الامتحان',
          fileName: '$pdfFileBaseName.pdf',
          type: FileType.custom,
          allowedExtensions: ['pdf'],
          bytes: Uint8List.fromList(bytes),
        );
        if (savedLocation == null) return;
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            _noticeSnackBar(content: const Text('تم تصدير ملف PDF إلى الموقع الذي اخترته.')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          _noticeSnackBar(content: Text('تعذر تصدير PDF: $e')),
        );
      }
    } finally {
      if (mounted && _pageIndex != originalPage) setState(() => _pageIndex = originalPage);
    }
  }

  void _setElements(List<ExamElement> elements) {
    setState(() {
      final page = _page;
      _pages[_pageIndex] = ExamPage(id: page.id, width: page.width, height: page.height, isImportedPdf: page.isImportedPdf, elements: elements);
      _dirty = true;
    });
    _resetHistory();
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
      final storage = await AppStorage.create();
      final originals = await storage.ensureImportedPdfOriginalsDirectory();
      final pageImages = await storage.ensureImportedPdfPageImagesDirectory();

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
          _refreshCustomLogoAvailability(_sheetSettings.logoPath);
          _examLanguage = embeddedProject.examLanguage;
          _pageIndex = 0;
          
          _dirty = true;
        });
        _resetHistory();
        await _save(quiet: true);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            _noticeSnackBar(content: Text('تمت استعادة مشروع الامتحان وعناصره من ملف PDF.')),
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
              final safeBounds = clampImportedPdfTextBounds(
                x: bounds.left * scaleX,
                y: bounds.top * scaleY,
                width: bounds.width * scaleX,
                height: bounds.height * scaleY,
              );
              final x = safeBounds.x;
              final y = safeBounds.y;
              final width = safeBounds.width;
              final height = safeBounds.height;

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
              id: _uuid.v4(),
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
      _resetHistory();
      await _save(quiet: true);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          _noticeSnackBar(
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
        _noticeSnackBar(content: Text('تعذر استيراد ملف PDF: $error')),
      );
    }
  }



  String _isolateNumbersForRtl(String value) => value.replaceAllMapped(
    RegExp(r'[0-9٠-٩۰-۹]+'),
    (match) => '\u2066${match.group(0)}\u2069',
  );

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
        child: QuestionContentView(
          content: element.content,
          style: style,
          textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
          textAlign: alignment,
          scale: scale,
          fullPageUsableHeight: (_questionBottomY - _questionStartY) * scale,
          formatText: _examLanguage == 'en' ? null : _isolateNumbersForRtl,
        ),
      );
    }
    return Text(
      _examLanguage == 'en'
          ? element.content
          : _isolateNumbersForRtl(element.content),
      textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
      textAlign: alignment,
      style: style,
    );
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
    final textAlign = _examLanguage == 'en' ? TextAlign.left : TextAlign.right;
    final maxWidth = _questionWidth - 34;
    final parsed = parseQuestionContent(value);
    final double contentHeight = switch (parsed) {
      PlainQuestionText(:final text) => QuestionLayout.measureHeight(
          text,
          fontSize,
          maxWidth: maxWidth,
          isBold: isBold,
          isItalic: isItalic,
          textDirection: textDirection,
          textAlign: textAlign,
        ),
      OpaqueQuestionPayload() => QuestionLayout.measureHeight(
          QuestionContentView.opaqueNoticeText,
          fontSize,
          maxWidth: maxWidth,
          isBold: true,
          isItalic: false,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
        ),
      StructuredQuestionPayload(:final payload) => () {
          final constraints = questionContentConstraintsForWidth(
            contentWidth: maxWidth,
            fullPageUsableHeight: _questionBottomY - _questionStartY - 8,
          );
          final result = QuestionLayoutPlan.calculate(
            payload: payload,
            constraints: constraints,
            remainingHeight: _questionBottomY - _questionStartY - 8,
            fontSize: fontSize,
            measureText: buildQuestionTextMeasureCallback(
              textDirection: textDirection,
              textAlign: textAlign,
            ),
          );
          return switch (result) {
            QuestionLayoutSuccess(:final plan) =>
              plan.totalHeight + QuestionLayout.verticalPadding,
            QuestionLayoutFailure(:final status) => QuestionLayout.measureHeight(
                layoutFailureMessage(status),
                10.5,
                maxWidth: maxWidth,
                isBold: true,
                isItalic: false,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
              ),
          };
        }(),
    };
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

  /// Returns logical groups in reading order without flattening stored fragments.
  List<List<ExamElement>> _questionGroups() => _questionGroupsFromPages(_pages);

  List<List<ExamElement>> _questionGroupsFromPages(List<ExamPage> sourcePages) {
    final grouped = <String, List<ExamElement>>{};
    for (final page in sourcePages) {
      final questions = page.elements.where((e) => e.type == 'question').toList()
        ..sort((a, b) => a.y.compareTo(b.y));
      for (final part in questions) {
        final key = part.questionGroupId ?? part.id;
        (grouped[key] ??= <ExamElement>[]).add(part);
      }
    }
    final groups = grouped.values.toList();
    for (final parts in groups) {
      parts.sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
    }

    // The legacy question_grades field is explicitly keyed by visible
    // question order. Migrate it only when the complete list maps one-to-one
    // to logical questions and no identity-bound grade exists yet.
    final identityGrades = groups.map((parts) {
      for (final part in parts) {
        if (part.sideLabelLeft.trim().isNotEmpty) return part.sideLabelLeft;
      }
      return '';
    }).toList(growable: false);
    if (ExamGradeGridLayout.canResolveLegacyQuestionGrades(
      logicalQuestionCount: groups.length,
      legacyGrades: _sheetSettings.questionGrades,
      identityGradeLabels: identityGrades,
    )) {
      return [
        for (var groupIndex = 0; groupIndex < groups.length; groupIndex++)
          [
            for (var partIndex = 0;
                partIndex < groups[groupIndex].length;
                partIndex++)
              _copyQuestionPart(
                groups[groupIndex][partIndex],
                sideLabelLeft: partIndex == 0
                    ? _sheetSettings.questionGrades[groupIndex]?.toString() ?? ''
                    : groups[groupIndex][partIndex].sideLabelLeft,
              ),
          ],
      ];
    }
    return groups;
  }

  ExamElement _copyQuestionPart(
    ExamElement part, {
    String? sideLabelLeft,
  }) => ExamElement(
    id: part.id, type: part.type, x: part.x, y: part.y,
    width: part.width, height: part.height, content: part.content,
    fontSize: part.fontSize, isBold: part.isBold, isItalic: part.isItalic,
    textAlignment: part.textAlignment, sideLabelRight: part.sideLabelRight,
    sideLabelLeft: sideLabelLeft ?? part.sideLabelLeft,
    questionGroupId: part.questionGroupId, segmentIndex: part.segmentIndex,
    segmentCount: part.segmentCount,
  );

  /// Purely reflows question groups across [sourcePages] while retaining
  /// non-question elements. Throws [StateError] when a question exceeds a
  /// single page or reflow exceeds the 3-page limit.
  List<ExamPage> _computeReflowedQuestionPages(
    List<ExamPage> sourcePages,
    List<List<ExamElement>> groups, {
    String Function()? nextPageId,
  }) {
    final rebuilt = List<List<ExamElement>>.generate(
      sourcePages.length,
      (i) => sourcePages[i].elements.where((e) => e.type != 'question').toList(),
    );
    var pageIndex = 0;
    var cursorY = _questionStartY;
    var pageQuestionCount = 0;
    for (final group in groups) {
      if (pageQuestionCount >= 6) {
        pageIndex++;
        cursorY = _questionStartY;
        pageQuestionCount = 0;
      }
      pageQuestionCount++;
      final parts = List<ExamElement>.of(group)
        ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
      for (final part in parts) {
        if (part.height > _questionBottomY - _questionStartY) {
          throw StateError(
            'أحد الأسئلة أو ملحقاته يتجاوز مساحة الصفحة الواحدة؛ لم يُحفظ التغيير.',
          );
        }
        if (cursorY + part.height > _questionBottomY &&
            cursorY > _questionStartY) {
          pageIndex++;
          cursorY = _questionStartY;
          // A continuation fragment does not consume a new question slot.
          pageQuestionCount = 0;
        }
        if (pageIndex >= 3) {
          throw StateError(
            'تجاوزت الأسئلة مساحة الصفحات الثلاث؛ لم يُحفظ التغيير.',
          );
        }
        while (pageIndex >= rebuilt.length) {
          rebuilt.add(<ExamElement>[]);
        }
        rebuilt[pageIndex].add(ExamElement(
          id: part.id, type: part.type, x: part.x, y: cursorY,
          width: part.width, height: part.height, content: part.content,
          fontSize: part.fontSize, isBold: part.isBold, isItalic: part.isItalic,
          textAlignment: part.textAlignment, sideLabelRight: part.sideLabelRight,
          sideLabelLeft: part.sideLabelLeft, questionGroupId: part.questionGroupId,
          segmentIndex: part.segmentIndex, segmentCount: part.segmentCount,
        ));
        cursorY += part.height + _questionGap;
      }
    }
    return List<ExamPage>.unmodifiable(
      List.generate(rebuilt.length, (i) {
        final old = i < sourcePages.length ? sourcePages[i] : const ExamPage();
        final resolvedId = old.id ?? (nextPageId?.call() ?? _uuid.v4());
        return ExamPage(
          id: resolvedId,
          width: old.width,
          height: old.height,
          isImportedPdf: old.isImportedPdf,
          elements: rebuilt[i],
        );
      }),
    );
  }

  /// Rebuilds question positions while retaining non-question page elements.
  Future<bool> _rebuildQuestionGroups(List<List<ExamElement>> groups) async {
    final List<ExamPage> nextPages;
    try {
      nextPages = _computeReflowedQuestionPages(_pages, groups);
    } on StateError catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(_noticeSnackBar(
          content: Text(error.message),
        ));
      }
      return false;
    }
    if (!mounted) return false;
    setState(() {
      _pages = List<ExamPage>.of(nextPages);
      _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      _dirty = true;
    });
    _resetHistory();
    await _save(quiet: true);
    return true;
  }

  List<ExamElement> _logicalQuestions() =>
      QuestionSidePanelsPainter.logicalQuestions(
        _questionGroups().expand((group) => group),
      );

  ExamElement? _findElementInPages(List<ExamPage> pages, String elementId) {
    for (final page in pages) {
      for (final item in page.elements) {
        if (item.id == elementId) return item;
      }
    }
    return null;
  }

  String _canonicalPagesDigest(List<ExamPage> pages) {
    Object? canonicalize(Object? value) {
      if (value is double && !value.isFinite) {
        if (value.isNaN) return 'NaN';
        return value.isNegative ? '-Infinity' : 'Infinity';
      }
      if (value is Map) {
        return <String, Object?>{
          for (final entry in value.entries)
            entry.key.toString(): canonicalize(entry.value),
        };
      }
      if (value is Iterable) {
        return value.map(canonicalize).toList(growable: false);
      }
      return value;
    }

    return jsonEncode(
      pages.map((page) => canonicalize(page.toMap())).toList(growable: false),
    );
  }

  NoonDocumentCommand<List<ExamPage>> _buildQuestionAttachmentCommand({
    required ExamElement previousElement,
    required String groupId,
    required String numberLabel,
    required String nextContent,
    required double nextFontSize,
    required bool nextBold,
    required bool nextItalic,
    required String nextAlignment,
    required String nextSideLabelLeft,
    required String operationId,
    required Revision expectedBaseRevision,
  }) {
    final generatedOverflowPageId = _uuid.v4();

    List<ExamPage> transform(
      List<ExamPage> currentPages, {
      required String content,
      required double fontSize,
      required bool isBold,
      required bool isItalic,
      required String textAlignment,
      required String sideLabelLeft,
      required double? fixedHeight,
    }) {
      if (!validateQuestionContentForAdmission(content)) {
        throw StateError('محتوى السؤال غير صالح للاعتماد.');
      }
      final existing = _findElementInPages(currentPages, previousElement.id);
      if (existing == null) {
        throw StateError('لم يتم العثور على السؤال المطلوب تحديثه.');
      }
      final nextHeight = fixedHeight ??
          _measureQuestionHeight(
            content,
            fontSize,
            isBold: isBold,
            isItalic: isItalic,
            questionNumberLabel: existing.segmentIndex == 0 ? numberLabel : '',
            sideLabelRight: existing.sideLabelRight,
            sideLabelLeft: existing.segmentIndex == 0 ? sideLabelLeft : '',
          );
      if (nextHeight > _questionBottomY - _questionStartY - 8) {
        throw StateError(
          'السؤال وملحقاته أطول من المساحة المتاحة في صفحة واحدة؛ لم يُحفظ التغيير.',
        );
      }
      final updatedElement = ExamElement(
        id: existing.id,
        type: 'question',
        x: existing.x,
        y: existing.y,
        width: existing.width,
        height: nextHeight,
        content: content,
        fontSize: fontSize,
        isBold: isBold,
        isItalic: isItalic,
        textAlignment: textAlignment,
        sideLabelRight: existing.sideLabelRight,
        sideLabelLeft: sideLabelLeft,
        questionGroupId: groupId,
        segmentIndex: existing.segmentIndex,
        segmentCount: existing.segmentCount,
      );

      final groups = _questionGroupsFromPages(currentPages);
      final groupIndex = groups.indexWhere(
        (group) => (group.first.questionGroupId ?? group.first.id) == groupId,
      );
      if (groupIndex < 0) {
        groups.add([updatedElement]);
      } else {
        final parts = List<ExamElement>.of(groups[groupIndex]);
        final partIdx = parts.indexWhere((part) => part.id == existing.id);
        if (partIdx < 0) {
          parts.add(updatedElement);
        } else {
          parts[partIdx] = updatedElement;
        }
        groups[groupIndex] = parts;
      }
      return _computeReflowedQuestionPages(
        currentPages,
        groups,
        nextPageId: () => generatedOverflowPageId,
      );
    }

    return NoonDocumentCommand<List<ExamPage>>(
      operationId: OperationId(operationId),
      documentId: _history.documentId,
      expectedBaseRevision: expectedBaseRevision,
      candidateDigest: (candidate) =>
          CandidateDigest(_canonicalPagesDigest(candidate)),
      apply: (current) => transform(
        current,
        content: nextContent,
        fontSize: nextFontSize,
        isBold: nextBold,
        isItalic: nextItalic,
        textAlignment: nextAlignment,
        sideLabelLeft: nextSideLabelLeft,
        fixedHeight: null,
      ),
      invert: (current) => transform(
        current,
        content: previousElement.content,
        fontSize: previousElement.fontSize ?? 15,
        isBold: previousElement.isBold,
        isItalic: previousElement.isItalic,
        textAlignment: previousElement.textAlignment,
        sideLabelLeft: previousElement.sideLabelLeft,
        fixedHeight: previousElement.height,
      ),
    );
  }

  Future<void> _handleEditPencilTap(ExamElement element) async {
    final route = resolveElementEditRoute(element.type);
    if (route == ElementEditRoute.none) return;
    if (mounted) {
      setState(() => _showEditAction = false);
    }
    if (route == ElementEditRoute.freeTransformHandles) {
      // Keep the selected element active so E1 move/resize handles stay ready.
      return;
    }
    await _openQuestionAttachments(element);
  }

  Future<void> _openQuestionAttachments(ExamElement element) async {
    final groupId = element.questionGroupId ?? element.id;
    final groups = _questionGroups();
    final groupIndex = groups.indexWhere((group) =>
      (group.first.questionGroupId ?? group.first.id) == groupId);
    final ordinal = groupIndex < 0 ? groups.length + 1 : groupIndex + 1;
    final numberLabel = QuestionSidePanelsPainter.questionNumberLabel(
      ordinal, isEnglish: _examLanguage == 'en',
    );
    final textDirection =
        _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl;
    final textAlign =
        _examLanguage == 'en' ? TextAlign.left : TextAlign.right;
    _QuestionEditResult? pendingBaseEdit;
    _QuestionEditResult? pendingBaseEditBeforeLatest;
    final dirtyBeforeAttachments = _dirty;
    final changeGenerationBeforeAttachments = _documentChangeGeneration;

    final updatedContent = await showQuestionAttachmentsSheet(
      context,
      initialContent: element.content,
      contentWidth: _questionWidth - 34,
      fullPageUsableHeight: _questionBottomY - _questionStartY - 8,
      fontSize: element.fontSize ?? 15,
      textDirection: textDirection,
      textAlign: textAlign,
      isEnglish: _examLanguage == 'en',
      history: _history,
      elementId: element.id,
      onBaseTextEditStaged: (accepted) {
        if (!accepted) pendingBaseEdit = pendingBaseEditBeforeLatest;
        pendingBaseEditBeforeLatest = null;
      },
      commandBuilder: ({
        required String nextContent,
        required String operationId,
        required Revision expectedBaseRevision,
      }) {
        final previous =
            _findElementInPages(_history.stagedState, element.id) ?? element;
        final capturedBaseEdit = pendingBaseEdit;
        return _buildQuestionAttachmentCommand(
          previousElement: previous,
          groupId: groupId,
          numberLabel: numberLabel,
          nextContent: nextContent,
          nextFontSize: capturedBaseEdit?.fontSize ?? previous.fontSize ?? 15,
          nextBold: capturedBaseEdit?.isBold ?? previous.isBold,
          nextItalic: capturedBaseEdit?.isItalic ?? previous.isItalic,
          nextAlignment:
              capturedBaseEdit?.textAlignment ?? previous.textAlignment,
          nextSideLabelLeft:
              capturedBaseEdit?.sideLabelLeft ?? previous.sideLabelLeft,
          operationId: operationId,
          expectedBaseRevision: expectedBaseRevision,
        );
      },
      onEditBaseText: (currentBaseText) async {
        final current =
            _findElementInPages(_history.stagedState, element.id) ?? element;
        final result = await Navigator.of(context).push<_QuestionEditResult>(
          MaterialPageRoute(builder: (_) => _QuestionEditorPage(
            initialText: currentBaseText,
            initialFontSize: pendingBaseEdit?.fontSize ?? current.fontSize ?? 15,
            initialBold: pendingBaseEdit?.isBold ?? current.isBold,
            initialItalic: pendingBaseEdit?.isItalic ?? current.isItalic,
            initialAlignment:
                pendingBaseEdit?.textAlignment ?? current.textAlignment,
            initialSideLabelLeft:
                pendingBaseEdit?.sideLabelLeft ?? current.sideLabelLeft,
            isEnglish: _examLanguage == 'en',
            title: 'تحرير السؤال',
          )),
        );
        if (result == null) return null;
        pendingBaseEditBeforeLatest = pendingBaseEdit;
        pendingBaseEdit = result;
        return result.text;
      },
    );
    if (!mounted) return;
    final committedAttachments = updatedContent != null;
    setState(() {
      if (committedAttachments) {
        _pages = List<ExamPage>.of(_history.state);
        _pageIndex = _pageIndex.clamp(0, _pages.length - 1).toInt();
      }
      final changedWhileAttachmentsOpen =
          _documentChangeGeneration != changeGenerationBeforeAttachments;
      _dirty = committedAttachments
          ? changedWhileAttachmentsOpen || _saveQueued
          : dirtyBeforeAttachments || changedWhileAttachmentsOpen || _saveQueued;
    });
    if (_dirty || _saveQueued) await _save(quiet: true);
  }

  Future<void> _edit(ExamElement element) async {
    final groupId = element.questionGroupId ?? element.id;
    final groups = _questionGroups();
    final groupIndex = groups.indexWhere((group) =>
      (group.first.questionGroupId ?? group.first.id) == groupId);
    final existing = groupIndex < 0 ? <ExamElement>[] : groups[groupIndex];
    final source = existing.isEmpty ? element : existing.first;
    final segments = existing.isEmpty ? <ExamElement>[element] : existing;
    final parsedSegments = segments
        .map((part) => parseQuestionContent(part.content))
        .toList(growable: false);
    if (parsedSegments.any((parsed) => parsed is OpaqueQuestionPayload)) {
      ScaffoldMessenger.of(context).showSnackBar(_noticeSnackBar(
        content: const Text(
          'هذا السؤال يحتوي محتوى محفوظاً بصيغته الخام ولا يمكن تعديله.',
        ),
      ));
      return;
    }
    final ordinal = groupIndex < 0 ? groups.length + 1 : groupIndex + 1;
    final numberLabel = QuestionSidePanelsPainter.questionNumberLabel(
      ordinal, isEnglish: _examLanguage == 'en',
    );

    // Edit each stored fragment independently. This keeps segment IDs,
    // order, and group identity intact instead of flattening a multi-page
    // question into one element.
    final editedSegments = <_QuestionEditResult>[];
    for (var index = 0; index < segments.length; index++) {
      final part = segments[index];
      final parsed = parsedSegments[index];
      final initialText = switch (parsed) {
        PlainQuestionText(:final text) => text,
        StructuredQuestionPayload(:final payload) => payload.text,
        OpaqueQuestionPayload() => '',
      };
      final result = await Navigator.of(context).push<_QuestionEditResult>(
        MaterialPageRoute(builder: (_) => _QuestionEditorPage(
          initialText: initialText,
          initialFontSize: part.fontSize ?? source.fontSize ?? 15,
          initialBold: part.isBold,
          initialItalic: part.isItalic,
          initialAlignment: part.textAlignment,
          initialSideLabelLeft: index == 0
              ? segments.map((segment) => segment.sideLabelLeft)
                  .firstWhere((label) => label.trim().isNotEmpty, orElse: () => '')
              : '',
          isEnglish: _examLanguage == 'en',
          title: segments.length == 1
              ? 'تحرير السؤال'
              : 'تحرير الجزء ${index + 1} من ${segments.length}',
        )),
      );
      if (result == null || !mounted) return;
      editedSegments.add(result);
    }

    final updatedParts = <ExamElement>[];
    for (var index = 0; index < segments.length; index++) {
      final part = segments[index];
      final parsed = parsedSegments[index];
      final result = editedSegments[index];
      final isFirst = index == 0;
      final nextContent = switch (parsed) {
        PlainQuestionText() => result.text,
        StructuredQuestionPayload(:final payload) =>
          serializeQuestionAfterAttachmentChange(
            QuestionPayload(text: result.text, slots: payload.slots),
          ),
        OpaqueQuestionPayload(:final rawContent) => rawContent,
      };
      final height = _measureQuestionHeight(
        nextContent,
        result.fontSize,
        isBold: result.isBold,
        isItalic: result.isItalic,
        questionNumberLabel: isFirst ? numberLabel : '',
        sideLabelRight: part.sideLabelRight,
        sideLabelLeft: isFirst ? result.sideLabelLeft : '',
      );
      if (height > _questionBottomY - _questionStartY - 8) {
        ScaffoldMessenger.of(context).showSnackBar(_noticeSnackBar(
          content: Text(
            segments.length == 1
                ? 'نص السؤال أطول من المساحة المتاحة في صفحة واحدة؛ اختصر السؤال أو قلّل حجم الخط.'
                : 'أحد أجزاء السؤال أطول من المساحة المتاحة في صفحة واحدة؛ لم يُحفظ أي تغيير.',
          ),
        ));
        return;
      }
      updatedParts.add(ExamElement(
        id: part.id,
        type: 'question',
        x: part.x,
        y: part.y,
        width: part.width,
        height: height,
        content: nextContent,
        fontSize: result.fontSize,
        isBold: result.isBold,
        isItalic: result.isItalic,
        textAlignment: result.textAlignment,
        sideLabelRight: part.sideLabelRight,
        sideLabelLeft: isFirst ? result.sideLabelLeft : '',
        questionGroupId: groupId,
        segmentIndex: part.segmentIndex,
        segmentCount: part.segmentCount,
      ));
    }

    if (groupIndex < 0) {
      groups.add(updatedParts);
    } else {
      groups[groupIndex] = updatedParts;
    }
    await _rebuildQuestionGroups(groups);
  }

  Future<bool> _deleteQuestion(ExamElement question) async {
    final id = question.questionGroupId ?? question.id;
    final groups = _questionGroups()..removeWhere((group) =>
      (group.first.questionGroupId ?? group.first.id) == id);
    return _rebuildQuestionGroups(groups);
  }

  Future<bool> _reorderQuestions(List<ExamElement> reordered) async {
    final current = _questionGroups();
    final byId = <String, List<ExamElement>>{
      for (final group in current)
        (group.first.questionGroupId ?? group.first.id): group,
    };
    final ordered = <List<ExamElement>>[];
    for (final question in reordered) {
      final id = question.questionGroupId ?? question.id;
      final group = byId.remove(id);
      if (group == null) return false;
      ordered.add(group);
    }
    if (byId.isNotEmpty) return false;
    return _rebuildQuestionGroups(ordered);
  }
  Future<void> _manageQuestions() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamQuestionsPage(
        questions: _logicalQuestions(),
        documentType: widget.document.documentType,
        onEdit: (question) => _edit(question),
        onDelete: _deleteQuestion,
        onReorder: _reorderQuestions,
        onAdd: () => _add('question'),
      ),
    ));
    if (mounted) setState(() {});
  }

  void _addPage() {
    if (_pages.length >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        _noticeSnackBar(content: Text('الحد الأقصى للامتحان ثلاث صفحات.')),
      );
      return;
    }
    setState(() {
      _pages.add(ExamPage(id: _uuid.v4()));
      _pageIndex = _pages.length - 1;
      
      _dirty = true;
    });
    _resetHistory();
    _save(quiet: true);
  }


  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    if (_zoomMode && index != _pageIndex) {
      _zoomInitialCenterPending = true;
      _zoomCenteredPageIndex = -1;
      _zoomCenteredPageSize = null;
      _zoomReady = false;
      _zoomCanPan = false;
    }
    if (index != _pageIndex) _cancelInteractionPreview();
    setState(() {
      if (index != _pageIndex) {
        _selectedElement = null;
        _showEditAction = false;
      }
      _pageIndex = index;
    });
  }

  SnackBar _noticeSnackBar({required Widget content}) {
    return SnackBar(
      content: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width - 48,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFF263238),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: DefaultTextStyle.merge(
                style: const TextStyle(color: Colors.white, fontSize: 14),
                child: content,
              ),
            ),
          ),
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.only(bottom: 18),
      duration: const Duration(seconds: 3),
    );
  }

  Future<void> _deleteCurrentPage() async {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        _noticeSnackBar(content: Text('يجب أن يحتوي الامتحان على ورقة واحدة على الأقل.')),
      );
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => buildExamConfirmationDialog(
        context: dialogContext,
        title: 'حذف الصفحة',
        message: 'هل تريد حذف الورقة ${_pageIndex + 1} وجميع محتوياتها؟',
        actions: [
          Row(
            mainAxisSize: MainAxisSize.max,
            textDirection: TextDirection.rtl,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('إلغاء'),
              ),
              const Spacer(),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('حذف'),
              ),
            ],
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
    _resetHistory();
    await _save(quiet: true);
  }


  Future<void> _enterZoomMode() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (!mounted) return;
    _zoomController.value = Matrix4.identity();
    _zoomInitialCenterPending = true;
    _zoomReady = false;
    _zoomViewportSize = null;
    _zoomCenteredPageIndex = -1;
    setState(() {
      _zoomMode = true;
      _zoomCanPan = false;
    });
  }

  Future<void> _exitZoomMode() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    if (!mounted) return;
    _zoomController.value = Matrix4.identity();
    _zoomReady = false;
    _zoomViewportSize = null;
    _zoomCenteredPageIndex = -1;
    _zoomInitialCenterPending = false;
    setState(() {
      _zoomMode = false;
      _zoomCanPan = false;
    });
  }

  void _syncZoomPanState() {
    // InteractiveViewer enforces minScale: 1.0 continuously, so the paper
    // naturally stops at its fitted size without a post-gesture reset.
    final canPan = _zoomController.value.getMaxScaleOnAxis() > 1.02;
    if (mounted && canPan != _zoomCanPan) {
      setState(() => _zoomCanPan = canPan);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_zoomMode,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop && _zoomMode) {
        _exitZoomMode();
      }
    },
    child: Directionality(
    textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
    child: Scaffold(
      backgroundColor: const Color(0xFFF0F1F3),
      appBar: _zoomMode ? null : PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Color(0xFF30363E),
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: Container(
            color: const Color(0xFF30363E),
            padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: AppBar(
              primary: false,
              systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Color(0xFF30363E),
                statusBarIconBrightness: Brightness.light,
                statusBarBrightness: Brightness.dark,
                systemNavigationBarColor: Color(0xFF30363E),
                systemNavigationBarIconBrightness: Brightness.light,
              ),
              automaticallyImplyLeading: false,
              centerTitle: true,
              toolbarHeight: 56,
              backgroundColor: const Color(0xFF30363E),
              foregroundColor: Colors.white,
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
        leadingWidth: 56,
        leading: IconButton(
          tooltip: 'رجوع',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_forward_rounded),
        ),
        title: Directionality(
          textDirection: _examLanguage == 'en' ? TextDirection.ltr : TextDirection.rtl,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Text(
              [
                _subject.text.trim(),
                widget.document.grade.trim(),
              ].where((value) => value.isNotEmpty).join(' • ').isEmpty
                  ? 'اسم الامتحان'
                  : [
                      _subject.text.trim(),
                      widget.document.grade.trim(),
                    ].where((value) => value.isNotEmpty).join(' • '),
              maxLines: 1,
              softWrap: false,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 19,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
              actions: [
                PopupMenuButton<String>(
                  tooltip: 'المزيد من الخيارات',
                  icon: const Icon(Icons.more_vert),
                  onSelected: (action) {
                    if (action == 'save' && !_saving) _save();
                    if (action == 'pdf') _exportPdf();
                    if (action == 'print') _exportPdf(printAfter: true);
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'save',
                      child: ListTile(
                        leading: const Icon(Icons.save_outlined),
                        title: const Text('حفظ الامتحان'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    PopupMenuItem(
                      value: 'pdf',
                      child: ListTile(
                        leading: const Icon(Icons.picture_as_pdf_outlined),
                        title: const Text('تصدير PDF'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    PopupMenuItem(
                      value: 'print',
                      child: ListTile(
                        leading: const Icon(Icons.print_outlined),
                        title: const Text('طباعة'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ),
        ),
      ),
      body: _zoomMode
          ? SafeArea(top: true, bottom: false, child: Column(children: [
              _buildPageTabs(),
              Expanded(child: LayoutBuilder(builder: (context, constraints) {
                const horizontalInset = 12.0;
                const verticalInset = 12.0;
                final pageWidth = _page.width.isFinite && _page.width > 0
                    ? _page.width
                    : 595.0;
                final pageHeight = _page.height.isFinite && _page.height > 0
                    ? _page.height
                    : 842.0;
                final pageSize = PageSize(pageWidth, pageHeight);
                final availableWidth = (constraints.maxWidth - horizontalInset * 2)
                    .clamp(1.0, double.infinity).toDouble();
                final availableHeight = (constraints.maxHeight - verticalInset * 2)
                    .clamp(1.0, double.infinity).toDouble();
                final availableViewport = ViewportSize(
                  availableWidth,
                  availableHeight,
                );
                final fitCamera = fitPageToViewport(pageSize, availableViewport);
                final fitScale = fitCamera.fitScale;
                final viewportSize = Size(constraints.maxWidth, constraints.maxHeight);
                final pageIndex = _pageIndex;
                final needsCentering = _zoomInitialCenterPending ||
                    _zoomViewportSize != viewportSize ||
                    _zoomCenteredPageIndex != pageIndex ||
                    _zoomCenteredPageSize != pageSize;
                if (needsCentering) {
                  // Keep the paper unpainted while the system-bar transition
                  // settles and the viewport's final dimensions are measured.
                  _zoomReady = false;
                  _zoomInitialCenterPending = false;
                  _zoomViewportSize = viewportSize;
                  _zoomCenteredPageIndex = pageIndex;
                  _zoomCenteredPageSize = pageSize;
                  final centerX = fitCamera.tx + horizontalInset;
                  final centerY = fitCamera.ty + verticalInset;
                  final fitTransform = Matrix4.translationValues(
                    centerX,
                    centerY,
                    0,
                  );
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted ||
                        !_zoomMode ||
                        _zoomViewportSize != viewportSize ||
                        _zoomCenteredPageIndex != pageIndex) {
                      return;
                    }
                    _zoomController.value = Matrix4.copy(fitTransform);
                    _syncZoomPanState();
                    // Wait one additional frame before revealing the paper.
                    // If Android reports a final inset/viewport change, the
                    // next layout pass recenters it while it remains hidden.
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (!mounted ||
                          !_zoomMode ||
                          _zoomViewportSize != viewportSize ||
                          _zoomCenteredPageIndex != pageIndex) {
                        return;
                      }
                      if (!_zoomReady) setState(() => _zoomReady = true);
                    });
                  });
                }
                return IgnorePointer(
                  ignoring: !_zoomReady,
                  child: Opacity(
                    opacity: _zoomReady ? 1 : 0,
                    child: InteractiveViewer(
                  transformationController: _zoomController,
                  minScale: 1.0,
                  maxScale: 4.0,
                  constrained: false,
                  boundaryMargin: EdgeInsets.zero,
                  panEnabled: _zoomCanPan,
                  scaleEnabled: true,
                  clipBehavior: Clip.hardEdge,
                  onInteractionUpdate: (_) => _syncZoomPanState(),
                  onInteractionEnd: (_) => _syncZoomPanState(),
                  child: _buildPaperCanvas(fitScale),
                    ),
                  ),
                );
              })),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
                  child: Center(
                    child: SizedBox(
                      width: 56,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: _exitZoomMode,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(56, 48),
                          maximumSize: const Size(56, 48),
                          padding: EdgeInsets.zero,
                                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Icon(Icons.fullscreen_exit, size: 24),
                      ),
                    ),
                  ),
                ),
              ),
            ]))
          : Column(children: [
        // Persistent page and history actions.
        Container(
          key: const ValueKey('exam-page-toolbar'),
          height: 48,
          width: double.infinity,
          color: Colors.white,
          padding: const EdgeInsetsDirectional.only(start: 8, end: 8),
          alignment: Alignment.centerLeft,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                _pageToolbarButton(
                  icon: Icons.undo,
                  tooltip: 'تراجع',
                  enabled: _history.undoStack.isNotEmpty,
                  color: const Color(0xFF263238),
                  onPressed: _undo,
                ),
                _pageToolbarButton(
                  icon: Icons.redo,
                  tooltip: 'إعادة',
                  enabled: _history.redoStack.isNotEmpty,
                  color: const Color(0xFF263238),
                  onPressed: _redo,
                ),
                const SizedBox(width: 4),
                Container(
                  width: 1,
                  height: 20,
                  color: const Color(0xFFD5DCE2),
                ),
                const SizedBox(width: 4),
                _pageToolbarButton(
                  icon: Icons.note_add_outlined,
                  tooltip: 'إضافة ورقة',
                  enabled: _pages.length < 3,
                  color: const Color(0xFF536F84),
                  onPressed: _addPage,
                ),
                _pageToolbarButton(
                  icon: Icons.delete_outline,
                  tooltip: 'حذف الورقة',
                  enabled: _pages.length > 1,
                  color: const Color(0xFFE04B4B),
                  onPressed: _deleteCurrentPage,
                ),
                const Spacer(),
                SizedBox(
                  width: 76,
                  height: 30,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: _dirty
                        ? const Text(
                            'غير محفوظ',
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              color: Color(0xFF8A6D3B),
                              fontSize: 10,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildPageTabs(),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          final scale = ((constraints.maxWidth - 24) / 595).clamp(0.45, 1.0);
          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Center(child: _buildPaperCanvas(scale, key: _paperKey)),
          );
        })),
        SafeArea(
          top: false,
          child: Container(
            key: const ValueKey('exam-bottom-toolbar'),
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(8, 7, 8, 10),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(children: [
                Expanded(
                  flex: 4,
                  child: _tool(Icons.quiz_outlined, 'إدارة الأسئلة', _manageQuestions),
                ),
                const SizedBox(width: 6),
                Expanded(
                  flex: 2,
                  child: _tool(Icons.zoom_in, null, _enterZoomMode),
                ),
                const SizedBox(width: 6),
                Expanded(
                  flex: 4,
                  child: _tool(Icons.tune, 'تنسيق الورقة', _editSheetSettings),
                ),
              ]),
            )),
        ),
      ]),
    ),
    ),
  );

  Widget _buildPaperCanvas(double scale, {Key? key}) {
    final pageWidth = _page.width.isFinite && _page.width > 0
        ? _page.width
        : 595.0;
    final pageHeight = _page.height.isFinite && _page.height > 0
        ? _page.height
        : 842.0;
    return SizedBox(
      width: pageWidth * scale,
      height: pageHeight * scale,
      child: Listener(
        onPointerDown: (event) => _onCanvasPointerDown(event, scale),
        onPointerMove: (event) => _onCanvasPointerMove(event, scale),
        onPointerUp: _onCanvasPointerUp,
        onPointerCancel: _onCanvasPointerCancel,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) => _selectElementAt(details.localPosition, scale),
          onLongPressStart: (details) => _selectElementAt(
            details.localPosition,
            scale,
            showEditAction: true,
          ),
          child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black87, width: 1.2),
            boxShadow: const [BoxShadow(color: Color(0x22000000), blurRadius: 9, offset: Offset(0, 3))],
          ),
          child: Stack(children: [
            RepaintBoundary(
              key: key,
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Colors.white),
                child: Stack(children: [
            if (!_page.isImportedPdf)
              Positioned.fill(child: ExamPaperTemplate(
                settings: _sheetSettings,
                logoFileExists: _customLogoExists,
                subject: _subject.text,
                grade: widget.document.grade,
                pageNumber: _pageIndex + 1,
                totalPages: _pages.length,
                page: _page,
                allPages: _pages,
                isEnglish: _examLanguage == 'en',
                questionCount: _questionCount,
              )),            if (!_page.isImportedPdf)
              Positioned.fill(child: IgnorePointer(child: QuestionSidePanels(
                questions: _page.elements.where((element) => element.type == 'question').toList(),
                isEnglish: _examLanguage == 'en',
                questionLabels: QuestionSidePanelsPainter.questionLabelsForPage(
                  _pages, _pageIndex, isEnglish: _examLanguage == 'en',
                ),
              ))),
            for (final element in _page.elements)
              Positioned(
                left: element.x * scale,
                top: element.y * scale,
                width: element.width * scale,
                height: element.height * scale,
                child: GestureDetector(
                  child: Container(
                    alignment: element.type == 'question' && _examLanguage == 'en'
                        ? Alignment.centerLeft : Alignment.centerRight,
                    padding: EdgeInsets.all(5 * scale),
                    decoration: const BoxDecoration(),
                    child: element.type == 'image'
                      ? Image.file(File(element.content), fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined, color: Colors.red))
                      : _elementContent(element, scale),
                  ),
                ),
              ),
                ]),
              ),
            ),
            if (_selectedElement?.pageId == _page.id)
              Positioned.fill(
                child: Builder(builder: (context) {
                  final body = editableBodyBoundsForPage(_page, _sheetSettings);
                  final selectedMatches = _page.elements.where(
                    (element) => element.id == _selectedElement?.elementId,
                  );
                  final selectedElement =
                      selectedMatches.isEmpty ? null : selectedMatches.first;
                  final editRoute = selectedElement == null
                      ? ElementEditRoute.none
                      : resolveElementEditRoute(selectedElement.type);
                  const editButtonSize = 44.0;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: body.left * scale,
                        top: body.top * scale,
                        width: (body.right - body.left) * scale,
                        height: (body.bottom - body.top) * scale,
                        child: ClipRect(
                          child: Builder(builder: (context) {
                            final selected = _page.elements.where(
                              (element) => element.id == _selectedElement?.elementId,
                            );
                            if (selected.isEmpty || !isFreelyEditableElementType(selected.first.type)) {
                              return const SizedBox.shrink();
                            }
                            final element = selected.first;
                            final preview = _resizePreviewBounds;
                            final delta = _dragDeltaPage ?? Offset.zero;
                            final candidate = clampEditableElementBounds(
                              x: preview?.x ?? element.x + delta.dx,
                              y: preview?.y ?? element.y + delta.dy,
                              width: preview?.width ?? element.width,
                              height: preview?.height ?? element.height,
                              bounds: body,
                            );
                            final conflicted = overlapsAnyElement(
                              page: _page, candidate: candidate, ignoredElementId: element.id,
                            );
                            final left = (candidate.x - body.left) * scale;
                            final top = (candidate.y - body.top) * scale;
                            final width = candidate.width * scale;
                            final height = candidate.height * scale;
                            final handles = <(ResizeCorner, double, double)>[
                              (ResizeCorner.topLeft, left, top),
                              (ResizeCorner.topRight, left + width, top),
                              (ResizeCorner.bottomLeft, left, top + height),
                              (ResizeCorner.bottomRight, left + width, top + height),
                            ];
                            final outlineColor = conflicted ? Colors.red : const Color(0xFF2878D0);
                            return Stack(clipBehavior: Clip.hardEdge, children: [
                              Positioned(
                                left: left, top: top, width: width, height: height,
                                child: IgnorePointer(child: DecoratedBox(
                                  decoration: BoxDecoration(border: Border.all(color: outlineColor, width: 1.2)),
                                )),
                              ),
                              for (final handle in handles)
                                Positioned(
                                  left: handle.$2 - 12, top: handle.$3 - 12, width: 24, height: 24,
                                  child: IgnorePointer(child: Center(child: Container(
                                    width: 12, height: 12,
                                    decoration: BoxDecoration(
                                      color: Colors.white, shape: BoxShape.circle,
                                      border: Border.all(color: outlineColor, width: 2),
                                    ),
                                  ))),
                                ),
                            ]);
                          }),
                        ),
                      ),
                      if (_showEditAction &&
                          selectedElement != null &&
                          editRoute != ElementEditRoute.none)
                        Positioned(
                          left: ((selectedElement.x + selectedElement.width) * scale -
                                  editButtonSize)
                              .clamp(
                                0.0,
                                math.max(0.0, pageWidth * scale - editButtonSize),
                              )
                              .toDouble(),
                          top: (selectedElement.y * scale - editButtonSize - 6)
                              .clamp(
                                0.0,
                                math.max(0.0, pageHeight * scale - editButtonSize),
                              )
                              .toDouble(),
                          width: editButtonSize,
                          height: editButtonSize,
                          child: Material(
                            color: Colors.white,
                            elevation: 4,
                            shape: const CircleBorder(
                              side: BorderSide(color: Color(0xFF2878D0), width: 1.4),
                            ),
                            child: IconButton(
                              key: const ValueKey('selected-element-edit-button'),
                              tooltip: editRoute == ElementEditRoute.questionAttachments
                                  ? 'إدارة السؤال والملحقات'
                                  : 'تحريك وتحجيم العنصر',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: editButtonSize,
                                minHeight: editButtonSize,
                              ),
                              icon: const Icon(
                                Icons.edit_outlined,
                                size: 22,
                                color: Color(0xFF1D4ED8),
                              ),
                              onPressed: () => _handleEditPencilTap(selectedElement),
                            ),
                          ),
                        ),
                    ],
                  );
                }),
              ),
          ]),
          ),
        ),
      ),
    );
  }

  void _selectElementAt(
    Offset localPosition,
    double scale, {
    bool showEditAction = false,
  }) {
    final pageId = _page.id;
    if (pageId == null || !scale.isFinite || scale <= 0) return;
    final camera = CameraState(
      fitScale: scale,
      zoomFactor: 1,
      tx: 0,
      ty: 0,
    );
    final qualifiedPoint = viewportPointToPageQualified(
      ViewportPoint(localPosition.dx, localPosition.dy),
      camera,
      PageId(pageId),
    );
    final effectiveScale = camera.effectiveScale *
        (_zoomMode ? _zoomController.value.getMaxScaleOnAxis() : 1.0);
    final hit = hitTestPageElements(
      elements: _page.elements,
      qualifiedPoint: qualifiedPoint,
      effectiveScale: effectiveScale,
    );
    var nextShowEdit = false;
    if (showEditAction && hit != null) {
      final matches = _page.elements.where((element) => element.id == hit.elementId);
      if (matches.isNotEmpty) {
        nextShowEdit = resolveElementEditRoute(matches.first.type) != ElementEditRoute.none;
      }
    }
    if (!mounted ||
        (_selectedElement == hit && _showEditAction == nextShowEdit)) {
      return;
    }
    setState(() {
      _selectedElement = hit;
      _showEditAction = nextShowEdit;
    });
  }

  Widget _buildPageTabs() =>
    Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: const BoxDecoration(
        color: Color(0xFFE8EEF3),
        border: Border(
          bottom: BorderSide(color: Color(0xFFC6D2DC), width: 1),
        ),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(children: [
        for (var index = 0; index < _pages.length; index++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(9),
                  onTap: () => _selectPage(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _pageIndex == index
                          ? const Color(0xFF536F84)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: _pageIndex == index
                            ? const Color(0xFF536F84)
                            : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      _examLanguage == 'en' ? 'صفحة ${index + 1}' : 'الورقة ${index + 1}',
                      style: TextStyle(
                        color: _pageIndex == index
                            ? Colors.white
                            : const Color(0xFF607583),
                        fontWeight: _pageIndex == index
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ]),
      ),
    );

  Future<void> _editSheetSettings() async {
    final result = await Navigator.of(context).push<ExamSheetSettings>(
      MaterialPageRoute(
        builder: (_) => ExamSheetSettingsPage(
          initial: _sheetSettings,
          isEnglish: _examLanguage == 'en',
          documentType: widget.document.documentType,
          onPickLogo: _pickExamLogo,
          onRemoveLogo: _restoreDefaultLogo,
          questionCount: _questionCount,
          pageCount: _pages.length,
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
        examDate: result.examDate,
        examTitle: result.examTitle,
        semester: result.semester,
        academicYear: result.academicYear,
        instruction: result.instruction,
        examTime: result.examTime,
        lowerStripQuestionLabel: result.lowerStripQuestionLabel,
        lowerStripGradeLabel: result.lowerStripGradeLabel,
        gradeQuestionTitle: result.gradeQuestionTitle,
        gradeTotalTitle: result.gradeTotalTitle,
        gradeQuestionMarkTitle: result.gradeQuestionMarkTitle,
        gradeObtainedMarkTitle: result.gradeObtainedMarkTitle,
        questionGrades: result.questionGrades,
        studentNameLabel: result.studentNameLabel,
        managerName: result.managerName,
        teacherName: result.teacherName,
        // Keep the selected custom logo while toggling the visible source.
        logoPath: _sheetSettings.logoPath,
        showDefaultLogo: result.showDefaultLogo,
        showWatermark: result.showWatermark,
        watermarkOpacity: result.watermarkOpacity,
        watermarkScale: result.watermarkScale,
      );
      _refreshCustomLogoAvailability(_sheetSettings.logoPath);
      _dirty = true;
    });
    await _save(quiet: true);
  }

  Widget _pageToolbarButton({
    required IconData icon,
    required String tooltip,
    required bool enabled,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 44,
      height: 48,
      child: Tooltip(
        message: tooltip,
        child: IconButton(
          onPressed: enabled ? onPressed : null,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 44, height: 48),
          visualDensity: VisualDensity.standard,
          icon: Icon(
            icon,
            size: 22,
            color: enabled ? color : const Color(0xFFB8BEC4),
          ),
        ),
      ),
    );
  }

  Widget _tool(IconData icon, String? label, VoidCallback action) {
    if (label == null) {
      return OutlinedButton(
        onPressed: action,
        child: Tooltip(
          message: 'تكبير',
          child: Icon(icon, size: 22, semanticLabel: 'تكبير'),
        ),
      );
    }
    return OutlinedButton.icon(
      onPressed: action,
      icon: Icon(icon, size: 18),
      label: Text(label, maxLines: 1, softWrap: false),
    );
  }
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
  late final TextEditingController _leftSideController;
  late final double _initialFontSize;
  late final String _initialAlignment;
  late final String _initialSideLabelLeft;
  late double _fontSize;
  late bool _isBold;
  late bool _isItalic;
  late String _alignment;
  bool _isDirty = false;

  TextAlign get _textAlign => _alignment == 'center'
      ? TextAlign.center
      : _alignment == 'left'
          ? TextAlign.left
          : TextAlign.right;

  bool get _hasUnsavedChanges =>
      _controller.text != widget.initialText ||
      _fontSize != _initialFontSize ||
      _isBold != widget.initialBold ||
      _isItalic != widget.initialItalic ||
      _alignment != _initialAlignment ||
      ExamGradeGridLayout.normalizeGradeInput(_leftSideController.text) !=
          _initialSideLabelLeft;

  void _syncDirtyState() {
    final nextDirty = _hasUnsavedChanges;
    if (nextDirty == _isDirty || !mounted) return;
    setState(() => _isDirty = nextDirty);
  }

  @override
  void initState() {
    super.initState();
    _initialFontSize = widget.initialFontSize.clamp(12.0, 28.0).toDouble();
    _initialAlignment = widget.isEnglish && widget.initialAlignment == 'right'
        ? 'left'
        : widget.initialAlignment;
    _initialSideLabelLeft =
        ExamGradeGridLayout.normalizeGradeInput(widget.initialSideLabelLeft);
    _controller = TextEditingController(text: widget.initialText);
    _fontSize = _initialFontSize;
    _isBold = widget.initialBold;
    _isItalic = widget.initialItalic;
    _alignment = _initialAlignment;
    _leftSideController = TextEditingController(text: _initialSideLabelLeft);
    _controller.addListener(_syncDirtyState);
    _leftSideController.addListener(_syncDirtyState);
  }

  @override
  void dispose() {
    _controller.removeListener(_syncDirtyState);
    _leftSideController.removeListener(_syncDirtyState);
    _controller.dispose();
    _leftSideController.dispose();
    super.dispose();
  }

  void _saveQuestion() {
    Navigator.of(context).pop(_QuestionEditResult(
      _controller.text,
      _fontSize,
      _isBold,
      _isItalic,
      _alignment,
      ExamGradeGridLayout.normalizeGradeInput(_leftSideController.text),
    ));
  }

  Future<void> _insertQuestionTemplate() async {
    final template = await showQuestionTemplatePicker(
      context,
    );
    if (template == null || !mounted) return;
    final value = _controller.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final isShortSymbol = template.runes.length <= 2;
    final prefix = isShortSymbol ||
            template.startsWith('أ') ||
            template.startsWith('ب') ||
            template.startsWith('ج') ||
            template.startsWith('د') ||
            template.startsWith('١') ||
            template.startsWith('٢') ||
            template.startsWith('٣') ||
            template.startsWith('٤')
        ? ''
        : (start > 0 && value.text.substring(0, start).endsWith('\n')
            ? ''
            : '\n');
    final insertion = '$prefix$template';
    final updated = value.text.replaceRange(start, end, insertion);
    _controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  Widget _buildQuestionToolbar(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE1E6EF)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.text_fields,
                            size: 18, color: Color(0xFF53657D)),
                        const SizedBox(width: 3),
                        const Text(
                          'حجم الخط',
                          style: TextStyle(fontSize: 11),
                        ),
                        const Spacer(),
                        IconButton(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                              width: 24, height: 28),
                          onPressed: _fontSize <= 12
                              ? null
                              : () => setState(() {
                                    _fontSize =
                                        (_fontSize - 1).clamp(12, 28).toDouble();
                                    _isDirty = _hasUnsavedChanges;
                                  }),
                          icon: const Icon(Icons.remove),
                        ),
                        Text(
                          _fontSize.toStringAsFixed(0),
                          style: const TextStyle(
                              fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                              width: 24, height: 28),
                          onPressed: _fontSize >= 28
                              ? null
                              : () => setState(() {
                                    _fontSize =
                                        (_fontSize + 1).clamp(12, 28).toDouble();
                                    _isDirty = _hasUnsavedChanges;
                                  }),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _leftSideController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      TextInputFormatter.withFunction((oldValue, newValue) =>
                          ExamGradeGridLayout.isValidIntegerGradeInput(
                                  newValue.text)
                              ? newValue
                              : oldValue),
                    ],
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    decoration: InputDecoration(
                      labelText: 'الدرجة',
                      isDense: true,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE1E6EF)),
            ),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'عريض',
                  color: _isBold ? Colors.indigo : Colors.blueGrey,
                  onPressed: () => setState(() {
                    _isBold = !_isBold;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  icon: const Icon(Icons.format_bold),
                ),
                IconButton(
                  tooltip: 'مائل',
                  color: _isItalic ? Colors.indigo : Colors.blueGrey,
                  onPressed: () => setState(() {
                    _isItalic = !_isItalic;
                    _isDirty = _hasUnsavedChanges;
                  }),
                  icon: const Icon(Icons.format_italic),
                ),
                IconButton(
                  tooltip: 'قوالب ونماذج الأسئلة',
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  onPressed: _insertQuestionTemplate,
                  icon: const Icon(Icons.playlist_add),
                ),
                // Image insertion is intentionally unavailable in the initial release.
                const IconButton(
                  tooltip: 'إضافة صورة (قريبًا)',
                  onPressed: null,
                  icon: Icon(Icons.image_outlined),
                ),
                IconButton(
                  tooltip: 'محاذاة لليمين',
                  color: _alignment == 'right' ? Colors.indigo : Colors.blueGrey,
                  onPressed: () => setState(() {
                    _alignment = 'right';
                    _isDirty = _hasUnsavedChanges;
                  }),
                  icon: const Icon(Icons.format_align_right),
                ),
                IconButton(
                  tooltip: 'توسيط',
                  color:
                      _alignment == 'center' ? Colors.indigo : Colors.blueGrey,
                  onPressed: () => setState(() {
                    _alignment = 'center';
                    _isDirty = _hasUnsavedChanges;
                  }),
                  icon: const Icon(Icons.format_align_center),
                ),
                IconButton(
                  tooltip: 'محاذاة لليسار',
                  color: _alignment == 'left' ? Colors.indigo : Colors.blueGrey,
                  onPressed: () => setState(() {
                    _alignment = 'left';
                    _isDirty = _hasUnsavedChanges;
                  }),
                  icon: const Icon(Icons.format_align_left),
                ),
              ],
            ),
          ),
        ],
      );

  Widget _buildQuestionBody() => Container(
        margin: const EdgeInsets.fromLTRB(14, 4, 14, 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFD9E1EC)),
          boxShadow: const [
            BoxShadow(
                color: Color(0x120D1B2A), blurRadius: 18, offset: Offset(0, 5))
          ],
        ),
        child: TextField(
          controller: _controller,
          autofocus: true,
          expands: true,
          minLines: null,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          textDirection:
              widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
          textAlign: _textAlign,
          textAlignVertical: TextAlignVertical.top,
          scrollPadding: const EdgeInsets.all(24),
          style: TextStyle(
            fontSize: _fontSize,
            height: 1.55,
            color: const Color(0xFF172033),
            fontWeight: _isBold ? FontWeight.w800 : FontWeight.normal,
            fontStyle: _isItalic ? FontStyle.italic : FontStyle.normal,
          ),
          decoration: InputDecoration(
            hintText: widget.isEnglish
                ? 'Enter question text...'
                : 'اكتب نص السؤال هنا...',
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => NoonContentEditorShell(
        title: widget.title,
        contentDirection:
            widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
        isDirty: _isDirty,
        saveConfirmMessage: 'هل تريد حفظ التعديلات على السؤال؟',
        onSave: _saveQuestion,
        toolbar: _buildQuestionToolbar(context),
        body: _buildQuestionBody(),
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
    canvas.scale(size.width / sourceWidth, size.height / sourceHeight);    final pen = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 2.2;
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