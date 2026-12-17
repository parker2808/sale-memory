What: Agent and maintainer rules for sale-memory.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

### VN

Đối tượng: nhân viên kinh doanh B2B phi kỹ thuật dùng repo này với Claude hoặc agent AI khác.

**Cấm (cho đến khi có rules/COMMON_RULES.md):** không đưa bí mật vào repo; không lưu dữ liệu liên hệ cá nhân của khách; không gửi bất kỳ thứ gì cho khách nếu chưa có người duyệt.

Chạy `sh scripts/check.sh` trước commit hoặc handoff.

**rules** — chính sách bán hàng và giới hạn nội dung; cập nhật khi chủ repo yêu cầu.

**company** — bối cảnh công ty và sản phẩm; chỉ thông tin đã được phép chia sẻ nội bộ.

**skills** — thủ tục cho agent (gate, docs, bí mật); thư mục skills có thể chưa có trong tree.

**templates** — khung email và đề xuất; luôn chỉnh tay trước khi gửi.

**training** — onboarding cho nhân viên mới; không thay quy trình duyệt con người.

**connect-to-ai** — cách nối workspace với Claude hoặc agent khác; không chia sẻ token trong repo.

### EN

Audience: non-tech B2B sales staff using this repo with Claude or another AI agent.

**Forbidden (until rules/COMMON_RULES.md exists):** no secrets in the repo; no personal contact data of clients; never send anything to a client without human approval.

Run `sh scripts/check.sh` before commit or handoff.

**rules** — sales policy and content limits; update when the repo owner asks.

**company** — company and product context; internal-approved material only.

**skills** — agent procedures (gate, docs, secrets); the skills folder may be absent from the tree.

**templates** — email and proposal shells; always edit by hand before sending.

**training** — onboarding for new staff; does not replace human approval.

**connect-to-ai** — how to attach the workspace to Claude or another agent; never store tokens in the repo.