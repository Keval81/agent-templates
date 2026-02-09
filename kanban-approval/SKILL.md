# Kanban Approval

Telegram-based approval workflow for Kanban boards. Review and approve work items directly from Telegram with inline buttons.

## Features

- **Automatic Polling** — Detects items moved to "Review" column
- **Inline Buttons** — Approve, Request Changes, or Reject with one tap
- **Audit Trail** — All approvals logged with timestamp and decision
- **Status Updates** — Cards automatically move to appropriate columns
- **Batch Mode** — Review multiple items in one session

## Installation

1. Configure your Kanban integration in `config/kanban.yaml`
2. Set your Telegram user ID in config
3. Run setup to verify connection

## Usage

### Manual Approval Check

```bash
./scripts/poll-for-approval.sh
```

This will:
1. Query Kanban for items in "Review" status
2. Send Telegram message(s) with card details
3. Wait for your response via inline buttons

### Automated Polling

Add to HEARTBEAT.md or cron:
```bash
# Check for approvals every 30 minutes
*/30 * * * * cd ~/.openclaw/workspace/skills/kanban-approval && ./scripts/poll-for-approval.sh --silent
```

### Processing Responses

When you click a button in Telegram, the callback is processed automatically:

```bash
./scripts/process-approval.sh --card-id <id> --decision <approve|changes|reject> --note "optional note"
```

## Configuration

Edit `config/kanban.yaml`:

```yaml
kanban:
  provider: "notion"  # notion, trello, github, custom
  
  # Notion specific
  notion:
    database_id: "your-database-id"
    api_key: "${NOTION_API_KEY}"  # From env var
    
  # Column mappings
  columns:
    review: "In Review"
    approved: "Approved"
    changes: "Changes Requested"
    rejected: "Rejected"
    
  # Approval fields
  fields:
    approver: "Approver"
    approval_date: "Approval Date"
    approval_notes: "Approval Notes"

telegram:
  admin_user_id: 5484885047  # Your Telegram user ID
  
approval:
  # Require note for rejections
  require_note_for_reject: true
  
  # Auto-move cards on approval
  auto_move: true
  
  # Notify on approval completion
  notify_completion: true
```

## Telegram Message Format

When a card needs approval, you'll receive:

```
📋 REVIEW REQUIRED

<b>Card:</b> TOTS Mood Board v2
<b>Project:</b> Top of the Shops
<b>Phase:</b> Design
<b>Submitted by:</b> Sansan

<b>Description:</b>
Updated mood board with neon pink primary color and Top of the Pops inspired branding.

<b>Attachments:</b>
• mood-board-v2.png
• brand-guidelines.md

[✅ Approve] [📝 Changes] [❌ Reject]
```

Clicking a button immediately:
1. Records your decision
2. Updates the Kanban card
3. Moves card to appropriate column
4. Sends confirmation message

## Approval States

| Button | Result | Kanban Action |
|--------|--------|---------------|
| ✅ Approve | Card approved | Move to "Approved" column |
| 📝 Changes | Request changes | Move to "Changes Requested", add note |
| ❌ Reject | Card rejected | Move to "Rejected", add reason |

## Audit Log

All approvals logged to `logs/approvals.jsonl`:

```json
{
  "timestamp": "2026-02-09T21:55:00Z",
  "card_id": "abc123",
  "card_title": "TOTS Mood Board v2",
  "decision": "approved",
  "approver": "Keval",
  "notes": "Looks great, proceed to build"
}
```

## Advanced Usage

### Batch Approval

Review multiple cards at once:

```bash
./scripts/poll-for-approval.sh --batch --limit 5
```

### Approval with Notes

Add detailed feedback:

```bash
./scripts/process-approval.sh \
  --card-id abc123 \
  --decision changes \
  --note "Please adjust the color contrast and add mobile mockups"
```

### Skip Notification

For silent processing:

```bash
./scripts/poll-for-approval.sh --silent --auto-approve-if-no-changes
```

## Integration with Agent Workflow

Agents can trigger approval requests:

```bash
# Agent completes work, requests approval
./scripts/request-approval.sh \
  --card-id abc123 \
  --message "Ready for review: Competitor analysis complete"
```

## Troubleshooting

**No messages appearing:**
- Check `telegram.admin_user_id` matches your Telegram ID
- Verify Kanban API key is set
- Check items are in the "Review" column

**Buttons not working:**
- Ensure callback handler is running
- Check logs for errors

**Wrong columns:**
- Update `columns` mapping in config
- Column names must match exactly

## Security

- Only configured admin can approve
- All actions logged
- API keys stored in environment variables only
- No secrets committed to repo

---

Part of the [Agent Templates](https://github.com/Keval81/agent-templates) collection.
