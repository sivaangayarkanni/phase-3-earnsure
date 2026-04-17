@echo off
REM 🚀 EARNSURE BACKEND DEPLOYMENT TO RENDER (Windows)
REM This script guides you to deploy backend to Render (FREE, no expiry)

echo.
echo 🚀 EarnSure Backend Deployment to Render
echo ==========================================
echo.
echo ✅ Render is FREE and never expires!
echo ✅ No credit card required
echo ✅ 750 free compute hours/month
echo.

echo 📝 Step 1: Create Render Account
echo.
echo 1. Go to: https://render.com
echo 2. Click "Sign up"
echo 3. Click "Continue with GitHub"
echo 4. Authorize Render
echo.
pause

echo.
echo 📝 Step 2: Create New Web Service
echo.
echo 1. Click "New +"
echo 2. Select "Web Service"
echo 3. Select "Deploy an existing repository"
echo 4. Select: sivaangayarkanni/phase-3-earnsure
echo 5. Click "Connect"
echo.
pause

echo.
echo 📝 Step 3: Configure Service
echo.
echo Set these values:
echo   Name: earnsure-backend
echo   Environment: Node
echo   Build Command: cd backend ^&^& npm install
echo   Start Command: cd backend ^&^& npm start
echo   Root Directory: (leave empty)
echo.
pause

echo.
echo 📝 Step 4: Add Environment Variables
echo.
echo Click "Advanced"
echo Add these 8 variables:
echo.
echo   PORT=5000
echo   NODE_ENV=production
echo   MONGODB_URI=mongodb+srv://earnsure_user:PASSWORD@cluster.mongodb.net/earnsure
echo   VITE_GEMINI_API_KEY=your_gemini_key
echo   GEMINI_API_KEY=your_gemini_key
echo   RAZORPAY_KEY_ID=your_razorpay_key_id
echo   RAZORPAY_KEY_SECRET=your_razorpay_key_secret
echo   FAST2SMS_API_KEY=your_fast2sms_key
echo.
echo Get these from:
echo   - MongoDB: https://www.mongodb.com/cloud/atlas
echo   - Razorpay: https://razorpay.com (Settings → API Keys)
echo   - Gemini: https://makersuite.google.com/app/apikey
echo   - Fast2SMS: https://www.fast2sms.com (Dashboard → Dev API)
echo.
pause

echo.
echo 📝 Step 5: Deploy
echo.
echo 1. Click "Create Web Service"
echo 2. Wait for deployment (3-5 minutes)
echo 3. You'll see a green checkmark when done
echo.
pause

echo.
echo ✅ Deployment Complete!
echo.
echo 📝 Get Your Backend URL:
echo.
echo Your URL will be: https://earnsure-backend.onrender.com
echo (or similar - check Render dashboard)
echo.
echo Save this URL - you'll need it for frontend deployment!
echo.
pause
