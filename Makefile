# CI chỉ gọi bốn lệnh này. Bên trong dùng ngôn ngữ gì là tùy trang.
.PHONY: setup check build clean
setup:   ## cài thư viện
	@echo "Chưa có thư viện nào"
check:   ## lint và test
	node --test "core/**/*.test.mjs"
build: clean  ## xuất trang tĩnh vào dist/
	mkdir -p dist && cp -R web/. dist/
clean:
	rm -rf dist
