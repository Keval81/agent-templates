# Kanban Approval System

Telegram-integrated approval workflow for Kanban boards.

## Quick Start

```bash
# Check for items needing approval
./scripts/poll-for-approval.sh

# Process an approval (called automatically from Telegram buttons)
./scripts/process-approval.sh --card-id abc123 --decision approve
```

## Setup

1. **Configure Kanban connection:**
   ```bash
   # Edit config/kanban.yaml with your:
   # - Notion/Trello API key
   # - Database/board ID
   # - Column names
   ```

2. **Set environment variable:**
   ```bash
   export NOTION_API_KEY="secret_xxx"
   ```

3. **Test connection:**
   ```bash
   ./scripts/poll-for-approval.sh
   ```

## How It Works

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Kanban     │────▶│   Sansan    │────▶│  Telegram   │
│  (Review)   │     │  (polling)  │     │  (notify)   │
└─────────────┘     └─────────────┘     └──────┬──────┘
                                                │
                       ┌────────────────────────┘
                       │ Click button
                       ▼
              ┌─────────────────┐
              │ Process Approval │
              │ Update Kanban   │
              │ Log to audit    │
              └─────────────────┘
```

## Workflow

1. Card moved to "In Review" column
2. Polling script detects it
3. Telegram message sent with inline buttons
4. You click ✅, 📝, or ❌
5. Card updated and moved automatically
6. Confirmation sent back to Telegram

## Configuration

See `config/kanban.yaml` for:
- Kanban provider (Notion/Trello/etc)
- Column mappings
- Telegram settings
- Approval rules

## Audit Log

All decisions logged to `../../logs/kanban-approvals.jsonl`:

```json
{"timestamp": "2026-02-09T21:55:00Z", "card_id": "abc123", "decision": "approved", "approver": "Keval"}
```

---

Part of the [Agent Templates](https://github.com/Keval81/agent-templates) collection.
