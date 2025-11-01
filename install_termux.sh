#!/data/data/com.termux/files/usr/bin/bash
# 🚀 Termux Auto Installer for Jarvis Assistant v15
# Author: Sir (auto-generated setup script)

set -e

echo "====================================="
echo "     🧠 JARVIS Assistant Setup       "
echo "====================================="

# Update Termux packages
pkg update -y && pkg upgrade -y

# Install essentials
pkg install -y python git clang make wget unzip openssl-tool

# Optional utilities
pkg install -y termux-api

# Create project directory
mkdir -p ~/jarvis && cd ~/jarvis

# Clone the repository (your GitHub link)
echo "🔽 Cloning Jarvis Assistant..."
git clone https://github.com/71261121/Jarvis-Assistant.git .

# Navigate to project folder
cd jarvis_v15_termux

# Setup Python virtual environment
echo "🐍 Setting up Python environment..."
python -m venv .venv
source .venv/bin/activate

# Upgrade pip
pip install --upgrade pip

# Install Python dependencies
echo "📦 Installing Python dependencies..."
pip install -r requirements.txt

# Make run script executable
chmod +x run.sh

# Run assistant
echo "🚀 Launching Jarvis..."
./run.sh

echo "✅ Setup Complete! Jarvis is ready to assist you."
