# Prompt cho Copilot: phần lõi của {{name}}

Bạn viết phần lõi. Antigravity làm giao diện trong cùng repo, có thể đang chạy song song. Claude sẽ review PR.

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
Đọc `AGENTS.md`, `docs/brief.md`, `contract/` rồi viết lõi trong `core/`.

**Mục tiêu đợt này, không làm hơn:** {{slice}}

**Ngôn ngữ:** {{lang}}. **Cách chạy:** {{be}}.
**Kiến trúc:** {{arch}}.
**Mô hình dữ liệu:** {{model}}. Database ({{db}}) chưa làm ở đợt này; lõi giữ dữ liệu trong bộ nhớ.

Luật nghiệp vụ, mỗi luật liên quan tới lát cắt này cần ít nhất một test đúng và một test cố tình vi phạm:
{{rules}}

1. Tạo nhánh `core/lat-cat-1` từ `main`.
2. Có `contract/core.d.ts` thì làm đúng theo nó. Thấy hợp đồng sai hoặc thiếu thì ghi vào mô tả PR, không tự sửa. Chưa có thì đề xuất bản ngắn nhất rồi DỪNG chờ tôi duyệt.
3. Trước khi viết nhiều, làm thử một hàm nhỏ nhất đi hết đường: {{lang}} → `dist/core.js` → gọi được trong trình duyệt. Không thông trong một buổi thì DỪNG, báo vướng ở đâu, không lặng lẽ đổi sang ngôn ngữ khác.
4. Viết test luật nghiệp vụ, chạy và thấy đỏ. Rồi viết lõi cho xanh. Lõi không gọi giao diện, mạng hay đồng hồ hệ thống.
5. Nối `make setup`, `make check`, `make build`: chỉ thêm phần lõi, giữ nguyên bước chép `web/`. Khai báo phiên bản trong `mise.toml`.
6. Commit nhỏ, mỗi commit một ý. `git push -u origin core/lat-cat-1`, rồi `gh pr create --base main` kèm mô tả: đã làm gì, kết quả test dán nguyên văn, chỗ chưa chắc.
7. Chạy `gh pr checks --watch`. Đỏ thì đọc `gh run view --log-failed` và sửa. Đỏ quá 3 lần thì dừng, tóm tắt cho tôi.

Tôi đang học {{lang}}, nên cuối PR thêm mục "Đáng học": 3 đặc điểm của ngôn ngữ bạn đã dùng, chỉ đúng file và dòng, và viết bằng JavaScript thì khác thế nào.

Không sửa `web/`. Không nói test đã qua nếu chưa chạy.
