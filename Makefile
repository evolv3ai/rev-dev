# Makefile for Already.dev Research Agent

.PHONY: help setup dev test build deploy clean

# Default target
help:
	@echo "Already.dev Development Commands:"
	@echo "  make setup    - Initial project setup"
	@echo "  make dev      - Start development servers"
	@echo "  make test     - Run all tests"
	@echo "  make build    - Build for production"
	@echo "  make deploy   - Deploy to production"
	@echo "  make clean    - Clean build artifacts"
	@echo "  make lint     - Run linters"
	@echo "  make format   - Format code"

# Initial setup
setup:
	@echo "Setting up Already.dev development environment..."
	docker-compose build
	docker-compose run --rm backend python manage.py migrate
	@echo "Setup complete! Run 'make dev' to start."

# Development server
dev:
	docker-compose up

# Run tests
test:
	@echo "Running backend tests..."
	docker-compose run --rm backend pytest
	@echo "Running frontend tests..."
	docker-compose run --rm frontend npm test

# Linting
lint:
	@echo "Linting Python code..."
	docker-compose run --rm backend flake8 .
	docker-compose run --rm backend mypy .
	@echo "Linting JavaScript/TypeScript..."
	docker-compose run --rm frontend npm run lint

# Code formatting
format:
	@echo "Formatting Python code..."
	docker-compose run --rm backend black .
	@echo "Formatting JavaScript/TypeScript..."
	docker-compose run --rm frontend npm run format

# Build for production
build:
	@echo "Building production containers..."
	docker-compose -f docker-compose.prod.yml build
	@echo "Building frontend assets..."
	docker-compose run --rm frontend npm run build

# Deploy to production
deploy:
	@echo "Deploying to production..."
	# Add your deployment commands here
	@echo "Deployment complete!"

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	rm -rf frontend/node_modules
	rm -rf frontend/.next
	rm -rf backend/venv
	docker-compose down -v
	@echo "Clean complete!"

# Database operations
db-migrate:
	docker-compose run --rm backend python manage.py migrate

db-reset:
	docker-compose down -v
	docker-compose up -d postgres
	sleep 5
	docker-compose run --rm backend python manage.py migrate

# Docker operations
docker-rebuild:
	docker-compose build --no-cache

docker-logs:
	docker-compose logs -f

docker-shell:
	docker-compose run --rm backend bash

# Quick commands for Codex
quick-start: setup dev
full-test: lint test
refresh: clean setup
