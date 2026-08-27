# Agent Adapters

This repository's source of truth is the Markdown in each skill directory. An adapter is the thin host-specific layer that loads a procedure and maps the host's capabilities to it.

## Portable interface

**Inputs**

- The user's request and any confirmed intent or commitments.
- The smallest relevant source excerpts, with source names and dates.
- Connector status for each requested source: `live`, `cached`, `unavailable`, `not connected`, or `inaccessible`.

**Outputs**

- The skill's stated Output Contract, with required fields preserved.
- Provenance or an uncertainty label for factual claims.
- A visible list of unavailable or missing connectors; never silently fill gaps.

**State handoff**

When one skill hands work to another, pass structured text containing the relevant outputs, intent/commitment status, timestamps, source labels, and missing fields. Do not promote suggestions into confirmed user intent.

**Human gates**

The host must pause for any approval or confirmation required by the skill. In particular, user-owned intent remains user-owned. Adapters must not send messages, edit records, or take external actions unless a separate, explicit workflow authorises and verifies that action.

**Connector abstraction**

A connector is any host capability that can provide a source such as a calendar, notes app, task manager, plan, or close record. The skill only needs labelled source material and connector status; it does not depend on a vendor API, CLI, model, or provider.

## Adapter responsibilities

An adapter must:

1. Load the selected `SKILL.md` as instructions without changing its contracts.
2. Gather only the sources relevant to the run and label their freshness and availability.
3. Supply user input and preserve confirmation boundaries.
4. Render the required output fields and uncertainty markers.
5. Preserve state handoffs when chaining skills.
6. Report unavailable connectors and partial results plainly.
7. Apply the host's safety and permission controls, with human approval at the skill's gates.

The adapter may differ by agent or installation. The procedure, contracts, and evidence standards do not.
