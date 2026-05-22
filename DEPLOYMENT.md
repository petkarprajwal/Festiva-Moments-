# Deployment Guide

## Quick Start

### Local Development
```bash
# Windows
start.bat

# macOS/Linux
chmod +x start.sh
./start.sh
```

### Docker Deployment
```bash
docker-compose up
```

Visit `http://localhost:3000` for the React frontend or `http://localhost:8000` for the backend.

---

## Cloud Deployment Options

### Option 1: Heroku

1. Install Heroku CLI
2. Login to Heroku: `heroku login`
3. Create app: `heroku create festiva-planner`
4. Add buildpacks:
   ```bash
   heroku buildpacks:add heroku/python
   heroku buildpacks:add heroku/nodejs
   ```
5. Set environment variable:
   ```bash
   heroku config:set GEMINI_API_KEY=AIzaSyA6p57JY_gQl1kdvdI86XKHXapwBKucKAw
   ```
6. Deploy: `git push heroku main`

### Option 2: Railway.app

1. Connect GitHub repo
2. Create new project
3. Add environment variable `GEMINI_API_KEY`
4. Deploy automatically

### Option 3: AWS Lambda + S3

**Backend:**
- Create Lambda function from `Backend/app.py`
- Use API Gateway for HTTP endpoints
- Store models in S3

**Frontend:**
- Build React app: `npm run build`
- Upload `build/` folder to S3
- Use CloudFront for CDN

### Option 4: DigitalOcean App Platform

1. Push to GitHub
2. Connect DigitalOcean App Platform
3. Add environment variables
4. Deploy

### Option 5: Vercel (Frontend Only)

1. Build frontend: `cd FrontEnd && npm run build`
2. Deploy to Vercel
3. Point backend to separate deployment

---

## Production Checklist

- [ ] Set `FLASK_ENV=production`
- [ ] Use a production WSGI server (Gunicorn)
- [ ] Enable HTTPS/SSL
- [ ] Configure CORS for your domain
- [ ] Set up error logging/monitoring
- [ ] Enable database backups (if using DB)
- [ ] Rate limiting on API endpoints
- [ ] API authentication/keys
- [ ] Caching strategy
- [ ] CDN for static assets

### Production WSGI Server

Install Gunicorn:
```bash
pip install gunicorn
```

Run with Gunicorn:
```bash
gunicorn -w 4 -b 0.0.0.0:8000 Backend.app:app
```

---

## Monitoring & Logging

### Application Monitoring
- Use Sentry for error tracking
- Add application logging
- Monitor response times

### Infrastructure Monitoring
- CPU/Memory usage
- API response times
- Error rates
- Database performance

### Setup Example (Sentry)
```python
import sentry_sdk
sentry_sdk.init("your_sentry_dsn", traces_sample_rate=1.0)
```

---

## Performance Optimization

### Backend
- Cache predictions
- Batch API requests
- Use Redis for session management
- Optimize database queries

### Frontend
- Code splitting
- Lazy loading components
- Minify assets
- Enable gzip compression

### Database
- Add indexes on frequently queried fields
- Archive old data
- Optimize query patterns

---

## Security

### API Security
```python
# Set secure headers
@app.after_request
def set_security_headers(response):
    response.headers['X-Content-Type-Options'] = 'nosniff'
    response.headers['X-Frame-Options'] = 'DENY'
    response.headers['X-XSS-Protection'] = '1; mode=block'
    return response
```

### Rate Limiting
```python
from flask_limiter import Limiter
limiter = Limiter(app)

@app.route('/api/predict')
@limiter.limit("10/minute")
def predict():
    pass
```

### Input Validation
```python
from pydantic import BaseModel, validator

class EventInput(BaseModel):
    event_type: str
    budget: int
    
    @validator('budget')
    def budget_positive(cls, v):
        if v <= 0:
            raise ValueError('Budget must be positive')
        return v
```

---

## Troubleshooting

### Port Already in Use
```bash
# Find process using port 8000
lsof -i :8000

# Kill process
kill -9 <PID>
```

### Out of Memory
- Increase server RAM
- Reduce batch size
- Enable pagination

### Slow API Responses
- Check FAISS index size
- Optimize Gemini API calls
- Add caching layer

### CORS Issues
Update in `Backend/app.py`:
```python
CORS(app, resources={r"/api/*": {
    "origins": ["https://yourdomain.com"],
    "methods": ["GET", "POST", "PUT", "DELETE"],
    "allow_headers": ["Content-Type", "Authorization"]
}})
```

---

## Rollback Procedure

```bash
# Heroku
heroku releases
heroku rollback v10

# Git
git revert HEAD
git push
```

---

## Support

For deployment issues:
- Check application logs
- Review error tracking (Sentry)
- Monitor infrastructure metrics
- Contact platform support

---

**Last Updated:** May 8, 2026
