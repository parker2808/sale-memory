What: Tools needed to run the gate scripts on your machine.
Who: sale-memory maintainers.
Last updated: 18 Dec 2026.

### VN

Các lệnh cài dưới đây lấy từ trang chính thức ngày 18 Dec 2026; không có lệnh nào được chạy lại khi viết hướng dẫn này. Mỗi dòng cài ghi **not re-checked**. Windows chưa được chạy thử.

Thứ tự: `command -v` cho `sh`, `git`, và `gitleaks`; chỉ cài phần còn thiếu; rồi chạy `sh scripts/check.sh` nếu muốn xem trước trên máy. Nếu cổng in `secrets-gitleaks NOT-RUN`, `gitleaks` vẫn chưa có trên đường lệnh.

**sh** — `command -v sh`. Trên macOS và Linux đây là trình lệnh có sẵn của hệ thống; không thêm gói. Trên Windows, `sh` là trình lệnh trong Git Bash đi kèm Git for Windows từ https://git-scm.com/install/windows. Not re-checked.

**git** — `command -v git`. macOS: `brew install git` hoặc `xcode-select --install`. Not re-checked. Linux Debian hoặc Ubuntu: `apt-get install git`. Not re-checked. Linux bản phát hành khác: https://git-scm.com/install/linux. Not re-checked. Windows: tải từ https://git-scm.com/install/windows. Not re-checked.

**gitleaks** — `command -v gitleaks`. Trên macOS, nếu `command -v brew` thành công: `brew install gitleaks`. Not re-checked. Nếu `brew` không có trên macOS: giải nén `gitleaks_8.30.1_darwin_arm64.tar.gz` hoặc `gitleaks_8.30.1_darwin_x64.tar.gz` từ https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1. Linux: `gitleaks_8.30.1_linux_arm64.tar.gz` hoặc `gitleaks_8.30.1_linux_x64.tar.gz` từ cùng trang phát hành đó. Windows Git Bash: `gitleaks_8.30.1_windows_x64.zip` hoặc `gitleaks_8.30.1_windows_arm64.zip` từ cùng trang phát hành đó, rồi dùng `gitleaks.exe`. Not re-checked.

Giải nén, rồi chép chương trình vào một thư mục mà cửa sổ lệnh đã tìm. Chạy lại `command -v gitleaks`.

**Cổng** — cổng bắt buộc trước khi gộp là CI của pull request: [.github/workflows/pr-gate.yml](../.github/workflows/pr-gate.yml). CI tự cài `gitleaks` 8.30.1, nên các lệnh cài ở trên chỉ cần khi chạy trên máy. Trên máy, `sh scripts/check.sh` chạy đủ mọi bước, kể cả độ phủ.

### EN

Install lines below come from official pages on 18 Dec 2026; none was run while writing this guide. Each install line is marked **not re-checked**. Windows was not run.

Order: `command -v` for `sh`, `git`, and `gitleaks`; install only what is missing; then run `sh scripts/check.sh` if you want a local preview. If the gate prints `secrets-gitleaks NOT-RUN`, `gitleaks` is still not on the path.

**sh** — `command -v sh`. On macOS and Linux this is the system shell; do not add a package. On Windows, `sh` is the shell inside Git Bash bundled with Git for Windows from https://git-scm.com/install/windows. Not re-checked.

**git** — `command -v git`. macOS: `brew install git` or `xcode-select --install`. Not re-checked. Linux Debian or Ubuntu: `apt-get install git`. Not re-checked. Other Linux distributions: https://git-scm.com/install/linux. Not re-checked. Windows: download from https://git-scm.com/install/windows. Not re-checked.

**gitleaks** — `command -v gitleaks`. On macOS, if `command -v brew` succeeds: `brew install gitleaks`. Not re-checked. If `brew` is missing on macOS: unpack `gitleaks_8.30.1_darwin_arm64.tar.gz` or `gitleaks_8.30.1_darwin_x64.tar.gz` from https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1. Linux: `gitleaks_8.30.1_linux_arm64.tar.gz` or `gitleaks_8.30.1_linux_x64.tar.gz` from the same tag. Windows Git Bash: `gitleaks_8.30.1_windows_x64.zip` or `gitleaks_8.30.1_windows_arm64.zip` from the same tag, then use `gitleaks.exe`. Not re-checked.

Unpack it, then copy the program into a folder the terminal already searches. Run `command -v gitleaks` again.

**Gate** — the required gate before merge is the pull request CI: [.github/workflows/pr-gate.yml](../.github/workflows/pr-gate.yml). CI installs `gitleaks` 8.30.1 itself, so the install lines above are only needed for a local run. On your machine, `sh scripts/check.sh` runs every step, including coverage.
