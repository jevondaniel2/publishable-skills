---
name: daily-contract
description: Build a gated daily brief from priorities, loops, and calendar edges.
version: 0.1.0
author: Contributors
license: MIT
platforms: [linux, macos, windows]
metadata:
  tags: [productivity, priorities, intent, calendar]
  related_skills: []
---

# Daily Contract Skill

Use this skill to make the day legible without pretending the machine knows the user's intent. It produces a concise morning contract and can capture an evening close as evidence; it does not fill in reflection or change external systems.

## Agent compatibility

This is a host-neutral Markdown procedure. Ask the host agent to inspect connected sources, label each connector as live, cached, unavailable, or not connected, and report unavailable connectors. Do not assume a particular agent, model, provider, API, CLI, or notes/calendar/task product.

## When to Use

- At the start of a working day, before execution begins.
- When priorities, open loops, and calendar constraints need one sharp view.
- At evening close, to record evidence for later review.
- Do not use it to auto-confirm intent, manufacture a score, or send notifications.

## Prerequisites

- At least one available source: priorities/plans, open loops, calendar, tasks, or notes.
- The user must write or explicitly confirm intent before the full brief is revealed.
- Generic connectors may include a calendar, notes app, task manager, and daily close record. State which are connected and which are absent.

## Procedure

1. Inspect available sources and record connector status. Completion criterion: each source is labelled live, cached, unavailable, or not connected.
2. Ask the user for one line of intent (what they will make true today), or ask them to confirm/edit a proposed line. Do not reveal the full synthesis yet. Completion criterion: intent is `confirmed`, `edited`, or `blank`.
3. After the response, synthesise current priorities, stale open loops, and calendar hard edges. Mark every machine inference **[UNCONFIRMED SUGGESTION]**. Completion criterion: each item has a source or is explicitly marked inferred.
4. Recommend exactly one must-win, separate from confirmed intent. Completion criterion: it is concrete, finishable or meaningfully advanceable, and labelled unconfirmed unless the user confirms it.
5. Present the brief directly: why today matters, must-win, hard edges, stale loops, and one threat to avoid. Completion criterion: no generic filler and no guilt language.
6. For evening close, ask for evidence only: what shipped or advanced, which blocks happened or changed, and notable evidence. Do not answer reflection questions on the user's behalf. Completion criterion: the close preserves raw user evidence and marks missing fields as missing.

## Output Contract

Morning output contains: `Intent status`, `Why today matters`, `Current priorities`, `Stale open loops`, `Calendar hard edges`, `Today's suggested must-win [UNCONFIRMED SUGGESTION]`, and `One threat`.

Evening output contains: `Evidence captured`, `Missing evidence`, and `Tomorrow carry-forward candidates`. It must not pre-answer reflection, assign blame, or silently rewrite history.

## Pitfalls

- If live retrieval fails, use a labelled cached snapshot; if no usable signal exists, say so and keep the recommendation explicitly generic and unconfirmed.
- A suggested intent is not confirmed intent. Never hide machine text in a user-owned field.
- Calendar entries are constraints, not proof that work happened.
- Stale means old or unrefreshed according to the source's available date; do not invent an age threshold.
- Never include private connector paths, account identifiers, or secrets in portable output.

## Verification

Check that the user supplied or confirmed intent before the full brief, all suggestions are visibly marked, every factual claim has a source or uncertainty label, exactly one must-win is suggested, and evening close contains evidence rather than invented reflection.
