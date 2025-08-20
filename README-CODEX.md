# Already.dev Research Agent - Codex Setup

This repository is configured for development with OpenAI Codex. It includes the Already.dev PRD and is ready for Codex to build the implementation.

## Quick Start for Codex

1. **Read the core documents:**
   - `AGENTS.md` - Your primary instructions and project structure
   - `already-dev.prd.md` - Complete product requirements document

2. **Start development:**
   ```bash
   # Use the prepared Docker environment
   docker-compose -f docker-compose.already.yml up
   
   # Or use the Makefile
   make setup
   make dev
   ```

3. **Key files to review:**
   - `Dockerfile` - Based on codex-universal for consistent environment
   - `docker-compose.already.yml` - All services configured
   - `Makefile` - Common commands for development

## Project Structure Expected

```
rev-dev/
├── AGENTS.md                    # Codex instructions (START HERE)
├── already-dev.prd.md           # Full PRD specification
├── Dockerfile                   # Codex-universal based
├── docker-compose.already.yml   # Service orchestration
├── Makefile                     # Development commands
├── backend/                     # TO BE CREATED BY CODEX
│   ├── api/                     # FastAPI endpoints
│   ├── agents/                  # Research agent logic
│   ├── crawlers/                # Web scraping
│   ├── ai/                      # LLM integration
│   └── requirements.txt         # Python dependencies
├── frontend/                    # TO BE CREATED BY CODEX
│   ├── components/              # React components
│   ├── pages/                   # Next.js pages
│   └── package.json            # Node dependencies
└── tests/                       # TO BE CREATED BY CODEX
```

## Implementation Priority

1. **Phase 1: Core Backend**
   - Set up FastAPI with basic endpoints
   - Create database models (PostgreSQL)
   - Implement basic authentication

2. **Phase 2: Research Agent**
   - Build parallel task processing with Celery
   - Integrate OpenAI GPT-4 for NLP
   - Implement web scraping modules

3. **Phase 3: Frontend**
   - Create Next.js application structure
   - Build report viewing components
   - Implement real-time progress updates

4. **Phase 4: Advanced Features**
   - Chat interface with context
   - Report export functionality
   - API access endpoints

## Environment Setup

Create `.env` file in root:
```bash
# Required API Keys
OPENAI_API_KEY=sk-...
GOOGLE_SEARCH_API_KEY=...
APP_STORE_API_KEY=...

# Database
DATABASE_URL=postgresql://alreadydev:alreadydev_secret@localhost:5432/alreadydev
REDIS_URL=redis://localhost:6379

# Application
SECRET_KEY=your-secret-key-here
DEBUG=true
```

## Testing the Setup

```bash
# Verify Docker setup
docker-compose -f docker-compose.already.yml ps

# Test database connection
docker-compose -f docker-compose.already.yml exec backend python -c "import psycopg2; print('DB OK')"

# Run initial tests
make test
```

## Notes for Codex

- The PRD is comprehensive - implement incrementally
- Start with MVP features marked as "Core Features"
- Use the existing MCP infrastructure if helpful
- Focus on getting a working prototype first
- All key architecture decisions are in AGENTS.md

## Getting Started Command

```bash
# This single command should set everything up
make quick-start
```

Ready for Codex to begin implementation!
