import 'package:flutter/material.dart';

import '../utils/font_sizes.dart';

/// A single compact toolbar icon (a "Tt" glyph) for picking a text size —
/// meant to sit alongside other tool icons in a bottom toolbar, not fill
/// it. Hold the icon and drag vertically to scrub through the standard
/// sizes (up grows, down shrinks), with the live value shown in a bubble
/// above your finger. Double-tap the icon to type an exact custom size.
class FontSizeControl extends StatefulWidget {
  const FontSizeControl({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<FontSizeControl> createState() => _FontSizeControlState();
}

class _FontSizeControlState extends State<FontSizeControl> {
  static const _pixelsPerStep = 24.0;
  static const _iconSize = 44.0;

  final GlobalKey _iconKey = GlobalKey();
  final ValueNotifier<double> _previewValue = ValueNotifier(0);
  OverlayEntry? _overlayEntry;
  double? _dragStartY;
  int _dragStartIndex = 0;
  bool _dragging = false;

  @override
  void dispose() {
    _removeOverlay();
    _previewValue.dispose();
    super.dispose();
  }

  void _handleLongPressStart(LongPressStartDetails details) {
    _dragStartY = details.globalPosition.dy;
    _dragStartIndex = nearestFontSizeIndex(widget.value);
    _previewValue.value = widget.value;
    setState(() => _dragging = true);
    _showOverlay();
  }

  void _handleLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    final startY = _dragStartY;
    if (startY == null) return;
    final deltaY = startY - details.globalPosition.dy; // up is positive
    final steps = (deltaY / _pixelsPerStep).round();
    final newIndex =
        (_dragStartIndex + steps).clamp(0, standardFontSizes.length - 1);
    final newSize = standardFontSizes[newIndex];
    _previewValue.value = newSize;
    if (newSize != widget.value) {
      widget.onChanged(newSize);
    }
  }

  void _handleLongPressEnd(LongPressEndDetails details) {
    setState(() => _dragging = false);
    _dragStartY = null;
    _removeOverlay();
  }

  void _showOverlay() {
    final renderBox = _iconKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final iconTopLeft = renderBox.localToGlobal(Offset.zero);
    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: iconTopLeft.dx + renderBox.size.width / 2 - 20,
        top: iconTopLeft.dy - 52,
        child: ValueListenableBuilder<double>(
          valueListenable: _previewValue,
          builder: (context, value, _) => _SizePreviewBubble(value: value),
        ),
      ),
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  Future<void> _showCustomSizeDialog() async {
    final result = await showDialog<double>(
      context: context,
      builder: (context) => _CustomFontSizeDialog(initialValue: widget.value),
    );
    if (result == null) return;
    final clamped = result.clamp(minCustomFontSize, maxCustomFontSize);
    widget.onChanged(clamped);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      key: const Key('font-size-drag-area'),
      behavior: HitTestBehavior.opaque,
      onLongPressStart: _handleLongPressStart,
      onLongPressMoveUpdate: _handleLongPressMoveUpdate,
      onLongPressEnd: _handleLongPressEnd,
      onDoubleTap: _showCustomSizeDialog,
      child: Container(
        key: _iconKey,
        width: _iconSize,
        height: _iconSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: _dragging ? 0.24 : 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'T',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
              TextSpan(
                text: 't',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SizePreviewBubble extends StatelessWidget {
  const _SizePreviewBubble({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        key: const Key('font-size-preview-bubble'),
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF2D3561),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '${value.round()}',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _CustomFontSizeDialog extends StatefulWidget {
  const _CustomFontSizeDialog({required this.initialValue});

  final double initialValue;

  @override
  State<_CustomFontSizeDialog> createState() => _CustomFontSizeDialogState();
}

class _CustomFontSizeDialogState extends State<_CustomFontSizeDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue.round().toString());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Custom font size'),
      content: TextField(
        key: const Key('font-size-custom-field'),
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(hintText: 'Size'),
        onSubmitted: (text) => Navigator.of(context).pop(double.tryParse(text)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          key: const Key('font-size-custom-save'),
          onPressed: () => Navigator.of(context).pop(double.tryParse(_controller.text)),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
