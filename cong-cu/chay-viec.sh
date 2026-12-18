#!/usr/bin/env bash
# Chạy bước 3 (làm) và bước 4 (chấm mù) của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc>
#   AI="claude codex gemini" cong-cu/chay-viec.sh lam viec/...
#
# Cần: thư mục việc có de-bai.md. Các AI chạy song song, mỗi AI trong một bản sao tạm
# của repo không có thư mục viec/, nên không thấy bản của nhau.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
BUOC="${1:-}"
VIEC="${2:-}"
AI_LIST="${AI:-claude codex}"

loi() { echo "Lỗi: $*" >&2; exit 1; }

[ "$BUOC" = "lam" ] || [ "$BUOC" = "cham" ] || loi "bước phải là lam hoặc cham. Xem đầu file."
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
for ai in $AI_LIST; do
  command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"
done

NHAT_KY="$VIEC/nhat-ky"
mkdir -p "$NHAT_KY"

# Bản sao tạm của repo cho một AI. $2 = "day-du" (làm) hoặc "tieu-chuan" (chấm).
tao_ban_sao() {
  local dich; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  if [ "$2" = "day-du" ]; then
    (cd "$GOC" && tar --exclude=./.git --exclude=./viec -cf - .) | (cd "$dich" && tar -xf -)
  else
    cp "$GOC/AGENTS.md" "$dich/"
    cp -R "$GOC/tieu-chuan" "$GOC/mau" "$dich/"
  fi
  echo "$dich"
}

# goi_ai <ai> <thư mục chạy> <file đề cho AI> <file kết quả>
goi_ai() {
  local ai="$1" noi="$2" de="$3" ra="$4" log="$NHAT_KY/$(basename "$4" .md).log"
  local noi_dung; noi_dung="$(cat "$de")"
  (
    cd "$noi"
    case "$ai" in
      claude) claude -p "$noi_dung" < /dev/null > "$ra" 2> "$log" ;;
      codex)  codex exec --skip-git-repo-check --ephemeral --sandbox read-only -o "$ra" "$noi_dung" < /dev/null > "$log" 2>&1 ;;
      gemini) gemini -p "$noi_dung" < /dev/null > "$ra" 2> "$log" ;;
      *) echo "Chưa biết cách gọi $ai" > "$log"; exit 1 ;;
    esac
  ) || { echo "  ✗ $ai lỗi, xem $log" >&2; return 1; }
  [ -s "$ra" ] || { echo "  ✗ $ai không trả về gì, xem $log" >&2; return 1; }
  echo "  ✓ $ai xong"
}

buoc_lam() {
  local tam="$VIEC/.tam"; mkdir -p "$tam" "$VIEC/ban-lam"
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Xoá ban-lam/ và danh-tinh.txt nếu muốn làm lại."
  local de="$tam/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Bước 3 · làm độc lập: $AI_LIST"
  local pids="" ai
  for ai in $AI_LIST; do
    goi_ai "$ai" "$(tao_ban_sao "$ai" day-du)" "$de" "$tam/$ai.md" & pids="$pids $!"
  done
  local hong=0; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local ds=() i j t; for ai in $AI_LIST; do ds+=("$ai"); done
  for ((i=${#ds[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${ds[i]}"; ds[i]="${ds[j]}"; ds[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"
  for ai in "${ds[@]}"; do
    mv "$tam/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

buoc_cham() {
  [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
  local tam="$VIEC/.tam"; mkdir -p "$tam" "$VIEC/cham"
  echo "Bước 4 · chấm mù chéo"
  local pids="" ban chu_ban ai ngay; ngay="$(date +%d/%m/%Y)"
  while read -r ban chu_ban; do
    for ai in $AI_LIST; do
      [ "$ai" = "$chu_ban" ] && continue
      local de="$tam/de-cham-$ban-$ai.md"
      {
        echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
        echo "Đọc AGENTS.md, luật chấm dưới đây và các tiêu chuẩn mà đề nêu ở mục 8, trong thư mục hiện tại."
        echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, tên bản: $ban."
        echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
        echo; echo "<luat-cham>"
        sed -n '/^## C\. Luật chấm/,/^## D\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
        echo "</luat-cham>"
        echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
        echo; echo "<ban-can-cham ten=\"$ban\">"; cat "$VIEC/ban-lam/$ban.md"; echo "</ban-can-cham>"
      } > "$de"
      goi_ai "$ai" "$(tao_ban_sao "$ai" tieu-chuan)" "$de" "$VIEC/cham/$ban-boi-$ai.md" & pids="$pids $!"
    done
  done < "$VIEC/danh-tinh.txt"
  local hong=0; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: Claude điều phối gộp thành ban-cuoi.md và tong-hop.md."
}

"buoc_$BUOC"
