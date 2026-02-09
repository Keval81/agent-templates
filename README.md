# 🤖 Agent Templates

A collection of OpenClaw skills for building autonomous, self-improving AI agents.

## Quick Start

These skills can be installed via [ClawHub](https://clawhub.com) or manually copied to your OpenClaw workspace:

```bash
cd ~/.openclaw/workspace/skills
git clone https://github.com/Keval81/agent-templates.git
```

## Templates Included

| Skill | Description | Use Case |
|-------|-------------|----------|
| **agent-council** | Multi-agent council system with Discord integration | Brainstorming, architecture review, complex decisions |
| **agent-doppelganger** | Policy-bounded communication delegate | Handle emails, messages with identity fidelity |
| **agent-memory-ultimatexq** | Human-like memory system with sleep consolidation | Long-term memory, context persistence |
| **agent-orchestrator** | Meta-agent for task decomposition and sub-agent spawning | Complex multi-step tasks |
| **soul-guardian** | Drift detection and workspace integrity protection | Security, file monitoring, unauthorized change alerts |

## Usage

Each skill contains its own `SKILL.md` with detailed usage instructions. Example:

```bash
# Read a skill's documentation
cat agent-orchestrator/SKILL.md

# Install via ClawHub (if published)
clawhub install agent-orchestrator
```

## Creating Your Own

See `SKILL.md` in any template for the structure. Key components:
- `SKILL.md` — Usage documentation
- `scripts/` — Executable scripts
- `config/` — Configuration templates

## License

MIT — Use, modify, and share freely.

---

Built with OpenClaw. Join the community: [discord.gg/clawd](https://discord.gg/clawd)
