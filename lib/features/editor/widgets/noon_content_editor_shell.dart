import 'dart:async';

// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import '../exam_management_pages.dart';

/// Shared UI shell for NOON full-screen content editors.
///
/// Renders RTL chrome (app bar, error banner, toolbar slot, and confirmation
/// dialogs) while applying [contentDirection] strictly to the editor [body].
class NoonContentEditorShell extends StatefulWidget {
  const NoonContentEditorShell({
    super.key,
    required this.title,
    required this.body,
    required this.onSave,
    this.toolbar,
    this.centerTitle,
    this.contentDirection = TextDirection.rtl,
    this.isDirty = false,
    this.errorText,
    this.onCancel,
    this.confirmSave = true,
    this.saveConfirmTitle = 'تأكيد الحفظ',
    this.saveConfirmMessage = 'هل تريد حفظ التعديلات؟',
    this.saveConfirmActionLabel = 'حفظ',
    this.saveCancelActionLabel = 'رجوع',
    this.cancelConfirmTitle = 'تأكيد الإلغاء',
    this.cancelConfirmMessage = 'هل تريد إلغاء التعديلات والعودة دون حفظ؟',
    this.cancelKeepEditingLabel = 'متابعة التحرير',
    this.cancelDiscardLabel = 'إلغاء التعديلات',
    this.closeTooltip = 'إلغاء',
    this.saveTooltip = 'حفظ',
    this.backgroundColor = const Color(0xFFF4F6FA),
  });

  final String title;
  final bool? centerTitle;
  final Widget? toolbar;
  final Widget body;
  final TextDirection contentDirection;
  final bool isDirty;
  final String? errorText;
  final FutureOr<void> Function()? onSave;
  final VoidCallback? onCancel;
  final bool confirmSave;
  final String saveConfirmTitle;
  final String saveConfirmMessage;
  final String saveConfirmActionLabel;
  final String saveCancelActionLabel;
  final String cancelConfirmTitle;
  final String cancelConfirmMessage;
  final String cancelKeepEditingLabel;
  final String cancelDiscardLabel;
  final String closeTooltip;
  final String saveTooltip;
  final Color backgroundColor;

  @override
  State<NoonContentEditorShell> createState() => _NoonContentEditorShellState();
}

class _NoonContentEditorShellState extends State<NoonContentEditorShell> {
  bool _isDialogOpen = false;
  bool _isSaving = false;

  Future<bool?> _showConfirmationDialog({
    required String title,
    required String message,
    required String cancelLabel,
    required String confirmLabel,
    bool isDestructive = false,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => buildExamConfirmationDialog(
        context: dialogContext,
        title: title,
        message: message,
        actions: [
          Row(
            mainAxisSize: MainAxisSize.max,
            textDirection: TextDirection.rtl,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(cancelLabel),
              ),
              const Spacer(),
              FilledButton(
                style: isDestructive
                    ? FilledButton.styleFrom(backgroundColor: Colors.red)
                    : null,
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(confirmLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _closeEditor() {
    if (widget.onCancel != null) {
      widget.onCancel!();
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _handleCancel() async {
    if (_isDialogOpen || _isSaving) return;
    if (!widget.isDirty) {
      _closeEditor();
      return;
    }

    _isDialogOpen = true;
    final bool? confirmed;
    try {
      confirmed = await _showConfirmationDialog(
        title: widget.cancelConfirmTitle,
        message: widget.cancelConfirmMessage,
        cancelLabel: widget.cancelKeepEditingLabel,
        confirmLabel: widget.cancelDiscardLabel,
        isDestructive: true,
      );
    } finally {
      _isDialogOpen = false;
    }

    if (confirmed == true && mounted) {
      _closeEditor();
    }
  }

  Future<void> _handleSave() async {
    final onSave = widget.onSave;
    if (onSave == null || _isDialogOpen || _isSaving) return;

    if (widget.confirmSave) {
      _isDialogOpen = true;
      final bool? confirmed;
      try {
        confirmed = await _showConfirmationDialog(
          title: widget.saveConfirmTitle,
          message: widget.saveConfirmMessage,
          cancelLabel: widget.saveCancelActionLabel,
          confirmLabel: widget.saveConfirmActionLabel,
        );
      } finally {
        _isDialogOpen = false;
      }
      if (confirmed != true || !mounted) return;
    }

    // Lock the editor before awaiting an asynchronous save. This prevents
    // duplicate submissions and any close/back action until it completes.
    setState(() => _isSaving = true);
    try {
      await onSave();
    } catch (error, stackTrace) {
      // Keep the editor mounted so the caller's data and dirty state remain
      // available for retry. Report the failure through Flutter's error
      // channel rather than allowing an unhandled async callback error.
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'NoonContentEditorShell',
          context: ErrorDescription('while saving editor content'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final trimmedError = widget.errorText?.trim();
    final hasError = trimmedError != null && trimmedError.isNotEmpty;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: PopScope(
        canPop: !widget.isDirty && !_isSaving,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          _handleCancel();
        },
        child: Scaffold(
          backgroundColor: widget.backgroundColor,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leadingWidth: 56,
            leading: IconButton(
              tooltip: widget.closeTooltip,
              onPressed: _isSaving ? null : _handleCancel,
              icon: const Icon(Icons.close),
            ),
            centerTitle: widget.centerTitle,
            title: Text(
              widget.title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            actions: [
              IconButton(
                tooltip: widget.saveTooltip,
                onPressed: widget.onSave == null || _isSaving
                    ? null
                    : _handleSave,
                icon: const Icon(Icons.check),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hasError)
                  Container(
                    margin: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colorScheme.error.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 18,
                          color: colorScheme.onErrorContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            trimmedError,
                            style: TextStyle(
                              color: colorScheme.onErrorContainer,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (widget.toolbar != null) widget.toolbar!,
                Expanded(
                  child: Directionality(
                    textDirection: widget.contentDirection,
                    child: widget.body,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
