import 'package:flutter/material.dart';

/// A category notes belong to, shown as an icon in the left rail
/// (equivalent to a "server" in the Discord layout this is modeled on).
class NoteType {
  const NoteType({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final IconData icon;
}
