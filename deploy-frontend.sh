#!/bin/bash

# 🎨 EARNSURE FRONTEND DEPLOYMENT SCRIPT
# This script deploys the frontend to Vercel

echo "🎨 EarnSure Frontend Deployment"
echo "================================"
echo ""

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI not found. Installing..."
    npm install -g vercel
fi

echo "📝 Step 1: Login to Vercel"
echo "Run this command and authorize in browser:"
echo "vercel login"
echo ""
read -p "Press Enter after you've logged in..."

echo ""
echo "📝 Step 2: Deploy to Vercel"
vercel --prod

echo ""
echo "📝 Step 3: Add Environment Variables"
echo "Go to: https://vercel.com → Your Project → Settings → Environment Variables"
echo ""
echo "Add these variables:"
echo "VITE_API_URL=https://your-railway-backend.railway.app"
echo "VITE_GEMINI_API_KEY=your_gemini_key"
echo ""
read -p "Press Enter after adding variables..."

echo ""
echo "✅ Deployment Complete!"
echo "Your frontend URL: https://your-project.vercel.app"
