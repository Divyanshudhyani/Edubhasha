import 'package:flutter/material.dart';
import '../models/chat.dart';
import '../models/document.dart';
import '../services/api_service.dart';

class ChatProvider with ChangeNotifier {
  List<Message> _messages = [];
  bool _isLoading = false;
  String? _error;

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> sendMessage(String query, List<String> docIds) async {
    if (query.trim().isEmpty || docIds.isEmpty) return;

    // Add user message
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: MessageType.user,
      content: query,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    notifyListeners();

    _setLoading(true);
    _clearError();

    try {
      final request = QueryRequest(query: query, docId: docIds);
      final response = await ApiService.sendQuery(request);

      if (response.status == 'success' && response.answer != null) {
        // Convert ChatAnswer to Message content
        final content = response.answer!
            .map((answer) => '**${answer.name}**\n${answer.description}')
            .join('\n\n');
        
        final sources = response.sources?.map((s) => '${s.fileName} (Page ${s.pageNo})').toList();

        final botMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: MessageType.bot,
          content: content,
          timestamp: DateTime.now(),
          sources: sources,
        );
        _messages.add(botMessage);
      } else {
        final errorMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: MessageType.error,
          content: response.message ?? 'Failed to get response',
          timestamp: DateTime.now(),
        );
        _messages.add(errorMessage);
      }
    } catch (e) {
      final errorMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: MessageType.error,
        content: 'Error: ${e.toString()}',
        timestamp: DateTime.now(),
      );
      _messages.add(errorMessage);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> sendMessageWithDomain(String query, String domain) async {
    if (query.trim().isEmpty) return;

    // Add user message
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: MessageType.user,
      content: query,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    notifyListeners();

    _setLoading(true);
    _clearError();

    try {
      // First, get all documents
      final documentResponse = await ApiService.getDocuments();
      print('Total documents loaded: ${documentResponse.documents.length}');
      
      // Filter documents by domain
      final filteredDocs = _filterDocumentsByDomain(documentResponse.documents, domain);
      print('Filtered documents for domain "$domain": ${filteredDocs.length}');
      
      if (filteredDocs.isEmpty) {
        final errorMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: MessageType.error,
          content: 'No documents found for the selected domain: $domain',
          timestamp: DateTime.now(),
        );
        _messages.add(errorMessage);
        return;
      }

      // Extract document IDs
      final docIds = filteredDocs.map((doc) => doc.docId ?? '').where((id) => id.isNotEmpty).toList();
      print('Document IDs to query: $docIds');

      // Send query with filtered documents
      final request = QueryRequest(query: query, docId: docIds);
      final response = await ApiService.sendQuery(request);

      if (response.status == 'success' && response.answer != null) {
        // Convert ChatAnswer to Message content
        final content = response.answer!
            .map((answer) => '**${answer.name}**\n${answer.description}')
            .join('\n\n');
        
        final sources = response.sources?.map((s) => '${s.fileName} (Page ${s.pageNo})').toList();

        final botMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: MessageType.bot,
          content: content,
          timestamp: DateTime.now(),
          sources: sources,
        );
        _messages.add(botMessage);
      } else {
        final errorMessage = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          type: MessageType.error,
          content: response.message ?? 'Failed to get response',
          timestamp: DateTime.now(),
        );
        _messages.add(errorMessage);
      }
    } catch (e) {
      final errorMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: MessageType.error,
        content: 'Error: ${e.toString()}',
        timestamp: DateTime.now(),
      );
      _messages.add(errorMessage);
    } finally {
      _setLoading(false);
    }
  }

  List<Document> _filterDocumentsByDomain(List<Document> documents, String domain) {
    // Filter documents based on domain
    return documents.where((doc) {
      final title = (doc.title ?? '').toLowerCase();
      
      switch (domain) {
        case 'reference':
          return title.contains('reference') || title.contains('stallings') || title.contains('operating systems');
        case 'fees':
          return title.contains('fee') || title.contains('financial') || title.contains('scholarship') || title.contains('assistance');
        case 'administration':
          return title.contains('administration') || title.contains('policy') || title.contains('handbook');
        case 'academics':
          return title.contains('academic') || title.contains('course') || title.contains('curriculum');
        case 'student_support':
          return title.contains('support') || title.contains('wellness') || title.contains('learning');
        case 'career':
          return title.contains('career') || title.contains('development') || title.contains('entrepreneurship');
        case 'entrepreneurship':
          return title.contains('entrepreneurship') || title.contains('innovation') || title.contains('business');
        case 'policy':
          return title.contains('policy') || title.contains('compliance') || title.contains('csr') || title.contains('responsibility');
        default:
          return true; // Return all documents if domain not recognized
      }
    }).toList();
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}

