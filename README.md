# Python Script Template

A minimal Python script template with Docker support and Poetry dependency management.

## Features

- Python 3.13.7
- Poetry 2.1.4 for dependency management
- Docker with compose.yaml
- Rich library for terminal output

## Quick Start

### Using Poetry

```bash
# Install dependencies
poetry install

# Run the script
poetry run python -m src.main
```

### Using Docker

```bash
# Copy environment file
cp .env.example .env

# Build and run with Docker Compose
docker compose up --build
```

## Using as GitHub Template

1. Click "Use this template" on GitHub
2. Clone your new repository
3. Update `pyproject.toml` with your project details
4. Start coding!

## Project Structure

```
.
├── src/               # Main application code
│   ├── __init__.py
│   └── main.py
├── scripts/           # Utility scripts
├── compose.yaml       # Docker Compose configuration
├── Dockerfile         # Docker image definition
├── pyproject.toml     # Poetry project file
├── poetry.toml        # Poetry configuration
├── requirements.txt   # Pip requirements
├── .env.example       # Environment variables example
└── README.md          # This file
```

## Configuration

Copy `.env.example` to `.env` and adjust as needed:

```bash
APP_DIR=/opt/scripts
APP_NAME=your-app-name
```

## Dependencies

Main dependencies:
- `requests` - HTTP library
- `ipython` - Interactive Python shell
- `rich` - Terminal formatting