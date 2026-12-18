#!/usr/bin/env bash
# Chạy bước làm và các lớp chấm mù của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # chạy lại cho lượt 2, 3; lớp 6 chạy kèm lớp 7
#
#   AI="claude codex gemini" …   đổi danh sách phụ bếp làm hoặc chấm
#   AI_LOP_6="claude" …          đổi phụ bếp riêng cho một lớp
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
  # Đổi riêng một lớp: AI_LOP_6="claude" (ví dụ khi Gemini hết lượt).
  local rieng=""; case "$1" in [0-7]) eval "rieng=\"\${AI_LOP_$1:-}\"" ;; esac
  [ -n "$rieng" ] && { echo "$rieng"; return; }
  case "$1" in
    0) echo "codex" ;;          # Đề
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    1g) echo "codex" ;;         # Đúng đề lượt 2, 3: chấm ban-gop-1
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "claude" ;;         # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt thì chạy AI_LOP_6="claude"
    7) echo "codex" ;;          # Văn phong
  esac
}

# cham_mot <tên bản> <file bản> <ai> <lớp> <thư mục phiếu> <lượt hoặc "lai">
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" ra="$5" luot="$6" ngay ma_ban noi
  ngay="$(date +%d/%m/%Y)"; ma_ban="$(ma "$file")"; noi="$(tao_ban_sao "$ai")"
  local ten; if [ "$luot" = lai ]; then ten="cham-lai-$ban-boi-$ai"; else ten="luot-$luot-$ban-boi-$ai"; fi
  local de="$TAM/de-cham-lop$lop-$ten.md" phieu="$ra/$ten.md" co_anh=""
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây là đề bếp trưởng viết lại từ lời gốc của Minh. So với lời gốc: đề có hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được không?"
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
      echo "Đây là lượt $luot trên 3. Bếp trưởng đã sửa bản theo phiếu lượt trước của bạn. Trước hết, với từng lỗi trong phiếu lượt trước, kiểm trên bản mới: Đã đóng, Chưa đóng, hay Đóng sai (sửa làm sinh lỗi khác hoặc lý do bỏ không đứng vững). Sau đó soi tiếp bản mới như lượt đầu, kể cả lỗi do chính lần sửa sinh ra."
    fi
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $ma_ban."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    grep "^| \*\*$lop · " "$GOC/quy-trinh/ra-de-va-cham-cheo.md"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      if [ -f "$VIEC/de-tho.md" ]; then echo; echo "<loi-goc-cua-minh>"; cat "$VIEC/de-tho.md"; echo "</loi-goc-cua-minh>"; fi
    else
      echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    fi
    if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
      local cu
      for cu in "$ra"/luot-$((luot-1))-*-boi-"$ai".md; do
        [ -f "$cu" ] || continue
        echo; echo "<phieu-luot-truoc-cua-ban file=\"$(basename "$cu")\">"; cat "$cu"; echo "</phieu-luot-truoc-cua-ban>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$VIEC/tong-hop.md"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$ma_ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$phieu" || return 1
  # Gắn phiếu với đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $ban · mã $ma_ban · lớp $lop · lượt $luot · $ai -->"; cat "$phieu"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
}

# luot_ke_tiep <lớp>: số lượt tiếp theo của lớp, theo các phiếu đã có.
luot_ke_tiep() {
  local d="$VIEC/cham/lop-$1" max=0 f n
  for f in "$d"/luot-*-*.md; do
    [ -f "$f" ] || continue
    n="$(basename "$f" | cut -d- -f2)"; [ "$n" -gt "$max" ] && max="$n"
  done
  echo $((max+1))
}

# Lớp đóng: đủ 3 lượt và có dòng đóng. Lớp 0, 1, 3, 4, 5 được ghi "không áp dụng" kèm lý do; lớp 2, 6, 7 luôn chạy.
lop_da_dong() {
  [ -f "$VIEC/tong-hop.md" ] || return 1
  case "$1" in 2|6|7) ;; *) grep -q "^- Lớp $1 · không áp dụng · ." "$VIEC/tong-hop.md" && return 0 ;; esac
  grep -q "^- Lớp $1 · đóng" "$VIEC/tong-hop.md" && ls "$VIEC/cham/lop-$1"/luot-3-*.md >/dev/null 2>&1
}

