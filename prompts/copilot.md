# Prompt cho Copilot: phần lõi của {{name}}

Đọc `AGENTS.md`, `docs/brief.md` và `contract/` trong repo này rồi làm phần lõi trong `core/`.

**Mục tiêu đợt này, không làm hơn:** {{slice}}

**Ngôn ngữ:** {{lang}}. **Cách chạy:** {{be}}.
**Kiến trúc:** {{arch}}.
**Mô hình dữ liệu:** {{model}}, lưu ở {{db}}.

Luật nghiệp vụ, mỗi luật liên quan tới lát cắt này cần ít nhất một test đúng và một test cố tình vi phạm:
{{rules}}

Thứ tự làm:
1. Tạo nhánh `core/lat-cat-1`.
2. Nếu `contract/` chưa có hợp đồng, đề xuất một bản ngắn nhất rồi DỪNG để tôi duyệt.
3. Viết test cho luật nghiệp vụ trước, chạy và thấy chúng đỏ.
4. Viết lõi cho test xanh. Lõi không được gọi giao diện, mạng hay đồng hồ hệ thống trực tiếp.
5. Nối `make setup`, `make check`, `make build`. Khai báo phiên bản ngôn ngữ trong `mise.toml`.
6. Mở PR. Mô tả gồm: đã làm gì, kết quả test dán nguyên văn, chỗ chưa chắc.

Tôi đang học {{lang}}, nên cuối PR thêm mục "Đáng học": 3 đặc điểm của ngôn ngữ bạn đã dùng, chỉ đúng file và dòng, và nếu viết bằng JavaScript thì khác thế nào.

Không sửa `web/`. Không nói test đã qua nếu chưa chạy.
