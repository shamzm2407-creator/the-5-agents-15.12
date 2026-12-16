---
path: .claude/skills/gpt-image-gen/generate.sh
agent: "[[yuval]]"
kind: סקריפט
tags:
  - project-file
---

# `.claude/skills/gpt-image-gen/generate.sh`

**של מי:** [[yuval]] (גיבוי ל-Git Bash, Mac ו-Linux)

## מה הוא עושה

אותה פעולה כמו [[file-generate-ps1]], ב-bash: `generate.sh "<prompt>" <out.png> [size] [quality]`. שולח עם curl, ובונה ומפענח JSON עם jq, ואם jq חסר, עם Python. קורא את המפתח מהסביבה או מ-`.env` ומדפיס `OK:` או `ERROR:`.

## קשור ל

[[file-skill-gpt-image-gen]] · [[file-generate-ps1]] · [[file-env]]
