# oki2a24-skills

Claude Code skills collection.

## Available Skills

### handover-prompt

別チャットに移っても作業を継続できる引き継ぎ用プロンプトを生成するスキル。要約ではなく情報漏れのない完全な再現を目的とする。

## Installation

```bash
# Install all skills
curl -fsSL https://raw.githubusercontent.com/oki2a24/oki2a24-skills/main/scripts/install.sh | bash

# Install a specific skill
curl -fsSL https://raw.githubusercontent.com/oki2a24/oki2a24-skills/main/scripts/install.sh | bash -s handover-prompt
```

## Structure

```
skills/
  handover-prompt/
    SKILL.md       # Skill definition
    EXAMPLE.md     # Example output
    RED-BASELINE.md # Baseline testing
scripts/
  install.sh       # Install script
```
