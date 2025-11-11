#!/bin/bash

# Script to activate virtual environment and run Jupyter Notebook
# Usage: ./run_notebook.sh

echo "==========================================="
echo "  Car Price Prediction - Jupyter Notebook"
echo "==========================================="
echo ""

# Navigate to the script directory
cd "$(dirname "$0")"

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "❌ Virtual environment not found!"
    echo "Please run setup first."
    exit 1
fi

# Activate virtual environment
echo "🔄 Activating virtual environment..."
source venv/bin/activate

# Check if activation was successful
if [ $? -eq 0 ]; then
    echo "✅ Virtual environment activated!"
    echo ""
    echo "📊 Starting Jupyter Notebook..."
    echo "Press Ctrl+C to stop the server"
    echo ""
    
    # Start Jupyter Notebook
    jupyter notebook midweek.ipynb
else
    echo "❌ Failed to activate virtual environment"
    exit 1
fi

