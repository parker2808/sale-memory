What: Factual snapshot of the sale-memory repository.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md)

- Repo nội dung công khai; không có package.json.
- Cổng bắt buộc là CI trên pull request: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Hai việc chạy song song: kiểm tra nội dung bằng `SALE_GATE_COVERAGE=1 sh scripts/check.sh`, và kiểm tra độ phủ bằng `sh tests/test-gate-coverage.sh`.
- `sh scripts/check.sh` vẫn chạy được trên máy và đã gồm phần độ phủ.
- Base tham chiếu: `338df91cc53d0a6a4730826b177baaf704208502`.
- README.md, AGENTS.md, PROJECT_CONTEXT.md, docs/LESSONS.md, docs/agent-work.md, docs/token-habits.md, docs/connect-to-ai.md, docs/requirements.md, rules/STYLE_GUIDE.md, rules/COMMON_RULES.md, rules/NEW_CLIENT.md, archive/README.md, company/PROFILE.md, company/PRODUCTS_AND_PRICING.md, skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, skills/save-to-github, skills/meeting-prep, skills/outreach-email, skills/discovery-notes, skills/stakeholder-map, skills/objection-handling, skills/presales-qualification, skills/crm-notes, skills/competitive-research, skills/market-research, skills/rfp-compliance-matrix, skills/slide-design, skills/markdown-to-office, skills/docx-proposal và skills/xlsx-pricing-sheet có trong tree.
- templates/client-repo/README.md, templates/office/DELIVERABLE_SPECS.md, training/00-overview-and-mindset.md đến training/07-appendix-glossary-and-cheatsheet.md, và docs/index.html có trong tree.
