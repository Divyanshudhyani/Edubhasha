# UCS RAG Bot - Flutter Mobile App

A Flutter mobile application that connects to the UCS RAG Bot backend infrastructure, providing intelligent document chat capabilities on mobile devices.

## Features

- **Authentication**: Secure login/signup with JWT token management
- **Document Management**: Upload and manage PDF, DOCX, TXT, HTML, and CSV files
- **Intelligent Chat**: Ask questions about your documents using RAG technology
- **Document Selection**: Choose which documents to query from
- **Real-time Responses**: Get instant answers with source attribution
- **Modern UI**: Dark theme with smooth animations and responsive design

## Architecture

The Flutter app connects to the same backend infrastructure as the web version:

- **Frontend**: Flutter mobile app (this project)
- **API Gateway**: Node.js/Express backend (port 3000)
- **RAG Engine**: Python/FastAPI service (port 8000)
- **Vector Database**: Milvus for embeddings storage

## Project Structure

```
lib/
├── models/           # Data models with JSON serialization
├── providers/        # State management with Provider
├── screens/          # UI screens
│   ├── auth/        # Authentication screens
│   ├── chat/        # Chat interface
│   └── upload/      # Document upload
├── services/         # API service classes
├── widgets/          # Reusable UI components
├── router/           # Navigation configuration
└── main.dart         # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK
- Backend services running (Node.js API and Python RAG engine)

### Installation

1. **Clone and navigate to the project:**
   ```bash
   cd /Users/divyanshudhyani/Documents/flutterDev/usc_ragbot
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization code:**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Start the backend services:**
   - Node.js API: `cd UCS-RAGBOT-main/Node_Backend/UCSProject && npm run dev`
   - Python RAG: `cd UCS-RAGBOT-main/Python_Backend/Py_Backend/Dev_bot/Dev_bot/RAG-chatbot && python main.py`

5. **Run the Flutter app:**
   ```bash
   flutter run
   ```

## Configuration

### API Endpoints

The app is configured to connect to:
- **Node.js API**: `http://localhost:3000`
- **Python RAG Engine**: `http://localhost:8000`

To change these endpoints, update the `baseUrl` constants in `lib/services/api_service.dart`.

### Supported File Types

- PDF documents (.pdf)
- Word documents (.docx, .doc)
- Text files (.txt)
- HTML files (.html, .htm)
- CSV files (.csv)

## Key Features

### Authentication
- Email/password login and signup
- JWT token-based authentication
- Automatic token refresh
- Secure local storage

### Document Management
- File picker integration
- Multiple file format support
- Document metadata display
- Batch selection capabilities

### Chat Interface
- Real-time messaging
- Document-specific queries
- Source attribution
- Message history
- Loading states

### State Management
- Provider pattern for state management
- Separate providers for auth, documents, and chat
- Reactive UI updates
- Error handling

## API Integration

The app integrates with the same backend APIs as the web version:

### Authentication Endpoints
- `POST /auth/signin` - User login
- `POST /auth/signup` - User registration

### Document Endpoints
- `GET /api/user/documents` - Fetch user documents
- `POST /ingest` - Upload and process documents
- `DELETE /delete/{doc_id}` - Delete document

### Chat Endpoints
- `POST /api/user/query` - Send chat queries

## Development

### Code Generation
When you modify model classes, regenerate the JSON serialization code:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### State Management
The app uses Provider for state management:
- `AuthProvider`: Handles authentication state
- `DocumentProvider`: Manages document operations
- `ChatProvider`: Handles chat functionality

### Navigation
Uses GoRouter for declarative navigation with:
- Route-based navigation
- Authentication guards
- Deep linking support

## Testing

To run tests:
```bash
flutter test
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Troubleshooting

### Common Issues

1. **Backend Connection Issues**
   - Ensure both Node.js and Python backends are running
   - Check API endpoint URLs in `api_service.dart`

2. **File Upload Issues**
   - Verify file permissions
   - Check supported file types

3. **Authentication Issues**
   - Clear app data and re-login
   - Check JWT token expiration

### Debug Mode
Run in debug mode for detailed logging:
```bash
flutter run --debug
```

## Contributing

1. Follow Flutter/Dart coding conventions
2. Add tests for new features
3. Update documentation as needed
4. Use meaningful commit messages

## License

This project is part of the UCS RAG Bot system and follows the same licensing terms.