# /img - Terminal Image Display

Display images directly in the terminal using [Chafa](https://github.com/hpjansson/chafa). Type `/img`, ask Claude to show an image, or let it trigger automatically when you need to see a visual — no permission prompts either way.

Chafa auto-detects the best rendering method for your terminal: iTerm2 inline images, Sixel, Kitty graphics protocol, or Unicode/ASCII fallback.

## Requirements

- [Chafa](https://github.com/hpjansson/chafa) (`brew install chafa`)
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI

## Installation

### 1. Copy the skill files

```bash
mkdir -p ~/.claude/skills/img/scripts
cp skills/img/SKILL.md ~/.claude/skills/img/SKILL.md
cp skills/img/scripts/show.sh ~/.claude/skills/img/scripts/show.sh
chmod +x ~/.claude/skills/img/scripts/show.sh
```

### 2. Add permissions to your settings

Open `~/.claude/settings.json` and merge these entries:

```json
{
  "permissions": {
    "allow": [
      "Bash(bash ~/.claude/skills/img/scripts/show.sh *)"
    ]
  }
}
```

> If you already have existing entries in `allow`, just append the new value to the array.

## Usage

In any Claude Code session:

```
/img path/to/image.png
```

Or ask naturally:

```
Show me the screenshot at /tmp/preview.png
```

## Supported Formats

PNG, JPEG, GIF, WebP, SVG, TIFF, BMP, and any other format supported by Chafa.

## How it works

1. `/img` triggers the skill (or Claude invokes it automatically)
2. The script detects terminal dimensions and adjusts the image size
3. Chafa renders the image directly in the terminal using the best available graphics protocol
4. Claude can still use the `Read` tool separately if it needs to analyze the image itself
