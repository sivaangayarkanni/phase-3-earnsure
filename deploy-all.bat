@echo off
REM 🚀 EARNSURE COMPLETE DEPLOYMENT SCRIPT (Windows)

echo.
echo 🚀 EarnSure Complete Deployment
echo ================================
echo.

REM Check if Node is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node.js first.
    pause
    exit /b 1
)

echo 📝 Step 1: Install Railway CLI
echo.
npm install -g @railway/cli
if errorlevel 1 (
    echo ❌ Failed to install Railway CLI
    pause
    exit /b 1
)

echo.
echo 📝 Step 2: Install Vercel CLI
echo.
npm install -g vercel
if errorlevel 1 (
    echo ❌ Failed to install Vercel CLI
    pause
    exit /b 1
)

echo.
echo ✅ CLIs installed successfully!
echo.
echo 📝 Next Steps:
echo.
echo 1. Deploy Backend to Railway:
echo    - Run: railway login
echo    - Run: railway init
echo    - Add environment variables in Railway dashboard
echo    - Run: railway up
echo.
echo 2. Deploy Frontend to Vercel:
echo    - Run: vercel login
echo    - Run: vercel --prod
echo    - Add environment variables in Vercel dashboard
echo.
echo 3. Get your URLs:
echo    - Backend: https://your-project.railway.app
echo    - Frontend: https://your-project.vercel.app
echo.
pause
