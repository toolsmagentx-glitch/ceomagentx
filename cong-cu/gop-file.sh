#!/usr/bin/env bash
# Gộp nhiều file thành một bản để chấm, khi đầu ra của việc là chính các file trong repo.
#   cong-cu/gop-file.sh viec/<việc>/ban-gop-2.md quy-trinh/*.md tieu-chuan/logic.md …
set -euo pipefail
ra="$1"; shift
{
  echo "<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->"
  for f in "$@"; do echo; echo "===== FILE: $f ====="; echo; cat "$f"; done
} > "$ra"
echo "Đã gộp $# file vào $ra"
