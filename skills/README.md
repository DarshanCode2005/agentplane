# Agent skills

Tracked skill definitions for Cursor (and similar) agents working in this repo.

| Skill | Purpose |
|-------|---------|
| [agentplane-new-agent](agentplane-new-agent/SKILL.md) | Scaffold a new agent on the AgentPlane control plane |

`.cursor/` is gitignored. To load a skill in Cursor locally, symlink or copy:

```bash
mkdir -p .cursor/skills
ln -s ../../skills/agentplane-new-agent .cursor/skills/agentplane-new-agent
```
