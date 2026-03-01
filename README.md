# Claude Code Skills

A collection of custom skills for [Claude Code](https://docs.anthropic.com/en/docs/claude-code). Each skill adds a new capability you can trigger with a `/command`, ask for in natural language, or let Claude invoke automatically when the context is right.

## Skills

| Skill | Command | Description | Install |
|-------|---------|-------------|---------|
| [ss](skills/ss) | `/ss` | Capture a screenshot from iOS Simulator and attach it to the conversation | [Guide](skills/ss/README.md#installation) |
| [img](skills/img) | `/img` | Display an image in the terminal using Chafa character art | [Guide](skills/img/README.md#installation) |

## Installation

Each skill has its own installation instructions in its directory. The general steps are:

### 1. Copy the skill files

```bash
# Example for the "ss" skill
mkdir -p ~/.claude/skills/ss/scripts
cp skills/ss/SKILL.md ~/.claude/skills/ss/SKILL.md
cp skills/ss/scripts/*.sh ~/.claude/skills/ss/scripts/
chmod +x ~/.claude/skills/ss/scripts/*.sh
```

### 2. Add permissions

Open `~/.claude/settings.json` and add the required permissions listed in the skill's README.

## Contributing

Want to add a new skill? Each skill follows this structure:

```
skills/<name>/
  README.md              # Usage, installation, and permissions
  SKILL.md               # Skill definition (YAML frontmatter + instructions)
  scripts/               # Supporting scripts (optional)
```

The `SKILL.md` frontmatter fields:

```yaml
---
name: skill-name
description: What the skill does
allowed-tools: Tools the skill can use without prompting
auto-invoke: true
user-invocable: true
---
```

## License

MIT
