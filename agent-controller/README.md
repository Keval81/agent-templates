# Agent Controller

Master orchestration system for deploying, monitoring, and managing fleets of AI agents.

## Quick Start

```bash
# Spawn a new agent
./scripts/spawn-agent.sh --template agent-council --name my-council

# Check fleet status
./scripts/fleet-status.sh

# Destroy an agent
./scripts/destroy-agent.sh --name my-council --confirm
```

## Commands

| Command | Description |
|---------|-------------|
| `spawn-agent.sh` | Create new agent from template |
| `fleet-status.sh` | Show all running agents |
| `destroy-agent.sh` | Remove an agent |
| `deploy-workflow.sh` | Deploy multi-agent workflow |

## Configuration

Edit `config/controller.yaml` for global settings:
- Max concurrent agents
- Token limits
- Cost alerts
- Webhook notifications

## Workflows

Pre-built workflows in `config/workflows/`:
- `research-pipeline.yaml` — Sequential research chain
- `crisis-response.yaml` — Parallel emergency response

## Architecture

```
┌─────────────────┐
│ Agent Controller │
└────────┬────────┘
         │
    ┌────┴────┬────────┬──────────┐
    │         │        │          │
┌───▼───┐ ┌───▼───┐ ┌──▼───┐ ┌───▼────┐
│Agent 1│ │Agent 2│ │Agent3│ │Agent N │
└───────┘ └───────┘ └──────┘ └────────┘
```

---

Part of the [Agent Templates](https://github.com/Keval81/agent-templates) collection.
