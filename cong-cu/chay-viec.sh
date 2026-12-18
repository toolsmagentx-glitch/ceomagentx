#!/usr/bin/env bash
# Chạy bước làm, các lớp chấm mù và bước kiểm trước khi trình, theo quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # chạy lại cho lượt sau; lớp 6 chạy kèm lớp 7
#   cong-cu/chay-viec.sh kiem viec/<ngày>-<tên-việc>        # ban-cuoi.md đã qua đủ các lớp chưa
#
#   AI="claude codex gemini" …   đổi danh sách phụ bếp làm hoặc chấm
#   AI_LOP_6="claude" …          đổi phụ bếp riêng cho một lớp
#   BAN=ban-cuoi …               chấm lại một lớp trên bản khác (luật C2)
#   BAN=ban-gop-2.cai-loi …      kiểm người chấm bằng bản có lỗi cài (phần E)
#
# Mỗi AI đứng trong một bản sao tạm chỉ gồm file đã đưa lên Git, trừ viec/. Bản sao không chứa
# bản của nhau, danh tính, lỗi cài hay file trong .gitignore. Đây không phải hàng rào: AI vẫn có
# thể đọc ngoài bản sao nếu cố tìm, nên dữ liệu nhạy cảm thật không để trên máy chạy lệnh này.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
QT="$GOC/quy-trinh/ra-de-va-cham-cheo.md"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"
SO_LUOT=3      # số lượt tối thiểu của mỗi lớp
TOI_DA=5       # quá số này thì thu hẹp phạm vi (luật C5)

loi() { echo "Lỗi: $*" >&2; exit 1; }

case "$BUOC" in lam|cham|kiem) ;; *) loi "bước phải là lam, cham hoặc kiem. Xem đầu file." ;; esac
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
TH="$VIEC/tong-hop.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"
mkdir -p "$NHAT_KY" "$TAM"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
can_lenh() { local ai; for ai in $1; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }
so_hang() { echo $1 | tr ' ' '\n' | sort -u | wc -l | tr -d ' '; }

# ---------- Gọi AI ----------

# Bản sao tạm: chỉ file Git đang theo dõi và còn trên máy, trừ viec/.
tao_ban_sao() {
  local dich f; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && git -c core.quotepath=off ls-files | grep -v '^viec/' \
    | while IFS= read -r f; do [ -f "$f" ] && echo "$f"; done | tar -cf - -T -) | (cd "$dich" && tar -xf -)
  echo "$dich"
}

# Chốt chặn cuối của cổng dữ liệu: chỉ bắt các dạng khoá hay gặp, không thay cho bếp trưởng tự kiểm.
quet_khoa() {
  if grep -Eq -e '-----BEGIN [A-Z ]*PRIVATE KEY' -e 'AKIA[0-9A-Z]{16}' -e 'sk-[A-Za-z0-9_-]{20,}' \
       -e 'gh[pousr]_[A-Za-z0-9]{30,}' -e 'AIza[0-9A-Za-z_-]{30,}' "$1"; then
    echo "  ✗ nội dung sắp gửi có chuỗi giống khoá bí mật, chưa gửi: $1" >&2; return 1
  fi
}

