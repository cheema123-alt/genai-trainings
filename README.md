<p align="center"><img src="assets/genai-trainings-logo.png" alt="GenAI Trainings" width="320"></p>

<h1 align="center">GenAI Trainings: Claude Code Skills</h1>
<p align="center">Describe an AI app in plain English. Claude builds it, tests it and runs it.</p>

---

## What's inside

| Name | Type | What it does |
|---|---|---|
| `/genai-builder` | Skill | Turns a plain-English idea into a working AI web app: FastAPI backend, chat interface, AI agent with tools, sample data, tests and a one-click `START.bat`. Runs it at http://localhost:8000. Say **guided** to be interviewed first. |
| `/genai-publish` | Skill | Puts your finished app on **your own GitHub** as a repository. Use `--refresh` after you edit the code to publish a new version. |
| `@genai-guru` | Agent | Your learning companion: explains your app's code, helps plan your capstone, and finds out why a build failed. |

## Before you start

- Claude Code: in a terminal (`claude`) or in the **Code** tab of the Claude desktop app
- Python 3.11 or newer
- Git (and the GitHub CLI `gh` if you want to publish)
- An AI key: Anthropic (console.anthropic.com) or Gemini (free at aistudio.google.com). Keep it in a `.env` file only.

## Install

**Option A: one message (easiest).** Open Claude Code and paste the message in [install/INSTALL_PROMPT.md](install/INSTALL_PROMPT.md).

**Option B: installer.** Click **Code > Download ZIP**, extract it, open a terminal in the folder, then run:

- Windows: `powershell -ExecutionPolicy Bypass -File install\install.ps1`
- Mac: `bash install/install.sh`

**Check:** in Claude Code, type `/` and you should see `/genai-builder` and `/genai-publish`. Type `@` and you should see `genai-guru`.

**Claude desktop app Chat (optional):** upload `downloads/genai-builder.zip` in Settings > Customize > Skills.

## Build your first app

Open Claude Code in an **empty folder** and type:

```
/genai-builder guided: an assistant for a small clothing shop that answers questions about stock, prices and delivery
```

or, to build straight away:

```
/genai-builder an expense-approval assistant that checks expenses against a policy and flags anything over the limit
```

## Publish it

```
/genai-publish ./my-app
/genai-publish ./my-app --refresh
```

## Get help

```
@genai-guru explain my agent.py in simple words
@genai-guru why does my app say port 8000 is in use?
```

If something breaks, ask Claude **in the same chat**: it already knows your project.

## Keep your keys safe

Never put an API key, token or password in your code, in a screenshot or in the class group. Keys belong in `.env`, which is never published.

---

<p align="center">Made by <b>GenAI Trainings</b> for our students · Student guide: <a href="docs/GenAI_Trainings_Student_Guide.pdf">docs/GenAI_Trainings_Student_Guide.pdf</a></p>
