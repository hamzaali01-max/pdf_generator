# Quick Reference Commands

Essential commands for development and deployment.

## 📦 Installation

```bash
# Install all dependencies (root, frontend, and backend)
npm install

# Or install individually
cd frontend && npm install
cd ../backend && npm install
cd ..
```

## 🚀 Development

### Run Frontend
```bash
npm run dev
# Opens React app at http://localhost:3000
# Hot reload enabled - changes reflect instantly
```

### Run Backend (Serverless)
```bash
npm run backend:dev
# Starts Vercel dev server with serverless functions
# API endpoints available at http://localhost:3000/api/*
```

### Run Both (Recommended)
```bash
# Terminal 1
npm run dev

# Terminal 2
npm run backend:dev
```

## 🔨 Build

### Build Frontend
```bash
npm run build
# Outputs optimized build to frontend/dist/
```

### Preview Production Build
```bash
npm run preview
# Test the production build locally
```

### Full Build
```bash
npm run build --workspace=frontend
npm run build --workspace=backend
```

## 🧪 Testing

### Test API Locally

**Health Check**
```bash
curl http://localhost:3000/api/health
```

**Say Hello**
```bash
curl -X POST http://localhost:3000/api/hello \
  -H "Content-Type: application/json" \
  -d '{"name":"World"}'
```

**Generate PDF**
```bash
curl -X POST http://localhost:3000/api/generate-pdf \
  -H "Content-Type: application/json" \
  -d '{
    "title":"Test Document",
    "author":"John Doe",
    "date":"2025-01-03",
    "content":"This is a test document.",
    "footerNotes":"© 2025"
  }'
```

**Process Text**
```bash
curl -X POST http://localhost:3000/api/process-text \
  -H "Content-Type: application/json" \
  -d '{"text":"Hello World"}'
```

## 📤 Git & GitHub

### Initialize Git
```bash
git init
git add .
git commit -m "Initial commit - Fullstack PDF Generator"
```

### Add Remote & Push
```bash
git remote add origin https://github.com/YOUR_USERNAME/simple-pdf-generator.git
git branch -M main
git push -u origin main
```

### Commit Changes
```bash
git add .
git commit -m "Your commit message"
git push origin main
```

## 🌐 Deploy to Vercel

### Option 1: Web Dashboard (Easiest)
```
1. Go to https://vercel.com/new
2. Click "Import Git Repository"
3. Select your GitHub repo
4. Click "Deploy"
```

### Option 2: Vercel CLI
```bash
# Install Vercel CLI
npm install -g vercel

# Login
vercel login

# Deploy (preview)
vercel

# Deploy to production
vercel --prod
```

## 🔧 Environment Setup

### Create .env.local (Frontend)
```bash
cd frontend
echo "VITE_API_URL=http://localhost:3000/api" > .env.local
```

### Create .env.local (Backend)
```bash
cd backend
echo "NODE_ENV=development" > .env.local
```

### Add to Vercel (Production)
```
1. Go to Vercel Dashboard
2. Select your project
3. Settings → Environment Variables
4. Add your variables
5. Redeploy
```

## 📊 Debugging

### Check Node Version
```bash
node --version    # Should be v18+
npm --version     # Should be 9+
```

### Clear Node Modules
```bash
rm -rf node_modules
rm -rf frontend/node_modules
rm -rf backend/node_modules
npm install
```

### Check Build
```bash
cd frontend
npm run build
ls -la dist/
cd ..
```

### View TypeScript Errors
```bash
cd frontend
npx tsc --noEmit
cd ..
```

## 📚 Verification Checklist

- [ ] Node.js v18+ installed
- [ ] `npm install` completed without errors
- [ ] `npm run dev` starts frontend at http://localhost:3000
- [ ] `npm run backend:dev` starts API server
- [ ] API endpoints respond correctly (test with curl)
- [ ] `npm run build` completes without errors
- [ ] `frontend/dist/` contains optimized build
- [ ] Git repository initialized and pushed to GitHub
- [ ] Vercel project connected

## 🚨 Common Issues

### Port Already in Use
```bash
# Kill process on port 3000 (macOS/Linux)
lsof -ti:3000 | xargs kill -9

# Kill process on port 3000 (Windows)
netstat -ano | findstr :3000
taskkill /PID <PID> /F
```

### Dependencies Not Installing
```bash
# Clear npm cache
npm cache clean --force

# Remove lock files
rm package-lock.json
rm frontend/package-lock.json
rm backend/package-lock.json

# Reinstall
npm install
```

### Build Fails
```bash
# Check TypeScript errors
cd frontend && npx tsc --noEmit && cd ..

# Check for missing dependencies
npm ls

# Check for duplicate packages
npm dedupe
```

### API Returns 404
```bash
# Check backend/api/ files exist
ls -la backend/api/

# Check vercel.json configuration
cat vercel.json

# Check function logs
vercel logs
```

## 📋 Useful Links

| Link | Purpose |
|------|---------|
| [Local Dev](#-development) | Start developing |
| [DEPLOYMENT.md](./DEPLOYMENT.md) | Detailed deployment guide |
| [FILE_TREE.md](./FILE_TREE.md) | Project structure |
| [backend/README.md](./backend/README.md) | API documentation |
| [Vercel Docs](https://vercel.com/docs) | Vercel documentation |
| [React Docs](https://react.dev) | React documentation |

## ⏱️ Typical Workflow

### Daily Development
```bash
# Start frontend
npm run dev

# In another terminal, start backend
npm run backend:dev

# Make changes, test locally
# Changes hot-reload automatically

# When done, commit and push
git add .
git commit -m "Feature: Add new component"
git push origin main
```

### Before Deployment
```bash
# Clean install
rm -rf node_modules frontend/node_modules backend/node_modules
npm install

# Build and test
npm run build

# If all good, push to GitHub
git add .
git commit -m "Ready for production"
git push origin main
```

### After Deployment
```bash
# Test production build
curl https://your-app.vercel.app/api/health

# Check Vercel dashboard for logs
# Monitor performance and errors
```

## 🎯 Summary

```
DEVELOPMENT:          npm run dev + npm run backend:dev
BUILD:                npm run build
DEPLOY:               Push to GitHub → Vercel auto-deploys
TEST:                 curl or browser to http://localhost:3000/api/*
```

---

For detailed information, see [DEPLOYMENT.md](./DEPLOYMENT.md) 📚
