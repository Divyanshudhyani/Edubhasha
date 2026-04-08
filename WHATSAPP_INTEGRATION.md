# WhatsApp Integration

This document explains how to set up and use the WhatsApp integration feature in the UCS RAGbot application.

## Features

- **WhatsApp Icon**: A custom WhatsApp icon appears in the chat input area
- **Message Pre-filling**: When you have text in the input field, it will be pre-filled in WhatsApp
- **Direct Launch**: Clicking the WhatsApp icon opens WhatsApp with your message ready to send
- **Environment Configuration**: Phone number and message prefix are configurable via environment variables

## Setup

### 1. Environment Variables

Create a `.env` file in the project root with the following variables:

```env
# Twilio Configuration (for future SMS/WhatsApp API integration)
TWILIO_SID=your_twilio_sid_here
TWILIO_AUTH_TOKEN=your_twilio_auth_token_here
TWILIO_WHATSAPP_NUMBER=whatsapp:+14155238886

# WhatsApp Configuration
WHATSAPP_PHONE_NUMBER=+1234567890
WHATSAPP_MESSAGE_PREFIX=Hello! I have a question about my documents:
```

### 2. Configuration

- **WHATSAPP_PHONE_NUMBER**: The phone number to open WhatsApp with (include country code)
- **WHATSAPP_MESSAGE_PREFIX**: The prefix text that will be added before your message
- **TWILIO_SID**: Your Twilio Account SID (for future API integration)

### 3. Dependencies

The following dependencies have been added to `pubspec.yaml`:

```yaml
dependencies:
  flutter_dotenv: ^5.1.0  # For environment variable management
  url_launcher: ^6.2.2    # For launching WhatsApp (already present)
```

## How It Works

### 1. WhatsApp Icon

- A custom WhatsApp icon (green circle with chat bubble) appears next to the voice input button
- The icon is only visible when the chat input is enabled (when documents are selected)
- Uses the official WhatsApp green color (#25D366)

### 2. Message Handling

When you click the WhatsApp icon:

1. **With Text**: If you have text in the input field, it will be pre-filled in WhatsApp with the configured prefix
2. **Without Text**: If the input field is empty, WhatsApp opens without a pre-filled message

### 3. URL Format

The app uses the WhatsApp URL scheme:
```
https://wa.me/[phone_number]?text=[encoded_message]
```

## Usage

1. **Select Documents**: First, select documents from the drawer to enable the chat input
2. **Type Your Question**: Enter your question in the chat input field
3. **Click WhatsApp Icon**: Click the green WhatsApp icon next to the voice input button
4. **Send Message**: WhatsApp will open with your message pre-filled, ready to send

## Technical Implementation

### Files Added/Modified

1. **`.env`** - Environment variables configuration
2. **`lib/services/whatsapp_service.dart`** - WhatsApp service for URL launching
3. **`lib/widgets/whatsapp_icon.dart`** - Custom WhatsApp icon widget
4. **`lib/widgets/chat_input.dart`** - Modified to include WhatsApp button
5. **`lib/main.dart`** - Modified to load environment variables
6. **`pubspec.yaml`** - Added flutter_dotenv dependency

### Key Functions

- `WhatsAppService.launchWhatsAppWithMessage(String message)` - Launches WhatsApp with pre-filled message
- `WhatsAppService.launchWhatsApp()` - Launches WhatsApp without pre-filled message
- `WhatsAppService.isWhatsAppInstalled()` - Checks if WhatsApp is installed

## Future Enhancements

1. **Twilio Integration**: Use Twilio's WhatsApp API for automated responses
2. **Message History**: Store and sync messages between app and WhatsApp
3. **Rich Media**: Support for sending documents and images through WhatsApp
4. **Bot Responses**: Automated responses to common queries via WhatsApp

## Troubleshooting

### WhatsApp Not Opening

1. Ensure WhatsApp is installed on the device
2. Check that the phone number in `.env` is correctly formatted
3. Verify the phone number includes the country code

### Message Not Pre-filled

1. Check that the message prefix in `.env` is properly configured
2. Ensure the text encoding is working correctly
3. Verify the URL encoding is not corrupting special characters

### Environment Variables Not Loading

1. Ensure the `.env` file is in the project root
2. Check that the file is included in `pubspec.yaml` assets
3. Verify the app is restarted after adding environment variables

## Security Notes

- The `.env` file should not be committed to version control
- Add `.env` to your `.gitignore` file
- Use environment-specific configuration for different deployment environments
- Consider using secure storage for sensitive configuration in production