PIDS=""
# chay_lop <lớp> <tên bản> <file bản> <lượt> [danh sách AI]
chay_lop() {
  local lop="$1" ban="$2" file="$3" luot="$4" ds="${5:-}" ai
  [ -n "$ds" ] || ds="${AI:-$(lop_ai_mac_dinh "$lop")}"
  can_lenh "$ds"
  if [ "$lop" = 2 ] && [ "$(echo $ds | tr ' ' '\n' | sort -u | wc -l)" -lt 2 ]; then
    loi "lớp 2 · Logic cần ít nhất hai hãng."
  fi
  local ra="$VIEC/cham/lop-$lop"; mkdir -p "$ra"
  echo "Lớp $lop · lượt $luot · $ban · mã $(ma "$file") · $ds"
  for ai in $ds; do cham_mot "$ban" "$file" "$ai" "$lop" "$ra" "$luot" & PIDS="$PIDS $!"; done
}

# Bản mà lớp chấm ở lượt 2, 3: bản bếp trưởng đã sửa trong lớp này.
ban_dang_sua() {
  case "$1" in 0) echo "de-bai" ;; 6|7) echo "ban-cuoi" ;; *) echo "ban-gop-$1" ;; esac
}
# Bản mà lớp chấm ở lượt 1: bản gộp mới nhất của các lớp trước (bỏ qua lớp không áp dụng).
ban_dau_vao() {
  [ "$1" = 0 ] && { echo "de-bai"; return; }
  local k=$(( $1 - 1 )); [ "$1" = 7 ] && k=5
  while [ "$k" -ge 1 ]; do [ -f "$VIEC/ban-gop-$k.md" ] && { echo "ban-gop-$k"; return; }; k=$((k-1)); done
  echo "ban-gop-$(( $1 - 1 ))"
}

mot_lop() {
  local lop="$1" luot ban file
  luot="$(luot_ke_tiep "$lop")"
  [ "$luot" -le 3 ] || loi "lớp $lop đã đủ 3 lượt. Muốn chấm lại theo luật C2 thì dùng BAN=<tên bản>."
  if [ "$luot" = 1 ]; then
    if [ "$lop" != 0 ]; then
      local truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
      lop_da_dong "$truoc" || loi "lớp $truoc chưa đóng: cần đủ 3 lượt và dòng \"- Lớp $truoc · đóng\" trong tong-hop.md."
    fi
    if [ "$lop" = 1 ]; then cheo_ban_lam; return; fi
    ban="$(ban_dau_vao "$lop")"
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))" "$VIEC/tong-hop.md" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    ban="$(ban_dang_sua "$lop")"
  fi
  file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
  if [ "$lop" = 1 ]; then chay_lop 1 "$ban" "$file" "$luot" "${AI:-$(lop_ai_mac_dinh 1g)}"
  else chay_lop "$lop" "$ban" "$file" "$luot"; fi
}

# Lớp 1 lượt 1: mỗi phụ bếp chấm mọi bản làm trừ bản của mình.
cheo_ban_lam() {
  [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
  local ds="${AI:-$(lop_ai_mac_dinh 1)}" ban chu_ban ai co; can_lenh "$ds"
  while read -r ban chu_ban; do
    co=0; for ai in $ds; do [ "$ai" = "$chu_ban" ] || co=1; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mkdir -p "$VIEC/cham/lop-1"
  echo "Lớp 1 · lượt 1 · chấm chéo các bản làm · $ds"
  while read -r ban chu_ban; do
    for ai in $ds; do
      [ "$ai" = "$chu_ban" ] && continue
      cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$VIEC/cham/lop-1" 1 & PIDS="$PIDS $!"
    done
  done < "$VIEC/danh-tinh.txt"
}

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  if [ -n "${BAN:-}" ]; then
    # Chấm lại một lớp trên bản chỉ định (luật C2, hoặc lượt riêng trên bản có lỗi cài). Không tính là lượt.
    local file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    local ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; can_lenh "$ds"; mkdir -p "$VIEC/cham/lop-$LOP"
    echo "Lớp $LOP · chấm lại · $BAN · mã $(ma "$file") · $ds"
    local ai; for ai in $ds; do cham_mot "$BAN" "$file" "$ai" "$LOP" "$VIEC/cham/lop-$LOP" lai & PIDS="$PIDS $!"; done
  elif [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then
    loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."
  else
    mot_lop "$LOP"
    [ "$LOP" = 6 ] && mot_lop 7
  fi

  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  [ -n "$PIDS" ] || loi "không có phiếu chấm nào được tạo."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

"buoc_$BUOC"
