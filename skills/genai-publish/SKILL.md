---
name: genai-publish
description: Publish an app made with /genai-builder to the student's own GitHub account as a repository. Use --refresh after editing the code to push a new version. By GenAI Trainings.
---

# GenAI Publish

Puts your app on GitHub so you can share it with your instructor, your class or a client.
Usage: `/genai-publish ./<app-folder>` or `/genai-publish ./<app-folder> --refresh`

## Step 1: Read the build contract
- Read `<app-folder>/.genai-state.json`. If it is missing, say the folder was not built with /genai-builder and offer to create it after checking the app runs.
- With `--refresh`: recompute the SHA-256 fingerprint over the source files and save it. Without `--refresh`: if this fingerprint is already in `.publish-history.json`, say "Already published, nothing changed" and stop.

## Step 2: Check the tools (only walk through what is missing)
1. Git: `git --version`. Windows: `winget install Git.Git`; Mac: `brew install git`.
2. GitHub CLI: `gh --version`. Windows: `winget install GitHub.cli`; Mac: `brew install gh`.
3. Signed in: `gh auth status`. If not signed in, ask the user to run `gh auth login` themselves in their terminal and follow the browser steps. Never ask for, type or store their password or token.

## Step 3: Safety check before anything leaves the computer
- Make sure `.gitignore` contains `.env`, `.venv` and `__pycache__`.
- Search the files for anything that looks like a key (`sk-ant-`, `AIza`, `ghp_`, `api_key =` with a value). If found, stop and tell the user which file to clean. Never publish a key.

## Step 4: Create or update the repository
- Repository name: `genai-<app-name>`. Ask once whether it should be **public** or **private** (default private) and remember the answer in `.genai-state.json`.
- First publish: `git init`, commit everything, then `gh repo create genai-<app-name> --private|--public --source . --push`.
- Refresh: commit with the message "Update vN" (N counts up) and `git push`. Also create a git tag `vN`.

## Step 5: Record and report
- Append the fingerprint, version, repository URL and time to `<app-folder>/.publish-history.json`.
- Report the repository URL, the version, and what changed. If it is private, explain how to add the instructor as a collaborator: repository Settings > Collaborators > Add people.
