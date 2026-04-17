# 🚀 WINDOWS DEPLOYMENT GUIDE

## For Windows Users

You're on Windows, so use the `.bat` files instead of `.sh` files.

---

## 🎯 QUICK START

### Step 1: Deploy Backend
```
Double-click: deploy-backend.bat

Or run in Command Prompt:
deploy-backend.bat
```

### Step 2: Deploy Frontend
```
Double-click: deploy-frontend.bat

Or run in Command Prompt:
deploy-frontend.bat
```

---

## 📋 WHAT THESE SCRIPTS DO

### deploy-backend.bat
1. Checks if Node.js is installed
2. Installs Railway CLI
3. Logs you into Railway
4. Initializes Railway project
5. Guides you to add environment variables
6. Deploys backend
7. Shows you your backend URL

### deploy-frontend.bat
1. Checks if Node.js is installed
2. Installs Vercel CLI
3. Logs you into Vercel
4. Deploys frontend
5. Guides you to add environment variables
6. Shows you your frontend URL

---

## 🔑 ENVIRONMENT VARIABLES NEEDED

### Backend (Railway)
```
PORT=5000
NODE_ENV=production
MONGODB_URI=mongodb+srv://earnsure_user:PASSWORD@cluster.mongodb.net/earnsure
VITE_GEMINI_API_KEY=your_gemini_key
GEMINI_API_KEY=your_gemini_key
RAZORPAY_KEY_ID=your_razorpay_key_id
RAZORPAY_KEY_SECRET=your_razorpay_key_secret
FAST2SMS_API_KEY=your_fast2sms_key
```

### Frontend (Vercel)
```
VITE_API_URL=https://your-railway-backend.railway.app
VITE_GEMINI_API_KEY=your_gemini_key
```

---

## 🔑 GET YOUR API KEYS

### MongoDB Atlas
```
1. Go to: https://www.mongodb.com/cloud/atlas
2. Create account
3. Create cluster (FREE tier)
4. Create database user
5. Get connection string
```

### Razorpay
```
1. Go to: https://razorpay.com
2. Sign up
3. Go to: Settings → API Keys
4. Copy Key ID and Key Secret
```

### Gemini API
```
1. Go to: https://makersuite.google.com/app/apikey
2. Click "Create API Key"
3. Copy the key
```

### Fast2SMS
```
1. Go to: https://www.fast2sms.com
2. Sign up
3. Go to: Dashboard → Dev API
4. Copy API key
```

---

## 🚀 DEPLOYMENT STEPS

### Step 1: Get API Keys (5 minutes)
Get all 4 API keys from above

### Step 2: Deploy Backend (5 minutes)
```
1. Double-click: deploy-backend.bat
2. Follow the prompts
3. Login to Railway
4. Add environment variables
5. Get your backend URL
```

### Step 3: Deploy Frontend (5 minutes)
```
1. Double-click: deploy-frontend.bat
2. Follow the prompts
3. Login to Vercel
4. Add environment variables (use backend URL from step 2)
5. Get your frontend URL
```

### Step 4: Test (5 minutes)
```
1. Open your frontend URL
2. Sign up
3. Check dashboard
4. Test earnings optimizer
5. Test payment
6. All working? ✅
```

---

## ✅ AFTER DEPLOYMENT

Your app will be live at:
```
Frontend: https://your-project.vercel.app
Backend: https://your-project.railway.app
```

---

## 🎯 TOTAL TIME: 20 MINUTES

```
Get API Keys: 5 min
Deploy Backend: 5 min
Deploy Frontend: 5 min
Test: 5 min
Total: 20 min
```

---

## 🚨 TROUBLESHOOTING

### "Node.js not found"
```
1. Install Node.js from: https://nodejs.org
2. Restart your computer
3. Try again
```

### "Railway login failed"
```
1. Make sure you have internet connection
2. Go to: https://railway.app
3. Create account manually
4. Try again
```

### "Vercel login failed"
```
1. Make sure you have internet connection
2. Go to: https://vercel.com
3. Create account manually
4. Try again
```

### "Deployment failed"
```
1. Check your environment variables
2. Check your API keys are correct
3. Check your MongoDB connection string
4. Try again
```

---

## 📞 NEED HELP?

### Documentation
- `DEPLOY_NOW.md` - Detailed guide
- `DEPLOYMENT_GUIDE.md` - Complete guide
- `QUICK_REFERENCE.md` - Quick reference

### External Help
- Railway: https://docs.railway.app
- Vercel: https://vercel.com/docs
- MongoDB: https://docs.mongodb.com

---

## ✅ READY?

1. Get your API keys
2. Double-click `deploy-backend.bat`
3. Double-click `deploy-frontend.bat`
4. Test everything
5. Share your live URLs
6. Celebrate! 🎉

---

**Your EarnSure app is ready to go live!**
