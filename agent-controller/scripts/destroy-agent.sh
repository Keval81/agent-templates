#!/bin/bash
# Destroy an agent instance

set -e

NAME=""
CONFIRM=false
WORKDIR="${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspace}"

usage() {
    echo "Usage: $0 --name <agent-name> [--confirm]"
    echo ""
    echo "Destroys an agent instance (removes its directory)"
    echo ""
    echo "Options:"
    echo "  --name       Name of the agent to destroy"
    echo "  --confirm    Skip confirmation prompt"
    echo "  --workdir    OpenClaw workspace path"
}

while [[ $# -gt 0 ]]; do
    case $1 in
        --name)
            NAME="$2"
            shift 2
            ;;
        --confirm)
            CONFIRM=true
            shift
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

if [ -z "$NAME" ]; then
    echo "Error: --name is required"
    usage
    exit 1
fi

AGENT_DIR="$WORKDIR/skills/$NAME"

if [ ! -d "$AGENT_DIR" ]; then
    echo "Error: Agent not found: $NAME"
    exit 1
fi

if [ ! -f "$AGENT_DIR/.instance.json" ]; then
    echo "Error: $NAME is not a spawned agent instance (missing .instance.json)"
    echo "Use with caution - this may be a template!"
    exit 1
fi

if [ "$CONFIRM" = false ]; then
    echo "⚠️  You are about to destroy agent: $NAME"
    echo "   Location: $AGENT_DIR"
    echo ""
    read -p "Type 'destroy' to confirm: " confirm
    if [ "$confirm" != "destroy" ]; then
        echo "Cancelled."
        exit 0
    fi
fi

echo "🗑️  Destroying agent: $NAME"

# Log destruction
mkdir -p "$WORKDIR/logs"
echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) | DESTROY | $NAME" >> "$WORKDIR/logs/agent-controller.log"

# Remove agent directory
rm -rf "$AGENT_DIR"

echo "✅ Agent destroyed: $NAME"