# goi_ai <ai> <thư mục chạy> <file đề cho AI> <file kết quả>
goi_ai() {
  local ai="$1" noi="$2" de="$3" ra="$4" log="$NHAT_KY/$(basename "$4" .md).log"
  quet_khoa "$de" || return 1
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

# Mọi file nêu ở mục 8 của đề phải có trong bản sao; mục 8 phải nói rõ tài liệu gốc.
kiem_nguon() {
  local muc f; muc="$(sed -n '/^## 8\./,$p' "$VIEC/de-bai.md")"
  echo "$muc" | grep -q '^- Tài liệu gốc: .' \
    || loi "mục 8 của de-bai.md thiếu dòng \"- Tài liệu gốc: …\". Chưa có thì ghi \"chưa có\"."
  for f in $(echo "$muc" | grep -o '`[^` ]*/[^` ]*`' | tr -d '`' | sort -u); do
    (cd "$GOC" && git ls-files --error-unmatch "$f" >/dev/null 2>&1) \
      || loi "đề dẫn tới $f nhưng file này chưa có trên Git, người chấm sẽ không thấy."
  done
}

# ---------- Tầng 2 · Làm ----------

buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"; kiem_nguon
  lop_da_dong 0 || loi "lớp 0 chưa đóng. Phản biện và sửa đề trước khi giao làm."
  grep -q 'Loại việc:\*\* *phần mềm chạy được' "$VIEC/de-bai.md" \
    && loi "lệnh này mới thu được văn bản, chưa thu được bản chạy. Làm bước bàn giao bản chạy trước (quy trình phần B)."
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Chuyển ban-lam/ và danh-tinh.txt đi nếu muốn làm lại."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập · mã đề $(ma "$VIEC/de-bai.md") · $ds"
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

# ---------- Sổ phiếu: mỗi lượt có một danh sách phiếu phải có ----------
# cham/lop-<số>/luot-<số>.can và cham-lai-<mã>.can: mỗi dòng "<file phiếu> <mã bản>".

du_phieu() { # <file .can>: đủ phiếu chưa
  [ -f "$1" ] || return 1
  local d ten ma_ban; d="$(dirname "$1")"
  while read -r ten ma_ban; do [ -s "$d/$ten" ] || return 1; done < "$1"
}

so_chan() { # <file .can>: tổng lỗi Chặn trong các phiếu của danh sách
  local d ten ma_ban; d="$(dirname "$1")"
  while read -r ten ma_ban; do
    awk '/^## /{trong=($0 ~ /^## Lỗi (mới|của bản này)/)} trong && /^\|[ *]*Chặn[ *]*\|/ {
           s=$0; gsub(/[|* ]|Chặn|Không có\.?/,"",s); if (s!="") n++ } END{print n+0}' "$d/$ten"
  done < "$1" | awk '{t+=$1} END{print t+0}'
}

luot_cuoi() { # <lớp>: số lượt lớn nhất đã mở, 0 nếu chưa có
  local f n max=0
  for f in "$VIEC/cham/lop-$1"/luot-*.can; do
    [ -f "$f" ] || continue
    n="$(basename "$f" .can | cut -d- -f2)"; [ "$n" -gt "$max" ] && max="$n"
  done
  echo "$max"
}

can_cua() { echo "$VIEC/cham/lop-$1/luot-$2.can"; }
ma_luot() { awk 'NR==1{print $2}' "$(can_cua "$1" "$2")"; }

# Chỉ lớp 3 được bỏ, khi việc không thuộc nghề nào có file tri thức.
duoc_bo() { [ "$1" = 3 ] && [ -f "$TH" ] && grep -q '^- Lớp 3 · không áp dụng · .' "$TH"; }

# Lớp đóng: đủ số lượt, đủ phiếu ở lượt cuối, lượt cuối không còn Chặn,
# và dòng đóng mang đúng mã của bản đã chấm ở lượt cuối.
lop_da_dong() {
  duoc_bo "$1" && return 0
  local n; n="$(luot_cuoi "$1")"
  [ "$n" -ge "$SO_LUOT" ] && du_phieu "$(can_cua "$1" "$n")" && [ "$(so_chan "$(can_cua "$1" "$n")")" = 0 ] \
    && grep -q "^- Lớp $1 · đóng · .*mã $(ma_luot "$1" "$n")" "$TH" 2>/dev/null
}

# Kết quả của lớp có còn giá trị cho bản mang mã này không: lớp đóng trên chính bản đó,
# đã chấm lại trên bản đó không còn Chặn, hoặc có dòng "giữ kết quả" nối từ một bản hợp lệ.
con_gia_tri() { # <lớp> <mã> [độ sâu]
  local lop="$1" m="$2" sau="${3:-0}" cu
  duoc_bo "$lop" && return 0
  [ "$sau" -lt 20 ] || return 1
  lop_da_dong "$lop" || return 1
  [ "$(ma_luot "$lop" "$(luot_cuoi "$lop")")" = "$m" ] && return 0
  local can="$VIEC/cham/lop-$lop/cham-lai-$m.can"
  if [ -f "$can" ]; then du_phieu "$can" && [ "$(so_chan "$can")" = 0 ]; return; fi
  cu="$(sed -n "s/^- Lớp $lop · giữ kết quả · mã \([0-9a-f]\{8\}\) → $m · ..*/\1/p" "$TH" | head -1)"
  [ -n "$cu" ] && [ "$cu" != "$m" ] && con_gia_tri "$lop" "$cu" $((sau+1))
}

