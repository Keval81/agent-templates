#!/bin/bash
# Bootstrap a new agent from the skeleton template

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_NAME="$1"

if [ -z "$AGENT_NAME" ]; then
    echo "Usage: ./bootstrap-agent.sh <agent-name>"
    echo "Example: ./bootstrap-agent.sh my-awesome-agent"
    exit 1
fi

# Validate agent name
if [[ ! "$AGENT_NAME" =~ ^[a-z0-9-]+$ ]]; then
    echo "Error: Agent name must be lowercase alphanumeric with hyphens only"
    exit 1
fi

TARGET_DIR="$SCRIPT_DIR/../$AGENT_NAME"

if [ -d "$TARGET_DIR" ]; then
    echo "Error: Directory already exists: $TARGET_DIR"
    exit 1
fi

echo "🚀 Creating new agent: $AGENT_NAME"

# Copy skeleton
cp -r "$SCRIPT_DIR/../agent-skeleton" "$TARGET_DIR"

# Remove template-specific files
rm -f "$TARGET_DIR/.clawhub/origin.json" 2>/dev/null || true

# Update _meta.json
sed -i.bak "s/agent-skeleton/$AGENT_NAME/g" "$TARGET_DIR/_meta.json"
sed -i.bak "s/Your Name/Auto-generated/g" "$TARGET_DIR/_meta.json"
rm -f "$TARGET_DIR/_meta.json.bak"

# Update SKILL.md title
sed -i.bak "s/# Agent Skeleton Template/# $AGENT_NAME/g" "$TARGET_DIR/SKILL.md"
sed -i.bak "s/my-new-agent/$AGENT_NAME/g" "$TARGET_DIR/SKILL.md"
rm -f "$TARGET_DIR/SKILL.md.bak"

# Create gitkeep for empty directories
touch "$TARGET_DIR/references/.gitkeep"

echo ""
echo "✅ Agent created at: $TARGET_DIR"
echo ""
echo "Next steps:"
echo "  1. cd $TARGET_DIR"
echo "  2. Edit SKILL.md with your agent's purpose"
echo "  3. Add your scripts to scripts/"
echo "  4. Update _meta.json with your details"
echo "  5. Test: ./scripts/test.sh"
echo ""
