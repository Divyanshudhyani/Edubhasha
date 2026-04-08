import 'package:flutter/material.dart';
import '../services/speech_service.dart';
import '../services/whatsapp_service.dart';
import 'speech_input_dialog.dart';
import 'whatsapp_icon.dart';

class ChatInput extends StatefulWidget {
  final Function(String) onSendMessage;
  final bool enabled;
  final String placeholder;

  const ChatInput({
    super.key,
    required this.onSendMessage,
    required this.enabled,
    required this.placeholder,
  });

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isSpeechInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    SpeechService.stopListening();
    super.dispose();
  }

  Future<void> _initializeSpeech() async {
    print('Initializing speech service...');
    try {
      final initialized = await SpeechService.initialize();
      print('Speech service initialized: $initialized');
      if (mounted) {
        setState(() {
          _isSpeechInitialized = initialized;
        });
      }
    } catch (e) {
      print('Speech service initialization failed: $e');
      if (mounted) {
        setState(() {
          _isSpeechInitialized = false;
        });
      }
    }
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isNotEmpty && widget.enabled) {
      widget.onSendMessage(text);
      _controller.clear();
    }
  }

  void _startVoiceInput() {
    print('Voice button tapped!');
    if (_isSpeechInitialized) {
      _showSpeechInputDialog();
    } else {
      _showFallbackVoiceDialog();
    }
  }

  void _showFallbackVoiceDialog() {
    final textController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF23232a),
          title: Row(
            children: [
              const Icon(
                Icons.mic,
                color: Color(0xFF7aa2f7),
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Voice Input',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF7aa2f7).withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF7aa2f7),
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.mic,
                  size: 40,
                  color: Color(0xFF7aa2f7),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Speech recognition is not available. Please type your question below:',
                style: TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: textController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Ask your question...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF7aa2f7)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF7aa2f7)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF7aa2f7), width: 2),
                  ),
                ),
                onSubmitted: (text) {
                  if (text.trim().isNotEmpty) {
                    Navigator.of(context).pop();
                    _controller.text = text;
                    _sendMessage();
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            TextButton(
              onPressed: () {
                final text = textController.text.trim();
                if (text.isNotEmpty) {
                  Navigator.of(context).pop();
                  _controller.text = text;
                  _sendMessage();
                }
              },
              child: const Text(
                'Send',
                style: TextStyle(color: Color(0xFF7aa2f7)),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showSpeechInputDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SpeechInputDialog(
          onTextRecognized: (text) {
            print('Speech recognized: $text');
            _controller.text = text;
            _sendMessage();
          },
          onCancel: () {
            print('Speech input cancelled');
          },
        );
      },
    );
  }

  void _launchWhatsApp() async {
    try {
      final message = _controller.text.trim();
      final chatbotName = 'EDUBHASHA'; // WhatsApp chatbot name
      
      if (message.isNotEmpty) {
        await WhatsAppService.launchWhatsAppWithChat(chatbotName, message: message);
      } else {
        await WhatsAppService.launchWhatsAppWithChat(chatbotName);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error launching WhatsApp: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF23232a),
        border: Border(
          top: BorderSide(color: Color(0xFF3a3a3a), width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF3a3a3a),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: widget.enabled
                      ? const Color(0xFF7aa2f7).withOpacity(0.3)
                      : const Color(0xFF5a5a5a),
                ),
              ),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                enabled: widget.enabled,
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: TextStyle(
                    color: widget.enabled ? Colors.white54 : Colors.white38,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Voice input button - Always show when enabled
          if (widget.enabled)
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF7aa2f7).withOpacity(0.8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: IconButton(
                onPressed: _startVoiceInput,
                icon: Icon(
                  _isSpeechInitialized ? Icons.mic : Icons.mic_none,
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(12),
                constraints: const BoxConstraints(
                  minWidth: 48,
                  minHeight: 48,
                ),
              ),
            ),
          const SizedBox(width: 8),
          // WhatsApp button - Always show when enabled
          if (widget.enabled)
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF25D366).withOpacity(0.8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: IconButton(
                onPressed: _launchWhatsApp,
                icon: const WhatsAppIcon(
                  size: 24,
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(12),
                constraints: const BoxConstraints(
                  minWidth: 48,
                  minHeight: 48,
                ),
              ),
            ),
          const SizedBox(width: 8),
          // Send button
          Container(
            decoration: BoxDecoration(
              color: widget.enabled
                  ? const Color(0xFF7aa2f7)
                  : const Color(0xFF5a5a5a),
              borderRadius: BorderRadius.circular(24),
            ),
            child: IconButton(
              onPressed: widget.enabled ? _sendMessage : null,
              icon: const Icon(
                Icons.send,
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(
                minWidth: 48,
                minHeight: 48,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

