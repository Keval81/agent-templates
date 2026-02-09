# Agent Skeleton Template

A minimal, production-ready template for creating new OpenClaw agents.

## Quick Start

1. Copy this folder: `cp -r agent-skeleton my-new-agent`
2. Update `_meta.json` with your agent's details
3. Edit `SKILL.md` with your agent's purpose
4. Add your scripts to `scripts/`
5. Test locally, then push to your repo

## File Structure

```
my-agent/
├── SKILL.md              # Documentation (REQUIRED)
├── _meta.json            # Metadata for ClawHub
├── skill.json            # Skill configuration
├── README.md             # Public documentation
├── config/
│   └── default.yaml      # Default configuration
├── scripts/
│   ├── main.py          # Main entry point
│   └── setup.sh         # Setup script
└── references/
    └── specification.md  # Detailed spec
```

## Best Practices

### 1. SKILL.md Structure

```markdown
# Skill Name

## Description
Clear, one-line description of what this skill does.

## Installation
How to install prerequisites.

## Usage
Example commands and workflows.

## Configuration
Environment variables, config files, etc.

## Troubleshooting
Common issues and solutions.
```

### 2. Error Handling

All scripts should:
- Exit with non-zero on failure
- Print actionable error messages
- Log to stderr for errors

### 3. Security

- Never commit API keys
- Use environment variables for secrets
- Validate all inputs
- Sanitize file paths

### 4. Testing

Include a test script:
```bash
#!/bin/bash
set -e

echo "Testing skill..."
# Run validation checks
python3 scripts/test_main.py
echo "✓ All tests passed"
```

## Configuration Standards

Use this config structure:

```yaml
# config/default.yaml
skill:
  name: "my-agent"
  version: "1.0.0"
  
settings:
  log_level: "info"
  timeout_seconds: 300
  
integrations:
  # External service configs
  
security:
  require_auth: true
  allowed_paths:
    - "~/workspace"
```

## Publishing to ClawHub

1. Ensure `_meta.json` is valid
2. Test skill thoroughly
3. Tag a release: `git tag v1.0.0`
4. Push: `git push origin v1.0.0`
5. Submit to clawhub.com

## Example: Minimal Agent

See `examples/minimal-agent/` for a complete working example.

---

Need help? Join the community: https://discord.gg/clawd
