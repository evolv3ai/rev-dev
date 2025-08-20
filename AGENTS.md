# AGENTS.md - Codex Instructions for Already.dev Research Agent

## Project Overview
This project implements the Already.dev Research Agent - an AI-driven competitive analysis tool that automates deep market research for new product ideas. The system uses parallel AI agents and web crawlers to find every relevant competitor in minutes, delivering comprehensive competitive analysis reports.

## Architecture & Technology Stack

### Core Technologies
- **Backend**: Python 3.11+ with FastAPI for API endpoints
- **Frontend**: React/Next.js 14+ with TypeScript
- **Database**: PostgreSQL for structured data, Redis for caching and job queuing
- **AI/LLM**: OpenAI GPT-4 API for NLP tasks, embeddings, and chat
- **Search & Scraping**: Playwright/Puppeteer for web scraping, APIs for structured sources
- **Task Queue**: Celery with Redis broker for parallel task processing
- **Containerization**: Docker with docker-compose for development

### Key Services
1. **API Service** - FastAPI backend handling requests and orchestration
2. **Research Agent** - Autonomous agent coordinating search tasks
3. **Web Crawler** - Parallel web scraping and data extraction
4. **AI Service** - LLM integration for analysis and chat
5. **Database** - PostgreSQL + Redis for persistence and caching

## Development Setup

### Prerequisites
```bash
# Required tools
- Docker & Docker Compose
- Python 3.11+
- Node.js 18+
- PostgreSQL 14+
- Redis 6+
```

### Initial Setup Commands
```bash
# Clone and setup
git clone <repo>
cd already-dev

# Backend setup
cd backend
python -m venv venv
source venv/bin/activate  # or venv\Scripts\activate on Windows
pip install -r requirements.txt
cp .env.example .env
# Edit .env with your API keys (OpenAI, search APIs, etc.)

# Frontend setup
cd ../frontend
npm install
cp .env.example .env.local

# Database setup
docker-compose up -d postgres redis
python backend/manage.py migrate

# Start services
docker-compose up
```

## Project Structure
```
already-dev/
├── backend/
│   ├── api/              # FastAPI endpoints
│   ├── agents/           # Research agent logic
│   ├── crawlers/         # Web scraping modules
│   ├── ai/               # LLM integration
│   ├── models/           # Database models
│   └── tasks/            # Celery tasks
├── frontend/
│   ├── components/       # React components
│   ├── pages/            # Next.js pages
│   ├── services/         # API clients
│   └── styles/           # CSS/Tailwind
├── docker/
│   └── Dockerfile        # Container definitions
├── tests/
│   ├── unit/
│   └── integration/
└── docker-compose.yml
```

## Core Features to Implement

### 1. Agent Task Management
- [ ] Autonomous research agent with parallel task execution
- [ ] Multi-source web crawling (Google, App Stores, GitHub, Reddit, etc.)
- [ ] Task prioritization and throttling
- [ ] Iterative refinement of search results

### 2. Natural Language Processing
- [ ] Parse user idea descriptions using GPT-4
- [ ] Smart keyword expansion and synonym generation
- [ ] Context extraction for targeted searches
- [ ] Maintain conversation memory for chat features

### 3. Report Generation
- [ ] Competitor profiles with summaries and rationales
- [ ] Feature grid comparison matrix
- [ ] Keyword analysis and search terms
- [ ] Pricing comparison tables
- [ ] AI-generated insights and analysis

### 4. Chat Interface
- [ ] Contextual Q&A about competitors
- [ ] Thread persistence within projects
- [ ] Strategic guidance and recommendations
- [ ] Retrieval-augmented generation (RAG)

### 5. Data Management
- [ ] Project-based organization
- [ ] Report sharing via secure links
- [ ] Export to CSV/PDF
- [ ] API access for programmatic use

## Key Implementation Guidelines

### Agent Development
1. Use asynchronous processing for all external API calls
2. Implement retry logic with exponential backoff
3. Respect rate limits and robots.txt
4. Cache results aggressively but allow refresh
5. Log all agent actions for debugging

### AI/LLM Integration
1. Use GPT-4 for complex reasoning, smaller models for classification
2. Implement prompt templates for consistency
3. Add citation tracking for transparency
4. Handle API failures gracefully
5. Monitor token usage and costs

### Frontend Requirements
1. Real-time progress updates during searches
2. Responsive design for mobile/tablet
3. Interactive data visualizations
4. Smooth transitions between sections
5. Offline-capable with service workers

### Testing Strategy
```bash
# Run all tests
make test

# Unit tests only
pytest tests/unit/

# Integration tests
pytest tests/integration/

# Frontend tests
npm run test

# E2E tests
npm run test:e2e
```

## API Endpoints (Initial)
```
POST   /api/v1/ideas                 # Submit new idea for research
GET    /api/v1/ideas/{id}            # Get idea and report
GET    /api/v1/ideas/{id}/competitors # Get competitor list
GET    /api/v1/ideas/{id}/features   # Get feature comparison
POST   /api/v1/ideas/{id}/chat       # Chat with AI about report
GET    /api/v1/ideas/{id}/export     # Export report (PDF/CSV)
POST   /api/v1/auth/register         # User registration
POST   /api/v1/auth/login            # User login
```

## Environment Variables
```bash
# Backend (.env)
DATABASE_URL=postgresql://user:pass@localhost/alreadydev
REDIS_URL=redis://localhost:6379
OPENAI_API_KEY=sk-...
GOOGLE_SEARCH_API_KEY=...
APP_STORE_API_KEY=...
SECRET_KEY=...
CELERY_BROKER_URL=redis://localhost:6379/0

# Frontend (.env.local)
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_STRIPE_KEY=pk_...
```

## Build and Deployment
```bash
# Development
make dev

# Production build
make build

# Run with Docker
docker-compose -f docker-compose.prod.yml up

# Deploy to cloud
make deploy
```

## Code Style and Standards
- Python: Black formatter, flake8 linting, type hints
- JavaScript/TypeScript: ESLint + Prettier
- Commit messages: Conventional Commits
- Branch naming: feature/*, bugfix/*, hotfix/*
- PR required for main branch
- 80% test coverage minimum

## Performance Requirements
- Complete searches in <5 minutes (full), <2 minutes (quick)
- Handle 100+ concurrent searches
- Sub-second API response times
- 99.9% uptime SLA
- Horizontal scaling capability

## Security Considerations
- Encrypt all data in transit (HTTPS) and at rest
- Implement rate limiting on all endpoints
- Use JWT tokens with refresh rotation
- Sanitize all user inputs
- Regular security audits
- GDPR compliance for user data

## Monitoring and Logging
- Application metrics with Prometheus
- Centralized logging with ELK stack
- Error tracking with Sentry
- Performance monitoring with New Relic
- Uptime monitoring with Pingdom

## Documentation
- API documentation with OpenAPI/Swagger
- Component library with Storybook
- Architecture diagrams in `/docs`
- User guides and tutorials
- Inline code documentation

## Getting Help
- Check `/docs` folder for detailed documentation
- Run `make help` for available commands
- Review existing tests for examples
- Check GitHub issues for known problems

## Next Steps for Codex
1. Review the already-dev.prd.md file for complete requirements
2. Set up the basic project structure as outlined above
3. Implement core backend API endpoints
4. Create the research agent with parallel task processing
5. Build the frontend UI components
6. Integrate OpenAI GPT-4 for NLP tasks
7. Implement web scraping with proper rate limiting
8. Add authentication and user management
9. Create the report generation system
10. Build the chat interface with context retention

Start by creating the basic project structure and implementing a simple API endpoint to validate the setup.
