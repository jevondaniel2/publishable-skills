# Publishable Skills

Two standalone, runtime-neutral Markdown procedures for evidence-led daily execution:

- **Daily Contract** — build a gated morning brief and capture an evening close.
- **Say-Do Gap** — compare stated commitments with observable behaviour.

The skills are plain Markdown procedures. They have no model, provider, or connector dependency. A host agent supplies context, invokes the procedure, and reports what sources or connectors are unavailable. Each skill can be used independently.

## Portable interface

See [AGENT-ADAPTERS.md](AGENT-ADAPTERS.md) for the small adapter contract covering inputs, outputs, state handoff, human gates, and connector abstraction.

## Using the skills

Copy a skill directory into the Markdown-skill location supported by your agent, or provide its `SKILL.md` as system/developer context. Keep the skill's instructions intact and pass in only the source material needed for the run.

Examples of adapter approaches (exact commands and discovery rules vary by installation):

- **Claude Code:** place a skill in a project or user skill directory, or distribute this repository through a Claude plugin marketplace as an optional packaging route. The plugin manifest is not the source of truth; the Markdown files are.
- **Codex:** place the procedure in the repository's `AGENTS.md`/skills conventions, or use the equivalent local skill-loading mechanism available to the Codex installation.
- **Hermes:** install or copy the skill into the user-local Markdown skill directory, or use the equivalent skill-loading mechanism available to the Hermes installation.
- **Other agents:** provide the relevant `SKILL.md` as system/developer context and map the host's connected sources to the procedure's generic connector names.

The procedures do not send messages, edit external systems, or assume a particular calendar, notes app, or task manager.

## Validation

```sh
sh validate-skills.sh
```

## Scope

This repository currently contains Daily Contract and Say-Do Gap only. A third concept is intentionally out of scope.
