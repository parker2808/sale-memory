---
name: markdown-to-office
---
What: how to ask Claude to turn an approved Markdown draft into an Office file and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [SKILL.md](SKILL.md)

**Khi nào:** một bản Markdown đã duyệt cần thành file Word, PowerPoint, Excel, hoặc PDF. Với tài liệu đề xuất dùng docx-proposal, với bảng giá dùng xlsx-pricing-sheet.

**Đầu vào:** file Markdown đã duyệt, loại file đầu ra, và mẫu công ty nếu có.

**Cần nhờ Claude làm gì**

1. Đọc [../../rules/COMMON_RULES.vi.md](../../rules/COMMON_RULES.vi.md) và [../../templates/office/DELIVERABLE_SPECS.vi.md](../../templates/office/DELIVERABLE_SPECS.vi.md).
2. Đính kèm hoặc dán bản Markdown đã duyệt và nói bạn cần loại file nào.
3. Nói: "Giữ Markdown làm nguồn. Không thêm, bớt, hoặc viết lại nội dung. Giữ tiêu đề, danh sách, và bảng theo đúng thứ tự."
4. Đính kèm mẫu công ty nếu có.
5. Nhờ Claude liệt kê phần nào không chuyển được.

**Cách kiểm kết quả**

- Mở file và so với Markdown từng mục.
- Tiêu đề, danh sách, bảng, và con số khớp nội dung đã duyệt.
- Bảng đầy đủ, và không có chữ bị cắt.
- File mở được trong ứng dụng hoặc trình xem Office mà khách sẽ dùng.

Nếu có chỗ khác và Markdown sai, sửa Markdown trước, rồi nhờ Claude làm lại file.

**Xong khi:** file Office khớp Markdown đã duyệt, và người duyệt đã chấp nhận trước khi khách nhận.
