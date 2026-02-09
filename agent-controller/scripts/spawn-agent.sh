#!/bin/bash
# Spawn a new agent from a template

set -e

TEMPLATE=""
NAME=""
TASK=""
WORKDIR="${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspace}"

usage() {
    echo "Usage: $0 --template <template> --name <name> [--task <task>]"
    echo ""
    echo "Options:"
    echo "  --template   Agent template to use (e.g., agent-council)"
    echo "  --name       Unique name for this agent instance"
    echo "  --task       Initial task to assign (optional)"
    echo "  --workdir    OpenClaw workspace path (default: ~/.openclaw/workspace)"
    echo ""
    echo "Examples:"
    echo "  $0 --template agent-council --name brainstorm-session"
    echo "  $0 --template agent-orchestrator --name research --task 'analyze market'"
}

while [[ $# -gt 0 ]]; do
    case $1 in
        --template)
            TEMPLATE="$2"
            shift 2
            ;;
        --name)
            NAME="$2"
            shift 2
            ;;
        --task)
            TASK="$2"
            shift 2
            ;;
        --workdir)
            WORKDIR="$2"
            shift 2
            ;;
        --help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            usage
            exit 1
            ;;
    esac
done

if [ -z "$TEMPLATE" ] || [ -z "$NAME" ]; then
    echo "Error: --template and --name are required"
    usage
    exit 1
fi

SKILL_DIR="$WORKDIR/skills"
TEMPLATE_DIR="$SKILL_DIR/$TEMPLATE"
AGENT_DIR="$SKILL_DIR/$NAME"

if [ ! -d "$TEMPLATE_DIR" ]; then
    echo "Error: Template not found: $TEMPLATE"
    echo "Available templates:"
    ls -1 "$SKILL_DIR" | grep -E "^agent-" | sed 's/^/  - /'
    exit 1
fi

if [ -d "$AGENT_DIR" ]; then
    echo "Error: Agent already exists: $NAME"
    exit 1
fi

echo "🚀 Spawning agent: $NAME"
echo "   Template: $TEMPLATE"
echo "   Location: $AGENT_DIR"

# Copy template
cp -r "$TEMPLATE_DIR" "$AGENT_DIR"

# Update metadata
if [ -f "$AGENT_DIR/_meta.json" ]; then
    sed -i.bak "s/\"name\": \"$TEMPLATE\"/\"name\": \"$NAME\"/g" "$AGENT_DIR/_meta.json"
    rm -f "$AGENT_DIR/_meta.json.bak"
fi

# Update SKILL.md title
if [ -f "$AGENT_DIR/SKILL.md" ]; then
    sed -i.bak "s/^# $TEMPLATE/# $NAME/g" "$AGENT_DIR/SKILL.md"
    rm -f "$AGENT_DIR/SKILL.md.bak"
fi

# Create instance marker
echo "{
  \"template\": \"$TEMPLATE\",
  \"created\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",
  \"task\": \"${TASK:-none}\"
}" > "$AGENT_DIR/.instance.json"

# Log spawn event
mkdir -p "$WORKDIR/logs"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) | SPAWN | $NAME | $TEMPLATE | ${TASK:-none}" >> "$WORKDIR/logs/agent-controller.log"

echo ""
echo "✅ Agent spawned successfully!"
echo ""
echo "Next steps:"
if [ -n "$TASK" ]; then
    echo "  1. Task assigned: $TASK"
fi
echo "  1. Review: $AGENT_DIR/SKILL.md"
echo "  2. Configure: $AGENT_DIR/config/"
echo "  3. Activate via OpenClaw session"
echo ""
