import 'package:flutter/material.dart';

import '../models/note_type.dart';

/// Narrow left-hand rail, styled after Discord's server list:
/// settings action, then "All Notes", then a divider, then the fixed
/// note kinds. A pill indicator grows next to the selected icon, and
/// the icon itself morphs from a circle to a rounded square.
class TypeRail extends StatelessWidget {
  const TypeRail({
    super.key,
    required this.allNotesType,
    required this.kinds,
    required this.selectedId,
    required this.onSelect,
    required this.onSettingsTap,
    required this.onAddTap,
  });

  final NoteType allNotesType;
  final List<NoteType> kinds;
  final String selectedId;
  final ValueChanged<String> onSelect;
  final VoidCallback onSettingsTap;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: 76,
      color: scheme.surfaceContainerLow,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 12),
          children: [
            _ActionIcon(
              icon: Icons.settings_outlined,
              tooltip: 'Settings',
              onTap: onSettingsTap,
            ),
            _RailIcon(
              type: allNotesType,
              selected: selectedId == allNotesType.id,
              onTap: () => onSelect(allNotesType.id),
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, indent: 20, endIndent: 20),
            const SizedBox(height: 8),
            for (final kind in kinds)
              _RailIcon(
                type: kind,
                selected: kind.id == selectedId,
                onTap: () => onSelect(kind.id),
              ),
            const SizedBox(height: 8),
            const Divider(height: 1, indent: 20, endIndent: 20),
            const SizedBox(height: 8),
            _ActionIcon(
              icon: Icons.add,
              tooltip: 'Add',
              onTap: onAddTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _RailIcon extends StatelessWidget {
  const _RailIcon({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  final NoteType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 4,
            height: selected ? 28 : 0,
            margin: const EdgeInsets.only(right: 2),
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Tooltip(
                message: type.name,
                child: InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: selected
                          ? scheme.primary
                          : scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(selected ? 16 : 24),
                    ),
                    child: Icon(
                      type.icon,
                      color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Center(
        child: Tooltip(
          message: tooltip,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(icon, color: scheme.onSurfaceVariant, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}
