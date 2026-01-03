# Simple PDF Generator - Fullstack Edition

A modern, fullstack PDF generation application built with React and serverless functions, ready to deploy on Vercel.

## Features

✨ **Frontend**
- React 19 with TypeScript
- Real-time PDF preview
- 3D tilt card animations
- Tailwind CSS styling
- Vite build system
- Fast development experience

⚡ **Backend (Serverless)**
- Node.js serverless functions
- Multiple API endpoints
- Easy-to-extend architecture
- No database required (optional)
- Automatic scaling

🚀 **Deployment**
- One-click deploy to Vercel
- Automatic CI/CD pipeline
- Global CDN for static files
- Serverless functions on edge

## Project Structure

```
simple-pdf-generator/
├── frontend/              # React application
├── backend/               # Serverless API functions
├── package.json          # Root workspace
├── vercel.json           # Deployment configuration
└── DEPLOYMENT.md         # Complete deployment guide
```

## Quick Start

### Prerequisites
- Node.js 18+ and npm 9+
- Git
- Vercel account (free)

### Local Development

1. **Clone & Install**
   ```bash
   git clone <your-repo-url>
   cd simple-pdf-generator
   npm install
   ```

2. **Run Frontend**
   ```bash
   npm run dev
   # Opens http://localhost:3000
   ```

3. **Run Backend (in another terminal)**
   ```bash
   npm run backend:dev
   # Serverless functions at http://localhost:3000/api
   ```

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/health` | GET | Check API status |
| `/api/hello` | POST | Simple greeting |
| `/api/generate-pdf` | POST | Process PDF requests |
| `/api/process-text` | POST | Text processing |

## Deployment

### Deploy to Vercel in 3 Steps

1. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Ready for Vercel"
   git push origin main
   ```

2. **Connect to Vercel**
   - Go to [vercel.com/new](https://vercel.com/new)
   - Import your GitHub repository
   - Click "Deploy"

3. **That's it!**
   - Your app is live at `<project>.vercel.app`
   - API endpoints available at `/api/*`
   - Auto-deploys on every push to main

See [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed instructions.

## Frontend Development

### Available Scripts

```bash
# Development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

### Tech Stack
- React 19.2
- TypeScript 5.8
- Vite 6.2
- Tailwind CSS
- jsPDF (PDF generation)

### Adding Components

1. Create component in `frontend/components/`
2. Import in `frontend/App.tsx`
3. Use in your UI

### API Integration

Use the API service in your components:

```typescript
import { generatePdfViaApi } from '../services/apiService';

const result = await generatePdfViaApi({
  title: 'My Document',
  author: 'John Doe',
  date: '2025-01-03',
  content: 'Document content...',
  footerNotes: 'Footer text'
});
```

## Backend Development

### Adding New API Endpoints

1. Create `backend/api/yourfunction.js`:
   ```javascript
   export default function handler(req, res) {
     if (req.method === 'POST') {
       const { data } = req.body;
       // Process data
       return res.status(200).json({ success: true, data });
     }
     return res.status(405).json({ error: 'Method Not Allowed' });
   }
   ```

2. Access at `POST /api/yourfunction`

### Testing Endpoints

```bash
# Health check
curl http://localhost:3000/api/health

# Hello endpoint
curl -X POST http://localhost:3000/api/hello \
  -H "Content-Type: application/json" \
  -d '{"name":"World"}'
```

## Environment Variables

### Local Development
Create `.env.local` in frontend/ or backend/:
```
VITE_API_URL=http://localhost:3000/api
API_KEY=your_key_here
```

### Production (Vercel)
Add in project settings → Environment Variables

## Build Output

- **Frontend**: Builds to `frontend/dist/`
- **Backend**: Each `.js` file in `backend/api/` becomes a serverless function
- **Static Files**: Served with CDN caching

## Performance Optimization

- Frontend: Vite optimizes with tree-shaking and code splitting
- Static files: Cached globally via Vercel CDN
- Serverless functions: Auto-scaling with cold start ~1-3s
- PDFs: Generated on-demand without storing

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Security

✅ **Built-in**
- HTTPS/SSL (free on Vercel)
- CORS configured
- Input validation examples included
- No hardcoded secrets

⚠️ **Best Practices**
- Use environment variables for sensitive data
- Validate all user inputs
- Implement rate limiting for APIs
- Log and monitor errors

## Troubleshooting

### API returns 404
- Check endpoint URL matches backend/api/ file names
- Verify vercel.json configuration
- Check Vercel logs in dashboard

### Frontend build fails
- Run `npm run build` in frontend/ locally
- Check for TypeScript errors
- Ensure all imports are correct

### CORS issues
- Frontend and API are on same domain by default
- If using different domains, configure CORS headers

See [DEPLOYMENT.md](./DEPLOYMENT.md) for more troubleshooting.

## Contributing

1. Create a feature branch
2. Make your changes
3. Push to GitHub
4. Open a Pull Request
5. Vercel will create a preview deployment

## License

MIT - Feel free to use this project for personal or commercial use.

## Next Steps

- [ ] Add database (PostgreSQL, MongoDB)
- [ ] Add authentication (Auth0, NextAuth)
- [ ] Add custom domain
- [ ] Enable analytics
- [ ] Set up monitoring
- [ ] Add environment-specific configs

## Resources

- [Vercel Docs](https://vercel.com/docs)
- [React Docs](https://react.dev)
- [TypeScript Handbook](https://www.typescriptlang.org/docs)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [Vite Guide](https://vitejs.dev/guide/)

## Support

- 📚 Read [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed guide
- 🐛 Check [backend/README.md](./backend/README.md) for API docs
- 💬 Open an issue on GitHub

---

Built with ❤️ for developers. Ready to scale from hobby project to production app. 🚀
