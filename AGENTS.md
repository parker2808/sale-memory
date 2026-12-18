What: Agent and maintainer rules for sale-memory.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

Vietnamese reference: [AGENTS.vi.md](AGENTS.vi.md)

Audience: non-tech B2B sales staff using this repo with Claude or another AI agent.

Operating rules: [rules/COMMON_RULES.md](rules/COMMON_RULES.md).

The required gate before merge is the pull request CI: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Two jobs run in parallel: `SALE_GATE_COVERAGE=1 sh scripts/check.sh` checks the content, and `sh tests/test-gate-coverage.sh` checks the gate coverage. Both must pass. `sh scripts/check.sh` still runs on your machine as a preview, and that command already includes coverage; a local run does not replace CI.

Tools you need: [docs/requirements.md](docs/requirements.md).

How agents work: [docs/agent-work.md](docs/agent-work.md).

Saving tokens: [docs/token-habits.md](docs/token-habits.md).

**rules** — sales policy and content limits; update when the repo owner asks.

**company** — company and product context; internal-approved material only.

**skills** — agent procedures (gate, docs, secrets). The directories skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, skills/save-to-github, skills/meeting-prep, skills/outreach-email, skills/discovery-notes, skills/stakeholder-map, skills/objection-handling, skills/presales-qualification, skills/crm-notes, skills/competitive-research, skills/market-research, skills/rfp-compliance-matrix, skills/slide-design, skills/markdown-to-office, skills/docx-proposal, and skills/xlsx-pricing-sheet are in the tree.

**templates** — email and proposal shells; always edit by hand before sending.

**training** — onboarding for new staff; does not replace human approval.

**connect-to-ai** — how to attach the workspace to Claude or another agent; never store tokens in the repo.
