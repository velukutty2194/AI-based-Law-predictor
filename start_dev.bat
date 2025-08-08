@echo off
REM Legal AI Assistant - Development Setup Script for Windows

echo 🏛️  Legal AI Assistant Development Setup
echo ======================================

REM Check if we're in the right directory
if not exist "app\api\legal.py" (
    echo ❌ Error: Please run this script from the project root directory
    pause
    exit /b 1
)

echo 🔧 Setting up the Legal AI Assistant...

REM Backend setup
echo 📡 Starting FastAPI backend...
start "Legal AI Backend" cmd /k "python start_server.py"

REM Wait a moment for backend to start
timeout /t 3 /nobreak >nul

REM Frontend setup
echo 🌐 Starting React frontend...
start "Legal AI Frontend" cmd /k "cd frontend && npm start"

echo ✅ Setup complete!
echo.
echo 🔗 Services running:
echo    Backend API: http://localhost:8000
echo    Frontend UI: http://localhost:3000
echo    API Docs: http://localhost:8000/docs
echo.
echo 📖 Usage:
echo    - Open http://localhost:3000 to use the Legal AI Assistant
echo    - Enter legal case summaries to get analysis and predictions
echo    - Use the evaluation tools in /evaluation to test performance
echo.
echo 🛑 To stop services:
echo    - Close the terminal windows that opened
echo    - Or press Ctrl+C in each terminal
echo.
echo ⏳ Both services should be starting in separate windows...

pause
