# Festiva AI Event Planner

A comprehensive AI-powered event planning and budget optimization system built with Flask backend, React frontend, and Google Gemini AI integration.

## Features

- **AI Event Planner**: Generate detailed event timelines, task checklists, and recommendations
- **Budget Prediction**: Machine learning-based cost estimation using RandomForest
- **Budget Optimizer**: Intelligent budget allocation across vendor categories
- **Knowledge Assistant**: RAG-based Q&A system powered by Google Gemini AI
- **Professional UI**: Modern React-based frontend with beautiful Tailwind CSS styling
- **Production-Ready**: Fully deployable architecture with separate backend and frontend

## Project Structure

```
Major_Project/
├── Backend/                 # Flask backend API
│   └── app.py              # Main Flask application
├── FrontEnd/               # React frontend
│   ├── public/
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── services/       # API utilities
│   │   └── App.jsx         # Main App component
│   └── package.json        # Node dependencies
├── ml/                     # Machine learning models
│   ├── train.py           # Model training script
│   ├── predict.py         # Prediction utility
│   ├── planner_agent.py   # Event planning logic
│   └── model_utils.py     # ML utilities
├── ai_apis/               # AI/RAG services
│   ├── main.py            # FastAPI server
│   ├── rag_utils.py       # RAG pipeline with Gemini
│   └── multi_agent.py     # Multi-agent orchestration
├── Dataset/               # Datasets
│   ├── festiva_dataset.csv
│   ├── synthetic_events_dataset.csv
│   └── synthetic_vendors_dataset.csv
├── requirements.txt       # Python dependencies
├── .env                   # Environment variables
└── README.md             # This file
```

## Prerequisites

- Python 3.8+
- Node.js 16+ (for React frontend)
- Google Gemini API Key (provided)

## Installation & Setup

### 1. Clone/Download Project
```bash
cd Major_Project
```

### 2. Install Python Dependencies
```bash
pip install -r requirements.txt
```

### 3. Set Environment Variables

Create a `.env` file or export variables:
```bash
export GEMINI_API_KEY=AIzaSyA6p57JY_gQl1kdvdI86XKHXapwBKucKAw
```

### 4. Run Backend

In a terminal:
```bash
cd Backend
python app.py
```

Backend will start at `http://localhost:9000`

### 5. Run Frontend (Optional - for development)

In another terminal:
```bash
cd FrontEnd
npm install
npm start
```

Frontend will start at `http://localhost:4173` and proxy requests to backend.

## Single-URL Dashboard (Recommended)

Run this command from the project root in PowerShell:
```powershell
npm run dashboard
```

Or run the PowerShell script directly:
```powershell
cd "c:\Users\Prajw\OneDrive\Desktop\Project\Major_Project"
.\run-dashboard.ps1
```

**Important:** This uses **port 9200**. Make sure no other application is using this port.

To change the port, set the `PORT` environment variable:
```powershell
$env:PORT=9300
.\run-dashboard.ps1
```

This will:
- install and build the frontend,
- install backend dependencies,
- verify port 9200 is available,
- start the backend in production mode,
- open the dashboard at `http://localhost:9200` in your browser.

## API Endpoints

### Event Planning
- `POST /api/plan` - Generate full event plan with timeline, checklist, budget split
- `POST /api/predict` - Predict event budget
- `POST /api/optimize` - Optimize budget allocation

### Knowledge & Intelligence
- `POST /api/knowledge` - Query the RAG knowledge assistant

### Health
- `GET /api/status` - Backend health check

## Usage

### Via Web Interface (Recommended)
1. Start the backend: `python Backend/app.py`
2. Open `http://localhost:8000/` in your browser
3. Fill in event details and click action buttons

### Via API (curl)
```bash
# Budget Prediction
curl -X POST http://localhost:8000/api/predict \
  -H "Content-Type: application/json" \
  -d '{
    "event_type": "Wedding",
    "city": "Bangalore",
    "guest_count": 350,
    "budget": 700000,
    ...
  }'

# Knowledge Query
curl -X POST http://localhost:8000/api/knowledge \
  -H "Content-Type: application/json" \
  -d '{"query": "How do I plan a wedding timeline?"}'
```

## Deployment

### Docker
```bash
docker-compose up
```

