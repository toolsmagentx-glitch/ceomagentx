#!/usr/bin/env bash
# Chạy bước làm và các lớp chấm mù của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # lớp 6 chạy kèm lớp 7
#
#   AI="claude codex gemini" …   đổi danh sách phụ bếp làm hoặc chấm
#   BAN=ban-cuoi …               chấm lại một lớp trên bản khác (luật C2), bỏ qua kiểm đóng lớp
#
# Mỗi AI chạy trong một bản sao tạm chỉ gồm file đã đưa lên Git, trừ viec/:
# không thấy bản của nhau, danh tính, lỗi cài, hay file bí mật trong .gitignore.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"

loi() { echo "Lỗi: $*" >&2; exit 1; }

[ "$BUOC" = "lam" ] || [ "$BUOC" = "cham" ] || loi "bước phải là lam hoặc cham. Xem đầu file."
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"
mkdir -p "$NHAT_KY" "$TAM"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }

# Bản sao tạm: chỉ file Git đang theo dõi, trừ viec/.
tao_ban_sao() {
  local dich; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && git ls-files | grep -v '^viec/' | tar -cf - -T -) | (cd "$dich" && tar -xf -)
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

can_lenh() { local ai; for ai in $1; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }

lop_da_dong() { [ -f "$VIEC/tong-hop.md" ] && grep -q "^- Lớp $1 · đóng" "$VIEC/tong-hop.md"; }

buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"
  lop_da_dong 0 || loi "lớp 0 chưa đóng trong tong-hop.md. Phản biện và sửa đề trước khi giao làm."
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Xoá ban-lam/ và danh-tinh.txt nếu muốn làm lại."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập · $(ma "$VIEC/de-bai.md") · $ds"
  local pids="" ai
  for ai in $ds; do
    goi_ai "$ai" "$(tao_ban_sao "$ai")" "$de" "$TAM/$ai.md" & pids="$pids $!"
  done
  local hong=0 p; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local arr=() i j t; for ai in $ds; do arr+=("$ai"); done
  for ((i=${#arr[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${arr[i]}"; arr[i]="${arr[j]}"; arr[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"
  for ai in "${arr[@]}"; do
    mv "$TAM/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

# Phụ bếp chấm mặc định cho từng lớp, theo phần B của quy trình.
lop_ai_mac_dinh() {
  case "$1" in
    0) echo "codex" ;;          # Đề
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    1g) echo "codex" ;;         # Đúng đề: kiểm lại tiêu chí trên ban-gop-1
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "claude" ;;         # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt thì chạy AI="claude"
    7) echo "codex" ;;          # Văn phong
  esac
}

# cham_mot <tên bản> <file bản> <ai> <lớp> <thư mục phiếu>
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" ra="$5" ngay ma_ban noi
  ngay="$(date +%d/%m/%Y)"; ma_ban="$(ma "$file")"; noi="$(tao_ban_sao "$ai")"
  local de="$TAM/de-cham-lop$lop-$ban-$ai.md" phieu="$ra/$ban-boi-$ai.md"
  local co_anh=""
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây là đề bếp trưởng viết lại từ lời gốc của Minh. So với lời gốc: đề có hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được không?"
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, tên bản: $ban, mã: $ma_ban."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    grep "^| \*\*${lop%g} · " "$GOC/quy-trinh/ra-de-va-cham-cheo.md"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      if [ -f "$VIEC/de-tho.md" ]; then echo; echo "<loi-goc-cua-minh>"; cat "$VIEC/de-tho.md"; echo "</loi-goc-cua-minh>"; fi
    else
      echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$ma_ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$phieu" || return 1
  # Gắn phiếu với đúng phiên bản được chấm (luật C1).
  { echo "<!-- Bản được chấm: $ban · mã $ma_ban · lớp $lop · $ai -->"; cat "$phieu"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
}

PIDS=""
# chay_lop <lớp> <tên bản> <file bản>: chấm một bản bằng danh sách phụ bếp của lớp.
chay_lop() {
  local lop="$1" ban="$2" file="$3" ds ai
  ds="${AI:-$(lop_ai_mac_dinh "$lop")}"; can_lenh "$ds"
  if [ "$lop" = 2 ] && [ "$(echo $ds | tr ' ' '\n' | sort -u | wc -l)" -lt 2 ]; then
    loi "lớp 2 · Logic cần ít nhất hai hãng."
  fi
  local ra="$VIEC/cham/lop-${lop%g}"; mkdir -p "$ra"
  echo "Lớp $lop · $ban · mã $(ma "$file") · $ds"
  for ai in $ds; do cham_mot "$ban" "$file" "$ai" "${lop%g}" "$ra" & PIDS="$PIDS $!"; done
}

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  local ban file

  if [ -n "${BAN:-}" ]; then
    # Chấm lại một lớp trên bản chỉ định (luật C2, hoặc lượt riêng trên bản có lỗi cài).
    file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    chay_lop "$LOP" "$BAN" "$file"
  elif [ "$LOP" = 0 ]; then
    [ -f "$VIEC/de-tho.md" ] || loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."
    chay_lop 0 "de-bai" "$VIEC/de-bai.md"
  elif [ "$LOP" = 1 ] && [ -f "$VIEC/ban-gop-1.md" ]; then
    chay_lop 1g "ban-gop-1" "$VIEC/ban-gop-1.md"
  elif [ "$LOP" = 1 ]; then
    [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
    local ds="${AI:-$(lop_ai_mac_dinh 1)}" chu_ban ai co; can_lenh "$ds"
    mkdir -p "$VIEC/cham/lop-1"
    while read -r ban chu_ban; do
      co=0; for ai in $ds; do [ "$ai" = "$chu_ban" ] || co=1; done
      [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
    done < "$VIEC/danh-tinh.txt"
    echo "Lớp 1 · chấm chéo các bản làm · $ds"
    while read -r ban chu_ban; do
      for ai in $ds; do
        [ "$ai" = "$chu_ban" ] && continue
        cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$VIEC/cham/lop-1" & PIDS="$PIDS $!"
      done
    done < "$VIEC/danh-tinh.txt"
  else
    local truoc=$((LOP-1)); [ "$LOP" = 7 ] && truoc=5
    lop_da_dong "$truoc" || loi "lớp $truoc chưa đóng trong tong-hop.md. Bếp trưởng sửa hết lỗi Chặn, ghi dòng \"- Lớp $truoc · đóng\" rồi mới chấm lớp $LOP."
    ban="ban-gop-$truoc"; file="$VIEC/$ban.md"
    [ -f "$file" ] || loi "chưa có $ban.md."
    chay_lop "$LOP" "$ban" "$file"
    [ "$LOP" = 6 ] && chay_lop 7 "$ban" "$file"
  fi

  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  [ -n "$PIDS" ] || loi "không có phiếu chấm nào được tạo."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

"buoc_$BUOC"
