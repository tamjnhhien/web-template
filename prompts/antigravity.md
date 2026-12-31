# Prompt cho Antigravity: giao diện của {{name}}

Bạn làm giao diện. Copilot viết lõi trong cùng repo, có thể đang chạy song song. Claude sẽ review PR.

## Bước 0: vào đúng repo
Bạn được chạy lệnh `git`, `gh` và sửa file trực tiếp trong repo này. Repo: `tamjnhhien/{{repo}}`, thư mục `~/projects/{{repo}}`.

1. Chạy `gh auth status --hostname github.com`. Tài khoản đang dùng phải là `tamjnhhien`. Nếu là tài khoản khác hoặc chưa đăng nhập thì DỪNG và báo tôi, không tự đăng nhập.
2. Chạy `gh repo view tamjnhhien/{{repo}}`.
   - **Đã có:** `git clone` nếu máy chưa có thư mục, còn có rồi thì `git switch main && git pull --ff-only`. Có thay đổi chưa commit thì DỪNG và hỏi tôi.
   - **Chưa có** (đúng lỗi "Could not resolve to a Repository", không phải lỗi mạng): tạo như sau.
     ```bash
     mkdir -p ~/projects && cd ~/projects
     for r in web-ci web-template; do [ -d $r ] && git -C $r pull --ff-only || git clone https://github.com/tamjnhhien/$r; done
     python3 web-ci/tools/identity.py new {{id}} {{repo}}
     cd {{repo}} && git init -b main
     git config user.name "tamjnhhien"
     git config user.email "$(gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"')"
     git add . && git commit -m "Khởi tạo {{name}}"
     gh repo create tamjnhhien/{{repo}} --public
     git remote add origin https://github.com/tamjnhhien/{{repo}}.git && git push -u origin main
     gh api -X POST repos/tamjnhhien/{{repo}}/pages -f build_type=workflow   # bật Pages một lần
     gh workflow run site.yml && sleep 8                                     # lần push đầu có thể đỏ ở deploy vì Pages chưa bật
     gh run watch "$(gh run list --event workflow_dispatch --limit 1 --json databaseId --jq '.[0].databaseId')" --exit-status
     ```
3. Trong mọi bản clone, đặt `user.name` và `user.email` như trên cho riêng repo này trước khi commit.
4. Không đụng tới repo khác, không đổi cài đặt repo, không xóa nhánh, không `push --force`, không tự merge.

## Việc cần làm
Đọc `AGENTS.md`, `docs/brief.md`, `contract/`, `docs/design/` rồi làm giao diện trong `web/`.

**Mục tiêu đợt này, không làm hơn:** {{slice}}

**Người dùng mở trang ra là làm được ngay:** {{act}}.
**Tính năng chữ ký:** {{sig}}. Mẫu đã có thì làm luôn; chưa có thì chừa chỗ.

## Thiết kế
Có `docs/design/mau.html` thì đó là chuẩn: mở nó trong trình duyệt, bấm hết, đọc `docs/design/README.md`. Dựng lại bằng {{fe}}, giữ ý chính và những điều "Phải giữ", rồi làm tốt hơn ở phần "Được làm tốt hơn".
Chưa có mẫu thì vẽ 2 phác thảo khác hẳn nhau, chụp ảnh, rồi DỪNG để tôi chọn.

- Ẩn dụ: {{meta}}. Che hết chữ vẫn phải đoán ra.
- Bố cục: {{layout}}.
- Điều hướng: {{nav}}.
- Font: {{font}}, nạp đủ bộ chữ tiếng Việt.
- Màu nền, chữ, chính, nhấn: {{colors}}. Chỉ thêm sắc độ của chúng và các màu đã có trong mẫu. Chữ thường đạt tương phản 4,5:1.
- Chuyển động: {{motion}}. Tắt khi máy bật giảm chuyển động.

Tham khảo: {{refs}}. Mở từng trang, ghi vào `docs/ux-notes.md` hai điều học được và một điều họ làm dở. Học cách giải quyết, không chép logo, ảnh, chữ hay bố cục nguyên mẫu.

**Cấm:** {{ban}}

1. Tạo nhánh `ui/lat-cat-1` từ `main`. Nên dùng worktree riêng nếu Copilot đang chạy trên cùng máy.
2. Gọi lõi qua đúng một file `web/src/core-client`. Lõi chưa merge thì file này trả dữ liệu giả đúng theo `contract/core.d.ts`; giao diện phải ghi rõ "dữ liệu giả" cho tới khi nối lõi thật.
3. Nối `make setup`, `make check`, `make build`: chỉ thêm phần giao diện, giữ nguyên phần `core/`.
4. Tự mở trình duyệt ở 360px và 1360px, bấm hết các thao tác, so với ảnh trong `docs/design/`, sửa lỗi console. Dùng được bằng bàn phím.
5. Commit nhỏ. `git push -u origin ui/lat-cat-1`, rồi `gh pr create --base main` kèm ảnh chụp hai kích thước (để trong `docs/shots/`) và danh sách chỗ khác mẫu, vì sao khác.
6. Chạy `gh pr checks --watch`. Đỏ thì đọc `gh run view --log-failed` và sửa. Đỏ quá 3 lần thì dừng, tóm tắt cho tôi.

Không sửa `core/`.
