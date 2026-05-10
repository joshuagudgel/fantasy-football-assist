# Software Requirements Specification: Yahoo Fantasy Bidding Assistant (AI Agent Ready)

## 1. Project Overview
**Role:** Senior Python Developer / Architect  
**Objective:** Create a desktop TUI application that connects to the Yahoo Fantasy API to extract player data, filter based on user criteria, and export a formatted Excel spreadsheet to assist with Free Agent Budget (FAB) bidding.

---

## 2. Technical Stack
- **Language:** Python 3.10+
- **TUI Framework:** `Textual` (for asynchronous terminal UI)
- **API Wrapper:** `yfpy` (Yahoo Fantasy Python)
- **Data Analysis:** `pandas`
- **Spreadsheet Engine:** `openpyxl`
- **Environment Management:** `python-dotenv`
- **Concurrency:** `asyncio` (required for Textual/API interactions)

---

## 3. Modular System Architecture

### Module A: Authentication (`auth.py`)
- **Responsibility:** Handle Yahoo OAuth2 3-legged flow.
- **Key Features:**
    - Detect `private.json` or `token.json`.
    - If missing, generate authorization URL for the user.
    - Accept verifier code and store tokens locally.
- **Agent Instruction:** Interface with `yfpy.query.YahooFantasySportsQuery` for seamless credential handling.

### Module B: Data Engine (`engine.py`)
- **Responsibility:** Data retrieval and cleaning.
- **Key Functions:**
    - `fetch_leagues()`: Retrieve all leagues for the authenticated user.
    - `fetch_available_players(league_id)`: Get list of players not currently owned.
    - `map_player_data(raw_data)`: Normalize Yahoo's nested JSON into a flat Pandas DataFrame.
- **Agent Instruction:** Ensure robust error handling for API rate limits and expired sessions.

### Module C: TUI Frontend (`app.py`)
- **Responsibility:** Interactive terminal interface.
- **Components:**
    - **Header/Footer:** Navigation hints and app title.
    - **LeagueSelector:** A list or dropdown to select the target league.
    - **ControlPanel:** Widgets (Inputs/Checkboxes) for filtering (e.g., Position, Min Projected Points).
    - **StatusLog:** A real-time log showing API request status and export progress.
- **Agent Instruction:** Use `Textual`'s reactive attributes to update the UI state.

### Module D: Export Logic (`exporter.py`)
- **Responsibility:** Excel file generation.
- **Requirements:**
    - Format: `.xlsx`
    - **Columns:** Name, Team, Position, Season Avg, Projected Pts, Ownership %, Bidding Suggestion (Optional Logic).
    - **Styling:** Freeze top row, enable auto-filters, bold headers, and conditional formatting for high-value targets.
- **Filename Pattern:** `YahooBidding_{LeagueName}_{Timestamp}.xlsx`

---

## 4. Execution Roadmap (Step-by-Step)
1. **Setup:** Initialize project structure and `.env` file.
2. **Auth Layer:** Implement the `yfpy` authentication handshake.
3. **API Integration:** Build logic to fetch leagues and available players.
4. **Data Pipeline:** Create the Pandas transformation logic to clean Yahoo's raw data.
5. **TUI Layout:** Design the `Textual` interface layout.
6. **Integration:** Hook the "Run" button in the TUI to the API/Export logic.
7. **Final Polish:** Add spreadsheet styling and user feedback (loading bars).

---

## 5. Success Criteria (Definition of Done)
- **Security:** No API secrets hardcoded; credentials stored in local JSON/Env.
- **UI:** The TUI remains responsive (no freezing) during network calls.
- **Output:** Generates a professional Excel file with at least 5 key stats per player.
- **Portability:** Runs in any modern terminal (bash, zsh, PowerShell).
