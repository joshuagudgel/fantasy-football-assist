# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Yahoo Fantasy Bidding Assistant — a Python TUI (terminal UI) desktop application that authenticates with the Yahoo Fantasy Sports API, fetches available (free agent) players for a user's leagues, and exports filtered player data to a formatted Excel spreadsheet for FAB (Free Agent Budget) bidding decisions.

**Status:** Implementation phase. Source modules (`auth.py`, `engine.py`, `app.py`, `exporter.py`) are not yet written; `requirements_spec.md` is the authoritative design document.

## Running the Application

```bash
# Run locally (requires Python 3.10+ and installed dependencies)
pip install -r requirements.txt
python app.py

# Run in Docker (preferred — handles all TUI rendering requirements)
docker compose up --build
docker compose run --rm fantasy-app   # interactive TUI session
```

Docker requires `stdin_open: true` and `tty: true` (already set in `docker-compose.yml`) for the Textual TUI to render correctly.

## Environment Setup

Create a `.env` file at the project root with Yahoo OAuth credentials. Auth tokens (OAuth2) are stored locally in `./auth_tokens/` and are volume-mounted into the container to persist across rebuilds.

## Architecture

Four modules, each with a single responsibility:

| Module | File | Responsibility |
|--------|------|----------------|
| A | `auth.py` | Yahoo OAuth2 3-legged flow via `yfpy.query.YahooFantasySportsQuery` |
| B | `engine.py` | API data retrieval and pandas normalization |
| C | `app.py` | Textual TUI — **main entry point** |
| D | `exporter.py` | Excel `.xlsx` generation via openpyxl |

### Key design constraints

- **Async throughout:** Textual requires `asyncio`; all API calls in `engine.py` must be `async` to prevent UI freezing.
- **Auth flow:** `auth.py` detects `private.json` or `token.json`; if neither exists, it generates an OAuth URL, prompts the user for the verifier code, and stores tokens before proceeding.
- **Data shape:** `engine.py:map_player_data()` flattens Yahoo's nested JSON into a flat pandas DataFrame. Columns consumed by the exporter: Name, Team, Position, Season Avg, Projected Pts, Ownership %.
- **Excel output:** Filename pattern `YahooBidding_{LeagueName}_{Timestamp}.xlsx`; frozen header row, auto-filters, bold headers, conditional formatting for high-value targets.

### TUI layout (`app.py`)

Built with [Textual](https://textual.textualize.io/). Key widgets:
- `LeagueSelector` — list/dropdown populated from `engine.fetch_leagues()`
- `ControlPanel` — filter inputs (position, min projected points)
- `StatusLog` — real-time log of API and export progress

Use Textual reactive attributes for all UI state; never block the event loop with synchronous network calls.

## Dev Container

The recommended dev environment is a Docker Dev Container. See `development_environment.md` for the `.devcontainer/devcontainer.json` snippet that installs Claude Code inside the container.
