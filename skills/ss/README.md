# /ss - iOS Simulator Screenshot

Capture a screenshot from the iOS Simulator and attach it to the conversation. Type `/ss`, ask Claude to take a screenshot, or just let it trigger automatically when a screenshot is needed — no permission prompts either way.

## Requirements

- macOS with Xcode installed
- iOS Simulator running
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI
- [img skill](../img/README.md) installed (for terminal display)

## Installation

### 1. Copy the skill files

```bash
mkdir -p ~/.claude/skills/ss/scripts
cp skills/ss/SKILL.md ~/.claude/skills/ss/SKILL.md
cp skills/ss/scripts/screenshot.sh ~/.claude/skills/ss/scripts/screenshot.sh
chmod +x ~/.claude/skills/ss/scripts/screenshot.sh
```

### 2. Add permissions to your settings

Open `~/.claude/settings.json` and merge these entries:

```json
{
  "permissions": {
    "allow": [
      "Bash(bash ~/.claude/skills/ss/scripts/screenshot.sh)",
      "Bash(bash ~/.claude/skills/img/scripts/show.sh *)",
      "Read(/tmp/claude-screenshots/*)"
    ],
    "additionalDirectories": [
      "/tmp/claude-screenshots"
    ]
  }
}
```

> If you already have existing entries in `allow` or `additionalDirectories`, just append the new values to the arrays.

## Usage

In any Claude Code session with an iOS Simulator running:

```
/ss
```

The screenshot is captured and attached to the conversation. You can then ask Claude to analyze the UI, find bugs, compare with a design, etc.

## How it works

1. `/ss` triggers the skill
2. A bash script runs `xcrun simctl io booted screenshot` to capture the screen
3. The screenshot is saved to `/tmp/claude-screenshots/latest.png`
4. The screenshot is displayed in the terminal via the [img skill](../img/README.md) so you can see it
5. Claude reads the image and attaches it to the conversation for analysis
