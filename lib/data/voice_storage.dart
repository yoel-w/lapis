import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

Future<String> voiceFilePath(String id) async {
  final docsDir = await getApplicationDocumentsDirectory();
  final voiceDir = Directory(p.join(docsDir.path, 'voice_notes'));
  if (!await voiceDir.exists()) {
    await voiceDir.create(recursive: true);
  }
  return p.join(voiceDir.path, '$id.m4a');
}

Future<void> deleteVoiceFile(String id) async {
  final path = await voiceFilePath(id);
  final file = File(path);
  if (await file.exists()) {
    await file.delete();
  }
}
