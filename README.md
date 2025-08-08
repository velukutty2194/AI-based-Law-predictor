# Legal AI Assistant

A comprehensive AI-powered legal system for case retrieval and outcome prediction using state-of-the-art NLP models.

## 🚀 Quick Start Guide

### Prerequisites
- Python 3.8+ (tested with Python 3.13.5)
- CUDA-compatible GPU (recommended for performance)
- 8GB+ RAM
- 5GB+ free disk space

### 1. Clone and Setup Environment
```bash
git clone <your-repo-url>
cd proj
python -m venv .venv

# Activate virtual environment
# Windows:
.venv\Scripts\activate
# Linux/Mac:
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```

### 2. Download IL-TUR Dataset
Download the IL-TUR dataset and extract to:
```
data/IL-TUR/
├── bail/
│   ├── train_all.csv
│   ├── dev_all.csv
│   └── test_all.csv
├── cjpe/
│   ├── multi_train.csv
│   ├── multi_dev.csv
│   └── test.csv
├── pcr/
│   ├── train_candidates.csv
│   ├── train_queries.csv
│   ├── dev_candidates.csv
│   ├── dev_queries.csv
│   ├── test_candidates.csv
│   └── test_queries.csv
└── [other subdirectories...]
```

### 3. Build Models and Index (First Time Setup)
```bash
# Build FAISS index with embeddings (~5-10 minutes)
python build_index.py

# Train BiLSTM model (~30-60 minutes with GPU)
python scripts/train_model.py
```

### 4. Start the Backend
```bash
# Recommended method (with auto-reload for development)
python start_server.py

# Alternative method
uvicorn main:app --host 0.0.0.0 --port 8000 --reload

# Production method
uvicorn main:app --host 0.0.0.0 --port 8000 --workers 4
```
Backend will be available at: http://localhost:8000

### 5. Start the Frontend (Optional)
```bash
cd frontend
npm install
npm start
```
Frontend will be available at: http://localhost:3000

## 🧠 Model Configuration

### Models Used
- **Sentence Transformer**: `paraphrase-multilingual-MiniLM-L12-v2`
- **BERT Tokenizer**: `bert-base-multilingual-cased`
- **Custom BiLSTM**: Trained on IL-TUR dataset

### Generated Files (after setup)
```
trained_models/
├── bilstm_model.pth        # ~693MB - Trained BiLSTM model
├── case_embeddings.pkl     # ~8MB - Precomputed embeddings
├── faiss_case_index.bin    # ~8MB - FAISS search index
└── processed_cases.pkl     # ~10MB - Processed legal cases
```

## Features

### 🔍 Case Retrieval Pipeline
- **Multilingual Support**: Uses `paraphrase-multilingual-MiniLM-L12-v2` for handling English and Indian languages
- **Semantic Search**: FAISS-powered similarity search across 5,200+ legal cases
- **Fast Retrieval**: GPU-accelerated embedding generation for sub-second case retrieval
- **High Accuracy**: Returns top-5 most relevant cases with similarity scores

### ⚖️ Outcome Prediction Pipeline
- **BiLSTM + BERT**: Custom neural architecture using `bert-base-multilingual-cased`
- **Binary Classification**: Predicts Granted/Denied or Accept/Reject outcomes
- **Confidence Scoring**: Provides prediction confidence for reliability assessment
- **GPU Accelerated**: CUDA-optimized inference

### 🌐 Full-Stack Architecture
- **Backend**: FastAPI with async processing
- **Frontend**: React with professional UI
- **APIs**: RESTful endpoints for retrieval, prediction, and combined analysis
- **Production Ready**: Error handling, logging, and health checks

## Dataset

Built on the **IL-TUR (Indian Legal Text Understanding and Reasoning)** dataset:
- **5,200+ processed cases** from PCR (Prior Case Retrieval) dataset  
- **Training data** from CJPE and Bail datasets
- **Multilingual content** (English + Indian languages)
- **Real legal documents** from Indian courts

## Architecture

```
User Input (Case Summary)
    ↓
┌─────────────────────────┐    ┌──────────────────────────┐
│   Case Retrieval        │    │   Outcome Prediction     │
│   Pipeline              │    │   Pipeline               │
│                         │    │                          │
│ • Sentence Transformer  │    │ • BERT Tokenizer         │
│ • FAISS Indexing        │    │ • BiLSTM Model           │
│ • Cosine Similarity     │    │ • Binary Classification  │
│ • Top-K Retrieval       │    │ • Confidence Scoring     │
└─────────────────────────┘    └──────────────────────────┘
    ↓                              ↓
┌─────────────────────────────────────────────────────────┐
│              Combined Results                            │
│  • 5 Most Similar Cases                                │
│  • Predicted Outcome (Granted/Denied)                  │
│  • Confidence Score                                    │
│  • Processing Time                                     │
└─────────────────────────────────────────────────────────┘
```

## Quick Start

### 1. Install Dependencies

```bash
pip install -r requirements.txt
```