# Lớp 1 đến <k> đều còn giá trị cho bản này. Lớp 0 so với de-bai.md.
kiem_cac_lop() { # <lớp cuối> <mã bản>
  local k hong=0
  con_gia_tri 0 "$(ma "$VIEC/de-bai.md")" || { echo "  ✗ lớp 0 chưa đóng trên de-bai.md hiện tại" >&2; hong=1; }
  for k in 1 2 3 4 5 6 7; do
    [ "$k" -le "$1" ] || break
    con_gia_tri "$k" "$2" || { echo "  ✗ lớp $k chưa đóng, hoặc chưa chấm lại trên bản mã $2" >&2; hong=1; }
  done
  return "$hong"
}

# ---------- Tầng 3, 4 · Chấm ----------

# Phụ bếp chấm mặc định cho từng lớp, theo phần B của quy trình.
lop_ai_mac_dinh() {
  local rieng=""; case "$1" in [0-7]) eval "rieng=\"\${AI_LOP_$1:-}\"" ;; esac
  [ -n "$rieng" ] && { echo "$rieng"; return; }
  case "$1" in
    0) echo "codex" ;;          # Đề
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    1g) echo "${AI_LOP_1:-codex}" ;;  # Đúng đề: chấm ban-gop-1
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "codex" ;;          # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt: AI_LOP_6="claude codex"
    7) echo "codex" ;;          # Văn phong
  esac
}

dong_cua_lop() { sed -n '/^## B\./,/^## C\./p' "$QT" | grep "^| \*\*$1 · "; }

# cham_mot <tên bản cho người chấm thấy> <file bản> <ai> <lớp> <file phiếu> <lượt | lai>
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" phieu="$5" luot="$6" ngay ma_ban noi co_anh="" cu co_cu=""
  local ra ten; ra="$(dirname "$phieu")"; ten="$(basename "$phieu" .md)"
  ngay="$(date +%d/%m/%Y)"; ma_ban="$(ma "$file")"; noi="$(tao_ban_sao "$ai")"
  local de="$TAM/de-cham-lop$lop-$ten.md" tho="$TAM/lop$lop-$ten.md"
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
  # Phiếu lượt trước: của chính người chấm; người chấm mới nhận mọi phiếu lượt trước làm bàn giao.
  local ds_cu=""
  if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
    for cu in "$ra"/luot-$((luot-1))-*-boi-"$ai".md; do [ -f "$cu" ] && { ds_cu="$ds_cu $(basename "$cu")"; co_cu=1; }; done
    [ -n "$co_cu" ] || ds_cu="$(awk '{print $1}' "$ra/luot-$((luot-1)).can" | tr '\n' ' ')"
  fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây là đề bếp trưởng viết lại từ lời gốc của Minh. So với lời gốc: đề có hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được không?"
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    if [ -n "$ds_cu" ]; then
      if [ -n "$co_cu" ]; then echo "Đây là lượt $luot. Bếp trưởng đã sửa bản theo phiếu lượt trước của bạn."
      else echo "Đây là lượt $luot, và là lần đầu bạn chấm lớp này. Các phiếu lượt trước dưới đây của người chấm khác, bàn giao cho bạn."; fi
      echo "Trước hết, với từng lỗi trong phiếu lượt trước, kiểm trên bản mới: Đã đóng, Chưa đóng, hay Đóng sai (sửa làm sinh lỗi khác hoặc lý do bỏ không đứng vững). Sau đó soi tiếp bản mới như lượt đầu, kể cả lỗi do chính lần sửa sinh ra."
    fi
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $ma_ban."
    echo "Bảng \"Lỗi của bản này\" gồm cả lỗi cũ chưa đóng hoặc đóng sai, xếp lại mức theo bản hiện tại. Lệnh đọc bảng này để biết còn lỗi Chặn không."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    dong_cua_lop "$lop"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$QT" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      echo; echo "<loi-goc-cua-minh>"; cat "$VIEC/de-tho.md"; echo "</loi-goc-cua-minh>"
    else
      echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    fi
    if [ -n "$ds_cu" ]; then
      for cu in $ds_cu; do
        echo; echo "<phieu-luot-truoc file=\"$cu\">"; cat "$ra/$cu"; echo "</phieu-luot-truoc>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$TH"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$ma_ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  grep -Eq '^## Lỗi (mới|của bản này)' "$tho" || { echo "  ✗ phiếu của $ai sai khung, thiếu bảng lỗi: $tho" >&2; return 1; }
  # Chỉ phiếu hợp lệ mới vào cham/, kèm đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $(basename "$file" .md) · mã $ma_ban · lớp $lop · lượt $luot · $ai -->"; cat "$tho"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
}

