---
name: genai-builder
description: Build a working AI web app from a plain-English description. Guided mode interviews you first; freestyle builds straight away. Writes the backend, interface, agent and sample data, tests everything, runs it on localhost, then offers /genai-publish. By GenAI Trainings.
---

# GenAI Builder

Describe an app in plain English. GenAI Builder writes it, tests it and hands you a working AI app in one conversation.
Made by GenAI Trainings for our students.

## Phase 1: Start
- Read the request. If it contains "guided", use **Guided mode**; otherwise use **Freestyle mode**.
- Choose a short kebab-case app name. Build in `./<app-name>` inside the current folder. Never overwrite an existing folder; add `-v2`, `-v3`.

## Phase 2: Check the setup (only walk through what is missing)
1. **Python 3.11 or newer** (`python --version`, `python3 --version` or `py --version`). If missing, give the install step for the user's system (Windows: `winget install Python.Python.3.12`; Mac: `brew install python@3.12`) and stop.
2. **An AI key** in the environment or a `.env` file: `ANTHROPIC_API_KEY` (preferred) or `GEMINI_API_KEY` (free at aistudio.google.com). Never ask the user to paste a key into chat, never print it, never write it into code or commit it. Create `.env.example` and tell the user to copy it to `.env` and put their key there.
3. Remember the chosen provider and model in `~/.claude/genai-builder-config.json` (no keys in this file).
4. Node.js is optional. Build a plain HTML/CSS/JS interface unless the user asks for React.

## Phase 3: Understand the app
- **Freestyle:** work out the users, data, the agent's job and its tools from the request. List your assumptions in 3 to 5 bullets and continue.
- **Guided:** ask 6 to 10 short questions, two or three at a time, covering: the problem, who uses it, what data it needs, what the agent must do and must never do, which actions (tools) it needs, and what the screen should show.
- Then show a **Blueprint**: purpose, users, data, agent rules, tools, screens and test cases. Wait for the user to confirm before building.

## Phase 4: Build (write every file)
```
<app-name>/
  app.py             FastAPI server: serves the UI, GET /api/health, POST /api/chat
  agent.py           AI tool-use loop (at most 6 tool rounds); rules loaded from instructions.md
  tools.py           Python functions the agent can call, each with a JSON schema
  instructions.md    the agent's rules, tone and limits
  data/              realistic sample data (CSV or JSON), clearly fictional
  static/index.html  chat interface plus any panels the blueprint needs, styled cleanly
  cli.py             same agent from the terminal: python cli.py "your question"
  tests/test_app.py  pytest: health, each tool, 3+ chat cases with the AI mocked
  requirements.txt   fastapi, uvicorn, httpx, python-dotenv, pytest (+ anthropic or google-genai)
  .env.example       key names only, no values
  .gitignore         .env, .venv, __pycache__
  README.md          what it does and how to run it on Windows and Mac
  START.bat          Windows one-click: create venv, install, run, open the browser
```
Rules for every app: the agent answers only from its data and tools; if unsure it says so; it never invents numbers, prices or names; a missing key shows a clear, friendly message instead of a crash.

## Phase 5: Test
1. Create a virtual environment and `pip install -r requirements.txt`.
2. Run `pytest -q`. Fix and rerun until everything passes.
3. Start `uvicorn app:app --port 8000`. If the port is busy, find and stop the stale process, or use 8001.
4. Check that `/api/health` returns 200, and try one `/api/chat` call if a key is set.

## Phase 6: Hand over
- Write `.genai-state.json` in the app folder: app name, mode, provider, created time, status "tested", the list of source files, and a SHA-256 fingerprint over those files.
- Open http://localhost:8000 in the browser.
- Tell the user: what was built, the folder, how to run it again (START.bat or README), 3 sample questions to try, and the test results.
- Offer: "Want to put it on your GitHub? Run /genai-publish ./<app-name>".
- Remind them: if something breaks, ask in this same chat, because the context is already here. For explanations, they can ask @genai-guru.

## Making changes later
When the user asks for a change, update the files, run Phase 5 again, add a one-line change note at the top of README.md, and update the fingerprint in `.genai-state.json`.
