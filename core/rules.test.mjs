// Xóa file này khi có lõi thật. Mỗi luật nghiệp vụ trong brief cần một test mang tên luật đó.
import test from "node:test"; import assert from "node:assert/strict"; import fs from "node:fs";
test("site.json có id hợp lệ", () => assert.match(JSON.parse(fs.readFileSync("site.json")).id, /^[a-z0-9-]+$/));
