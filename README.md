# 🛡️ Hermes Sandbox

> **Zero-config Docker sandboxing for Hermes Agent.**

Hermes Agent is powerful — it reads files, runs shell commands, and modifies your system. By default, it runs as **you**, with **full access** to your entire home directory.

**Hermes Sandbox fixes this.** One command. Any folder. Complete isolation.

---

## The Problem

Hermes' native `terminal.backend: docker` requires manual configuration:

```bash
hermes config set terminal.backend docker
hermes config set terminal.workspace /path/to/project
hermes profile create my-project
```

This is fine for a single project, but painful for daily use:

- Switching projects means editing config
- Multiple projects? Profile management overhead
- Hermes still shares state across sessions

---

## The Solution

```bash
# Just this:
hermes-sandbox ~/projects/my-api

# Or from inside a project:
cd ~/projects/my-website && hermes-sandbox
```

What happens:

1. **Fresh Docker container** starts
2. **Only your project** is mounted at `/workspace`
3. Hermes **cannot see** the rest of your machine
4. When you exit, the container **auto-deletes**
5. Your code remains untouched

---

## Hermes Native vs. This Tool

| Feature | Native `hermes --profile` | `hermes-sandbox` (this tool) |
|--------|----------------------|------------------------------|
| Setup per project | Manual config | Zero config |
| Container isolation | Background/persistent | **Ephemeral per session** |
| State (memory, skills) | Shared in `~/.hermes` | **Per-project isolated** |
| Switching projects | Profile juggling | New terminal, new command |
| Visual feedback | None | **Spinners, colors, progress** |
| CI/CD friendly | Fragile state | **Fresh start every time** |

---

## Install

```bash
git clone https://github.com/subhanahmed047/hermes-sandbox.git
cd hermes-sandbox
./install.sh
```

Add your API keys to `~/.hermes-sandbox.env` (optional — falls back to env vars).

---

## Usage

```bash
# Current directory
hermes-sandbox

# Any directory
hermes-sandbox ~/projects/my-api

# Multiple projects (separate terminals)
hermes-sandbox ~/projects/frontend   # Terminal 1
hermes-sandbox ~/projects/backend    # Terminal 2
```

---

## What It Actually Does

```bash
docker run -it --rm \
  -v YOUR_PROJECT:/workspace:rw \
  -v per-project-data:/root/.hermes \
  --security-opt no-new-privileges:true \
  --cap-drop ALL \
  --memory=4g --cpus=2 \
  ghcr.io/nousresearch/hermes-agent:latest
```

---

## Requirements

- Docker Desktop
- API key: [OpenRouter](https://openrouter.ai) / Anthropic / OpenAI / Google

---

## Why This Exists

**Hermes already has a Docker backend.** But it's designed for:

- A single, persistent container
- Global configuration
- Background service mode

**Real-world coding needs:**

- "Let me try Hermes on this random repo"
- "I'm working on 3 projects today"
- "My CI needs a fresh Hermes every run"
- "I don't want to configure profiles"

This tool bridges that gap — no config, no profiles, no shared state.

---

## For Hermes Documentation

This tool wraps Hermes' official Docker image. For full docs:

📚 https://hermes-agent.nousresearch.com/docs/
