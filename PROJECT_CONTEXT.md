What: Factual snapshot of the sale-memory repository.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

Vietnamese reference: [PROJECT_CONTEXT.vi.md](PROJECT_CONTEXT.vi.md)

- Public content repository; no package.json.
- The required gate is CI on pull requests: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Two jobs run in parallel: content checks with `SALE_GATE_COVERAGE=1 sh scripts/check.sh`, and gate coverage with `sh tests/test-gate-coverage.sh`.
- `sh scripts/check.sh` still runs locally and already includes coverage.
- Reference base: `338df91cc53d0a6a4730826b177baaf704208502`.
- README.md, AGENTS.md, PROJECT_CONTEXT.md, docs/LESSONS.md, docs/agent-work.md, docs/token-habits.md, docs/connect-to-ai.md, docs/requirements.md, rules/STYLE_GUIDE.md, rules/COMMON_RULES.md, rules/NEW_CLIENT.md, archive/README.md, company/PROFILE.md, company/PRODUCTS_AND_PRICING.md, skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, skills/save-to-github, skills/meeting-prep, skills/outreach-email, skills/discovery-notes, skills/stakeholder-map, skills/objection-handling, skills/presales-qualification, skills/crm-notes, skills/competitive-research, skills/market-research, skills/rfp-compliance-matrix, skills/slide-design, skills/markdown-to-office, skills/docx-proposal, and skills/xlsx-pricing-sheet are in the tree.
- templates/client-repo/README.md, templates/office/DELIVERABLE_SPECS.md, training/00-overview-and-mindset.md through training/07-appendix-glossary-and-cheatsheet.md, and docs/index.html are in the tree.
