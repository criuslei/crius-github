# Crius GitHub - Claude Code Configuration

## Installed Skills & Plugins

### Skills (installed to `~/.claude/skills/`)

| Skill | Source | Description |
|-------|--------|-------------|
| **frontend-design** | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | Create distinctive, production-grade frontend interfaces with high design quality |
| **docx** | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/docx) | Create, read, edit, and manipulate Word documents (.docx) |
| **xlsx** | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/xlsx) | Create, read, edit spreadsheet files (.xlsx, .xlsm, .csv, .tsv) |
| **pdf** | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/pdf) | PDF processing - read, create, merge, split, OCR, form filling |
| **pptx** | [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/pptx) | Create and edit PowerPoint presentations (.pptx) |
| **web-access** | [eze-is/web-access](https://github.com/eze-is/web-access) | Web access via WebSearch/WebFetch/curl/CDP browser automation |
| **claude-mem** | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | Persistent memory across sessions with AI-compressed observations |

### Setup Notes

- **web-access** requires Node.js 22+ and Chrome remote debugging enabled
- **claude-mem** is installed as a plugin at `~/.claude/plugins/marketplaces/thedotmack/plugin/`
- **docx/xlsx/pptx** skills include helper scripts in their `scripts/` directories
- **pdf** skill includes additional reference docs: `forms.md`, `reference.md`
