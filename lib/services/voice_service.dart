import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

class VoiceService {
  static const MethodChannel _channel = MethodChannel('voice_recognition');
  static bool _isInitialized = false;
  static bool _isListening = false;

  static bool get isListening => _isListening;
  static bool get isAvailable => _isInitialized;

  static Future<bool> initialize() async {
    print('VoiceService: Initializing...');
    if (_isInitialized) {
      print('VoiceService: Already initialized');
      return true;
    }

    // Request microphone permission
    print('VoiceService: Requesting microphone permission...');
    final permission = await Permission.microphone.request();
    print('VoiceService: Permission result: $permission');
    
    if (permission != PermissionStatus.granted) {
      print('VoiceService: Permission denied');
      return false;
    }

    // Initialize platform channel
    try {
      _channel.setMethodCallHandler(_handleMethodCall);
      _isInitialized = true;
      print('VoiceService: Platform channel initialized successfully');
    } catch (e) {
      print('VoiceService: Platform channel initialization failed: $e');
      _isInitialized = false;
    }
    
    return _isInitialized;
  }

  static Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onSpeechResult':
        print('VoiceService: Speech result received: ${call.arguments}');
        return null;
      case 'onSpeechError':
        print('VoiceService: Speech error: ${call.arguments}');
        return null;
      default:
        throw PlatformException(
          code: 'UNIMPLEMENTED',
          message: 'VoiceService: Method ${call.method} not implemented',
        );
    }
  }

  static Future<void> startListening({
    required Function(String) onResult,
    required Function() onListeningStarted,
    required Function() onListeningStopped,
  }) async {
    print('VoiceService: startListening called - initialized: $_isInitialized, listening: $_isListening');
    
    if (!_isInitialized || _isListening) {
      print('VoiceService: Cannot start - not initialized or already listening');
      return;
    }

    _isListening = true;
    print('VoiceService: Starting voice recognition...');
    onListeningStarted();

    // Use system speech recognition
    await _useSystemSpeechRecognition(onResult, onListeningStopped);
  }

  static Future<void> _useSystemSpeechRecognition(
    Function(String) onResult,
    Function() onListeningStopped,
  ) async {
    try {
      // Try to use system speech recognition
      final result = await _channel.invokeMethod('startSystemSpeechRecognition');
      print('VoiceService: System speech result: $result');
      
      if (result != null && result.toString().isNotEmpty) {
        _isListening = false;
        onListeningStopped();
        onResult(result.toString());
      } else {
        // Fallback to manual input
        await _fallbackToManualInput(onResult, onListeningStopped);
      }
    } catch (e) {
      print('VoiceService: System speech recognition failed: $e');
      // Fallback to manual input
      await _fallbackToManualInput(onResult, onListeningStopped);
    }
  }

  static Future<void> _fallbackToManualInput(
    Function(String) onResult,
    Function() onListeningStopped,
  ) async {
    // Simulate voice input with a delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_isListening) {
      _isListening = false;
      onListeningStopped();
      
      // Return a signal to show voice input dialog
      onResult("SHOW_VOICE_DIALOG");
    }
  }

  static Future<void> stopListening() async {
    if (_isListening) {
      print('VoiceService: Stopping voice recognition...');
      try {
        await _channel.invokeMethod('stopSystemSpeechRecognition');
      } catch (e) {
        print('VoiceService: Stop listening failed: $e');
      }
      _isListening = false;
    }
  }

  static Future<void> cancelListening() async {
    if (_isListening) {
      print('VoiceService: Cancelling voice recognition...');
      try {
        await _channel.invokeMethod('cancelSystemSpeechRecognition');
      } catch (e) {
        print('VoiceService: Cancel listening failed: $e');
      }
      _isListening = false;
    }
  }
}
