#!/bin/bash
# Installation and verification script
# Run this to verify your setup is correct

echo "🔍 Verifying Simple PDF Generator Setup..."
echo ""

# Check Node version
echo "1️⃣  Checking Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 18+"
    exit 1
fi
NODE_VERSION=$(node -v)
echo "✅ Node.js installed: $NODE_VERSION"
echo ""

# Check npm version
echo "2️⃣  Checking npm..."
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found"
    exit 1
fi
NPM_VERSION=$(npm -v)
echo "✅ npm installed: $NPM_VERSION"
echo ""

# Check folder structure
echo "3️⃣  Checking folder structure..."
if [ ! -d "frontend" ]; then
    echo "❌ frontend/ folder not found"
    exit 1
fi
echo "✅ frontend/ exists"

if [ ! -d "backend" ]; then
    echo "❌ backend/ folder not found"
    exit 1
fi
echo "✅ backend/ exists"

if [ ! -d "backend/api" ]; then
    echo "❌ backend/api/ folder not found"
    exit 1
fi
echo "✅ backend/api/ exists"
echo ""

# Check important files
echo "4️⃣  Checking important files..."
FILES=(
    "frontend/package.json"
    "backend/package.json"
    "package.json"
    "vercel.json"
    "DEPLOYMENT.md"
    "README.md"
)

for file in "${FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "⚠️  Missing: $file"
    else
        echo "✅ Found: $file"
    fi
done
echo ""

# Check API files
echo "5️⃣  Checking API endpoints..."
API_FILES=(
    "backend/api/hello.js"
    "backend/api/health.js"
    "backend/api/generate-pdf.js"
    "backend/api/process-text.js"
)

for file in "${API_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "⚠️  Missing: $file"
    else
        echo "✅ Found: $file"
    fi
done
echo ""

# Install dependencies
echo "6️⃣  Installing dependencies..."
if [ ! -d "node_modules" ]; then
    echo "📦 Installing root dependencies..."
    npm install --silent
else
    echo "✅ Root dependencies already installed"
fi
echo ""

echo "✅ ✅ ✅ Setup verification complete! ✅ ✅ ✅"
echo ""
echo "📚 Next steps:"
echo "   1. Read DEPLOYMENT.md for deployment guide"
echo "   2. Read QUICK_REFERENCE.md for common commands"
echo "   3. Run: npm run dev"
echo "   4. In another terminal: npm run backend:dev"
echo ""
echo "🚀 Ready to deploy!"
