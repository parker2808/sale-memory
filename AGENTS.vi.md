What: Agent and maintainer rules for sale-memory.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [AGENTS.md](AGENTS.md)

Đối tượng: nhân viên kinh doanh B2B phi kỹ thuật dùng repo này với Claude hoặc agent AI khác.

Luật làm việc: [rules/COMMON_RULES.vi.md](rules/COMMON_RULES.vi.md).

Cổng bắt buộc trước khi gộp là CI của pull request: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Hai việc chạy song song: `SALE_GATE_COVERAGE=1 sh scripts/check.sh` kiểm tra nội dung, và `sh tests/test-gate-coverage.sh` kiểm tra độ phủ của cổng. Cả hai phải đạt. `sh scripts/check.sh` vẫn chạy được trên máy để xem trước, và lệnh đó đã gồm phần độ phủ; lần chạy trên máy không thay CI.

Công cụ cần có: [docs/requirements.vi.md](docs/requirements.vi.md).

Cách agent làm việc: [docs/agent-work.vi.md](docs/agent-work.vi.md).

Tiết kiệm lượt chữ: [docs/token-habits.vi.md](docs/token-habits.vi.md).

**rules** — chính sách bán hàng và giới hạn nội dung; cập nhật khi chủ repo yêu cầu.

**company** — bối cảnh công ty và sản phẩm; chỉ thông tin đã được phép chia sẻ nội bộ.

**skills** — thủ tục cho agent (gate, docs, bí mật). Mười chín thư mục skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, skills/save-to-github, skills/meeting-prep, skills/outreach-email, skills/discovery-notes, skills/stakeholder-map, skills/objection-handling, skills/presales-qualification, skills/crm-notes, skills/competitive-research, skills/market-research, skills/rfp-compliance-matrix, skills/slide-design, skills/markdown-to-office, skills/docx-proposal, và skills/xlsx-pricing-sheet đã có.

**templates** — khung email và đề xuất; luôn chỉnh tay trước khi gửi.

**training** — onboarding cho nhân viên mới; không thay quy trình duyệt con người.

**connect-to-ai** — cách nối workspace với Claude hoặc agent khác; không chia sẻ token trong repo.
