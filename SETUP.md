# Legal AI Assistant - Setup Instructions

## 🚀 Quick Start

### 1. Clone and Setup Environment
```bash
git clone <your-repo-url>
cd proj
python -m venv .venv
.venv\Scripts\activate  # Windows
pip install -r requirements.txt
```

### 2. Download Dataset
Download the IL-TUR dataset and place it in:
```
data/IL-TUR/
├── bail/
├── cjpe/
├── lmt/
├── lner/
├── lsi/
├── pcr/
├── rr/
└── summ/
```

### 3. Train Models (First Time Setup)
```bash
# Build FAISS index
python build_index.py

# Train BiLSTM model (optional - if not using pre-trained)
python scripts/train_model.py
```

### 4. Start Backend
```bash
python main.py
```

### 5. Start Frontend
```bash
cd frontend
npm install
npm start
```

## 📁 Expected File Structure After Setup
```
proj/
├── trained_models/        # Auto-generated after running build_index.py
│   ├── bilstm_model.pth   # ~693MB
│   ├── case_embeddings.pkl # ~8MB
│   ├── faiss_case_index.bin # ~8MB
│   └── processed_cases.pkl # ~10MB
└── data/IL-TUR/          # Download separately
    └── [dataset files]
```

## 🔧 Model Configuration
- **Sentence Transformer**: `paraphrase-multilingual-MiniLM-L12-v2`
- **BERT Model**: `bert-base-multilingual-cased`
- **GPU Acceleration**: Enabled (CUDA required)

## 📊 Dataset Information
The IL-TUR dataset should be downloaded separately due to size constraints.
Contact the repository maintainer for dataset access instructions.

## 🏗️ Hardware Requirements
- **GPU**: NVIDIA GPU with CUDA support (recommended)
- **RAM**: 8GB+ recommended for model loading
- **Storage**: 5GB+ for models and cache files
