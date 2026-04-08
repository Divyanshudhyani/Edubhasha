# USC RAGbot - Detailed Architecture Overview

## 🏗️ System Architecture

### **Frontend: Flutter Cross-Platform Mobile App**

#### **Core Technologies:**
- **Framework**: Flutter 3.9.0+ (Cross-platform mobile development)
- **State Management**: Provider Pattern (6.1.1) - Reactive state management
- **Navigation**: Go Router (14.2.0) - Declarative routing
- **HTTP Communication**: HTTP Package (1.1.0) - REST API integration
- **Local Storage**: Shared Preferences (2.2.2) - Persistent data storage

#### **Key Features:**
- **Authentication**: OAuth integration with Google Sign-In
- **Voice Input**: Speech-to-text functionality with native implementation
- **Real-time Chat**: Interactive chat interface with markdown rendering
- **Document Management**: File upload and selection capabilities
- **Responsive UI**: Material Design 3 with custom blue/white theme

#### **Architecture Pattern:**
```
lib/
├── main.dart                 # App entry point with theme configuration
├── providers/               # State management layer
│   ├── auth_provider.dart   # Authentication state
│   ├── chat_provider.dart   # Chat conversation state
│   └── document_provider.dart # Document management state
├── services/                # Business logic layer
│   ├── api_service.dart     # HTTP API communication
│   ├── oauth_service.dart   # OAuth authentication
│   └── speech_service.dart   # Voice input handling
├── screens/                 # UI presentation layer
│   ├── auth/               # Authentication screens
│   ├── chat/               # Chat interface
│   └── splash/             # Loading screen
└── widgets/                # Reusable UI components
    ├── chat_input.dart     # Message input component
    ├── chat_message_bubble.dart # Message display
    └── document_selector.dart   # Document picker
```

---

### **Backend: Multi-Service Architecture**

#### **1. Node.js Express Server (Authentication & API Gateway)**
- **Framework**: Express.js with TypeScript
- **Authentication**: Passport.js with session management
- **CORS**: Configured for cross-origin requests
- **Port**: 3000 (Development)

**Key Features:**
- User authentication and session management
- Document metadata management
- API routing and request handling
- CORS configuration for mobile app integration

#### **2. Python FastAPI Server (RAG Processing)**
- **Framework**: FastAPI (0.109.2) - High-performance Python web framework
- **Server**: Uvicorn (0.27.1) - ASGI server
- **Port**: 8000 (Development)

**Core Components:**
```
Python_Backend/
├── main.py                 # FastAPI application entry point
├── RAG_Model/
│   ├── AiClient.py        # OpenAI/Llama integration
│   ├── backend.py         # Main RAG processing logic
│   ├── VectorDb/
│   │   └── connectMilvus.py # Vector database connection
│   └── logic/
│       ├── Chunk_embedd_store.py # Document chunking & embedding
│       ├── extract_text.py      # Text extraction from documents
│       └── smart_chunker.py     # Intelligent text chunking
└── requirements.txt       # Python dependencies
```

---

### **AI & ML Stack**

#### **1. Vector Database: Milvus**
- **Type**: Distributed vector database
- **Host**: Remote Milvus instance (milvus.upvoteconsulting.com:9007)
- **Collection**: `rag_chunks1` with 768-dimensional embeddings
- **Index**: IVF_FLAT with COSINE similarity
- **Schema**:
  - `id`: Primary key (VARCHAR)
  - `embedding`: 768D float vectors
  - `text`: Document chunk content
  - `doc_name`: Original filename
  - `doc_id`: Document identifier
  - `chunk_index`: Chunk position
  - `page`: Page number

#### **2. Text Embedding Model: Sentence Transformers**
- **Model**: `sentence-transformers/paraphrase-multilingual-mpnet-base-v2`
- **Dimensions**: 768
- **Features**: Multilingual support, semantic similarity
- **Usage**: Document chunking and query embedding

#### **3. Large Language Model: LLaMA 3**
- **Provider**: OpenRouter API
- **Integration**: OpenAI-compatible client
- **Purpose**: Response generation and text completion
- **Context**: RAG-enhanced responses with document context

#### **4. Deep Learning Framework: PyTorch**
- **Backend**: PyTorch for model inference
- **Integration**: Sentence Transformers library
- **GPU Support**: CUDA acceleration (if available)

---

### **Document Processing Pipeline**

#### **1. Text Extraction**
- **PDF Processing**: PyPDF2, PyMuPDF (fitz)
- **Document Types**: PDF, DOCX, text files
- **OCR Support**: Tesseract integration
- **Web Scraping**: BeautifulSoup4 for web content

