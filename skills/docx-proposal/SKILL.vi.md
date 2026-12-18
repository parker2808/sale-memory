---
name: docx-proposal
---
What: how to ask Claude for a Word proposal from an approved Markdown draft and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [SKILL.md](SKILL.md)

**Khi nào:** đề xuất soạn bằng skill proposal-and-rfp đã được duyệt ở dạng Markdown và khách cần tài liệu Word hoặc PDF.

**Đầu vào:** bản Markdown đề xuất đã duyệt, mẫu đề xuất của công ty nếu có, và các con số đã duyệt.

**Cần nhờ Claude làm gì**

1. Đọc [../../rules/COMMON_RULES.vi.md](../../rules/COMMON_RULES.vi.md). Nhờ Claude đọc file đó nữa.
2. Đính kèm bản Markdown đã duyệt và nói: "Làm đề xuất Word từ nội dung này. Giữ mọi mục và cách viết như đã duyệt."
3. Đính kèm mẫu công ty nếu có, và nhờ Claude dùng trang bìa, tiêu đề, và chân trang của mẫu.
4. Nhờ thêm mục lục khi đề xuất dài, và thêm số trang.
5. Chỉ xin bản PDF sau khi file Word đã được duyệt.
6. Nhờ Claude liệt kê chỗ trống nó để lại, như tên, ngày, hoặc con số.

**Cách kiểm kết quả**

- Đủ sáu mục của đề xuất và đúng thứ tự.
- Giá khớp [../../company/PRODUCTS_AND_PRICING.vi.md](../../company/PRODUCTS_AND_PRICING.vi.md) hoặc con số đã duyệt nội bộ, và số mẫu ghi rõ chỉ là minh họa.
- Không còn chỗ trống, ghi chú, hoặc thay đổi được theo dõi.
- Ngắt trang, bảng, đầu trang và chân trang hiển thị đúng ở chế độ xem bản in.
- Bản PDF khớp file Word đã duyệt.

**Xong khi:** file Word khớp Markdown đã duyệt, không còn chỗ trống, và người duyệt đã chấp nhận trước khi khách nhận.
