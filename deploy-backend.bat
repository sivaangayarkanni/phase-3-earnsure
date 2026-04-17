@echo off
REM 🚀 EARNSURE BACKEND DEPLOYMENT SCRIPT (Windows)
REM This script deploys the backend to Railway

echo.
echo 🚀 EarnSure Backend Deployment
echo ================================
echo.

REM Check if Node is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js not found. Please install Node.js first.
    echo Go to: https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js found
echo.

REM Check if Railway CLI is installed
railway --version >nul 2>&1
if errorlevel 1 (
    echo 📝 Installing Railway CLI...
    call npm install -g @railway/cli
    if errorlevel 1 (
        echo ❌ Failed to install Railway CLI
        pause
        exit /b 1
    )
    echo ✅ Railway CLI installed
) else (
    echo ✅ Railway CLI already installed
)

echo.
echo 📝 Step 1: Login to Railway
echo.
echo Run this command:
echo   railway login
echo.
echo Then authorize in your browser.
echo.
pause

echo.
echo 📝 Step 2: Initialize Railway Project
echo.
call railway init
if errorlevel 1 (
    echo ❌ Railway init failed
    pause
    exit /b 1
)

echo.
echo ✅ Railway project initialized
echo.

echo 📝 Step 3: Add Environment Variables
echo.
echo Go to: https://railway.app
echo.
echo Add these 8 variables:
echo.
echo   PORT = 5000
echo   NODE_ENV = production
echo   MONGODB_URI = mongodb+srv://earnsure_user:PASSWORD@cluster.mongodb.net/earnsure
echo   VITE_GEMINI_API_KEY = your_gemini_key
echo   GEMINI_API_KEY = your_gemini_key
echo   RAZORPAY_KEY_ID = your_razorpay_key_id
echo   RAZORPAY_KEY_SECRET = your_razorpay_key_secret
echo   FAST2SMS_API_KEY = your_fast2sms_key
echo.
echo Get these from:
echo   - MongoDB: https://www.mongodb.com/cloud/atlas
echo   - Razorpay: https://razorpay.com (Settings → API Keys)
echo   - Gemini: https://makersuite.google.com/app/apikey
echo   - Fast2SMS: https://www.fast2sms.com (Dashboard → Dev API)
echo.
pause

echo.
echo 📝 Step 4: Deploy to Railway
echo.
call railway up
if errorlevel 1 (
    echo ❌ Deployment failed
    pause
    exit /b 1
)

echo.
echo ✅ Deployment Complete!
echo.
echo 📝 Get Your Backend URL:
echo.
echo Go to: https://railway.app
echo Click on your project
echo Go to: Settings → Domains
echo Copy your URL: https://your-project.railway.app
echo.
echo Save this URL - you'll need it for frontend deployment!
echo.
pause
