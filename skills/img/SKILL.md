---
name: img
description: Display an image in the terminal using Chafa
allowed-tools: Bash(bash ~/.claude/skills/img/scripts/show.sh *)
auto-invoke: true
user-invocable: true
---

# Terminal Image Display

Display an image in the terminal so the **user** can see it.

## Instructions

1. Determine the image file path from the user's request or the conversation context.

2. Run the display script:

```bash
bash ~/.claude/skills/img/scripts/show.sh <image-path>
```

3. If the user wants you to **analyze** the image yourself, use the `Read` tool instead — this skill only renders the image in the terminal for the user to see.
