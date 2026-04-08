import 'package:flutter/material.dart';
import '../models/document.dart';

class DocumentSelector extends StatelessWidget {
  final List<Document> documents;
  final List<String> selectedDocuments;
  final Function(String) onDocumentToggle;
  final VoidCallback onSelectAll;
  final VoidCallback onClearSelection;
  final bool isLoading;

  const DocumentSelector({
    super.key,
    required this.documents,
    required this.selectedDocuments,
    required this.onDocumentToggle,
    required this.onSelectAll,
    required this.onClearSelection,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Color(0xFF23232a),
        border: Border(
          bottom: BorderSide(color: Color(0xFF3a3a3a), width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Documents',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              if (documents.isNotEmpty) ...[
                TextButton.icon(
                  onPressed: selectedDocuments.length == documents.length
                      ? onClearSelection
                      : onSelectAll,
                  icon: Icon(
                    selectedDocuments.length == documents.length
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    color: const Color(0xFF7aa2f7),
                  ),
                  label: Text(
                    selectedDocuments.length == documents.length
                        ? 'Deselect All'
                        : 'Select All',
                    style: const TextStyle(color: Color(0xFF7aa2f7)),
                  ),
                ),
              ],
            ],
          ),
          if (selectedDocuments.isNotEmpty) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF7aa2f7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF7aa2f7).withOpacity(0.3)),
              ),
              child: Text(
                '${selectedDocuments.length} document${selectedDocuments.length != 1 ? 's' : ''} selected',
                style: const TextStyle(
                  color: Color(0xFF7aa2f7),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7aa2f7)),
              ),
            )
          else if (documents.isEmpty)
            const Center(
              child: Column(
                children: [
                  Icon(
                    Icons.folder_open,
                    size: 48,
                    color: Colors.white54,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'No documents available',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Upload documents to start chatting',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            )
          else
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  final document = documents[index];
                  final isSelected = selectedDocuments.contains(document.docId);
                  
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () => onDocumentToggle(document.docId),
                      child: Container(
                        width: 200,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF7aa2f7).withOpacity(0.2)
                              : const Color(0xFF3a3a3a),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF7aa2f7)
                                : const Color(0xFF5a5a5a),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _getFileIcon(document.type ?? ''),
                                  color: isSelected
                                      ? const Color(0xFF7aa2f7)
                                      : Colors.white70,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    document.title,
                                    style: TextStyle(
                                      color: isSelected
                                          ? const Color(0xFF7aa2f7)
                                          : Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(
                                    Icons.check_circle,
                                    color: Color(0xFF7aa2f7),
                                    size: 16,
                                  ),
                              ],
                            ),
                            if (document.description != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                document.description!,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                            const Spacer(),
                            Text(
                              _formatDate(document.uploadedAt),
                              style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  IconData _getFileIcon(String type) {
    switch (type.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'docx':
      case 'doc':
        return Icons.description;
      case 'txt':
        return Icons.text_snippet;
      case 'html':
      case 'htm':
        return Icons.language;
      case 'csv':
        return Icons.table_chart;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays < 1) {
      return 'Today';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

