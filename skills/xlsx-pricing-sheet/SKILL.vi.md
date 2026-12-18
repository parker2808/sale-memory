---
name: xlsx-pricing-sheet
---
What: how to ask Claude for an Excel pricing sheet from approved figures and check it.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [SKILL.md](SKILL.md)

**Khi nào:** khách xin giá ở dạng bảng tính, và bạn có con số đã duyệt để chia sẻ.

**Đầu vào:** bảng giá Markdown đã duyệt, [../../company/PRODUCTS_AND_PRICING.vi.md](../../company/PRODUCTS_AND_PRICING.vi.md) hoặc con số đã duyệt nội bộ, loại tiền, và số lượng khách đã hỏi.

**Cần nhờ Claude làm gì**

1. Đọc [../../rules/COMMON_RULES.vi.md](../../rules/COMMON_RULES.vi.md). Nhờ Claude đọc file đó nữa.
2. Đính kèm hoặc dán bảng giá đã duyệt và nói: "Làm bảng Excel từ các con số này. Không thêm giá, giảm giá, hoặc mục không có trong bảng."
3. Nhờ đặt tiêu đề cột rõ ràng, mỗi mục một dòng, và ghi loại tiền ở tiêu đề hoặc ghi chú.
4. Nhờ tổng dùng công thức bảng tính, để khi đổi số lượng thì tổng tự đổi.
5. Nhờ Claude ghi rõ số mẫu là minh họa.
6. Nhờ Claude liệt kê con số nào không tìm thấy trong nguồn đã duyệt.

**Cách kiểm kết quả**

- Mọi giá khớp nguồn đã duyệt; không có con số mới.
- Đổi một số lượng và xác nhận tổng tính lại.
- Loại tiền, đơn vị, và cách tính thuế khớp nguồn đã duyệt, hoặc bảng ghi rõ là chưa gồm.
- Giảm giá, điều khoản SLA, và giá tùy biến chỉ xuất hiện khi đã được duyệt nội bộ.
- Độ rộng cột hiện đủ mọi giá trị, không có chữ bị cắt.

**Xong khi:** bảng khớp con số đã duyệt, công thức chạy đúng, và người duyệt đã chấp nhận trước khi khách nhận.
