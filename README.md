# 🤖 Agent Templates

A collection of OpenClaw skills for building autonomous, self-improving AI agents.

## Quick Start

These skills can be installed via [ClawHub](https://clawhub.com) or manually copied to your OpenClaw workspace:

```bash
cd ~/.openclaw/workspace/skills
git clone https://github.com/Keval81/agent-templates.git
```

## Templates Included

### 🎯 Core Agents

| Skill | Description | Use Case |
|-------|-------------|----------|
| **agent-council** | Multi-agent council system with Discord integration | Brainstorming, architecture review, complex decisions |
| **agent-doppelganger** | Policy-bounded communication delegate | Handle emails, messages with identity fidelity |
| **agent-memory-ultimatexq** | Human-like memory system with sleep consolidation | Long-term memory, context persistence |
| **agent-orchestrator** | Meta-agent for task decomposition and sub-agent spawning | Complex multi-step tasks |
| **soul-guardian** | Drift detection and workspace integrity protection | Security, file monitoring, unauthorized change alerts |

### 🛠️ Infrastructure

| Tool | Description | Use Case |
|------|-------------|----------|
| **agent-controller** | Master orchestration for agent fleets | Deploy, monitor, manage multiple agents |
| **agent-skeleton** | Production-ready template for new agents | Rapid agent development |
| **kanban-approval** | Telegram-based Kanban approval workflow | Review and approve cards via inline buttons |

## Quick Commands

### Spawn a New Agent
```bash
cd agent-controller
./scripts/spawn-agent.sh --template agent-council --name my-council
```

### Check Fleet Status
```bash
./scripts/fleet-status.sh
```

### Create Agent from Skeleton
```bash
cd agent-skeleton
./scripts/bootstrap-agent.sh my-new-agent
```

### Approve Kanban Cards
```bash
cd kanban-approval
./scripts/poll-for-approval.sh
# Or automated via heartbeat/cron
```

## Usage

Each skill contains its own `SKILL.md` with detailed usage instructions:

```bash
# Read documentation
cat agent-orchestrator/SKILL.md

# Install via ClawHub (if published)
clawhub install agent-orchestrator
```

## Creating Your Own Agent

### Option 1: Use the Skeleton (Recommended)

```bash
cd agent-skeleton
./scripts/bootstrap-agent.sh my-awesome-agent
cd ../my-awesome-agent
# Edit SKILL.md, add your scripts, test
```

### Option 2: Manual Creation

See `agent-skeleton/SKILL.md` for the structure. Key components:
- `SKILL.md` — Usage documentation (REQUIRED)
- `_meta.json` — Metadata for ClawHub
- `scripts/` — Executable scripts
- `config/` — Configuration templates

## Architecture

```
┌─────────────────────────────────────┐
│         Agent Controller            │
│  (Fleet management & orchestration) │
└──────────────┬──────────────────────┘
               │
    ┌──────────┼──────────┬──────────┐
    │          │          │          │
┌───▼───┐ ┌───▼───┐ ┌───▼───┐ ┌───▼───┐
│Council│ │Memory │ │Orche- │ │Guard  │
│       │ │System │ │strator│ │       │
└───────┘ └───────┘ └───────┘ └───────┘
    │          │          │          │
    └──────────┴──────────┴──────────┘
               │
          ┌────┴────┐
          │ Skeleton │  ← Template for new agents
          └─────────┘
```

## Workflows

The controller includes pre-built workflows:

- **research-pipeline** — Sequential research → analysis → report
- **crisis-response** — Parallel emergency response agents

Deploy a workflow:
```bash
./scripts/deploy-workflow.sh --workflow research-pipeline --input "topic:AI trends"
```

## Best Practices

1. **Start with skeleton** — Use `agent-skeleton` for consistent structure
2. **Use controller** — Manage agents via `agent-controller` for visibility
3. **Document everything** — Every skill needs a clear `SKILL.md`
4. **Security first** — Never commit secrets, use environment variables
5. **Test before publish** — Run validation scripts before pushing

## Roadmap

- [ ] Agent monitoring dashboard
- [ ] Auto-scaling based on workload
- [ ] CI/CD for agent testing
- [ ] Docker containerization
- [ ] Kubernetes operator

## Contributing

1. Fork the repo
2. Create your agent from `agent-skeleton`
3. Test thoroughly
4. Submit PR with description

## License

MIT — Use, modify, and share freely.

---

Built with OpenClaw. Join the community: [discord.gg/clawd](https://discord.gg/clawd)
