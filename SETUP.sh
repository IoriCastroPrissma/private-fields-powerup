#!/bin/bash

# Private Fields Power-Up Setup Script
# This script helps you set up and deploy the Power-Up

set -e

echo "================================"
echo "Private Fields Power-Up Setup"
echo "================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

echo "✅ Node.js version: $(node --version)"
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
pnpm install
echo "✅ Dependencies installed"
echo ""

# Build the project
echo "🔨 Building the Power-Up..."
pnpm build
echo "✅ Build complete"
echo ""

# Create .nojekyll for GitHub Pages
touch dist/public/.nojekyll
echo "✅ Created .nojekyll for GitHub Pages"
echo ""

# Display next steps
echo "================================"
echo "Next Steps:"
echo "================================"
echo ""
echo "1. Create a GitHub repository named 'private-fields-powerup'"
echo ""
echo "2. Push the built files to GitHub:"
echo "   cd dist/public"
echo "   git init"
echo "   git add ."
echo "   git commit -m 'Initial Power-Up deployment'"
echo "   git branch -M main"
echo "   git remote add origin https://github.com/YOUR_USERNAME/private-fields-powerup.git"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   - Go to your repository Settings"
echo "   - Scroll to 'Pages'"
echo "   - Select 'Deploy from a branch'"
echo "   - Choose 'main' branch and '/ (root)' folder"
echo "   - Click Save"
echo ""
echo "4. Your Power-Up will be available at:"
echo "   https://YOUR_USERNAME.github.io/private-fields-powerup/index.html"
echo ""
echo "5. Register the Power-Up in Trello:"
echo "   - Go to https://trello.com/power-ups/admin"
echo "   - Click 'Create a New Power-Up'"
echo "   - Paste the URL from step 4"
echo ""
echo "================================"
echo ""
