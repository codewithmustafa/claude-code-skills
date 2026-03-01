---
name: ss
description: Take a screenshot from iOS Simulator and attach it to the conversation
allowed-tools: Bash(bash ~/.claude/skills/ss/scripts/screenshot.sh), Bash(bash ~/.claude/skills/img/scripts/show.sh *), Read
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

2. Display the screenshot in the terminal so the user can see it:

```bash
bash ~/.claude/skills/img/scripts/show.sh /tmp/claude-screenshots/latest.png
```

3. Use the Read tool to read `/tmp/claude-screenshots/latest.png` so you can analyze it yourself.

4. Follow the user's instructions regarding the screenshot. If no specific instructions were provided, ask what they need help with.
