#!/usr/bin/env bash
# GenAI Trainings skills installer for Mac and Linux. Run from the repository folder: bash install/install.sh
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
for s in genai-builder genai-publish; do
  rm -rf "$HOME/.claude/skills/$s"
  cp -R "$ROOT/skills/$s" "$HOME/.claude/skills/$s"
  echo "Installed skill /$s"
done
cp "$ROOT/agents/genai-guru.md" "$HOME/.claude/agents/genai-guru.md"
echo "Installed agent @genai-guru"
echo "Done. Open Claude Code and type / to see /genai-builder and /genai-publish."
