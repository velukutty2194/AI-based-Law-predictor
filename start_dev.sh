#!/bin/bash
# Legal AI Assistant - Development Setup Script

echo "🏛️  Legal AI Assistant Development Setup"
echo "======================================"

# Check if we're in the right directory
if [ ! -f "app/api/legal.py" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

echo "🔧 Setting up the Legal AI Assistant..."

# Backend setup
echo "📡 Starting FastAPI backend..."
cd app
python -m uvicorn api.legal:app --reload --host 0.0.0.0 --port 8000 &
BACKEND_PID=$!
cd ..

# Wait a moment for backend to start
sleep 3

# Frontend setup
echo "🌐 Starting React frontend..."
cd frontend
npm start &
FRONTEND_PID=$!
cd ..

echo "✅ Setup complete!"
echo ""
echo "🔗 Services running:"
echo "   Backend API: http://localhost:8000"
echo "   Frontend UI: http://localhost:3000"
echo "   API Docs: http://localhost:8000/docs"
echo ""
echo "📖 Usage:"
echo "   - Open http://localhost:3000 to use the Legal AI Assistant"
echo "   - Enter legal case summaries to get analysis and predictions"
echo "   - Use the evaluation tools in /evaluation to test performance"
echo ""
echo "🛑 To stop services:"
echo "   - Press Ctrl+C to stop this script"
echo "   - Or kill processes: kill $BACKEND_PID $FRONTEND_PID"

# Keep script running
trap "echo 'Stopping services...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT

echo "⏳ Services are running. Press Ctrl+C to stop..."
wait