PIDS=""
# chay_phieu <lớp> <lượt | lai> <file .can> <tên bản> <file bản> <ds AI>: chỉ chạy phiếu còn thiếu
chay_phieu() {
  local lop="$1" luot="$2" can="$3" ban="$4" file="$5" ds="$6" ai ten m tien; m="$(ma "$file")"
  can_lenh "$ds"
  if [ "$lop" = 2 ] && [ "$(so_hang "$ds")" -lt 2 ]; then loi "lớp 2 · Logic cần ít nhất hai hãng."; fi
  mkdir -p "$(dirname "$can")"
  if [ "$luot" = lai ]; then tien="cham-lai-$m-$ban"; else tien="luot-$luot-$ban"; fi
  # Bản đổi giữa chừng thì chấm lại cả lượt.
  if [ -f "$can" ] && grep -qv " $m\$" "$can"; then rm "$can"; fi
  if [ ! -f "$can" ]; then
    for ai in $ds; do rm -f "$(dirname "$can")/$tien-boi-$ai.md"; echo "$tien-boi-$ai.md $m"; done > "$can.tmp"; mv "$can.tmp" "$can"
  fi
  echo "Lớp $lop · lượt $luot · $ban · mã $m · $ds"
  for ai in $ds; do
    ten="$(dirname "$can")/$tien-boi-$ai.md"
    grep -q "^$tien-boi-$ai.md " "$can" || loi "lượt này đã mở với danh sách người chấm khác: $(awk '{print $1}' "$can" | tr '\n' ' ')"
    [ -s "$ten" ] && { echo "  = $ai đã có phiếu"; continue; }
    cham_mot "$ban" "$file" "$ai" "$lop" "$ten" "$luot" & PIDS="$PIDS $!"
  done
}

# Bản mà lớp chấm ở lượt 2 trở đi: bản bếp trưởng đã sửa trong lớp này.
ban_dang_sua() {
  case "$1" in 0) echo "de-bai" ;; 6|7) echo "ban-cuoi" ;; *) echo "ban-gop-$1" ;; esac
}
# Bản mà lớp chấm ở lượt 1: bản gộp mới nhất của các lớp trước (bỏ qua lớp không áp dụng).
ban_dau_vao() {
  case "$1" in 0) echo "de-bai"; return ;; 1) echo "ban-gop-1"; return ;; esac
  local k=$(( $1 - 1 )); [ "$1" = 7 ] && k=5
  while [ "$k" -ge 1 ]; do [ -f "$VIEC/ban-gop-$k.md" ] && { echo "ban-gop-$k"; return; }; k=$((k-1)); done
  loi "chưa có ban-gop nào làm đầu vào."
}

mot_lop() {
  local lop="$1" n luot ban file truoc ds="${AI:-}"
  n="$(luot_cuoi "$lop")"
  if [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$lop" "$n")"; then luot="$n"; else luot=$((n+1)); fi
  if [ "$luot" = 1 ]; then
    if [ "$lop" = 1 ] && [ -f "$VIEC/danh-tinh.txt" ]; then cheo_ban_lam; return; fi
    ban="$(ban_dau_vao "$lop")"; file="$VIEC/$ban.md"
    [ -f "$file" ] || loi "chưa có $ban.md. Chỉ có một bản làm thì chép bản đó thành ban-gop-1.md."
    truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
    if [ "$lop" != 0 ]; then
      kiem_cac_lop "$truoc" "$(ma "$file")" || loi "chưa mở được lớp $lop trên $ban.md."
    fi
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))" "$TH" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    ban="$(ban_dang_sua "$lop")"; file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
    if [ "$luot" -gt "$SO_LUOT" ] && [ "$n" != "$luot" ] && [ "$(ma_luot "$lop" "$n")" = "$(ma "$file")" ]; then
      loi "lớp $lop đã đủ lượt trên đúng bản này. Không còn Chặn thì ghi dòng đóng; còn Chặn thì sửa bản trước."
    fi
    [ "$luot" -le "$TOI_DA" ] || loi "lớp $lop đã chạy $TOI_DA lượt. Theo luật C5: tách phần còn Chặn ra khỏi phạm vi."
  fi
  if [ -z "$ds" ]; then if [ "$lop" = 1 ]; then ds="$(lop_ai_mac_dinh 1g)"; else ds="$(lop_ai_mac_dinh "$lop")"; fi; fi
  chay_phieu "$lop" "$luot" "$(can_cua "$lop" "$luot")" "$ban" "$file" "$ds"
}

