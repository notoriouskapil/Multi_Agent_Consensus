#!/bin/bash

# LLM Council - Start script for both Backend and Frontend

# Function to handle cleanup on exit
cleanup() {
    echo ""
    echo "Stopping servers..."
    kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
    exit
}

# Set up trap for SIGINT and SIGTERM
trap cleanup SIGINT SIGTERM

echo "🚀 Starting LLM Council Plus..."
echo "--------------------------------"

# Start backend from root directory
echo "📦 Starting backend on http://localhost:8001..."
uv run python -m backend.main &
BACKEND_PID=$!

# Wait for backend to initialize
sleep 2

# Start frontend from frontend directory
echo "🎨 Starting frontend on http://localhost:5173..."
cd frontend || { echo "Error: frontend directory not found"; kill $BACKEND_PID; exit 1; }

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "⚠️ node_modules missing, installing dependencies..."
    npm install
fi

npm run dev -- --host &
FRONTEND_PID=$!

echo ""
echo "✅ Application is ready!"
echo "   - Backend:  http://localhost:8001"
echo "   - Frontend: http://localhost:5173"
echo "--------------------------------"
echo "Press Ctrl+C to stop both servers"

# Wait for background processes
wait
