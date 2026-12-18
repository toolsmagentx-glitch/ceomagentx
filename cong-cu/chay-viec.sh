#!/usr/bin/env bash
# Chạy bước làm và các vòng chấm mù của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <vòng 1|2|3>
#   AI="claude codex gemini" cong-cu/chay-viec.sh lam viec/...
#
# Cần: thư mục việc có de-bai.md. Các AI chạy song song, mỗi AI trong một bản sao tạm
# của repo không có thư mục viec/, nên không thấy bản của nhau.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
BUOC="${1:-}"
VIEC="${2:-}"
AI_LIST="${AI:-claude codex}"
VONG="${3:-}"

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
    cp -R "$GOC/tieu-chuan" "$GOC/mau" "$GOC/tri-thuc" "$dich/"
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
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập: $AI_LIST"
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

# cham_mot <tên bản> <file bản> <ai> <vòng> <thư mục phiếu>
cham_mot() {
  local ban="$1" file="$2" ai="$3" vong="$4" ra="$5" ngay; ngay="$(date +%d/%m/%Y)"
  local de="$VIEC/.tam/de-cham-v$vong-$ban-$ai.md"
  {
    echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    echo "Đây là vòng $vong. Chỉ soi trọng tâm của vòng này. Lỗi ngoài trọng tâm ghi ở mức Gợi ý."
    echo "Đọc AGENTS.md, luật chấm dưới đây, và các file tiêu chuẩn, tri thức mà đề và trọng tâm vòng nêu, trong thư mục hiện tại."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Vòng: $vong, tên bản: $ban."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<trong-tam-vong>"
    echo "| Vòng | Câu hỏi | Căn cứ chấm | Lỗi Chặn điển hình |"; echo "|---|---|---|---|"
    grep "^| \*\*$vong · " "$GOC/quy-trinh/ra-de-va-cham-cheo.md"
    echo "</trong-tam-vong>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
    echo "</luat-cham>"
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    echo; echo "<ban-can-cham ten=\"$ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$(tao_ban_sao "$ai" tieu-chuan)" "$de" "$ra/$ban-boi-$ai.md"
}

buoc_cham() {
  local vong="${VONG:-}"
  case "$vong" in 1|2|3|4|5) ;; *) loi "thiếu số vòng, ví dụ: cong-cu/chay-viec.sh cham $2 1" ;; esac
  [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
  local ra="$VIEC/cham/vong-$vong"; mkdir -p "$VIEC/.tam" "$ra"
  echo "Vòng $vong · chấm mù"
  local pids="" ban chu_ban ai
  if [ "$vong" = 1 ]; then
    while read -r ban chu_ban; do
      for ai in $AI_LIST; do
        [ "$ai" = "$chu_ban" ] && continue
        cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$ra" & pids="$pids $!"
      done
    done < "$VIEC/danh-tinh.txt"
  else
    ban="ban-gop-$((vong-1))"
    [ -f "$VIEC/$ban.md" ] || loi "chưa có $ban.md. Bếp trưởng gộp xong vòng $((vong-1)) rồi mới chấm vòng $vong."
    for ai in $AI_LIST; do
      cham_mot "$ban" "$VIEC/$ban.md" "$ai" "$vong" "$ra" & pids="$pids $!"
    done
  fi
  local hong=0; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  echo "Xong. Phiếu chấm ở cham/vong-$vong/. Bước tiếp: bếp trưởng sửa theo quy-trinh/bep-truong.md phần C."
}

"buoc_$BUOC"
