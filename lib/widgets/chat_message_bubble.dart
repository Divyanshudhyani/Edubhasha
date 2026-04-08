import 'package:flutter/material.dart';
import '../models/chat.dart';

class ChatMessageBubble extends StatelessWidget {
  final Message message;

  const ChatMessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.type == MessageType.user;
    final isError = message.type == MessageType.error;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF23232a),
              child: Icon(
                isError ? Icons.error : Icons.smart_toy,
                size: 16,
                color: isError ? Colors.white : const Color(0xFF7aa2f7),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isUser
                    ? const Color(0xFF7aa2f7)
                    : isError
                        ? Colors.red.shade600
                        : Colors.transparent,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildContent(context, isUser, isError),
                  if (message.sources != null && message.sources!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Divider(
                      height: 1,
                      color: Colors.grey.shade700,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Icon(Icons.description, size: 14, color: Color(0xFF7aa2f7)),
                        SizedBox(width: 6),
                        Text(
                          'Sources',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF7aa2f7),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ...message.sources!.map((source) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                margin: const EdgeInsets.only(top: 6),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade500,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  source,
                                  style: TextStyle(
                                    color: isUser ? Colors.white.withOpacity(0.9) : Colors.grey.shade400,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    _formatTime(message.timestamp),
                    style: TextStyle(
                      color: isUser ? Colors.white70 : Colors.grey.shade400,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF7aa2f7),
              child: const Icon(
                Icons.person,
                size: 16,
                color: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool isUser, bool isError) {
    final baseTextStyle = TextStyle(
      color: isUser ? Colors.white : const Color(0xFFF0F0F0),
      fontSize: 16,
      height: 1.6,
      fontWeight: FontWeight.w400,
    );


    final textContent = message.content;

    if (isError) {
      return Text(
        textContent,
        style: baseTextStyle.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
      );
    }

    // Render simple bold text replacement for bot/system (like web frontend), plain for user
    if (!isUser) {
      return _buildTextWithBoldReplacement(textContent, baseTextStyle);
    }

    return Text(
      textContent,
      style: baseTextStyle,
    );
  }

  Widget _buildTextWithBoldReplacement(String text, TextStyle baseStyle) {
    // Simple bold text replacement like web frontend: **text** -> <strong>text</strong>
    final boldRegex = RegExp(r'\*\*(.*?)\*\*');
    final matches = boldRegex.allMatches(text);
    
    if (matches.isEmpty) {
      return Text(text, style: baseStyle);
    }
    
    List<TextSpan> spans = [];
    int lastEnd = 0;
    
    for (final match in matches) {
      // Add text before the bold
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: baseStyle,
        ));
      }
      
      // Add bold text
      spans.add(TextSpan(
        text: match.group(1) ?? '',
        style: baseStyle.copyWith(
          fontWeight: FontWeight.w700,
          color: const Color(0xFF7aa2f7),
        ),
      ));
      
      lastEnd = match.end;
    }
    
    // Add remaining text
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastEnd),
        style: baseStyle,
      ));
    }
    
    return RichText(
      text: TextSpan(children: spans),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}

