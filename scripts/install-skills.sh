#!/usr/bin/env bash
# Install Claude Code skills and plugins
# Usage: bash scripts/install-skills.sh

set -euo pipefail

SKILLS_DIR="${HOME}/.claude/skills"
PLUGINS_DIR="${HOME}/.claude/plugins/marketplaces"

echo "Installing Claude Code skills..."

# 1. Anthropics official skills (frontend-design, docx, xlsx, pdf, pptx)
echo ">> Cloning anthropics/skills..."
TMPDIR=$(mktemp -d)
git clone --depth 1 --sparse https://github.com/anthropics/skills.git "$TMPDIR/anthropics-skills"
cd "$TMPDIR/anthropics-skills"
git sparse-checkout set skills/frontend-design skills/docx skills/xlsx skills/pdf skills/pptx

for skill in frontend-design docx xlsx pdf pptx; do
  rm -rf "$SKILLS_DIR/$skill"
  cp -r "$TMPDIR/anthropics-skills/skills/$skill" "$SKILLS_DIR/$skill"
  echo "   Installed: $skill"
done

# 2. Web Access skill
echo ">> Installing web-access..."
rm -rf "$SKILLS_DIR/web-access"
git clone --depth 1 https://github.com/eze-is/web-access.git "$SKILLS_DIR/web-access"
echo "   Installed: web-access"

# 3. Claude-Mem plugin
echo ">> Installing claude-mem..."
TMPDIR_MEM=$(mktemp -d)
git clone --depth 1 https://github.com/thedotmack/claude-mem.git "$TMPDIR_MEM/claude-mem"
mkdir -p "$PLUGINS_DIR/thedotmack"
rm -rf "$PLUGINS_DIR/thedotmack/plugin"
cp -r "$TMPDIR_MEM/claude-mem/plugin" "$PLUGINS_DIR/thedotmack/plugin"
echo "   Installed: claude-mem"

# Cleanup
rm -rf "$TMPDIR" "$TMPDIR_MEM"

echo ""
echo "All skills installed successfully!"
echo "Skills: frontend-design, docx, xlsx, pdf, pptx, web-access"
echo "Plugins: claude-mem"