## 📡 API Endpoints

### Health Check
```http
GET /api/v1/health
```

### Service Status
```http
GET /api/v1/health/services
```

### Case Retrieval
```http
POST /api/v1/legal/retrieve-cases
Content-Type: application/json

{
    "query": "The appellant was charged with breach of contract for failing to deliver goods as promised"
}
```

### Outcome Prediction
```http
POST /api/v1/legal/predict-outcome
Content-Type: application/json

{
    "case_text": "The plaintiff filed a breach of contract claim against the defendant..."
}
```

### Combined Analysis
```http
POST /api/v1/legal/analyze
Content-Type: application/json

{
    "case_summary": "The defendant failed to fulfill contractual obligations..."
}
```

### Case Details
```http
GET /api/v1/legal/case/{case_id}
```

## 🔧 Troubleshooting

### Common Issues

**1. CUDA Out of Memory**
```bash
# Reduce batch size in config.py
BATCH_SIZE: int = 4  # Default is 8
```

**2. Model Download Issues**
```bash
# Clear Hugging Face cache
rm -rf ~/.cache/huggingface/
python -c "from sentence_transformers import SentenceTransformer; SentenceTransformer('paraphrase-multilingual-MiniLM-L12-v2')"
```

**3. FAISS Index Build Fails**
```bash
# Check dataset structure
python -c "import pandas as pd; print(pd.read_csv('data/IL-TUR/pcr/train_candidates.csv').columns)"

# Rebuild index
rm trained_models/faiss_case_index.bin trained_models/case_embeddings.pkl
python build_index.py
```

**4. Port Already in Use**
```bash
# Kill existing process
lsof -ti:8000 | xargs kill -9  # Linux/Mac
netstat -ano | findstr :8000   # Windows
```

### Hardware Requirements
- **Minimum**: 8GB RAM, CPU-only (slower)
- **Recommended**: 16GB RAM, NVIDIA GPU with 4GB+ VRAM
- **Optimal**: 32GB RAM, NVIDIA GPU with 8GB+ VRAM

### Performance Benchmarks
- **Case Retrieval**: ~2-5 seconds (with GPU)
- **Outcome Prediction**: ~1-3 seconds (with GPU)  
- **Combined Analysis**: ~3-8 seconds (with GPU)
- **Index Building**: ~5-10 minutes (with GPU)
- **Model Training**: ~30-60 minutes (with GPU)

## 📁 Project Structure

```
proj/
├── app/                        # Backend application
│   ├── api/                    # API routes
│   │   ├── health.py          # Health check endpoints
│   │   └── legal.py           # Legal AI endpoints
│   ├── core/                  # Core configurations
│   │   ├── config.py          # Settings and parameters
│   │   └── logging.py         # Logging configuration
│   ├── models/                # Data models
│   │   ├── bilstm_model.py    # BiLSTM neural network
│   │   └── schemas.py         # Pydantic models
│   └── services/              # Business logic
│       ├── case_retrieval.py  # FAISS + sentence transformers
│       └── outcome_prediction.py # BiLSTM + BERT prediction
├── frontend/                  # React frontend
│   ├── src/
│   │   ├── App.js            # Main React component
│   │   └── App.css           # Styling
│   └── public/
├── scripts/                   # Utility scripts
│   ├── build_index.py        # Build FAISS index
│   └── train_model.py        # Train BiLSTM model
├── data/                     # Dataset (not in git)
│   └── IL-TUR/              # Legal dataset
├── trained_models/           # Generated models (not in git)
│   ├── bilstm_model.pth     # Trained BiLSTM
│   ├── case_embeddings.pkl  # Precomputed embeddings
│   ├── faiss_case_index.bin # FAISS search index
│   └── processed_cases.pkl  # Processed cases
├── main.py                  # FastAPI entry point
├── build_index.py          # Standalone index builder
├── requirements.txt        # Python dependencies
└── README.md              # This file
```
Content-Type: application/json

{
    "summary": "The appellant filed a bail application..."
}
```

### Combined Analysis
```http
POST /api/v1/legal/analyze
Content-Type: application/json

{
    "summary": "Case summary text here..."
}
```

### Health Check
```http
GET /api/v1/health
```

## Web Interface

The system includes a modern web interface built with Tailwind CSS:

- **📝 Input Form**: Enter case summaries for analysis
- **🔍 Case Retrieval**: View similar cases with similarity scores
- **⚖️ Outcome Prediction**: See predicted outcomes with confidence
- **🎯 Combined Analysis**: Get complete legal analysis in one view

## Models Used

### Sentence Transformer
- **Model**: `sentence-transformers/paraphrase-multilingual-MiniLM-L12-v2`
- **Output**: 384-dimensional embeddings
- **Languages**: 50+ languages including Indian languages
- **Use**: Case similarity and retrieval

### BERT + BiLSTM
- **Base Model**: `bert-base-multilingual-cased`
- **Architecture**: BERT embeddings → BiLSTM → Classification
- **Output**: Binary classification (0: Denied, 1: Granted)
- **Use**: Outcome prediction

## Configuration

Key settings in `app/core/config.py`:

```python
# Model settings
SENTENCE_TRANSFORMER_MODEL = "sentence-transformers/paraphrase-multilingual-MiniLM-L12-v2"
BERT_MODEL = "bert-base-multilingual-cased"

