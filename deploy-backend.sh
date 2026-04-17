#!/bin/bash

# 🚀 EARNSURE BACKEND DEPLOYMENT SCRIPT
# This script deploys the backend to Railway

echo "🚀 EarnSure Backend Deployment"
echo "================================"
echo ""

# Check if Railway CLI is installed
if ! command -v railway &> /dev/null; then
    echo "❌ Railway CLI not found. Installing..."
    npm install -g @railway/cli
fi

echo "📝 Step 1: Login to Railway"
echo "Run this command and authorize in browser:"
echo "railway login"
echo ""
read -p "Press Enter after you've logged in..."

echo ""
echo "📝 Step 2: Create Railway Project"
railway init

echo ""
echo "📝 Step 3: Link to GitHub Repository"
echo "Select: sivaangayarkanni/phase-3-earnsure"
echo ""

echo ""
echo "📝 Step 4: Set Environment Variables"
echo "You need to add these variables in Railway dashboard:"
echo ""
echo "PORT=5000"
echo "NODE_ENV=production"
echo "MONGODB_URI=mongodb+srv://earnsure_user:PASSWORD@cluster.mongodb.net/earnsure"
echo "VITE_GEMINI_API_KEY=your_key"
echo "GEMINI_API_KEY=your_key"
echo "RAZORPAY_KEY_ID=your_key_id"
echo "RAZORPAY_KEY_SECRET=your_key_secret"
echo "FAST2SMS_API_KEY=your_key"
echo ""
echo "Go to: https://railway.app → Your Project → Variables"
echo ""
read -p "Press Enter after adding variables..."

echo ""
echo "📝 Step 5: Deploy"
railway up

echo ""
echo "✅ Deployment Complete!"
echo "Your backend URL: https://your-project.railway.app"
echo ""
echo "Get your URL from Railway dashboard:"
echo "https://railway.app → Your Project → Settings → Domains"
