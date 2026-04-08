import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/chat_provider.dart';
import '../../providers/document_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/chat_message_bubble.dart';
import '../../widgets/document_drawer.dart';
import '../../widgets/chat_input.dart';
import '../../widgets/app_logo.dart';

class ChatScreen extends StatefulWidget {
  final String? selectedDomain;
  
  const ChatScreen({super.key, this.selectedDomain});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    print('ChatScreen initialized with domain: ${widget.selectedDomain}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Load documents and filter by selected domain
      Provider.of<DocumentProvider>(context, listen: false).loadDocuments();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _getDomainDisplayName(String domain) {
    switch (domain) {
      case 'reference':
        return 'Reference';
      case 'fees':
        return 'Fees & Financial';
      case 'administration':
        return 'Administration';
      case 'academics':
        return 'Academics';
      case 'student_support':
        return 'Student Support';
      case 'career':
        return 'Career & Development';
      case 'entrepreneurship':
        return 'Entrepreneurship';
      case 'policy':
        return 'Policy & Compliance';
      default:
        return 'General';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF18181b),
      appBar: AppBar(
        backgroundColor: const Color(0xFF23232a),
        elevation: 0,
        title: Row(
          children: [
            const Text(
              'EDUभाषा',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (widget.selectedDomain != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF7aa2f7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getDomainDisplayName(widget.selectedDomain!),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (widget.selectedDomain == null)
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                context.go('/domain-selection');
              },
            ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) async {
              switch (value) {
                case 'logout':
                  await Provider.of<AuthProvider>(context, listen: false).logout();
                  // Force navigation to login page
                  if (mounted) {
                    context.go('/login');
                  }
                  break;
                case 'clear':
                  Provider.of<ChatProvider>(context, listen: false).clearMessages();
                  break;
                case 'back_to_domains':
                  context.go('/domain-selection');
                  break;
              }
            },
            itemBuilder: (context) => [
              if (widget.selectedDomain != null)
                const PopupMenuItem(
                  value: 'back_to_domains',
                  child: Text('Change Domain'),
                ),
              const PopupMenuItem(
                value: 'clear',
                child: Text('Clear Chat'),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Text('Logout'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, chatProvider, child) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _scrollToBottom();
                });

                if (chatProvider.messages.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AppLogo(
                          size: 64, 
                          showBackground: false,
                          shape: LogoShape.roundedRectangle,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          widget.selectedDomain != null 
                              ? 'Welcome to ${_getDomainDisplayName(widget.selectedDomain!)} Chat'
                              : 'Welcome to UCS Chatbot',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.selectedDomain != null 
                              ? 'Ask questions about your selected domain!'
                              : 'Please select a domain to start chatting',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        if (widget.selectedDomain != null)
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 32),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF065f46).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF10b981),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Domain: ${_getDomainDisplayName(widget.selectedDomain!)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF6ee7b7),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'You can now ask questions about this domain!',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9ca3af),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          )
                        else
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 32),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF7f1d1d).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFef4444),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  'No Domain Selected',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFFfca5a5),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Please go back and select a domain to start chatting',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9ca3af),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: chatProvider.messages.length + (chatProvider.isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == chatProvider.messages.length && chatProvider.isLoading) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7aa2f7)),
                          ),
                        ),
                      );
                    }
                    
                    final message = chatProvider.messages[index];
                    return ChatMessageBubble(message: message);
                  },
                );
              },
            ),
          ),
          
          // Chat Input
          ChatInput(
            onSendMessage: (query) {
              if (widget.selectedDomain != null) {
                Provider.of<ChatProvider>(context, listen: false)
                    .sendMessageWithDomain(query, widget.selectedDomain!);
              }
            },
            enabled: widget.selectedDomain != null,
            placeholder: widget.selectedDomain == null
                ? 'Please select a domain first'
                : 'Ask questions about ${_getDomainDisplayName(widget.selectedDomain!)}...',
          ),
        ],
      ),
    );
  }
}

