import 'package:flutter/material.dart';
import 'package:avatar_glow/avatar_glow.dart';
import '../services/speech_service.dart';

class SpeechInputDialog extends StatefulWidget {
  final Function(String) onTextRecognized;
  final Function() onCancel;

  const SpeechInputDialog({
    super.key,
    required this.onTextRecognized,
    required this.onCancel,
  });

  @override
  State<SpeechInputDialog> createState() => _SpeechInputDialogState();
}

class _SpeechInputDialogState extends State<SpeechInputDialog> {
  String _recognizedText = '';
  String _partialText = '';
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    final initialized = await SpeechService.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  void _startListening() {
    if (!SpeechService.isInitialized) return;

    SpeechService.startListening(
      onResult: (text) {
        if (mounted) {
          setState(() {
            _recognizedText = text;
            _isListening = false;
          });
          // Auto-close dialog and send text
          Navigator.of(context).pop();
          widget.onTextRecognized(text);
        }
      },
      onPartialResult: (text) {
        if (mounted) {
          setState(() {
            _partialText = text;
          });
        }
      },
      onListeningStarted: () {
        if (mounted) {
          setState(() {
            _isListening = true;
          });
        }
      },
      onListeningStopped: () {
        if (mounted) {
          setState(() {
            _isListening = false;
          });
        }
      },
    );
  }

  void _stopListening() {
    SpeechService.stopListening();
  }

  void _cancelListening() {
    SpeechService.cancelListening();
    Navigator.of(context).pop();
    widget.onCancel();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF23232a),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Row(
              children: [
                const Icon(
                  Icons.mic,
                  color: Color(0xFF7aa2f7),
                  size: 24,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Voice Input',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: _cancelListening,
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Glowing Avatar
            AvatarGlow(
              animate: _isListening,
              glowColor: const Color(0xFF7aa2f7),
              child: Material(
                elevation: 8.0,
                shape: const CircleBorder(),
                child: CircleAvatar(
                  backgroundColor: _isListening 
                      ? const Color(0xFF7aa2f7) 
                      : const Color(0xFF3a3a3a),
                  radius: 40,
                  child: Icon(
                    _isListening ? Icons.mic : Icons.mic_none,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Instructions
            Text(
              _isListening 
                  ? 'Listening... Speak now'
                  : 'Tap the microphone to start speaking',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Recognized Text Display
            if (_partialText.isNotEmpty || _recognizedText.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF3a3a3a),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF7aa2f7).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recognized Text:',
                      style: TextStyle(
                        color: Color(0xFF7aa2f7),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _partialText.isNotEmpty ? _partialText : _recognizedText,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.4,
                        backgroundColor: _isListening && _partialText.isNotEmpty
                            ? const Color(0xFF7aa2f7).withOpacity(0.3)
                            : Colors.transparent,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isListening ? _stopListening : _startListening,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isListening 
                          ? Colors.red 
                          : const Color(0xFF7aa2f7),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      _isListening ? 'Stop' : 'Start Speaking',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _cancelListening,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white70,
                      side: const BorderSide(color: Colors.white70),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
