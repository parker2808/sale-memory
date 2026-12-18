What: the operating rules for sales staff and agents.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

English source: [COMMON_RULES.md](COMMON_RULES.md)

Đối tượng: nhân viên kinh doanh B2B phi kỹ thuật nói chung, không chỉ bán IT; Claude là AI chính; cùng mô hình áp dụng được cho mọi agent AI.

- Rule: Bí mật và liên hệ — Trigger: mọi lần lưu hoặc soạn trong repo. Action: KHÔNG BAO GIỜ đưa bí mật hoặc dữ liệu liên hệ cá nhân của khách vào repo. Exception: không có.
- Rule: Dữ liệu khách — Trigger: soạn giá, cam kết, hoặc hồ sơ khách. Action: KHÔNG BAO GIỜ bịa dữ liệu khách, giá, hoặc cam kết. Exception: không có.
- Rule: Nguồn khẳng định — Trigger: mọi khẳng định về sản phẩm, giá, hoặc khách. Action: PHẢI nêu tên một nguồn người đọc mở được. Exception: không có.
- Rule: Gửi cho khách — Trigger: trước khi khách nhận email, file, hoặc tin nhắn. Action: KHÔNG BAO GIỜ gửi cho khách nếu chưa có người duyệt. Exception: không có.
- Rule: Markdown và Office — Trigger: tạo hoặc cập nhật tài liệu. Action: Markdown PHẢI là nguồn chuẩn; file Office là đầu ra, chỉ văn xuôi. Exception: không có.
- Rule: Repo khách — Trigger: thiết lập hoặc sửa repo khách kế thừa base này. Action: KHÔNG BAO GIỜ nới lỏng quy tắc base; có thể siết chặt hơn. Exception: không có.
- Rule: Sao chép luật — Trigger: mở repo khách mới. Action: KHÔNG BAO GIỜ dán toàn bộ luật này vào repo khách; chỉ trỏ link tới base. Exception: không có.
