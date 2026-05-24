#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"
BASE_URL="https://raw.githubusercontent.com/oki2a24/oki2a24-skills/main"

# Usage
usage() {
    echo "Usage: $0 [skill-name]"
    echo ""
    echo "Available skills:"
    echo "  handover-prompt  - Generate handover prompts for cross-session continuity"
    echo ""
    echo "Install all skills: $0"
    echo "Install specific:   $0 handover-prompt"
    exit 1
}

if [ $# -ge 1 ] && [[ "$1" == -h || "$1" == --help ]]; then
    usage
fi

# Ensure skills directory exists
mkdir -p "$SKILLS_DIR"

# Download skill from GitHub
install_skill() {
    local skill_name="$1"
    local skill_dir="$SKILLS_DIR/$skill_name"

    echo "Installing $skill_name..."

    # Download SKILL.md
    local skill_url="$BASE_URL/skills/$skill_name/SKILL.md"
    if ! curl -fsSL "$skill_url" -o "$skill_dir/SKILL.md"; then
        echo "Error: Failed to download $skill_name/SKILL.md"
        echo "Available skills: handover-prompt"
        exit 1
    fi

    # Download optional files
    curl -fsSL "$BASE_URL/skills/$skill_name/EXAMPLE.md" -o "$skill_dir/EXAMPLE.md" 2>/dev/null || true
    curl -fsSL "$BASE_URL/skills/$skill_name/RED-BASELINE.md" -o "$skill_dir/RED-BASELINE.md" 2>/dev/null || true
    curl -fsSL "$BASE_URL/skills/$skill_name/README.md" -o "$skill_dir/README.md" 2>/dev/null || true

    echo "Installed to $skill_dir"
}

if [ $# -eq 0 ]; then
    # Install all available skills
    for skill in handover-prompt; do
        install_skill "$skill"
    done
else
    for skill in "$@"; do
        install_skill "$skill"
    done
fi
