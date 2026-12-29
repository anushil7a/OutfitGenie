---
name: project-status
description: Maintain the short STATUS.md handoff in projects with a managed Recent commits section. Use when starting or finishing work, changing focus, completing a milestone, or discovering a blocker.
---

# Project status

Read STATUS.md and the repository's contributor instructions before work. Reconcile the current focus with the requested change and existing work. Preserve concurrent edits.

When a milestone, next action or blocker changes, update STATUS.md in the same change. Before handing off, compare the summary to the actual diff and checks.

- Keep one sentence under `## Working on now`. Name the concrete current action or blocker. If nothing remains, say so.
- Under `## Progress`, use `- [x]` for verified outcomes and `- [ ]` for open actions. Keep roughly 4–8 high-level items. Combine related results without dropping major completed capabilities. Preserve unfinished work.
- Keep the summary under 1,400 characters when practical. Move technical details and evidence to the existing project handoff, changelog or a linked detailed note. Preserve links and the generated `## Recent commits` section.
- Do not infer completion from a commit alone. Distinguish planned, implemented, tested and deployed. Keep titles short and safe for the repository's audience. Exclude personal data, credentials, customer details, internal URLs and logs.
- Check the Markdown headings and links and report anything still unverified. Never push or publish without authorization.
