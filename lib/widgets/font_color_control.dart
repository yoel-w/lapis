import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart'
    hide colorToHex, colorFromHex;

import '../data/database.dart';
import '../utils/color_hex.dart';

/// A single compact toolbar icon ("A" over a colored bar) for setting text
/// color. Tap to open a palette of quick swatches, a custom color picker,
/// or reset back to the default text color. Hold a swatch to replace it
/// with a new color of your choice, saved for next time.
class FontColorControl extends StatelessWidget {
  const FontColorControl({
    super.key,
    required this.database,
    required this.value,
    required this.onChanged,
  });

  final AppDatabase database;

  /// The current color for the selection/cursor, or null for the default
  /// text color.
  final Color? value;

  /// Called with the chosen color, or null to reset to the default.
  final ValueChanged<Color?> onChanged;

  Future<void> _openPicker(BuildContext context) async {
    // Fetched fresh on each open (rather than watched) — the palette only
    // needs to be current when the picker opens, and this avoids ever
    // holding a live stream subscription open on this widget.
    final rows = await database.getQuickFontColors();
    final saved = rows
        .map((entry) => colorFromHex(entry.colorHex))
        .whereType<Color>()
        .toList();
    final quickColors = saved.isEmpty ? defaultQuickFontColors : saved;

    if (!context.mounted) return;
    final result = await showDialog<_ColorPickResult>(
      context: context,
      builder: (context) => _FontColorDialog(
        database: database,
        initialColor: value,
        quickColors: quickColors,
      ),
    );
    if (result == null) return;
    onChanged(result.color);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final swatchColor = value ?? scheme.onSurface;

    return GestureDetector(
      key: const Key('font-color-button'),
      onTap: () => _openPicker(context),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: scheme.primary.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'A',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 3),
            Container(
              key: const Key('font-color-swatch-preview'),
              width: 20,
              height: 4,
              decoration: BoxDecoration(
                color: swatchColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorPickResult {
  const _ColorPickResult(this.color);

  /// null means "reset to the default text color".
  final Color? color;
}

class _FontColorDialog extends StatefulWidget {
  const _FontColorDialog({
    required this.database,
    required this.initialColor,
    required this.quickColors,
  });

  final AppDatabase database;
  final Color? initialColor;
  final List<Color> quickColors;

  @override
  State<_FontColorDialog> createState() => _FontColorDialogState();
}

class _FontColorDialogState extends State<_FontColorDialog> {
  late Color _pickerColor;
  late List<Color> _quickColors;
  int? _editingSlot;

  @override
  void initState() {
    super.initState();
    _pickerColor = widget.initialColor ?? Colors.black;
    _quickColors = List.of(widget.quickColors);
  }

  void _startEditingSlot(int slot) {
    setState(() {
      _editingSlot = slot;
      _pickerColor = _quickColors[slot];
    });
  }

  void _cancelEditingSlot() {
    setState(() => _editingSlot = null);
  }

  Future<void> _applySlotChange() async {
    final slot = _editingSlot;
    if (slot == null) return;
    await widget.database.setQuickFontColor(slot, colorToHex(_pickerColor));
    setState(() {
      _quickColors[slot] = _pickerColor;
      _editingSlot = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final editingSlot = _editingSlot;

    return AlertDialog(
      title: const Text('Text color'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (editingSlot != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Choose a new color for this swatch',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (var i = 0; i < _quickColors.length; i++)
                  GestureDetector(
                    key: Key('font-color-swatch-${colorToHex(_quickColors[i])}'),
                    onTap: () => Navigator.of(context)
                        .pop(_ColorPickResult(_quickColors[i])),
                    onLongPress: () => _startEditingSlot(i),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: _quickColors[i],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: i == editingSlot ? scheme.primary : scheme.outline,
                          width: i == editingSlot ? 3 : 1,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            ColorPicker(
              pickerColor: _pickerColor,
              onColorChanged: (color) => setState(() => _pickerColor = color),
              enableAlpha: false,
              hexInputBar: true,
              labelTypes: const [],
            ),
          ],
        ),
      ),
      actions: editingSlot == null
          ? [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                key: const Key('font-color-reset'),
                onPressed: () =>
                    Navigator.of(context).pop(const _ColorPickResult(null)),
                child: const Text('Default'),
              ),
              TextButton(
                key: const Key('font-color-custom-save'),
                onPressed: () =>
                    Navigator.of(context).pop(_ColorPickResult(_pickerColor)),
                child: const Text('Apply'),
              ),
            ]
          : [
              TextButton(
                key: const Key('font-color-cancel-edit'),
                onPressed: _cancelEditingSlot,
                child: const Text('Cancel'),
              ),
              TextButton(
                key: const Key('font-color-apply-change'),
                onPressed: _applySlotChange,
                child: const Text('Apply Change'),
              ),
            ],
    );
  }
}
