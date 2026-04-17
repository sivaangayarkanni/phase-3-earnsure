@echo off
REM 🎨 EARNSURE FRONTEND DEPLOYMENT TO VERCEL (Windows)
REM This script guides you to deploy frontend to Vercel (FREE, no expiry)

echo.
echo 🎨 EarnSure Frontend Deployment to Vercel
echo ==========================================
echo.
echo ✅ Vercel is FREE and never expires!
echo ✅ No credit card required
echo ✅ Unlimited deployments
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

REM Check if Vercel CLI is installed
vercel --version >nul 2>&1
if errorlevel 1 (
    echo 📝 Installing Vercel CLI...
    call npm install -g vercel
    if errorlevel 1 (
        echo ❌ Failed to install Vercel CLI
        pause
        exit /b 1
    )
    echo ✅ Vercel CLI installed
) else (
    echo ✅ Vercel CLI already installed
)

echo.
echo 📝 Step 1: Login to Vercel
echo.
echo Run this command:
echo   vercel login
echo.
echo Then authorize in your browser.
echo.
pause

echo.
echo 📝 Step 2: Deploy to Vercel
echo.
call vercel --prod
if errorlevel 1 (
    echo ❌ Deployment failed
    pause
    exit /b 1
)

echo.
echo ✅ Deployment Complete!
echo.

echo 📝 Step 3: Add Environment Variables
echo.
echo Go to: https://vercel.com
echo Click on your project
echo Go to: Settings → Environment Variables
echo.
echo Add these 2 variables:
echo.
echo   VITE_API_URL = https://earnsure-backend.onrender.com
echo   VITE_GEMINI_API_KEY = your_gemini_key
echo.
echo Replace "earnsure-backend" with your actual Render backend URL!
echo.
pause

echo.
echo 📝 Your Frontend URL:
echo.
echo Go to: https://vercel.com
echo Click on your project
echo Your URL: https://earnsure-frontend.vercel.app
echo (or similar - check Vercel dashboard)
echo.
echo Save this URL!
echo.
pause
