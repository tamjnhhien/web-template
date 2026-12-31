# Prompt cho Antigravity: giao diện của {{name}}

Đọc `AGENTS.md`, `docs/brief.md` và `contract/` trong repo này rồi làm giao diện trong `web/`.

**Mục tiêu đợt này, không làm hơn:** {{slice}}

**Người dùng mở trang ra là làm được ngay:** {{act}}.
**Tính năng chữ ký, sau này sẽ làm, nên chừa chỗ:** {{sig}}

## Thiết kế, theo đúng
- Ẩn dụ: {{meta}}. Người lạ nhìn ảnh chụp che hết chữ vẫn phải đoán ra ẩn dụ này.
- Bố cục: {{layout}}.
- Điều hướng: {{nav}}.
- Font: {{font}}, nạp đủ bộ chữ tiếng Việt.
- Màu nền, chữ, chính, nhấn: {{colors}}. Chỉ thêm sắc độ của bốn màu này. Chữ thường phải đạt tương phản 4,5:1.
- Chuyển động: {{motion}}. Tắt khi máy bật giảm chuyển động.
- Công nghệ: {{fe}}.

## Tham khảo
{{refs}}. Mở từng trang, ghi vào `docs/ux-notes.md` hai điều học được và một điều họ làm dở. Học cách giải quyết, không chép logo, ảnh, chữ hay bố cục nguyên mẫu.

## Cấm
{{ban}}

## Thứ tự làm
1. Tạo nhánh `ui/lat-cat-1`.
2. Vẽ 2 phác thảo khác hẳn nhau cho màn hình đầu, chụp ảnh, rồi DỪNG để tôi chọn.
3. Làm bản được chọn. Lõi chưa xong thì dùng dữ liệu giả đúng theo `contract/`.
4. Mở bằng trình duyệt ở 360px và 1280px, tự bấm hết các thao tác, sửa lỗi console.
5. Mở PR kèm ảnh chụp hai kích thước và danh sách chỗ chưa xong.

Không sửa `core/`.
