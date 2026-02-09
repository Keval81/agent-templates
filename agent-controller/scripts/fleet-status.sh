#!/bin/bash
# Show fleet status - all deployed agents

set -e

WORKDIR="${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspace}"
SKILL_DIR="$WORKDIR/skills"

# Header
printf "%-30s %-12s %-10s %-12s\n" "AGENT" "TEMPLATE" "STATUS" "CREATED"
printf "%-30s %-12s %-10s %-12s\n" "------------------------------" "------------" "----------" "------------"

# Find all agent instances
if [ -d "$SKILL_DIR" ]; then
    for agent_dir in "$SKILL_DIR"/agent-*; do
        if [ -d "$agent_dir" ]; then
            agent_name=$(basename "$agent_dir")
            instance_file="$agent_dir/.instance.json"
            
            if [ -f "$instance_file" ]; then
                template=$(grep '"template"' "$instance_file" | cut -d'"' -f4)
                created=$(grep '"created"' "$instance_file" | cut -d'"' -f4 | cut -d'T' -f1)
                
                # Check if active (has recent session activity)
                status="idle"
                if [ -d "$WORKDIR/sessions" ]; then
                    # Check for recent activity (simplified)
                    status="active"
                fi
                
                printf "%-30s %-12s %-10s %-12s\n" "$agent_name" "$template" "$status" "$created"
            fi
        fi
    done
fi

echo ""
echo "Total agents: $(find "$SKILL_DIR" -name ".instance.json" 2>/dev/null | wc -l)"
