# Luật cho mọi AI làm việc trong repo này

1. Đọc `docs/brief.md` trước. Brief thắng mọi thói quen của bạn.
2. Mỗi lúc chỉ một AI làm trong repo này, lo cả `core/` lẫn `web/`. `contract/` chỉ đổi bằng PR riêng.
3. Làm trên nhánh `lat-cat-N`, commit và push sau mỗi bước, mở PR, không push thẳng `main`.
4. Chỉ làm "Lát cắt đầu tiên" cho tới khi nó được nghiệm thu.
5. Có `docs/design/` thì mẫu trong đó là chuẩn giao diện. Có `contract/core.d.ts` thì đó là hợp đồng đã duyệt.
6. `make setup`, `make check`, `make build` phải chạy được; bản web xuất ra `dist/`.
7. Trang nằm dưới `/ten-repo/`, nên mọi đường dẫn phải là đường dẫn tương đối.
8. Khóa localStorage, IndexedDB và OPFS phải bắt đầu bằng id trong `site.json`, vì các trang cùng một origin.
9. Không để khóa API, mật khẩu hay dữ liệu người thật trong repo. Dữ liệu ngoài phải ghi nguồn và giấy phép vào `docs/sources.md`.
10. Đang học nên code phải đọc được: hàm khó có một câu chú thích vì sao, không chú thích nó làm gì.

## Chống trùng
- Không dùng shadcn/ui, Tailwind mặc định, lucide, bảng điều khiển có hàng thẻ số, sidebar trái, Ctrl+K, nút +1, trừ khi brief yêu cầu.
- Không đổi công nghệ trong brief sang Next.js, Prisma hay React cho tiện. Vướng thì dừng lại và nói rõ vướng ở đâu.
- Màn hình đầu tiên phải là hành động đầu tiên ghi trong brief, không phải trang giới thiệu.
