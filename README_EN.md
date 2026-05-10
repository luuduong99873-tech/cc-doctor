# cc-doctor — One-Click Claude Code Recovery

> Claude Code crashed? Fear of losing all your configs? A 30-second full recovery for non-technical users.

---

## What is cc-doctor?

A lightweight Windows recovery script for Claude Code that:

- Uninstalls the broken Claude Code engine
- Installs the latest stable version
- **Preserves all your personal configurations** (settings.json, MCP configs, custom scripts, everything untouched)

Think of it as "factory reset your engine, keep all your data."

---

## Author

**Xia Junhu** — Entrepreneur, AI productivity advocate, and book-selling coach on WeChat Channels.

---

## Usage

### Quick Fix

Download this repo, double-click `cc-doctor-fix.bat` (English filename) or `一键修复ClaudeCode.bat` (Chinese filename). Both scripts are identical — pick the one that renders correctly in your terminal.

Alternatively, paste this into Claude Code:

> Open PowerShell as Administrator and run the `cc-doctor-fix.bat` script from this directory. Do not ask questions, just execute.

### Preemptive Backup

Before anything breaks, ask Claude Code:

> Make a timestamped backup of my entire Claude Code config directory and generate a recovery guide so I can restore everything even if all files are lost.

---

## Safety Guarantee

This script **never touches**:

- `~/.claude/settings.json`
- `~/.claude/scripts/`
- `~/.claude/mcp/`

It only runs standard `npm` global package operations. Every line is open-source and auditable.

---

## Community & Support

WeChat: xiajunhu002 — mention "CC防崩" when adding.

---

## License

MIT License © Xia Junhu
