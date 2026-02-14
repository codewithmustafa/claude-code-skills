# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

A collection of custom Claude Code skills. Each skill lives under `skills/<name>/` and follows the Claude Code skill format: a `SKILL.md` with YAML frontmatter (name, description, allowed-tools, invocation settings), a `README.md` with usage/installation docs, and optional support scripts.

See the [skills table in README.md](README.md#skills) for the current list of available skills.

## Skill Structure

Each skill directory contains:
- `README.md` — User-facing docs: requirements, installation (file copy + `settings.json` permissions), usage, and how it works.
- `SKILL.md` — Skill definition with YAML frontmatter and agent instructions. Installed to `~/.claude/skills/<name>/SKILL.md`.
- `scripts/` — Supporting shell scripts referenced by `allowed-tools`. Installed to `~/.claude/skills/<name>/scripts/`.

## Adding a New Skill

1. Create `skills/<name>/SKILL.md` with required frontmatter (`name`, `description`, `allowed-tools`, `auto-invoke`, `user-invocable`).
2. Create `skills/<name>/README.md` with requirements, installation steps (file copy + permissions), and usage.
3. Add any scripts to `skills/<name>/scripts/` and reference them in `allowed-tools`.
4. Add a row to the skills table in the top-level `README.md`.
