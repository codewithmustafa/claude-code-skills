---
name: ss
description: Take a screenshot from iOS Simulator and attach it to the conversation
allowed-tools: Bash(bash ~/.claude/skills/ss/scripts/screenshot.sh), Read
auto-invoke: true
user-invocable: true
---

# iOS Simulator Screenshot

Capture a screenshot from the currently running iOS Simulator.

## Instructions

1. Run the screenshot script:

```bash
bash ~/.claude/skills/ss/scripts/screenshot.sh
```

2. Use the Read tool to read `/tmp/claude-screenshots/latest.png`.

3. Follow the user's instructions regarding the screenshot. If no specific instructions were provided, ask what they need help with.
