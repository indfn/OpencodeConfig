# OpencodeConfig

A curated collection of skills, agents, hooks, commands, and MCP servers for [opencode](https://opencode.ai).

## Quick Start

```bash
git clone <this-repo> ~/Documents/OpencodeConfig && cd ~/Documents/OpencodeConfig && ./install.sh
```

## Install via Prompt

Paste this into opencode to have it set everything up for you:

> Clone https://github.com/YOUR_USERNAME/OpencodeConfig to ~/Documents/OpencodeConfig, then run the install.sh script from that directory. It will copy all skills, agents, hooks, commands, and GSD core files to ~/.config/opencode/. After that, merge the MCP servers from config/opencode.json.example into my ~/.config/opencode/opencode.json — I need context7 (https://mcp.context7.com/mcp) and parallel-search (https://search.parallel.ai/mcp) added to the "mcp" block. Get me the API keys from the example file placeholders and let me fill them in.

## What's Included

### Skills (97)

| Category | Count | Description |
|----------|-------|-------------|
| **GSD** | 80 | Get Stuff Done — full project management workflow |
| **Research** | 6 | Deep research, paper review, data analysis |
| **Design** | 5 | UI/UX, image generation, frontend design |
| **AI** | 4 | Knowledge graphs, NotebookLM, delegation |
| **Text** | 2 | Technical English, tech stack selection |

### Agents (33)
GSD subagents for code review, debugging, planning, evaluation, and more.

### Hooks (11)
Workflow guards, context monitors, status lines, and validation scripts.

### Commands (80)
Slash commands for all GSD operations.

### MCP Servers (2)

| Server | URL | Purpose |
|--------|-----|---------|
| **context7** | `https://mcp.context7.com/mcp` | Live library documentation lookup |
| **parallel-search** | `https://search.parallel.ai/mcp` | Parallel web search |

## Manual Install

Copy everything to `~/.config/opencode/`:

```bash
# Skills
cp -r skills/* ~/.config/opencode/skills/

# Agents
cp -r agents/* ~/.config/opencode/agents/

# Hooks
cp -r hooks/* ~/.config/opencode/hooks/

# Commands
cp -r commands/* ~/.config/opencode/command/

# GSD Core
cp -r get-shit-done/* ~/.config/opencode/get-shit-done/
```

Then add the MCP servers to your `~/.config/opencode/opencode.json`:

```json
{
  "mcp": {
    "context7": {
      "type": "remote",
      "url": "https://mcp.context7.com/mcp",
      "headers": {
        "CONTEXT7_API_KEY": "YOUR_KEY_HERE"
      },
      "enabled": true
    },
    "parallel-search": {
      "type": "remote",
      "url": "https://search.parallel.ai/mcp",
      "oauth": false,
      "headers": {
        "Authorization": "Bearer YOUR_KEY_HERE"
      },
      "enabled": true
    }
  }
}
```

## Skill Categories

### GSD (Get Stuff Done)
Full project management workflow: planning, execution, debugging, code review, milestones, and more.

**Key commands:** `/gsd-new-project`, `/gsd-plan-phase`, `/gsd-execute-phase`, `/gsd-debug`, `/gsd-progress`

### Research
- `deep-research` — Multi-angle web research
- `academic-paper-review` — Paper review and analysis
- `systematic-literature-review` — Cross-paper synthesis
- `github-deep-research` — GitHub repo analysis
- `consulting-analysis` — Professional research reports
- `data-analysis` — Excel/CSV data exploration

### Design
- `design-taste-frontend` — UI/UX engineering
- `ui-ux-pro-max` — UI/UX design intelligence
- `imagegen-frontend-web` — Web design images
- `imagegen-frontend-mobile` — Mobile app images
- `redesign-existing-projects` — Upgrade existing apps

### AI
- `graphify` — Knowledge graph generation
- `notebooklm` — Google NotebookLM API
- `delegate-task` — OpenSpace autonomous worker
- `skill-discovery` — Search reusable skills

### Text
- `asd-ste100` — Simplified Technical English
- `tech-stack-selection-skill` — Technology decisions

## Requirements

- [opencode](https://opencode.ai) installed
- Node.js (for hooks)
- API keys for MCP servers (context7, parallel-search)

## License

MIT
