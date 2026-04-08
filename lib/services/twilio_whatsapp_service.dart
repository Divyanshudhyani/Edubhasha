import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class TwilioWhatsAppService {
  static const String _twilioBaseUrl = 'https://api.twilio.com/2010-04-01';
  
  /// Sends a WhatsApp message using Twilio
  static Future<void> sendWhatsAppMessage(String toNumber, String message) async {
    try {
      final accountSid = dotenv.env['TWILIO_SID'];
      final authToken = dotenv.env['TWILIO_AUTH_TOKEN'];
      final fromNumber = dotenv.env['TWILIO_WHATSAPP_NUMBER'];
      
      if (accountSid == null || authToken == null || fromNumber == null) {
        throw Exception('Twilio credentials not configured');
      }
      
      // Clean the phone number
      final cleanToNumber = toNumber.replaceAll(RegExp(r'[^\d+]'), '');
      final cleanFromNumber = fromNumber.replaceAll(RegExp(r'[^\d+]'), '');
      
      // Create the request
      final url = Uri.parse('$_twilioBaseUrl/Accounts/$accountSid/Messages.json');
      
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$accountSid:$authToken'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'From': 'whatsapp:$cleanFromNumber',
          'To': 'whatsapp:$cleanToNumber',
          'Body': message,
        },
      );
      
      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        print('WhatsApp message sent successfully: ${responseData['sid']}');
      } else {
        print('Failed to send WhatsApp message: ${response.statusCode}');
        print('Response: ${response.body}');
        throw Exception('Failed to send WhatsApp message: ${response.statusCode}');
      }
    } catch (e) {
      print('Error sending WhatsApp message: $e');
      rethrow;
    }
  }
  
  /// Sends an automated response to a user query
  static Future<void> sendAutomatedResponse(String userNumber, String userQuery) async {
    try {
      // Process the query (you can integrate with your existing chat system)
      final response = await _processQuery(userQuery);
      
      // Send the response via WhatsApp
      await sendWhatsAppMessage(userNumber, response);
    } catch (e) {
      print('Error sending automated response: $e');
      rethrow;
    }
  }
  
  /// Process user query and generate response
  static Future<String> _processQuery(String query) async {
    // This is where you integrate with your existing chat system
    // For now, return a simple response
    return 'Thank you for your query: "$query". This is an automated response from EDUBHASHA chatbot.';
  }
  
  /// Check if Twilio is configured
  static bool isConfigured() {
    final accountSid = dotenv.env['TWILIO_SID'];
    final authToken = dotenv.env['TWILIO_AUTH_TOKEN'];
    final fromNumber = dotenv.env['TWILIO_WHATSAPP_NUMBER'];
    
    return accountSid != null && 
           authToken != null && 
           fromNumber != null &&
           accountSid != 'your_actual_twilio_sid_here' &&
           authToken != 'your_actual_twilio_auth_token_here';
  }
}