# Lớp 1 lượt 1 khi có nhiều bản làm: mỗi phụ bếp chấm mọi bản trừ bản của mình.
cheo_ban_lam() {
  local ds="${AI:-$(lop_ai_mac_dinh 1)}" ban chu_ban ai co ten can; can_lenh "$ds"; can="$(can_cua 1 1)"
  con_gia_tri 0 "$(ma "$VIEC/de-bai.md")" || loi "lớp 0 chưa đóng trên de-bai.md hiện tại."
  while read -r ban chu_ban; do
    co=0; for ai in $ds; do [ "$ai" = "$chu_ban" ] || co=1; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mkdir -p "$VIEC/cham/lop-1"
  if [ ! -f "$can" ]; then
    while read -r ban chu_ban; do
      for ai in $ds; do [ "$ai" = "$chu_ban" ] || echo "luot-1-$ban-boi-$ai.md $(ma "$VIEC/ban-lam/$ban.md")"; done
    done < "$VIEC/danh-tinh.txt" > "$can"
  fi
  echo "Lớp 1 · lượt 1 · chấm chéo các bản làm · $ds"
  while read -r ban chu_ban; do
    for ai in $ds; do
      ten="$VIEC/cham/lop-1/luot-1-$ban-boi-$ai.md"
      if [ "$ai" = "$chu_ban" ] || [ -s "$ten" ]; then continue; fi
      cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$ten" 1 & PIDS="$PIDS $!"
    done
  done < "$VIEC/danh-tinh.txt"
}

dang_do() { local n; n="$(luot_cuoi "$1")"; [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$1" "$n")"; }

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  kiem_nguon
  if [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."; fi
  local ai
  if [ -n "${BAN:-}" ]; then
    local file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    local ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; [ "$LOP" = 1 ] && ds="${AI:-$(lop_ai_mac_dinh 1g)}"
    case "$BAN" in
      *.cai-loi)
        # Người chấm thấy tên trung tính. Phiếu cất riêng, không tính cho việc đóng lớp.
        can_lenh "$ds"; mkdir -p "$VIEC/cham/lop-$LOP"; echo "Lớp $LOP · kiểm người chấm · $BAN · $ds"
        for ai in $ds; do cham_mot "${BAN%.cai-loi}" "$file" "$ai" "$LOP" "$VIEC/cham/lop-$LOP/kiem-nguoi-cham-$BAN-boi-$ai.md" lai & PIDS="$PIDS $!"; done ;;
      *) chay_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$(ma "$file").can" "$BAN" "$file" "$ds" ;;
    esac
  elif [ "$LOP" = 6 ]; then
    # Hai lớp đi cùng lượt. Một lớp thiếu phiếu thì chỉ bù lớp đó.
    if dang_do 6 || dang_do 7; then
      if dang_do 6; then mot_lop 6; fi
      if dang_do 7; then mot_lop 7; fi
    else mot_lop 6; mot_lop 7; fi
  elif [ "$LOP" = 7 ]; then loi "lớp 7 chạy cùng lớp 6: dùng cham … 6. Chấm lại riêng thì dùng BAN=<tên bản>."
  else mot_lop "$LOP"; fi

  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/. Chạy lại đúng lệnh này để bù phiếu còn thiếu."
  [ -n "$PIDS" ] || loi "không có phiếu chấm nào được tạo."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

# ---------- Trước khi trình Minh ----------

buoc_kiem() {
  local file="$VIEC/ban-cuoi.md"; [ -f "$file" ] || loi "chưa có ban-cuoi.md"
  local m; m="$(ma "$file")"
  kiem_cac_lop 7 "$m" || loi "ban-cuoi.md (mã $m) chưa đủ điều kiện trình Minh."
  if [ -f "$VIEC/ket-qua.md" ]; then
    grep -q "mã $m" "$VIEC/ket-qua.md" || loi "ket-qua.md ghi mã khác với ban-cuoi.md hiện tại ($m): bản đã đổi sau khi Minh duyệt."
  fi
  echo "Đủ điều kiện · ban-cuoi.md · mã $m"
  grep '^- Lớp [0-7] · \(không áp dụng\|giữ kết quả\)' "$TH" || true
}

"buoc_$BUOC"
