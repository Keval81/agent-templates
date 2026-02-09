# Agent Controller

Master orchestration agent for deploying, monitoring, and managing agent fleets.

## Capabilities

- **Spawn Agents** — Create new agent instances from templates
- **Monitor Health** — Check agent status and resource usage
- **Deploy Workflows** — Multi-agent task orchestration
- **Manage Lifecycle** — Start, stop, restart, destroy agents
- **Collect Metrics** — Token usage, response times, success rates

## Installation

```bash
# Clone the templates repo
cd ~/.openclaw/workspace/skills
git clone https://github.com/Keval81/agent-templates.git

# Controller is ready to use
```

## Usage

### Spawn a New Agent

```bash
# From SKILL.md trigger
spawn agent --template agent-council --name "brainstorm-council"
```

Or via script:
```bash
./scripts/spawn-agent.sh --template agent-orchestrator --task "analyze-competitors"
```

### Deploy a Multi-Agent Workflow

```bash
./scripts/deploy-workflow.sh --workflow research-pipeline --input "topic: AI trends"
```

### Monitor Fleet Status

```bash
./scripts/fleet-status.sh
```

Output:
```
AGENT                    STATUS    UPTIME    TOKENS    LAST_ACTIVE
research-agent-1         active    2h 15m    15,420    3m ago
council-brainstorm       active    45m       8,100     1m ago
memory-consolidator      idle      12h       45,200    2h ago
```

### Destroy an Agent

```bash
./scripts/destroy-agent.sh --name "research-agent-1" --confirm
```

## Workflows

Pre-built workflow templates in `config/workflows/`:

### research-pipeline.yaml
```yaml
name: "Research Pipeline"
agents:
  - role: researcher
    template: agent-orchestrator
    task: "Gather information on {input.topic}"
  
  - role: analyzer
    template: agent-doppelganger
    depends_on: [researcher]
    task: "Analyze findings from {researcher.output}"
  
  - role: writer
    template: agent-orchestrator
    depends_on: [analyzer]
    task: "Create report from {analyzer.output}"
```

### crisis-response.yaml
For urgent situations requiring parallel agents:
```yaml
name: "Crisis Response"
parallel: true
agents:
  - role: comms
    template: agent-doppelganger
    task: "Draft stakeholder communications"
  
  - role: analysis
    template: agent-council
    task: "Assess impact and options"
  
  - role: documentation
    template: agent-orchestrator
    task: "Create incident report"
```

## Configuration

### Global Settings

Edit `config/controller.yaml`:

```yaml
controller:
  max_concurrent_agents: 10
  default_timeout: 300
  
monitoring:
  enabled: true
  metrics_interval: 60
  
limits:
  max_tokens_per_agent: 100000
  max_cost_per_day: 10.00
  
alerts:
  webhook: "https://hooks.slack.com/..."
  on_error: true
  on_cost_threshold: true
```

### Agent Templates

Register templates in `config/templates.yaml`:

```yaml
templates:
  agent-council:
    path: "../agent-council"
    default_vars:
      max_agents: 5
      
  agent-orchestrator:
    path: "../agent-orchestrator"
    default_vars:
      max_sub_agents: 3
```

## Advanced Usage

### Auto-Scaling

Enable auto-scaling based on workload:

```bash
./scripts/auto-scale.sh --enable --min 1 --max 5 --metric queue_depth
```

### Scheduled Agents

Deploy agents on a schedule:

```bash
./scripts/schedule-agent.sh --template soul-guardian --cron "0 9 * * *" --name daily-check
```

### Agent Chains

Create persistent agent chains:

```bash
./scripts/create-chain.sh \
  --name "content-factory" \
  --agents "researcher,writer,editor,publisher"
```

## Monitoring Dashboard

Launch the local dashboard:

```bash
./scripts/dashboard.sh --port 8080
```

Access at http://localhost:8080 to see:
- Active agents
- Token usage graphs
- Recent deployments
- Error logs

## API

The controller exposes a simple API:

```bash
# Spawn agent
curl -X POST http://localhost:8080/api/spawn \
  -d '{"template":"agent-council","name":"test","task":"demo"}'

# Get status
curl http://localhost:8080/api/status

# Destroy agent
curl -X DELETE http://localhost:8080/api/agents/test
```

## Troubleshooting

### Agent Won't Spawn
- Check template path exists
- Verify `gh` CLI is authenticated
- Check disk space

### High Token Usage
- Review `limits` in config
- Enable cost alerts
- Check agent for infinite loops

### Failed Deployments
- Run with `--debug` flag
- Check logs in `logs/`
- Verify dependencies installed

## Security

- Controller uses isolated sessions for each agent
- API tokens never leave the controller
- File access restricted to workspace
- All actions logged for audit

---

For fleet management at scale, consider integrating with Kubernetes or Docker Swarm.
