# Vercel Deployment Guide - Simple PDF Generator

This guide walks you through deploying your fullstack PDF Generator application on Vercel.

## Table of Contents
1. [Project Structure](#project-structure)
2. [Prerequisites](#prerequisites)
3. [Local Setup](#local-setup)
4. [Deployment Steps](#deployment-steps)
5. [API Endpoints](#api-endpoints)
6. [Troubleshooting](#troubleshooting)
7. [Production Best Practices](#production-best-practices)

---

## Project Structure

```
simple-pdf-generator/
├── frontend/                    # React application
│   ├── src/components/
│   ├── src/services/
│   ├── package.json            # Frontend dependencies
│   ├── vite.config.ts          # Vite build configuration
│   └── tsconfig.json
│
├── backend/                     # Serverless functions
│   ├── api/
│   │   ├── hello.js            # Example: Simple greeting
│   │   ├── health.js           # Health check endpoint
│   │   ├── generate-pdf.js     # PDF generation handler
│   │   └── process-text.js     # Text processing example
│   ├── package.json            # Backend dependencies
│   └── README.md
│
├── package.json                # Root workspace config
├── vercel.json                 # Vercel configuration
└── .gitignore
```

---

## Prerequisites

Before deploying, ensure you have:

1. **Node.js 18.x or higher**
   ```bash
   node --version  # Should be v18+
   npm --version   # Should be 9+
   ```

2. **Vercel Account**
   - Sign up at [vercel.com](https://vercel.com)
   - Free tier is sufficient for this project

3. **Git Repository**
   - Create a GitHub, GitLab, or Bitbucket repository
   - Push your code to the repository

4. **Vercel CLI (Optional but recommended)**
   ```bash
   npm install -g vercel
   ```

---

## Local Setup

### 1. Install Dependencies

```bash
# From the root directory
npm install

# This installs dependencies for root, frontend, and backend workspaces
# If monorepo workspaces don't install automatically:
cd frontend && npm install
cd ../backend && npm install
cd ..
```

### 2. Run Frontend in Development Mode

```bash
npm run dev
# Frontend will be available at http://localhost:3000
```

### 3. Test Backend Functions Locally

```bash
npm run backend:dev
# This starts the Vercel dev server with serverless functions
# API endpoints will be available at http://localhost:3000/api/*
```

### 4. Test API Endpoints

Use curl, Postman, or the browser to test:

```bash
# Health check
curl http://localhost:3000/api/health

# Hello endpoint
curl -X POST http://localhost:3000/api/hello \
  -H "Content-Type: application/json" \
  -d '{"name":"John"}'

# Generate PDF
curl -X POST http://localhost:3000/api/generate-pdf \
  -H "Content-Type: application/json" \
  -d '{
    "title":"My Document",
    "author":"John Doe",
    "date":"2025-01-03",
    "content":"Hello World",
    "footerNotes":"© 2025"
  }'
```

---

## Deployment Steps

### Option 1: Deploy via Vercel Web Dashboard (Easiest)

1. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Initial commit for Vercel deployment"
   git push origin main
   ```

2. **Connect to Vercel**
   - Go to [vercel.com/new](https://vercel.com/new)
   - Click "Import Git Repository"
   - Select your GitHub repository
   - Vercel will auto-detect it's a monorepo with frontend and backend

3. **Configure Project Settings**
   - **Framework Preset**: None (automatic detection)
   - **Build Command**: `npm run build --workspace=frontend`
   - **Output Directory**: `frontend/dist`
   - **Install Command**: `npm install`

4. **Environment Variables** (if needed)
   - Add any environment variables in "Environment Variables"
   - For now, you can leave this empty

5. **Deploy**
   - Click "Deploy"
   - Vercel will build and deploy your application
   - You'll get a unique URL like `your-app.vercel.app`

### Option 2: Deploy via Vercel CLI

1. **Login to Vercel**
   ```bash
   vercel login
   ```

2. **Deploy the Project**
   ```bash
   vercel
   # Follow the prompts to connect your project
   ```

3. **For Production**
   ```bash
   vercel --prod
   ```

---

## Build & Deployment Configuration

The `vercel.json` file handles:

```json
{
  "version": 2,
  "builds": [
    {
      "src": "frontend/package.json",
      "use": "@vercel/static-build",
      "config": { "distDir": "dist" }
    },
    {
      "src": "backend/api/**/*.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    { "src": "/api/(.*)", "dest": "/backend/api/$1" },
    { "src": "/(.*)", "dest": "/frontend/dist/$1" }
  ]
}
```

This configuration:
- Builds the React frontend and outputs to `dist/`
- Treats each file in `backend/api/` as a serverless function
- Routes `/api/*` requests to backend functions
- Routes other requests to the frontend static files
- Automatically serves `index.html` for client-side routing

---

## API Endpoints

Once deployed, your API will be available at:
- **Base URL**: `https://your-app.vercel.app/api`

### Available Endpoints

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/api/health` | GET | Check if API is running |
| `/api/hello` | POST | Simple greeting endpoint |
| `/api/generate-pdf` | POST | Process PDF generation requests |
| `/api/process-text` | POST | Text processing and analysis |

### Example Frontend Requests

In your React components, use the API service:

```typescript
import { generatePdfViaApi, checkApiHealth } from '../services/apiService';

// Check health
const isHealthy = await checkApiHealth();

// Generate PDF
const result = await generatePdfViaApi({
  title: 'Document',
  author: 'John Doe',
  date: '2025-01-03',
  content: 'Hello World',
  footerNotes: 'Footer text'
});
```

---

## Frontend Build Output

The frontend is built with Vite and outputs to `frontend/dist/`:

```bash
# Manual build
cd frontend
npm run build

# Output files:
# dist/
# ├── index.html
# ├── assets/
# │   ├── index-xxxxx.js
# │   └── index-xxxxx.css
# └── ...
```

Vercel automatically:
1. Runs `npm run build` in the frontend directory
2. Serves the `dist/` folder as static files
3. Handles client-side routing with `index.html` fallback

---

## Environment Variables

### Adding Environment Variables

1. **Local Development**
   - Create `frontend/.env.local` for frontend env vars
   - Create `backend/.env.local` for backend env vars
   - Example:
     ```
     VITE_API_URL=http://localhost:3000/api
     ```

2. **Production (Vercel Dashboard)**
   - Go to your project → Settings → Environment Variables
   - Add key-value pairs
   - Variables will be available to both frontend and backend

3. **Using Environment Variables**

   **Frontend (Vite)**:
   ```typescript
   const apiUrl = import.meta.env.VITE_API_URL || '/api';
   ```

   **Backend (Node.js)**:
   ```javascript
   const apiKey = process.env.API_KEY;
   ```

---

## Serverless Function Details

Each file in `backend/api/` becomes a serverless function:

```javascript
// backend/api/example.js
export default function handler(req, res) {
  if (req.method === 'POST') {
    return res.status(200).json({ message: 'Success' });
  }
  return res.status(405).json({ error: 'Method Not Allowed' });
}
```

### Function Limits
- **Maximum execution time**: 60 seconds (can be configured)
- **Memory**: 1024 MB (can be configured in `vercel.json`)
- **Cold start**: ~1-3 seconds (function initializes on first call)
- **Concurrency**: Vercel handles auto-scaling

### Best Practices
1. Keep functions small and focused
2. Return appropriate HTTP status codes
3. Log errors for debugging
4. Handle timeouts gracefully
5. Use environment variables for configuration

---

## Vercel Features

### Automatic Features
- ✅ HTTPS/SSL (free)
- ✅ Global CDN for static files
- ✅ Automatic CORS headers
- ✅ HTTP/2 support
- ✅ Automatic redirects and rewrites

### Available Add-ons
- Vercel Analytics (free tier)
- Vercel Web Analytics
- Vercel Speed Insights
- Environment Variables Management

---

## Troubleshooting

### Issue: API returns 404

**Solution**:
1. Check that `backend/api/` files are correctly named
2. Verify `vercel.json` routes are correct
3. Check function logs in Vercel dashboard

### Issue: Frontend build fails

**Solution**:
1. Run `npm run build --workspace=frontend` locally to test
2. Check for TypeScript errors: `npm run build` in frontend/
3. Ensure all dependencies are listed in `frontend/package.json`

### Issue: CORS errors in production

**Solution**:
1. Frontend and API are on the same domain, so CORS should work
2. If using different domains, add CORS headers in serverless functions:
   ```javascript
   res.setHeader('Access-Control-Allow-Origin', '*');
   res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
   ```

### Issue: Large file upload timeouts

**Solution**:
1. Increase timeout in `vercel.json`:
   ```json
   "functions": {
     "backend/api/**/*.js": {
       "maxDuration": 300
     }
   }
   ```
2. Implement chunked uploads for large files

### View Function Logs

```bash
# Using Vercel CLI
vercel logs

# Or in Vercel Dashboard:
# Project → Deployments → Function Logs
```

---

## Production Best Practices

### 1. Error Handling
```javascript
// Always wrap in try-catch
export default function handler(req, res) {
  try {
    // Your code
  } catch (error) {
    console.error('Error:', error);
    res.status(500).json({ error: 'Internal Server Error' });
  }
}
```

### 2. Input Validation
```javascript
// Validate all inputs
if (!req.body.title || typeof req.body.title !== 'string') {
  return res.status(400).json({ error: 'Invalid input' });
}
```

### 3. Logging
```javascript
// Log important events
console.log('PDF generated for:', req.body.title);
console.error('API Error:', error.message);
```

### 4. Performance
- Keep functions under 50MB
- Minimize cold start times
- Use caching headers for static files

### 5. Security
- Never expose secrets in code
- Use environment variables for API keys
- Validate and sanitize all inputs
- Use HTTPS (automatic on Vercel)

### 6. Monitoring
- Enable Vercel Analytics
- Monitor error rates and response times
- Set up alerts for failures

---

## Monitoring & Analytics

### Vercel Dashboard

Access your deployment analytics:
1. Go to [vercel.com/dashboard](https://vercel.com/dashboard)
2. Select your project
3. View:
   - Deployments history
   - Function logs
   - Build duration
   - Deployment details

### Custom Analytics

Add to your frontend for deeper insights:

```typescript
// Track page views
import { track } from '@vercel/analytics';

track('page_view', {
  path: window.location.pathname,
  title: document.title
});
```

---

## Continuous Deployment

Your project is automatically deployed when you:
1. Push to your main branch
2. Create a pull request (preview deployment)
3. Merge a PR (production deployment)

### Preview Deployments
- Pull requests automatically get preview URLs
- Useful for testing before merging
- Expires after PR is closed

---

## Rollback & Versions

To rollback to a previous deployment:

1. **Via Dashboard**
   - Go to Deployments
   - Click on a previous deployment
   - Click "Promote to Production"

2. **Via CLI**
   ```bash
   vercel deployments list
   vercel promote <deployment-url>
   ```

---

## Next Steps

1. **Add a Database** (optional)
   - PostgreSQL: Vercel Postgres
   - MongoDB: MongoDB Atlas
   - Supabase: PostgreSQL + Auth

2. **Add Authentication** (optional)
   - NextAuth.js
   - Auth0
   - Firebase Auth

3. **Custom Domain** (optional)
   - Add domain in Vercel Settings
   - Configure DNS records

4. **API Key Management** (optional)
   - Store API keys in environment variables
   - Never commit secrets to git

5. **Monitoring & Alerts** (optional)
   - Set up error tracking (Sentry)
   - Monitor performance (Datadog)
   - Health checks (UptimeRobot)

---

## Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Node.js on Vercel](https://vercel.com/docs/concepts/functions/serverless-functions)
- [Environment Variables](https://vercel.com/docs/concepts/projects/environment-variables)
- [Building for Production](https://vercel.com/docs/concepts/deployments/overview)

---

## Support

If you encounter issues:
1. Check [Vercel Status](https://www.vercelstatus.com/)
2. Review [Error Logs](https://vercel.com/dashboard)
3. Search [Vercel Community](https://github.com/vercel/next.js/discussions)
4. Open an issue on GitHub

---

Happy deploying! 🚀