#### **2. Intelligent Chunking**
- **Method**: Section-based chunking with regex patterns
- **Fallback**: Paragraph-based splitting
- **Overlap**: Configurable sentence overlap
- **Size**: Configurable chunk size (default: 1000 characters)

#### **3. Semantic Grouping**
- **Algorithm**: Cosine similarity clustering
- **Threshold**: 0.9 similarity threshold
- **Purpose**: Group semantically related chunks
- **Benefit**: Improved retrieval accuracy

#### **4. Embedding Generation**
- **Model**: BGE (BAAI General Embedding) model
- **Batch Processing**: 32 chunks per batch
- **Normalization**: L2 normalization for cosine similarity
- **Storage**: Milvus vector database

---

### **RAG (Retrieval-Augmented Generation) Workflow**

#### **Query Processing:**
1. **User Query**: Input via Flutter app (text or voice)
2. **Query Embedding**: Convert to 768D vector using BGE model
3. **Vector Search**: Search Milvus for similar document chunks
4. **Context Retrieval**: Top-K most relevant chunks (default: 5)
5. **LLM Generation**: LLaMA 3 generates response with retrieved context
6. **Response Delivery**: Formatted response sent to Flutter app

#### **Document Ingestion:**
1. **Upload**: User uploads document via Flutter app
2. **Text Extraction**: Extract text from PDF/DOCX
3. **Chunking**: Split into semantic chunks
4. **Embedding**: Generate vector embeddings
5. **Storage**: Store in Milvus with metadata
6. **Indexing**: Create searchable index

---

### **API Communication Flow**

#### **Authentication Flow:**
```
Flutter App → Node.js Server (Port 3000)
├── POST /auth/signin     # User login
├── POST /auth/signup     # User registration
├── GET /auth/logout      # User logout
└── Session Management    # Passport.js sessions
```

#### **Document Management:**
```
Flutter App → Node.js Server → Python FastAPI
├── GET /api/user/documents    # List user documents
├── POST /api/user/upload      # Upload new document
└── Document Processing        # Text extraction & embedding
```

#### **Chat Processing:**
```
Flutter App → Node.js Server → Python FastAPI → Milvus → LLaMA 3
├── POST /api/user/query       # Send user query
├── Vector Search              # Find relevant chunks
├── LLM Generation             # Generate response
└── Response Delivery          # Return formatted answer
```

---

### **Development Environment**

#### **Frontend Development:**
- **IDE**: Flutter SDK with Dart
- **Testing**: Flutter test framework
- **Build**: Cross-platform compilation (Android/iOS)
- **Hot Reload**: Development with instant updates

#### **Backend Development:**
- **Node.js**: TypeScript with Express
- **Python**: FastAPI with virtual environment
- **Database**: Remote Milvus instance
- **API Testing**: Postman/curl for endpoint testing

#### **Deployment Considerations:**
- **Mobile**: Flutter build for Android APK/iOS IPA
- **Backend**: Docker containers for Node.js and Python services
- **Database**: Managed Milvus instance
- **Scaling**: Horizontal scaling for API services

---

### **Security & Performance**

#### **Security Features:**
- **Authentication**: OAuth 2.0 with Google
- **Session Management**: Secure session handling
- **CORS**: Configured cross-origin policies
- **API Keys**: Environment variable management

#### **Performance Optimizations:**
- **Vector Search**: Indexed similarity search
- **Batch Processing**: Efficient embedding generation
- **Caching**: Session and token caching
- **Async Processing**: Non-blocking API calls

---

### **Technology Stack Summary**

| Component | Technology | Version | Purpose |
|-----------|------------|---------|---------|
| **Frontend** | Flutter | 3.9.0+ | Cross-platform mobile app |
| **State Management** | Provider | 6.1.1 | Reactive state management |
| **HTTP Client** | HTTP | 1.1.0 | API communication |
| **Auth Backend** | Node.js + Express | Latest | Authentication & API gateway |
| **RAG Backend** | Python + FastAPI | 0.109.2 | RAG processing |
| **Vector DB** | Milvus | Latest | Vector storage & search |
| **Embeddings** | Sentence Transformers | Latest | Text embedding model |
| **LLM** | LLaMA 3 | Latest | Response generation |
| **ML Framework** | PyTorch | Latest | Deep learning backend |

This architecture provides a scalable, maintainable, and efficient RAG system with a modern mobile interface and robust backend processing capabilities.

