@echo off
REM Installation and verification script for Windows
REM Run this to verify your setup is correct

setlocal enabledelayedexpansion

echo.
echo 🔍 Verifying Simple PDF Generator Setup...
echo.

REM Check Node version
echo 1️⃣  Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node.js 18+
    exit /b 1
)
for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo ✅ Node.js installed: %NODE_VERSION%
echo.

REM Check npm version
echo 2️⃣  Checking npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm not found
    exit /b 1
)
for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i
echo ✅ npm installed: %NPM_VERSION%
echo.

REM Check folder structure
echo 3️⃣  Checking folder structure...
if not exist "frontend" (
    echo ❌ frontend/ folder not found
    exit /b 1
)
echo ✅ frontend/ exists

if not exist "backend" (
    echo ❌ backend/ folder not found
    exit /b 1
)
echo ✅ backend/ exists

if not exist "backend\api" (
    echo ❌ backend\api\ folder not found
    exit /b 1
)
echo ✅ backend\api\ exists
echo.

REM Check important files
echo 4️⃣  Checking important files...
setlocal enabledelayedexpansion
set "FILES=frontend\package.json backend\package.json package.json vercel.json DEPLOYMENT.md README.md"

for %%f in (%FILES%) do (
    if not exist "%%f" (
        echo ⚠️  Missing: %%f
    ) else (
        echo ✅ Found: %%f
    )
)
echo.

REM Check API files
echo 5️⃣  Checking API endpoints...
set "API_FILES=backend\api\hello.js backend\api\health.js backend\api\generate-pdf.js backend\api\process-text.js"

for %%f in (%API_FILES%) do (
    if not exist "%%f" (
        echo ⚠️  Missing: %%f
    ) else (
        echo ✅ Found: %%f
    )
)
echo.

REM Install dependencies
echo 6️⃣  Installing dependencies...
if not exist "node_modules" (
    echo 📦 Installing root dependencies...
    call npm install
) else (
    echo ✅ Root dependencies already installed
)
echo.

echo ✅ ✅ ✅ Setup verification complete! ✅ ✅ ✅
echo.
echo 📚 Next steps:
echo    1. Read DEPLOYMENT.md for deployment guide
echo    2. Read QUICK_REFERENCE.md for common commands
echo    3. Run: npm run dev
echo    4. In another terminal: npm run backend:dev
echo.
echo 🚀 Ready to deploy!