### Heroku
```bash
heroku create festiva-planner
git push heroku main
```

### AWS / DigitalOcean / Vercel
Frontend can be deployed to Vercel, Netlify, or any static host.
Backend can be deployed to Heroku, Railway, or any Python-capable server.

### Environment Variables for Production
```
GEMINI_API_KEY=your_key_here
FLASK_ENV=production
```

## Architecture

### Backend (Flask)
- RESTful API with CORS enabled
- Model serving (RandomForest budget predictor)
- RAG pipeline integration
- Event planning logic

### Frontend (React)
- Component-based architecture
- Tailwind CSS for styling
- Axios for API calls
- Responsive design (mobile-friendly)

### AI/ML Pipeline
- Embeddings: Sentence-Transformers
- Vector Store: FAISS
- LLM: Google Gemini Pro
- ML Model: RandomForestRegressor

## Features Breakdown

### 1. Event Planner
Generates comprehensive event plans including:
- 90-day countdown timeline
- Detailed task checklists
- Vendor categories to engage
- Budget allocation percentages
- Event-specific recommendations

### 2. Budget Predictor
- Trained on 3000+ synthetic events
- 99.4% R² score accuracy
- Considers: event type, location, guest count, venue, services
- Feature importance: venue, catering, entertainment

### 3. Knowledge Assistant
- RAG (Retrieval Augmented Generation) pipeline
- Document embedding with Sentence-Transformers
- Vector similarity search with FAISS
- Natural language answers via Google Gemini
- Falls back to document retrieval if LLM unavailable

### 4. Budget Optimizer
- Multi-agent system approach
- Combines planner + predictor + optimizer
- Budget split recommendations
- Vendor category suggestions

## Model Training

To retrain the budget prediction model:
```bash
cd ml
python train.py
```

This will:
- Load synthetic event dataset
- Encode categorical features
- Train RandomForest model
- Save model artifacts to `ml/`

## Development

### Add New Features
1. Create new component in `FrontEnd/src/components/`
2. Add API endpoint in `Backend/app.py`
3. Wire up in React via `api.js` service
4. Test end-to-end

### Extend ML Models
1. Add training logic to `ml/train.py`
2. Create prediction wrapper in `ml/model_utils.py`
3. Expose via `/api/predict` endpoint

### Customize RAG
1. Add documents to `_build_documents()` in `ai_apis/rag_utils.py`
2. System will auto-embed and index
3. Queries will retrieve and generate answers

## Troubleshooting

### "Module not found" errors
```bash
pip install --upgrade -r requirements.txt
```

### CORS errors
- Backend should have `CORS(app)` enabled
- Check `Access-Control-Allow-Origin` headers

### API not responding
- Ensure backend is running: `http://localhost:8000/api/status`
- Check firewall/port conflicts (port 8000)

### Gemini API errors
- Verify `GEMINI_API_KEY` is set correctly
- Check API key has necessary permissions
- System will fall back to TF-IDF if Gemini unavailable

## Performance

- **Prediction**: ~50ms (in-process)
- **Knowledge Query**: ~500ms-1s (depends on Gemini latency)
- **Full Plan Generation**: ~1s
- **Frontend Load**: ~2s (first load)

## Security

- Flask CORS configured for localhost (update for production)
- API key stored in `.env` (not in code)
- No sensitive data in logs
- Input validation on all endpoints

## Contributing

To contribute:
1. Create feature branch
2. Make changes
3. Test thoroughly
4. Submit pull request

## License

MIT License - See LICENSE file for details

## Support

For issues or questions:
- Check existing issues
- Create new GitHub issue
- Email: support@festiva.ai

## Roadmap

- [ ] Mobile app (React Native)
- [ ] Multi-language support
- [ ] Real vendor integration
- [ ] Payment gateway (Stripe/Razorpay)
- [ ] Analytics dashboard
- [ ] Export to PDF/Excel
- [ ] Team collaboration features

## Credits

Built with:
- **Flask** - Python web framework
- **React** - Frontend framework
- **Google Gemini AI** - LLM
- **Sentence-Transformers** - Embeddings
- **FAISS** - Vector search
- **Scikit-Learn** - ML models
- **Tailwind CSS** - Styling

---

**Festiva** - Making Event Planning Intelligent 🎉