# Retrieval settings
TOP_K_CASES = 5
SIMILARITY_THRESHOLD = 0.3

# Training settings
MAX_SEQUENCE_LENGTH = 512
## 🚀 Production Deployment

### Docker (Recommended)
```bash
# Build image
docker build -t legal-ai-assistant .

# Run container
docker run -p 8000:8000 -v $(pwd)/data:/app/data legal-ai-assistant
```

### Environment Variables
```bash
# Optional configuration
export CUDA_VISIBLE_DEVICES=0  # Use specific GPU
export LOG_LEVEL=INFO          # Logging level
export MAX_WORKERS=4           # API workers
```

### Performance Optimization
```python
# In config.py - adjust based on your hardware
BATCH_SIZE = 16              # Increase for better GPU utilization
USE_MIXED_PRECISION = True   # Enable for faster training
TOP_K_CASES = 10            # Increase for more results
```

## 📊 Performance Metrics

### Case Retrieval
- **Dataset Size**: 5,200+ processed cases
- **Search Time**: ~2-5 seconds (with GPU)
- **Memory Usage**: ~1GB for embeddings
- **Accuracy**: High semantic similarity matching (0.6+ similarity scores)

### Outcome Prediction  
- **Model Size**: ~180M parameters (BiLSTM + BERT)
- **Inference Time**: ~1-3 seconds per prediction
- **Training Data**: IL-TUR legal dataset
- **GPU Memory**: ~2-4GB during inference

## 🔬 Technical Details

### Models and Algorithms
- **Sentence Transformer**: `paraphrase-multilingual-MiniLM-L12-v2` (384-dim embeddings)
- **Search Algorithm**: FAISS with cosine similarity
- **Classification**: BiLSTM + BERT with binary output
- **Tokenization**: BERT multilingual tokenizer (119K vocab)

### Data Processing
- **Text Preprocessing**: Cleaning, tokenization, encoding
- **Embedding Generation**: Batch processing with GPU acceleration  
- **Index Building**: FAISS flat index for exact search
- **Caching**: Persistent storage of embeddings and models

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes and add tests
4. Commit your changes: `git commit -m 'Add feature'`
5. Push to the branch: `git push origin feature-name`
6. Submit a pull request

### Development Setup
```bash
# Install dev dependencies
pip install -r requirements-dev.txt

# Run tests
pytest tests/

# Format code
black app/ scripts/
isort app/ scripts/
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **IL-TUR Dataset**: Indian Legal Text Understanding and Reasoning
- **Hugging Face**: Transformer models and tokenizers
- **FAISS**: Efficient similarity search and clustering
- **FastAPI**: Modern, fast web framework for building APIs
- **React**: Frontend user interface library

## 📞 Support

For questions, issues, or contributions:
- Open an issue on GitHub
- Check the [troubleshooting section](#🔧-troubleshooting)
- Review the API documentation at `/docs`

---

**Built with ❤️ for the legal AI community**

### Docker (Recommended)

```dockerfile
FROM python:3.9-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
```

### Environment Variables

```bash
export CUDA_AVAILABLE=true  # Enable GPU acceleration
export LOG_LEVEL=INFO
export DEBUG=false
```

## Monitoring

### Health Endpoints
- `/api/v1/health` - Application health
- `/api/v1/legal/service-status` - Service-specific status

### Logs
- Application logs: `logs/app.log`
- Request logs: Built into FastAPI
- Model performance: Tracked per request

## Limitations & Considerations

1. **Training Data**: Model performance depends on IL-TUR dataset quality
2. **Multilingual**: Best performance on English; variable on Indian languages
3. **Domain**: Optimized for Indian legal system; may not generalize to other jurisdictions
4. **Bias**: Inherits biases from training data; implement fairness checks
5. **Legal Disclaimer**: AI predictions for reference only; not legal advice

## Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Citation

If you use this system in your research, please cite:

```bibtex
@inproceedings{iltur-2024,
    title = "IL-TUR: Benchmark for Indian Legal Text Understanding and Reasoning",
    author = "Joshi, Abhinav and Paul, Shounak and Sharma, Akshat and Goyal, Pawan and Ghosh, Saptarshi and Modi, Ashutosh",
    booktitle = "Proceedings of the 62nd Annual Meeting of the Association for Computational Linguistics (Volume 1: Long Papers)",
    month = aug,
    year = "2024",
    address = "Bangkok, Thailand",
    publisher = "Association for Computational Linguistics",
}
```

## Support

For questions and issues:
- 📧 Email: [Your email]
- 🐛 Issues: GitHub Issues
- 📖 Documentation: `/docs` endpoint
- 💬 Discussions: GitHub Discussions
