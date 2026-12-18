What: Agent and maintainer rules for sale-memory.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

### VN

Đối tượng: nhân viên kinh doanh B2B phi kỹ thuật dùng repo này với Claude hoặc agent AI khác.

Luật làm việc: [rules/COMMON_RULES.md](rules/COMMON_RULES.md).

Cổng bắt buộc trước khi gộp là CI của pull request: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Hai việc chạy song song: `SALE_GATE_COVERAGE=1 sh scripts/check.sh` kiểm tra nội dung, và `sh tests/test-gate-coverage.sh` kiểm tra độ phủ của cổng. Cả hai phải đạt. `sh scripts/check.sh` vẫn chạy được trên máy để xem trước, và lệnh đó đã gồm phần độ phủ; lần chạy trên máy không thay CI.

Công cụ cần có: [docs/requirements.md](docs/requirements.md).

Cách agent làm việc: [docs/agent-work.md](docs/agent-work.md).

Tiết kiệm lượt chữ: [docs/token-habits.md](docs/token-habits.md).

**rules** — chính sách bán hàng và giới hạn nội dung; cập nhật khi chủ repo yêu cầu.

**company** — bối cảnh công ty và sản phẩm; chỉ thông tin đã được phép chia sẻ nội bộ.

**skills** — thủ tục cho agent (gate, docs, bí mật). Năm thư mục skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, và skills/save-to-github đã có.

**templates** — khung email và đề xuất; luôn chỉnh tay trước khi gửi.

**training** — onboarding cho nhân viên mới; không thay quy trình duyệt con người.

**connect-to-ai** — cách nối workspace với Claude hoặc agent khác; không chia sẻ token trong repo.

### EN

Audience: non-tech B2B sales staff using this repo with Claude or another AI agent.

Operating rules: [rules/COMMON_RULES.md](rules/COMMON_RULES.md).

The required gate before merge is the pull request CI: [.github/workflows/pr-gate.yml](.github/workflows/pr-gate.yml). Two jobs run in parallel: `SALE_GATE_COVERAGE=1 sh scripts/check.sh` checks the content, and `sh tests/test-gate-coverage.sh` checks the gate coverage. Both must pass. `sh scripts/check.sh` still runs on your machine as a preview, and that command already includes coverage; a local run does not replace CI.

Tools you need: [docs/requirements.md](docs/requirements.md).

How agents work: [docs/agent-work.md](docs/agent-work.md).

Saving tokens: [docs/token-habits.md](docs/token-habits.md).

**rules** — sales policy and content limits; update when the repo owner asks.

**company** — company and product context; internal-approved material only.

**skills** — agent procedures (gate, docs, secrets). The directories skills/account-research, skills/proposal-and-rfp, skills/pitch-deck, skills/follow-up-email, and skills/save-to-github are in the tree.

**templates** — email and proposal shells; always edit by hand before sending.

**training** — onboarding for new staff; does not replace human approval.

**connect-to-ai** — how to attach the workspace to Claude or another agent; never store tokens in the repo.
