import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';

class SpeechService {
  static final SpeechToText _speech = SpeechToText();
  static bool _isInitialized = false;
  static bool _isListening = false;
  static String _recognizedText = '';
  static String _currentText = '';

  static bool get isInitialized => _isInitialized;
  static bool get isListening => _isListening;
  static String get recognizedText => _recognizedText;
  static String get currentText => _currentText;

  static Future<bool> initialize() async {
    print('SpeechService: Initializing...');
    
    if (_isInitialized) {
      print('SpeechService: Already initialized');
      return true;
    }

    // Request microphone permission
    print('SpeechService: Requesting microphone permission...');
    final permission = await Permission.microphone.request();
    print('SpeechService: Permission result: $permission');
    
    if (permission != PermissionStatus.granted) {
      print('SpeechService: Permission denied');
      return false;
    }

    // Initialize speech to text
    try {
      _isInitialized = await _speech.initialize(
        onStatus: (status) {
          print('SpeechService: Status changed to: $status');
          if (status == 'listening') {
            _isListening = true;
          } else if (status == 'notListening') {
            _isListening = false;
          }
        },
        onError: (error) {
          print('SpeechService: Error: ${error.errorMsg}');
          _isListening = false;
        },
      );
      
      print('SpeechService: Initialization result: $_isInitialized');
      return _isInitialized;
    } catch (e) {
      print('SpeechService: Initialization failed: $e');
      return false;
    }
  }

  static Future<void> startListening({
    required Function(String) onResult,
    required Function(String) onPartialResult,
    required Function() onListeningStarted,
    required Function() onListeningStopped,
  }) async {
    print('SpeechService: startListening called - initialized: $_isInitialized, listening: $_isListening');
    
    if (!_isInitialized || _isListening) {
      print('SpeechService: Cannot start - not initialized or already listening');
      return;
    }

    _recognizedText = '';
    _currentText = '';
    _isListening = true;
    print('SpeechService: Starting speech recognition...');
    onListeningStarted();

    try {
      await _speech.listen(
        onResult: (result) {
          print('SpeechService: Speech result: ${result.recognizedWords}');
          _currentText = result.recognizedWords;
          
          if (result.finalResult) {
            _recognizedText = result.recognizedWords;
            _isListening = false;
            onListeningStopped();
            onResult(result.recognizedWords);
          } else {
            onPartialResult(result.recognizedWords);
          }
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        localeId: 'en_US',
        onSoundLevelChange: (level) {
          // Optional: Handle sound level changes for visual feedback
        },
      );
    } catch (e) {
      print('SpeechService: Error starting listening: $e');
      _isListening = false;
      onListeningStopped();
    }
  }

  static Future<void> stopListening() async {
    if (_isListening) {
      print('SpeechService: Stopping speech recognition...');
      await _speech.stop();
      _isListening = false;
    }
  }

  static Future<void> cancelListening() async {
    if (_isListening) {
      print('SpeechService: Cancelling speech recognition...');
      await _speech.cancel();
      _isListening = false;
      _recognizedText = '';
      _currentText = '';
    }
  }

  static void clearText() {
    _recognizedText = '';
    _currentText = '';
  }
}
