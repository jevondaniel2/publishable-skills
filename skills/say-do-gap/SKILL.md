---
name: say-do-gap
description: Compare stated commitments with observable behaviour and evidence.
version: 0.1.0
author: Contributors
license: MIT
platforms: [linux, macos, windows]
metadata:
  tags: [accountability, evidence, commitments, review]
  related_skills: [daily-contract]
---

# Say-Do Gap Skill

Use this skill to compare what a person said they would do with what the available record shows. It states gaps plainly and preserves uncertainty; it does not coach, soothe, moralise, diagnose causes, or invent evidence.

## Agent compatibility

This is a host-neutral Markdown procedure. Ask the host agent to inspect connected sources, label each connector as available, missing, stale, or inaccessible, and report unavailable connectors. Do not assume a particular agent, model, provider, API, CLI, or records product.

## When to Use

- After a Daily Contract, plan, commitment, note, or close record exists.
- During a review of calendar, notes, tasks, and close records.
- Independently when the user supplies stated intent and behaviour evidence.
- Do not use it to infer character, motivation, or hidden causes.

## Prerequisites

- At least one stated-intent source and one observable-behaviour source, or an explicit declaration that one is missing.
- Generic connectors may include a Daily Contract, plans, notes, calendar, task manager, and evening close records.
- Honest source audit: no installed skill literally named `pattern-exposure` was found in the supplied source environment. Do not claim that skill was extracted or consulted.

## Procedure

1. Inventory sources and dates. Completion criterion: each source is listed as available, missing, stale, or inaccessible.
2. Extract stated commitments verbatim or with a traceable quote. Include intent status (confirmed, edited, suggested, or blank). Completion criterion: every commitment has provenance.
3. Extract observable behaviour only: completed task, calendar evidence, note evidence, close evidence, or absence of record. Completion criterion: observation is not treated as proof beyond the record.
4. Compare each commitment with behaviour. Classify `met`, `partly met`, `not evidenced`, `not done`, or `uncertain`; distinguish missing data from non-performance. Completion criterion: no missing record is silently classified as failure.
5. Report gaps plainly with evidence and confidence (`high`, `medium`, or `low`) and ask one question only if ambiguity changes the classification. Completion criterion: at most one question.

## Output Contract

For each item, output exactly these fields:

- **Stated commitment:** what was said, with status and source.
- **Observed behaviour:** what the records show.
- **Gap:** the plain comparison and classification.
- **Evidence:** dated sources and relevant absence of evidence.
- **Confidence:** high, medium, or low, with a short reason.

End with one question only when needed to resolve ambiguity. Otherwise end without a question. Do not add coaching or explanations of why the gap occurred.

## Independent-use Contract

When Daily Contract is unavailable, accept user-provided commitments, plans, or notes as stated intent. Ask for the smallest usable evidence set, label missing connectors, and still return the five required fields without pretending the comparison is complete.

## Handoff Contract

Daily Contract may hand off confirmed or edited intent plus its evening evidence capture. Preserve the intent status, timestamps, source labels, and missing fields. Say-Do Gap may read that handoff alongside calendar, notes, and tasks; it must not convert a machine suggestion into a commitment or treat an unfilled close as proof of non-performance.

## Pitfalls

- No `pattern-exposure` extraction occurred; say this plainly when relevant.
- “No record” is not the same as “did not happen.”
- A calendar block is evidence of scheduled time, not completed output.
- Do not infer causes from a gap.
- Keep confidence tied to evidence coverage, not rhetorical certainty.
- Never send messages, edit tasks, or alter external records.

## Verification

Check the source inventory, confirm the pattern-exposure limitation is not overstated, verify every item has all five output fields, ensure missing data is distinct from non-performance, ensure confidence is justified, and count zero or one ambiguity question.
