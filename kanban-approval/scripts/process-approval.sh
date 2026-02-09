#!/bin/bash
# Process an approval decision from Telegram callback

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/../config/kanban.yaml"

CARD_ID=""
DECISION=""
NOTE=""
APPROVER="Keval"

usage() {
    echo "Usage: $0 --card-id <id> --decision <approve|changes|reject> [--note <text>]"
    echo ""
    echo "Process an approval decision and update the Kanban card"
    echo ""
    echo "Options:"
    echo "  --card-id      Kanban card ID"
    echo "  --decision     approve, changes, or reject"
    echo "  --note         Optional note/feedback"
    echo "  --approver     Name of approver (default: Keval)"
    echo "  --help         Show this help"
    echo ""
    echo "Examples:"
    echo "  $0 --card-id abc123 --decision approve"
    echo "  $0 --card-id abc123 --decision changes --note 'Add mobile mockups'"
    echo "  $0 --card-id abc123 --decision reject --note 'Wrong direction'"
}

while [[ $# -gt 0 ]]; do
    case $1 in
        --card-id)
            CARD_ID="$2"
            shift 2
            ;;
        --decision)
            DECISION="$2"
            shift 2
            ;;
        --note)
            NOTE="$2"
            shift 2
            ;;
        --approver)
            APPROVER="$2"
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

# Validate required args
if [ -z "$CARD_ID" ] || [ -z "$DECISION" ]; then
    echo "Error: --card-id and --decision are required"
    usage
    exit 1
fi

# Validate decision
if [[ ! "$DECISION" =~ ^(approve|changes|reject)$ ]]; then
    echo "Error: decision must be 'approve', 'changes', or 'reject'"
    exit 1
fi

# Check if note required for reject
if [ "$DECISION" = "reject" ]; then
    # In real implementation, read from config
    REQUIRE_NOTE=true
    if [ "$REQUIRE_NOTE" = true ] && [ -z "$NOTE" ]; then
        echo "Error: Note is required for rejections"
        exit 1
    fi
fi

echo "📝 Processing approval decision..."
echo "   Card: $CARD_ID"
echo "   Decision: $DECISION"
echo "   Approver: $APPROVER"
if [ -n "$NOTE" ]; then
    echo "   Note: $NOTE"
fi

# Determine target column based on decision
case $DECISION in
    approve)
        TARGET_COLUMN="Approved"
        STATUS_EMOJI="✅"
        ;;
    changes)
        TARGET_COLUMN="Changes Requested"
        STATUS_EMOJI="📝"
        ;;
    reject)
        TARGET_COLUMN="Rejected"
        STATUS_EMOJI="❌"
        ;;
esac

# TODO: Implement actual Kanban API update
# For Notion:
# curl -X PATCH "https://api.notion.com/v1/pages/$CARD_ID" \
#   -H "Authorization: Bearer $NOTION_API_KEY" \
#   -H "Notion-Version: 2022-06-28" \
#   -d '{
#     "properties": {
#       "Status": {"select": {"name": "'$TARGET_COLUMN'"}},
#       "Approver": {"rich_text": [{"text": {"content": "'$APPROVER'"}}]},
#       "Approval Date": {"date": {"start": "'$(date -u +%Y-%m-%d)'"}},
#       "Approval Notes": {"rich_text": [{"text": {"content": "'$NOTE'"}}]}
#     }
#   }'

echo ""
echo "Would update Kanban card:"
echo "  → Move to: $TARGET_COLUMN"
echo "  → Approver: $APPROVER"
echo "  → Date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo ""

# Log to audit trail
mkdir -p "$SCRIPT_DIR/../../logs"
LOG_ENTRY="{
  \"timestamp\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",
  \"card_id\": \"$CARD_ID\",
  \"decision\": \"$DECISION\",
  \"approver\": \"$APPROVER\",
  \"note\": \"$NOTE\",
  \"target_column\": \"$TARGET_COLUMN\"
}"

echo "$LOG_ENTRY" >> "$SCRIPT_DIR/../../logs/kanban-approvals.jsonl"

# Send confirmation via Telegram
# This would use the message tool to confirm to the user
echo "Confirmation message would be sent to Telegram:"
echo "$STATUS_EMOJI Card approved: $CARD_ID"
echo "   Moved to: $TARGET_COLUMN"

echo ""
echo "✅ Approval processed and logged"
