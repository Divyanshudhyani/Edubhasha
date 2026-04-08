import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppService {
  static const String _whatsappBaseUrl = 'https://wa.me/';
  
  /// Launches WhatsApp with a pre-filled message to a specific chat
  static Future<void> launchWhatsAppWithMessage(String message) async {
    try {
      // Get the chat name from environment variables
      final chatName = dotenv.env['WHATSAPP_CHAT_NAME'] ?? 'udaBHASHA';
      final messagePrefix = dotenv.env['WHATSAPP_MESSAGE_PREFIX'] ?? 'Hello! I have a question:';
      
      // Encode the message for URL
      final encodedMessage = Uri.encodeComponent('$messagePrefix $message');
      
      // Create the WhatsApp URL with chat name
      final whatsappUrl = 'https://wa.me/?text=$encodedMessage';
      
      // Launch WhatsApp
      final uri = Uri.parse(whatsappUrl);
      
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Fallback: try to open WhatsApp directly
        await _launchWhatsAppDirect();
      }
    } catch (e) {
      print('Error launching WhatsApp: $e');
      rethrow;
    }
  }
  
  /// Launches WhatsApp without a pre-filled message
  static Future<void> launchWhatsApp() async {
    try {
      // Get the chat name from environment variables
      final chatName = dotenv.env['WHATSAPP_CHAT_NAME'] ?? 'udaBHASHA';
      
      // Try to open WhatsApp directly
      await _launchWhatsAppDirect();
    } catch (e) {
      print('Error launching WhatsApp: $e');
      rethrow;
    }
  }
  
  /// Launches WhatsApp directly using the app scheme
  static Future<void> _launchWhatsAppDirect() async {
    try {
      // Try WhatsApp app scheme first
      final whatsappScheme = Uri.parse('whatsapp://');
      
      if (await canLaunchUrl(whatsappScheme)) {
        await launchUrl(
          whatsappScheme,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // Fallback to web version
        final webUrl = Uri.parse('https://web.whatsapp.com/');
        await launchUrl(
          webUrl,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      print('Error launching WhatsApp directly: $e');
      rethrow;
    }
  }
  
  /// Checks if WhatsApp is installed on the device
  static Future<bool> isWhatsAppInstalled() async {
    try {
      final whatsappScheme = Uri.parse('whatsapp://');
      return await canLaunchUrl(whatsappScheme);
    } catch (e) {
      return false;
    }
  }
  
  /// Launches WhatsApp with a specific chatbot (EDUBHASHA)
  static Future<void> launchWhatsAppWithChat(String chatName, {String? message}) async {
    try {
      // Get the chatbot phone number from environment variables
      final chatbotNumber = dotenv.env['WHATSAPP_CHATBOT_NUMBER'] ?? '+1234567890';
      final cleanChatbotNumber = chatbotNumber.replaceAll(RegExp(r'[^\d+]'), '');
      
      // Try multiple WhatsApp URL schemes
      List<String> urlsToTry = [];
      
      if (message != null) {
        final encodedMessage = Uri.encodeComponent(message);
        // Try different WhatsApp URL formats with chatbot number
        urlsToTry.addAll([
          'whatsapp://send?phone=$cleanChatbotNumber&text=$encodedMessage',
          'https://wa.me/$cleanChatbotNumber?text=$encodedMessage',
          'https://api.whatsapp.com/send?phone=$cleanChatbotNumber&text=$encodedMessage',
        ]);
      } else {
        // Try to open WhatsApp with just the chatbot number
        urlsToTry.addAll([
          'whatsapp://send?phone=$cleanChatbotNumber',
          'https://wa.me/$cleanChatbotNumber',
          'https://api.whatsapp.com/send?phone=$cleanChatbotNumber',
        ]);
      }
      
      // Try each URL until one works
      for (String url in urlsToTry) {
        try {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(
              uri,
              mode: LaunchMode.externalApplication,
            );
            print('Successfully launched WhatsApp with chatbot URL: $url');
            return;
          }
        } catch (e) {
          print('Failed to launch with URL $url: $e');
          continue;
        }
      }
      
      // If all URLs fail, try to open WhatsApp directly
      throw Exception('Could not launch WhatsApp with any URL scheme');
      
    } catch (e) {
      print('Error launching WhatsApp with chatbot: $e');
      rethrow;
    }
  }
}
