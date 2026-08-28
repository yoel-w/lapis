import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:uuid/uuid.dart';

import '../data/database.dart';
import '../data/voice_storage.dart';
import '../utils/duration_format.dart';

class VoiceEditorScreen extends StatefulWidget {
  const VoiceEditorScreen({
    super.key,
    required this.database,
    this.existing,
  });

  final AppDatabase database;
  final VoiceEntry? existing;

  @override
  State<VoiceEditorScreen> createState() => _VoiceEditorScreenState();
}

class _VoiceEditorScreenState extends State<VoiceEditorScreen> {
  late final String _id;
  late final TextEditingController _titleController;
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  late final StreamSubscription _playerStateSubscription;

  Timer? _debounce;
  Timer? _recordTicker;
  int _durationMs = 0;
  int _elapsedMs = 0;
  bool _isRecording = false;
  bool _isPlaying = false;
  bool _persisted = false;

  @override
  void initState() {
    super.initState();
    _id = widget.existing?.id ?? const Uuid().v4();
    _titleController = TextEditingController(text: widget.existing?.title ?? '');
    _durationMs = widget.existing?.durationMs ?? 0;
    _persisted = widget.existing != null;
    _playerStateSubscription = _player.onPlayerStateChanged.listen((state) {
      setState(() => _isPlaying = state == PlayerState.playing);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _recordTicker?.cancel();
    _titleController.dispose();
    _playerStateSubscription.cancel();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  void _scheduleSave() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _save);
  }

  Future<void> _save() async {
    final title = _titleController.text;
    final hasContent = title.isNotEmpty || _durationMs > 0;

    if (!hasContent) {
      if (_persisted) {
        await widget.database.deleteVoice(_id);
        _persisted = false;
      }
      return;
    }

    await widget.database.upsertVoice(
      VoiceEntriesCompanion.insert(
        id: _id,
        title: Value(title),
        durationMs: Value(_durationMs),
        updatedAt: DateTime.now(),
      ),
    );
    _persisted = true;
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      await _recorder.stop();
      _recordTicker?.cancel();
      setState(() {
        _isRecording = false;
        _durationMs = _elapsedMs;
      });
      _scheduleSave();
      return;
    }

    if (_isPlaying) {
      await _player.stop();
    }

    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Microphone permission is required to record')),
      );
      return;
    }

    final path = await voiceFilePath(_id);
    await _recorder.start(const RecordConfig(), path: path);
    setState(() {
      _isRecording = true;
      _elapsedMs = 0;
    });
    _recordTicker = Timer.periodic(
      const Duration(milliseconds: 100),
      (_) => setState(() => _elapsedMs += 100),
    );
  }

  Future<void> _togglePlayback() async {
    if (_isPlaying) {
      await _player.pause();
      return;
    }
    final path = await voiceFilePath(_id);
    await _player.play(DeviceFileSource(path));
  }

  Future<bool> _handlePop() async {
    if (_isRecording) {
      await _recorder.stop();
      _recordTicker?.cancel();
      _durationMs = _elapsedMs;
    }
    _debounce?.cancel();
    await _save();
    return true;
  }

  Future<void> _deleteAndClose() async {
    if (_isRecording) {
      await _recorder.stop();
      _recordTicker?.cancel();
    }
    await widget.database.deleteVoice(_id);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasContent = _titleController.text.isNotEmpty || _durationMs > 0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handlePop();
        if (!context.mounted) return;
        Navigator.of(context).pop();
      },
      child: Scaffold(
        appBar: AppBar(
          title: TextField(
            key: const Key('voice-title-field'),
            controller: _titleController,
            onChanged: (_) => _scheduleSave(),
            decoration: const InputDecoration(
              hintText: 'Voice note title',
              border: InputBorder.none,
            ),
          ),
          actions: [
            if (widget.existing != null || hasContent)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: _deleteAndClose,
              ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isRecording) ...[
                Text(
                  formatDuration(_elapsedMs),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 24),
                _RecordButton(
                  key: const Key('voice-record-button'),
                  recording: true,
                  onTap: _toggleRecording,
                ),
              ] else ...[
                _RecordButton(
                  key: const Key('voice-record-button'),
                  recording: false,
                  onTap: _toggleRecording,
                ),
                const SizedBox(height: 12),
                Text(
                  _durationMs > 0 ? 'Tap to re-record' : 'Tap to record',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (_durationMs > 0) ...[
                  const SizedBox(height: 32),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        key: const Key('voice-play-button'),
                        iconSize: 40,
                        icon: Icon(
                          _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                          color: scheme.primary,
                        ),
                        onPressed: _togglePlayback,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        formatDuration(_durationMs),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RecordButton extends StatelessWidget {
  const _RecordButton({super.key, required this.recording, required this.onTap});

  final bool recording;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 88,
        height: 88,
        decoration: BoxDecoration(
          color: recording ? const Color(0xFFD64545) : scheme.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(
          recording ? Icons.stop : Icons.mic,
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }
}
