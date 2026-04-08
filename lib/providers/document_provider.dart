import 'package:flutter/material.dart';
import '../models/document.dart';
import '../services/api_service.dart';

class DocumentProvider with ChangeNotifier {
  List<Document> _documents = [];
  List<String> _selectedDocuments = [];
  bool _isLoading = false;
  String? _error;

  List<Document> get documents => _documents;
  List<String> get selectedDocuments => _selectedDocuments;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadDocuments() async {
    _setLoading(true);
    _clearError();
    
    try {
      print('Loading documents...');
      final response = await ApiService.getDocuments();
      print('Documents loaded: ${response.documents.length}');
      print('Document titles: ${response.documents.map((d) => d.title).toList()}');
      _documents = response.documents;
      print('_documents length after assignment: ${_documents.length}');
      notifyListeners();
    } catch (e) {
      print('Error loading documents: $e');
      _setError(e.toString());
      // Clear documents on error to ensure clean state
      _documents = [];
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }


  void toggleDocumentSelection(String docId) {
    if (_selectedDocuments.contains(docId)) {
      _selectedDocuments.remove(docId);
    } else {
      _selectedDocuments.add(docId);
    }
    notifyListeners();
  }

  void selectAllDocuments() {
    _selectedDocuments = _documents.map((doc) => doc.docId).toList();
    notifyListeners();
  }

  void clearSelection() {
    _selectedDocuments.clear();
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

