#!/usr/bin/env bash
# Chạy bước làm, các lớp chấm mù và bước kiểm trước khi trình, theo quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # chạy lại cho lượt sau; lớp 6 chạy kèm lớp 7
#   cong-cu/chay-viec.sh lap-cuoi viec/<ngày>-<tên-việc>    # trước khi chụp ảnh: chép bản Nội dung thành ban-cuoi.md
#   cong-cu/chay-viec.sh doi-chieu viec/<ngày>-<tên-việc> <tên bản>  # bản đã đổi: lớp nào giữ được kết quả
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
#
# Mã phiên bản của một phiếu là <mã bản>-<mã đề>; lớp 0 là <mã đề>-<mã lời gốc kèm luật ra đề và mẫu đề>; lớp 6 thêm mã ảnh chụp,
# lớp 1 thêm mã bằng chứng cố định khi có bang-chung.txt.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
QT="$GOC/quy-trinh/ra-de-va-cham-cheo.md"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"
SO_LUOT=3      # số lượt tối thiểu của mỗi lớp
TOI_DA=5       # đủ chừng này lượt mà còn Chặn thì ghi lỗi còn mở rồi đóng (luật C5)

loi() { echo "Lỗi: $*" >&2; exit 1; }
# Máy đặt ngôn ngữ C thì grep coi chữ Việt là dữ liệu nhị phân và không in dòng khớp. -a tắt việc đó.
# Gọi bằng đường dẫn vì bash 3.2 của máy Mac dừng cả lệnh khi "command grep" không khớp.
GREP="$(type -P grep)"; grep() { "$GREP" -a "$@"; }

case "$BUOC" in lam|cham|kiem|doi-chieu|lap-cuoi) ;; *) loi "bước phải là lam, cham, lap-cuoi, doi-chieu hoặc kiem. Xem đầu file." ;; esac
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
TH="$VIEC/tong-hop.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"; LUU="$TAM/ban"   # LUU: bản chụp của mọi bản đã gửi chấm
mkdir -p "$NHAT_KY" "$TAM" "$LUU"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
# Chỉ gọi hãng mà Minh đã cho gửi tài liệu của việc này (cổng dữ liệu).
can_lenh() {
  local ai pv; pv=" $(sed -n 's/^- Phạm vi gửi · hãng: *\([a-z ]*\) · ..*/\1/p' "$TH" 2>/dev/null | tr '\n' ' ' | sed 's/ *$//') "
  [ "$pv" != "  " ] || loi "tong-hop.md chưa có dòng \"- Phạm vi gửi · hãng: <claude, codex hay gemini> · <nhóm tài liệu hãng này được nhận> · <lời Minh>\", mỗi hãng một dòng."
  for ai in $1; do case "$pv" in *" $ai "*) ;; *) loi "Minh chưa cho gửi tài liệu của việc này tới $ai. Hỏi Minh, rồi cập nhật dòng Phạm vi gửi." ;; esac; command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }
# Chép trước, tính mã trên chính bản chép, nên mã luôn khớp nội dung sẽ gửi.
chup() { local t m; t="$(mktemp "$LUU/moi-XXXXXX")"; cp "$1" "$t"; m="$(ma "$t")"; mv "$t" "$LUU/$m.md"; echo "$m"; }
chup_anh() {
  local t m; t="$(mktemp -d "$LUU/anh-moi-XXXXXX")"; cp -R "$VIEC/anh/." "$t/"
  (cd "$t" && find . -type f | LC_ALL=C sort | while IFS= read -r f; do echo "$f"; cat "$f"; done) > "$TAM/anh.gop"; m="$(ma "$TAM/anh.gop")"
  if [ -d "$LUU/anh-$m" ]; then rm -r "$t"; else mv "$t" "$LUU/anh-$m"; fi; echo "$m"
}
# Các đường dẫn đề nêu ở mục 8: mọi chuỗi trong dấu ` có dấu / hoặc đuôi file, và mọi chuỗi trong dấu `
# ở dòng Tài liệu gốc, Tri thức nghề.
nguon_cua_de() {
  local muc; muc="$(sed -n '/^## 8\./,$p' "$VIEC/de-bai.md")"
  { echo "$muc" | grep -oE '`[^` ]+(/[^` ]*|\.[a-z0-9]+)`' || true
    echo "$muc" | grep -E '^- (Tài liệu gốc|Tri thức nghề):' | grep -oE '`[^`]+`' || true; } | tr -d '`' | LC_ALL=C sort -u
}
# Nguồn của một việc: file nêu ở mục 8, AGENTS.md, mọi tiêu chuẩn chấm trong tieu-chuan/, luật chấm và mẫu phiếu.
ma_nguon() { local f; { nguon_cua_de; (cd "$GOC" && git ls-files tieu-chuan AGENTS.md quy-trinh/ra-de-va-cham-cheo.md mau/phieu-cham.md); } | LC_ALL=C sort -u | while IFS= read -r f; do if [ -f "$GOC/$f" ]; then echo "nguồn: $f $(chup "$GOC/$f")"; fi; done; }
# Bản chụp đề của lớp 1 đến 7 kèm mã từng nguồn, nên nguồn đổi nội dung thì phiên bản cũng đổi.
chup_de() { { cat "$VIEC/de-bai.md"; ma_nguon; } > "$TAM/de-kem-nguon.md"; chup "$TAM/de-kem-nguon.md"; }
# bang-chung.txt: mỗi dòng một file trong thư mục việc, hoặc "repo:<đường dẫn>" cho file trong repo.
duong_bc() { case "$1" in repo:*) echo "$GOC/${1#repo:}" ;; *) echo "$VIEC/$1" ;; esac; }
# Mã bằng chứng cố định: bỏ tong-hop.md, so-chay.txt và phiếu trong cham/, vì chúng đổi sau mỗi lượt.
ma_bang_chung() {
  local f; while IFS= read -r f; do case "$f" in ""|tong-hop.md|so-chay.txt|cham/*) ;; *) echo "$f"; cat "$(duong_bc "$f")" ;; esac; done < "$VIEC/bang-chung.txt" > "$TAM/bc.gop"
  ma "$TAM/bc.gop"
}
# Căn cứ của lớp 0: lời gốc của Minh, kèm mã của luật ra đề và mẫu đề.
chup_can_cu_0() {
  local f; { cat "$VIEC/de-tho.md"; for f in quy-trinh/ra-de.md mau/de-bai.md; do echo "nguồn: $f $(chup "$GOC/$f")"; done; } > "$TAM/can-cu-0.md"
  chup "$TAM/can-cu-0.md"
}
# khoa <lớp> <file bản>: mã phiên bản mà phiếu của lớp gắn vào
khoa() {
  local k; [ "$1" = 0 ] && { echo "$(chup "$VIEC/de-bai.md")-$(chup_can_cu_0)"; return; }
  k="$(chup "$2")-$(chup_de)"
  if [ "$1" = 1 ] && [ -f "$VIEC/bang-chung.txt" ]; then k="$k-$(ma_bang_chung)"; fi
  if [ "$1" = 6 ]; then if [ -d "$VIEC/anh" ]; then k="$k-$(chup_anh)"; else k="$k-thieuanh"; fi; fi
  echo "$k"
}
anh_cua() { (cd "$LUU/anh-$1" && find . -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' \) | sed 's#.*/##' | LC_ALL=C sort); }
# Kiểm trên bộ ảnh đã chụp: đủ hai khổ, và chụp từ đúng bản đem chấm.
kiem_anh() { # <mã phiên bản lớp 6>
  local a="${1##*-}"
  [ -d "$LUU/anh-$a" ] || loi "lớp 6 cần ảnh chụp bản hiển thị trong anh/, kể cả khi đầu ra là Markdown."
  [ "$(cut -c1-8 "$LUU/anh-$a/nguon.txt" 2>/dev/null)" = "${1%%-*}" ] \
    || loi "ảnh trong anh/ không chụp từ bản đang chấm. Chụp lại rồi ghi mã ${1%%-*} vào anh/nguon.txt."
  { anh_cua "$a" | grep -q '^may-tinh' && anh_cua "$a" | grep -q '^dien-thoai'; } \
    || loi "lớp 6 cần ảnh cả hai khổ: anh/may-tinh*.png và anh/dien-thoai*.png."
}
# Sổ chạy: lệnh tự ghi giờ, bước, mã phiên bản, kết quả. Bếp trưởng không sửa tay. Dùng để lần lại đúng thứ tự.
so_chay() { echo "$(date '+%Y-%m-%d %H:%M:%S') · $*" >> "$VIEC/so-chay.txt"; }
# Trạng thái repo lúc gửi: commit, kèm "+đang sửa" khi có nội dung chưa commit, "+chưa đẩy" khi commit chưa lên remote.
repo_luc_gui() {
  (cd "$GOC"; c="$(git rev-parse --short HEAD 2>/dev/null || echo ?)"
   [ -z "$(git status --porcelain --untracked-files=no 2>/dev/null | grep -v 'so-chay.txt')" ] || c="$c+đang sửa"
   [ -n "$(git branch -r --contains HEAD 2>/dev/null)" ] || c="$c+chưa đẩy"; echo "$c")
}
so_hang() { echo $1 | tr ' ' '\n' | sort -u | wc -l | tr -d ' '; }

# ---------- Gọi AI ----------

# Repo riêng tư nằm trong thư mục con của repo này, đã có trong .gitignore. erp/ là bản sao của
# repo riêng tư magentx-erp: thiết kế ERP nội bộ không đưa lên repo công khai này.
REPO_CON="erp"
# file_git: file Git đang theo dõi của repo này, cộng file của từng repo con kèm tiền tố thư mục.
file_git() {
  git -c core.quotepath=off ls-files
  local r; for r in $REPO_CON; do
    if [ -d "$GOC/$r/.git" ]; then git -C "$GOC/$r" -c core.quotepath=off ls-files | sed "s#^#$r/#"; fi
  done
}
# file_git_duoi <đường dẫn>: file Git đang theo dõi đúng bằng đường dẫn đó hoặc nằm trong thư mục đó.
file_git_duoi() { local d="${1%/}"; file_git | awk -v d="$d" '$0==d || index($0, d "/")==1'; }

# tao_ban_sao <ai> [mã đề]: bản sao tạm, chỉ gồm luật, tiêu chuẩn, mẫu, lệnh và các nguồn nêu ở mục 8 của đề.
# Tài liệu khác trong repo không được chép, vì lượt này không cần. Nguồn trong repo con (erp/) cũng tính.
# Nguồn nêu ở mục 8 của đề lấy từ bản chụp theo mã đề, nên mọi người chấm cùng lượt đọc cùng một nội dung.
tao_ban_sao() {
  local dich f h; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && { git -c core.quotepath=off ls-files AGENTS.md CLAUDE.md GEMINI.md quy-trinh tieu-chuan mau cong-cu; nguon_cua_de | while IFS= read -r f; do [ -z "$f" ] || file_git_duoi "$f"; done; } | grep -v '^\(erp/\)\{0,1\}viec/' | LC_ALL=C sort -u \
    | while IFS= read -r f; do [ -f "$f" ] && echo "$f"; done | tar -cf - -T -) | (cd "$dich" && tar -xf -)
  if [ -n "${2:-}" ]; then
    while read -r _ f h; do if [ -n "$f" ]; then mkdir -p "$dich/$(dirname "$f")"; cp "$LUU/$h.md" "$dich/$f" || { echo "  ✗ mất bản chụp của nguồn $f" >&2; return 1; }; fi; done <<< "$(grep '^nguồn: ' "$LUU/$2.md" || true)"
  fi
  # File đã lên Git nhưng đang sửa dở trên máy cũng phải qua chốt quét khoá.
  (cd "$dich" && find . -type f | while IFS= read -r f; do quet_khoa "$f" || exit 1; done) || return 1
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
      codex)
        # Codex nhận ảnh đính kèm thẳng vào đề, không phải tự tìm mở file.
        local kem=() x; for x in anh/*.png anh/*.jpg; do [ -f "$x" ] && kem+=(-i "$x"); done
        codex exec --skip-git-repo-check --ephemeral --sandbox read-only -o "$ra" ${kem[@]+"${kem[@]}"} -- "$noi_dung" < /dev/null > "$log" 2>&1 ;;
      gemini) gemini -p "$noi_dung" < /dev/null > "$ra" 2> "$log" ;;
      *) echo "Chưa biết cách gọi $ai" > "$log"; exit 1 ;;
    esac
  ) || { echo "  ✗ $ai lỗi, xem $log" >&2; return 1; }
  [ -s "$ra" ] || { echo "  ✗ $ai không trả về gì, xem $log" >&2; return 1; }
  echo "  ✓ $ai xong"
}

# Mọi file nêu ở mục 8 của đề phải có trên Git và còn trên máy; mục 8 phải nói rõ tài liệu gốc.
kiem_nguon() {
  local f
  sed -n '/^## 8\./,$p' "$VIEC/de-bai.md" | grep -q '^- Tài liệu gốc: .' \
    || loi "mục 8 của de-bai.md thiếu dòng \"- Tài liệu gốc: …\". Chưa có thì ghi \"chưa có\"."
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    { [ -e "$GOC/$f" ] && (cd "$GOC" && file_git | grep -xF -- "$f" >/dev/null); } \
      || loi "đề dẫn tới $f nhưng file này chưa có trên Git hoặc đã mất, người chấm sẽ không thấy."
  done <<< "$(nguon_cua_de)"
}

# ---------- Tầng 2 · Làm ----------

buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"; kiem_nguon
  local k0 kd; k0="$(khoa 0)"; kd="$(chup_de)"
  con_gia_tri 0 "$k0" \
    || loi "lớp 0 chưa đóng trên đúng đề và lời gốc hiện tại. Phản biện và sửa đề trước khi giao làm."
  # Phiếu đang dùng cho đúng đề này còn Chặn thì cần lời Minh gắn với đúng mã đề.
  local c0="$VIEC/cham/lop-0/cham-lai-$k0.can"; [ -f "$c0" ] || c0="$(can_cua 0 "$(luot_cuoi 0)")"
  if ! het_chan "$c0" && ! grep -q "^- Lớp 0 · Minh cho giao làm · mã $k0 · ." "$TH"; then
    loi "đề còn lỗi Chặn chưa đóng. Hỏi Minh trước khi giao làm, rồi ghi dòng \"- Lớp 0 · Minh cho giao làm · mã $k0 · <lỗi Minh đã xem; lời Minh>\"."
  fi
  grep -q 'Loại việc:\*\* *phần mềm chạy được' "$LUU/${k0%%-*}.md" \
    && loi "lệnh này mới thu được văn bản, chưa thu được bản chạy. Làm bước bàn giao bản chạy trước (quy trình phần B)."
  { [ -f "$VIEC/danh-tinh.txt" ] || [ -d "$VIEC/cham/lop-1" ] || ls "$VIEC"/ban-gop-*.md >/dev/null 2>&1; } && loi "việc này đã làm rồi (có danh-tinh.txt, bản gộp hoặc phiếu lớp 1). Cần làm lại thì chuyển ban-lam/, danh-tinh.txt, lam-theo-de.txt, mọi ban-gop-*.md và cham/lop-1 trở đi vào một thư mục lưu, để bản gộp được lập lại từ bản làm mới."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$LUU/${k0%%-*}.md"; echo "</de-bai>"
  } > "$de"

  so_chay "làm · bắt đầu · lớp 0 đã đóng trên mã đề $k0 · $ds"
  echo "Làm độc lập · mã đề $k0 · $ds"
  local pids="" ai
  for ai in $ds; do
    goi_ai "$ai" "$(tao_ban_sao "$ai" "$kd")" "$de" "$TAM/$ai.md" & pids="$pids $!"
  done
  local hong=0 p; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local arr=() i j t; for ai in $ds; do arr+=("$ai"); done
  for ((i=${#arr[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${arr[i]}"; arr[i]="${arr[j]}"; arr[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"; echo "$k0 $kd" > "$VIEC/lam-theo-de.txt"
  for ai in "${arr[@]}"; do
    mv "$TAM/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  for ((i=0; i<n; i++)); do so_chay "làm · xong · ban-${chu[i]} · mã $(ma "$VIEC/ban-lam/ban-${chu[i]}.md")-$kd"; done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

# ---------- Sổ phiếu: mỗi lượt có một danh sách phiếu phải có ----------
# cham/lop-<số>/luot-<số>.can và cham-lai-<mã phiên bản>.can: mỗi dòng "<file phiếu> <mã phiên bản>".

# chan_trong <phiếu>: số lỗi Chặn. Báo lỗi khi bảng thiếu, cụt, sai tiêu đề, hoặc không có dòng Chặn nào.
chan_trong() {
  awk '
    /^## /{ trong=($0 ~ /^## Lỗi (mới|của bản này)/); next }
    trong && co && !/^[ ]*\|/ && /\|.*\|/ { sai=1 }
    trong && /^[ ]*\|/ {
      d=$0; gsub(/\\\|/,"/",d); sub(/[ ]+$/,"",d); if (d !~ /\|$/) { sai=1; next }; c=split(d, o, "|"); m=o[2]; gsub(/[* ]/,"",m)
      if (c!=7) { sai=1; next }
      if (m=="Mức") { t=$0; gsub(/[* ]/,"",t); if (t!="|Mức|Vịtrí|Lỗi|Căncứ|Cáchsửa|") sai=1; co=1; next }
      if (m ~ /^:?-+:?$/) { for (i=2;i<=6;i++) { g=o[i]; gsub(/ /,"",g); if (g !~ /^:?-+:?$/) sai=1 }; if (co) gach=1; next }
      if (!co || !gach) { sai=1; next }
      if (m=="Chặn") { dong++; l=o[4]; gsub(/[*. ]/,"",l); if (l!="Khôngcó") n++ }
      else if (m!="Nênsửa" && m!="Gợiý") sai=1
    }
    END{ if (sai || !co || !gach || !dong) exit 1; print n+0 }' "$1"
}

dung_khung() { # <file .can>: mọi phiếu đúng khung, trừ dòng ghi "khung-cu" (phiếu có trước khi lệnh đặt khung)
  local d ten k cu; d="$(dirname "$1")"
  while read -r ten k cu; do [ "$cu" = khung-cu ] || chan_trong "$d/$ten" >/dev/null || return 1; done < "$1"
}

du_phieu() { # <file .can>: đủ phiếu, mỗi phiếu ghi đúng mã phiên bản ở dòng đầu
  [ -s "$1" ] || return 1
  local d ten k; d="$(dirname "$1")"
  while read -r ten k _; do
    [ -s "$d/$ten" ] && head -1 "$d/$ten" | grep -q "mã $k " || return 1
  done < "$1"
}

het_chan() { # <file .can>: mọi phiếu đúng khung và không còn Chặn
  local d ten k n; d="$(dirname "$1")"
  while read -r ten k _; do n="$(chan_trong "$d/$ten")" && [ "$n" = 0 ] || return 1; done < "$1"
}

# Ít nhất một hãng ở lượt này kết luận "Dùng được" (luật C3).
co_dung_duoc() {
  local d ten k; d="$(dirname "$1")"
  while read -r ten k _; do
    awk '/^## /{t=($0 ~ /^## Kết luận/); next} t && NF {gsub(/[*_]/,""); sub(/^[ ]+/,""); print; exit}' "$d/$ten" | grep -q '^Dùng được' && return 0
  done < "$1"; return 1
}

# dat_chan <lớp> <file .can> <nhãn> <1 nếu đã tới hạn>: hết Chặn; hoặc đã tới hạn và mỗi lỗi Chặn có một dòng "còn mở".
dat_chan() {
  het_chan "$2" && return 0
  [ "$4" = 1 ] || return 1
  local d ten k c tong=0; d="$(dirname "$2")"
  while read -r ten k _; do c="$(chan_trong "$d/$ten")" || return 1; tong=$((tong+c)); done < "$2"
  [ "$(grep -Ec "^- Lớp $1 · (còn mở|đã hết) · $3 · ." "$TH" 2>/dev/null || true)" -ge "$tong" ]
}
# Trần đếm từ lượt 1 của lớp, phần mới cũng nằm trong trần này.
toi_han_luot() { [ "$2" -ge "$TOI_DA" ] && echo 1 || echo 0; }
# Hãng nào từng nêu Chặn thì phải có phiếu ở lượt cuối, tức là xác nhận trên đúng bản đem đóng (luật C3).
du_hang_xac_nhan() { # <lớp> <lượt cuối>
  local i ten k c ai con=" " d="$VIEC/cham/lop-$1"
  for ((i=1; i<=$2; i++)); do
    while read -r ten k _; do c="$(chan_trong "$d/$ten" 2>/dev/null || echo 0)"; ai="${ten##*-boi-}"; ai="${ai%.md}"
      [ "$c" = 0 ] || grep -q -- "-boi-$ai\.md " "$(can_cua "$1" "$2")" || con="$con$ai "
    done < "$(can_cua "$1" "$i")"
  done
  [ "$con" = " " ]
}
# Lớp đã hết lượt thì chấm lại tới lần thứ hai mà còn Chặn cũng là tới hạn. Còn lượt thì phải dùng lượt.
toi_han_lai() { [ "$(luot_cuoi "$1")" -ge "$TOI_DA" ] || { echo 0; return; }; [ "$(ls "$VIEC/cham/lop-$1"/cham-lai-*.can 2>/dev/null | wc -l | tr -d ' ')" -ge 2 ] && echo 1 || echo 0; }

luot_cuoi() { # <lớp>: số lượt lớn nhất đã mở, 0 nếu chưa có
  local f n max=0
  for f in "$VIEC/cham/lop-$1"/luot-*.can; do
    [ -f "$f" ] || continue
    n="$(basename "$f" .can | cut -d- -f2)"; [ "$n" -gt "$max" ] && max="$n"
  done
  echo "$max"
}

can_cua() { echo "$VIEC/cham/lop-$1/luot-$2.can"; }
khoa_luot() { awk 'NR==1{print $2}' "$(can_cua "$1" "$2")"; }

# Chỉ lớp 3 được bỏ, khi có ghi lý do và dòng Tri thức nghề ở mục 8 của đề hiện tại không nêu file nào.
duoc_bo() { [ "$1" = 3 ] && [ -f "$TH" ] && ! sed -n '/^## 8\./,$p' "$VIEC/de-bai.md" | grep -Eq '^- Tri thức nghề:.*(`|tri-thuc/)' && grep -q '^- Lớp 3 · không áp dụng · .' "$TH"; }

# Phần mới thêm giữa lớp thì tính lượt từ lúc thêm (luật C7).
moc_luot() { local m; m="$(sed -n "s/^- Lớp $1 · tính lượt từ \([0-9]*\) · ..*/\1/p" "$TH" 2>/dev/null | sort -n | tail -1)"; echo "${m:-1}"; }

# Lớp đóng: đủ số lượt kể từ phần mới nhất, lượt nào cũng đủ phiếu; lượt cuối không còn Chặn và có ít nhất
# một hãng chấm Dùng được, hoặc đã đủ 5 lượt và mọi Chặn còn lại được ghi là còn mở;
# và dòng đóng mang đúng mã phiên bản đã chấm ở lượt cuối.
lop_da_dong() {
  duoc_bo "$1" && return 0
  local n i; n="$(luot_cuoi "$1")"
  for ((i=1; i<=n; i++)); do du_phieu "$(can_cua "$1" "$i")" && dung_khung "$(can_cua "$1" "$i")" || return 1; done
  # Dòng cuối cùng về trạng thái lớp phải là dòng đóng; dòng "mở lại" sau đó làm kết quả cũ hết dùng được.
  local c h; c="$(can_cua "$1" "$n")"; h="$(toi_han_luot "$1" "$n")"
  dat_chan "$1" "$c" "lượt $n" "$h" || return 1
  # Thiếu lượt cho phần mới, thiếu Dùng được, hay hãng nêu lỗi chưa xác nhận: chỉ đóng được khi tới hạn và có ghi còn mở.
  if [ $((n - $(moc_luot "$1") + 1)) -lt "$SO_LUOT" ] || ! co_dung_duoc "$c" || ! du_hang_xac_nhan "$1" "$n"; then
    [ "$h" = 1 ] && grep -Eq "^- Lớp $1 · (còn mở|đã hết) · lượt $n · ." "$TH" || return 1
  fi
  grep -E "^- Lớp $1 · (đóng|mở lại) · " "$TH" 2>/dev/null | tail -1 | grep -q "^- Lớp $1 · đóng · .*mã $(khoa_luot "$1" "$n")\$"
}

# Mã này có phiếu chấm lại còn dở hoặc còn Chặn: kết quả cũ của mã đó không dùng được nữa.
bi_bac() { local c="$VIEC/cham/lop-$1/cham-lai-$2.can"; [ -f "$c" ] && ! { du_phieu "$c" && dat_chan "$1" "$c" "chấm lại $(echo "$2" | cut -d- -f1,2)" "$(toi_han_lai "$1")"; }; }

# moc <lớp>: mã phiên bản duy nhất được dùng làm gốc đối chiếu, là lần chấm sạch gần nhất của lớp:
# lượt đóng, hoặc lần chấm lại sau đó. Lớp đang bị đòi chấm lại, hay đóng khi còn Chặn, thì không có gốc nào:
# bản đổi là phải chấm lại.
moc() {
  local d="$VIEC/cham/lop-$1" m c; [ ! -f "$d/can-cham-lai.txt" ] || return 0
  if [ -f "$d/moc.txt" ]; then m="$(cat "$d/moc.txt")"; else c="$(can_cua "$1" "$(luot_cuoi "$1")")"; het_chan "$c" || return 0; m="$(awk 'NR==1{print $2}' "$c")"; fi
  bi_bac "$1" "$m" || echo "$m"
}

khoa_goc3() { moc "$1" | cut -d- -f3; }

# dong_dc <lớp> <Giữ | Chấm lại> <phiếu>: phiếu đối chiếu có dòng kết luận này, kèm căn cứ.
dong_dc() { grep -Eq "^\| *\**(Lớp )?$1\** *\| *\**$2\** *\| *[^ |]" "$3"; }

# Số lần lớp đã bị mở lại. Phiếu đối chiếu ghi số này; lớp mở lại thêm lần nữa thì phiếu cũ hết giá trị.
lan_mo_lai() { grep -c "^- Lớp $1 · mở lại · ." "$TH" 2>/dev/null || true; }
dang_mo_lai() { grep -E "^- Lớp $1 · (đóng|mở lại) · " "$TH" 2>/dev/null | tail -1 | grep -q "· mở lại ·"; }

# Phiếu đối chiếu cho lớp này giữ kết quả từ một mốc còn dùng được.
doi_chieu_giu() { # <lớp> <mã mới>
  local f cu
  for f in "$VIEC/cham/doi-chieu"/*_"$2"-lop-*-boi-*.md; do
    [ -f "$f" ] || continue
    cu="$(basename "$f")"; cu="${cu%%_*}"
    if moc "$1" | grep -qx "$cu" && dong_dc "$1" "Giữ" "$f" && head -1 "$f" | grep -q " $1=$(lan_mo_lai "$1") "; then return 0; fi
  done
  return 1
}

# Kết quả của lớp có còn giá trị cho mã phiên bản này không: lớp đóng trên đúng bản đó, đã chấm lại
# trên bản đó không còn Chặn, hoặc phiếu đối chiếu của hãng khác Claude cho giữ.
con_gia_tri() { # <lớp> <mã phiên bản>
  duoc_bo "$1" && return 0
  lop_da_dong "$1" || return 1
  if bi_bac "$1" "$2"; then return 1; fi
  [ "$(khoa_luot "$1" "$(luot_cuoi "$1")")" = "$2" ] && return 0
  # Lớp 0 còn lượt thì phải chạy thêm lượt và đóng lại; hết lượt mới được dùng phiếu chấm lại.
  [ "$1" != 0 ] || [ "$(luot_cuoi 0)" -ge "$TOI_DA" ] || return 1
  [ -f "$VIEC/cham/lop-$1/cham-lai-$2.can" ] && return 0
  doi_chieu_giu "$1" "$2"
}

# Lớp 0 còn giá trị cho đề hiện tại, lớp 1 đến <k> còn giá trị cho bản này.
kiem_cac_lop() { # <lớp cuối> <file bản>
  local k hong=0
  con_gia_tri 0 "$(khoa 0)" || { echo "  ✗ lớp 0 chưa đóng, hoặc chưa có kết quả cho đề hiện tại" >&2; hong=1; }
  for k in 1 2 3 4 5 6 7; do
    [ "$k" -le "$1" ] || break
    con_gia_tri "$k" "$(khoa "$k" "$2")" || { echo "  ✗ lớp $k chưa đóng, hoặc chưa có kết quả cho bản $(khoa "$k" "$2")" >&2; hong=1; }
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

# cham_mot <tên bản cho người chấm thấy> <mã phiên bản> <ai> <lớp> <file phiếu> <lượt | lai>
# Nội dung gửi đi lấy từ bản chụp theo mã, nên sửa file giữa chừng không làm lệch phiếu.
cham_mot() {
  local ban="$1" k="$2" ai="$3" lop="$4" phieu="$5" luot="$6" ngay noi co_anh="" cu co_cu="" co_bc="" file de_bai
  local ra ten; ra="$(dirname "$phieu")"; ten="$(basename "$phieu" .md)"
  file="$LUU/${k%%-*}.md"; de_bai="$VIEC/de-bai.md"
  if [ "$lop" != 0 ]; then de_bai="$(echo "$k" | cut -d- -f2)"; de_bai="$LUU/$de_bai.md"; fi
  ngay="$(date +%d/%m/%Y)"; noi="$(tao_ban_sao "$ai" "$(echo "$k" | cut -d- -f2)")"
  # Lớp 1 nhận thêm bằng chứng nằm trong hồ sơ việc mà tiêu chí nghiệm thu đòi, liệt kê ở bang-chung.txt.
  if [ "$lop" = 1 ] && [ -f "$VIEC/bang-chung.txt" ]; then
    # Chụp một lần khi mở lượt; người bù phiếu trong cùng lượt nhận đúng bộ đó.
    local bo="$TAM/bang-chung-${ten%-boi-*}"
    if [ ! -d "$bo" ]; then mkdir -p "$bo"; while IFS= read -r cu; do [ -z "$cu" ] || cp "$(duong_bc "$cu")" "$bo/"; done < "$VIEC/bang-chung.txt"; fi
    cp -R "$bo" "$noi/bang-chung"; co_bc=1
    so_chay "bằng chứng gửi lớp 1 · $(cat "$noi"/bang-chung/* | { sha256sum 2>/dev/null || shasum -a 256; } | cut -c1-8) · $ai"
  fi
  local de="$TAM/de-cham-lop$lop-$ten.md" tho="$TAM/lop$lop-$ten.md"
  if [ "$lop" = 6 ] && [ -d "$LUU/anh-${k##*-}" ]; then cp -R "$LUU/anh-${k##*-}" "$noi/anh"; co_anh=1; fi
  # Phiếu lượt trước: của chính người chấm; người chấm mới nhận mọi phiếu lượt trước làm bàn giao.
  local ds_cu=""
  if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
    # Lấy phiếu gần nhất của chính người này, kể cả khi họ vắng một vài lượt.
    local j; for ((j=luot-1; j>=1; j--)); do
      for cu in "$ra"/luot-$j-*-boi-"$ai".md; do [ -f "$cu" ] && { ds_cu="$ds_cu $(basename "$cu")"; co_cu=1; }; done
      [ -z "$co_cu" ] || break
    done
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
      if [ -n "$co_cu" ]; then echo "Đây là lượt $luot. Bếp trưởng đã sửa bản theo phiếu gần nhất của bạn, kèm dưới đây. Xác nhận từng lỗi Chặn bạn đã nêu."
      else echo "Đây là lượt $luot, và là lần đầu bạn chấm lớp này. Các phiếu lượt trước dưới đây của người chấm khác, bàn giao cho bạn."; fi
      echo "Trước hết, với từng lỗi trong phiếu lượt trước, kiểm trên bản mới: Đã đóng, Chưa đóng, hay Đóng sai (sửa làm sinh lỗi khác hoặc lý do bỏ không đứng vững). Sau đó soi tiếp bản mới như lượt đầu, kể cả lỗi do chính lần sửa sinh ra."
    fi
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Mở xem từng ảnh trước khi chấm, và ở dòng Ảnh đã xem ghi từng ảnh theo dạng: <tên file> · đã mở. Ảnh nào không mở được thì ghi: <tên file> · không mở được."
    [ -n "$co_bc" ] && echo "Thư mục bang-chung/ có các phiếu và hồ sơ mà tiêu chí nghiệm thu cần đối chiếu."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $k."
    echo "Bảng \"Lỗi của bản này\" gồm cả lỗi cũ chưa đóng hoặc đóng sai, xếp lại mức theo bản hiện tại. Giữ nguyên dòng tiêu đề của bảng. Cột Mức chỉ ghi đúng một trong ba: Chặn, Nên sửa, Gợi ý. Không có lỗi Chặn thì vẫn có một dòng Chặn, cột Lỗi ghi Không có. Mọi dòng đúng năm cột; trong ô cần dấu gạch đứng thì viết \\|. Lệnh đọc bảng này; sai khung thì phiếu bị loại."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Ai chấm mặc định | Câu hỏi | Căn cứ chấm | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    dong_cua_lop "$lop"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$QT" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      echo; echo "<loi-goc-cua-minh>"; grep -v "^nguồn: " "$LUU/${k##*-}.md"; echo "</loi-goc-cua-minh>"
    else
      echo; echo "<de-bai>"; cat "$de_bai"; echo "</de-bai>"
    fi
    if [ -n "$ds_cu" ]; then
      for cu in $ds_cu; do
        echo; echo "<phieu-luot-truoc file=\"$cu\">"; cat "$ra/$cu"; echo "</phieu-luot-truoc>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$TH"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$k\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  so_chay "chấm$([ "$lop" = 1 ] && cham_bu && echo ' bù' || true) · bắt đầu · lớp $lop · lượt $luot · mã $k · $ai · repo $(repo_luc_gui)"
  [ -f "$TAM/ten-$ten" ] || echo "$ban" > "$TAM/ten-$ten"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  chan_trong "$tho" >/dev/null || { echo "  ✗ phiếu của $ai sai khung bảng lỗi, đã loại: $tho" >&2; return 1; }
  if [ "$lop" = 6 ]; then
    local xem; xem="$(awk '/^[* ]*Ảnh đã xem/ && !co {t=1; co=1} /^## /{t=0} t' "$tho")"
    if echo "$xem" | grep -Eq 'không mở|chưa mở|chưa xem'; then echo "  ✗ phiếu lớp 6 của $ai báo có ảnh chưa mở được, đã loại: $tho" >&2; return 1; fi
    while IFS= read -r cu; do echo "$xem" | tr ';,' '\n\n' | sed -E 's/^[-* ]*(Ảnh đã xem:)?[* ]*//; s/[`*]//g; s/[. ]+$//' | grep -qxF "$cu · đã mở" || { echo "  ✗ phiếu lớp 6 của $ai không ghi \"$cu · đã mở\", đã loại: $tho" >&2; return 1; }; done <<< "$(anh_cua "${k##*-}")"
  fi
  # Chỉ phiếu hợp lệ mới vào cham/, kèm đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $(cat "$TAM/ten-$ten") · mã $k · lớp $lop · lượt $luot · $ai -->"; cat "$tho"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
  so_chay "chấm$([ "$lop" = 1 ] && cham_bu && echo ' bù' || true) · xong · lớp $lop · lượt $luot · mã $k · $ai · $(chan_trong "$tho") Chặn"
}

PIDS=""
kiem_nguoi_cham() { # <lớp> <ds AI>
  can_lenh "$2"
  [ "$1" != 2 ] || [ "$(so_hang "$2")" -ge 2 ] || loi "lớp 2 · Logic cần ít nhất hai hãng."
  [ "$(echo $2 | tr ' ' '\n' | sort -u)" != claude ] || loi "lớp $1 cần ít nhất một hãng khác Claude, vì bếp trưởng là Claude."
  if [ "$1" = 1 ] && [ "$(so_ban_lam)" = 1 ]; then
    local tg; tg="$(awk '{print $2}' "$VIEC/danh-tinh.txt" | sort -u)"
    [ "$(echo $2 | tr ' ' '\n' | sort -u)" != "$tg" ] || loi "không có ai chấm ngoài chính người làm ($tg). Thêm phụ bếp bằng AI=\"…\"."
  fi
}

# mo_so <file .can> <các dòng phiếu cần có>: mở sổ, hoặc thay người cho phiếu còn thiếu của sổ dở.
# Phiếu đã có của đúng phiên bản thì giữ. Bản hoặc đề đổi giữa chừng thì chấm lại cả lượt.
mo_so() {
  local can="$1" moi="$2" d ten k; d="$(dirname "$can")"; mkdir -p "$d"
  {
    [ -f "$can" ] && while read -r ten k; do
      if echo "$moi" | grep -q " $k\$" && [ -s "$d/$ten" ]; then echo "$ten $k"; fi
    done < "$can"
    echo "$moi"
  } | awk 'NF && !co[$1]++' > "$can.tmp"
  while read -r ten k; do
    [ ! -s "$d/$ten" ] || head -1 "$d/$ten" | grep -q "mã $k " || rm "$d/$ten"
  done < "$can.tmp"
  mv "$can.tmp" "$can"
}

# Lớp mở lại: phiếu chấm lại trước đó dựa trên căn cứ đã bị bác, cất riêng một lần.
cat_phieu_cu() {
  local d="$VIEC/cham/lop-$1" b; b="$d/da-bac-$(lan_mo_lai "$1")"
  if dang_mo_lai "$1" && [ ! -d "$b" ]; then mkdir -p "$b"; rm -f "$d/moc.txt"; ls "$d"/cham-lai-* >/dev/null 2>&1 && mv "$d"/cham-lai-* "$b/"; fi; true
}

# mo_phieu <lớp> <lượt | lai> <file .can> <tên bản> <file bản> <ds AI>: mở sổ, chưa gọi AI.
# Lượt đang dở thì bù trên đúng bản chụp của lượt đó, dù file trên máy đã sửa.
mo_phieu() {
  local lop="$1" luot="$2" can="$3" ban="$4" file="$5" ds="$6" chot="${7:-}" ai k tien moi=""
  k="$(awk 'NR==1{print $2}' "$can" 2>/dev/null || true)"
  if [ -n "$k" ] && [ -f "$LUU/${k%%-*}.md" ]; then ban="$(awk 'NR==1{print $1}' "$can")"; ban="${ban%-boi-*}"; ban="${ban#luot-"$luot"-}"; ban="${ban#cham-lai-"$k"-}"
  else k="${chot:-$(khoa "$lop" "$file")}"; [ "$lop" != 6 ] || kiem_anh "$k"; fi
  if [ "$luot" = lai ]; then tien="cham-lai-$k-$ban"; else tien="luot-$luot-$ban"; fi
  for ai in $ds; do moi="$moi$tien-boi-$ai.md $k
"; done
  mo_so "$can" "$moi"
  if [ "$luot" != lai ]; then
    rm -f "$(dirname "$can")/moc.txt" "$(dirname "$can")/can-cham-lai.txt"
    cat_phieu_cu "$lop"
  fi
}
# goi_phieu <lớp> <lượt | lai> <file .can>: gọi AI cho phiếu còn thiếu trong sổ.
goi_phieu() {
  local lop="$1" luot="$2" can="$3" ai ten k ban d; d="$(dirname "$can")"
  while read -r ten k; do
    ai="${ten##*-boi-}"; ai="${ai%.md}"; ban="${ten%-boi-*}"; ban="${ban#luot-"$luot"-}"; ban="${ban#cham-lai-"$k"-}"
    [ -s "$d/$ten" ] && { echo "  = lớp $lop · $ai đã có phiếu"; continue; }
    echo "Lớp $lop · lượt $luot · $ban · mã $k · $ai"
    cham_mot "$ban" "$k" "$ai" "$lop" "$d/$ten" "$luot" < /dev/null & PIDS="$PIDS $!"
  done < "$can"
}

# Bản mà lớp chấm ở lượt 2 trở đi: bản bếp trưởng đã sửa trong lớp này.
ban_dang_sua() {
  case "$1" in 0) echo "de-bai" ;; 6|7) echo "ban-cuoi" ;; *) echo "ban-gop-$1" ;; esac
}
# Bản mà lớp chấm ở lượt 1: bản gộp mới nhất của các lớp trước (bỏ qua lớp không áp dụng).
ban_dau_vao() {
  case "$1" in
    0) echo "de-bai"; return ;; 1) echo "ban-gop-1"; return ;;
    6|7) # Tầng 4 làm việc trên ban-cuoi.md ngay từ lượt 1.
      [ -f "$VIEC/ban-cuoi.md" ] || loi "chưa có ban-cuoi.md. Chạy: cong-cu/chay-viec.sh lap-cuoi viec/…, rồi chụp ảnh từ bản đó."
      echo "ban-cuoi"; return ;;
  esac
  local k; if [ "$1" = 5x ]; then k=5; else k=$(( $1 - 1 )); fi
  while [ "$k" -ge 1 ]; do [ -f "$VIEC/ban-gop-$k.md" ] && { echo "ban-gop-$k"; return; }; k=$((k-1)); done
  loi "chưa có ban-gop nào làm đầu vào."
}

so_ban_lam() { [ -f "$VIEC/danh-tinh.txt" ] && wc -l < "$VIEC/danh-tinh.txt" | tr -d ' ' || echo 0; }

# Bản làm phải làm theo đúng đề, lời gốc và nguồn hiện tại. Áp cho mọi lượt và mọi lần chấm lại của lớp 1.
cham_bu() { grep -Eq '^- Lớp 1 · (chấm bù|dùng lại bản làm) · .' "$TH" 2>/dev/null; }
kiem_ban_lam() {
  if cham_bu; then return 0; fi
  [ "$(so_ban_lam)" -gt 0 ] || loi "chưa có bản làm nào từ bước lam. Bản có sẵn từ trước thì ghi dòng \"- Lớp 1 · chấm bù · <nguồn của ban-gop-1.md>\" vào tong-hop.md; việc đó không được tính là chạy đúng thứ tự."
  # Bản gộp đầu tiên phải lập từ bản làm của lần làm này.
  if [ -f "$VIEC/ban-gop-1.md" ]; then
    local b co=0
    for b in "$VIEC"/ban-lam/ban-*.md; do
      if cmp -s "$b" "$VIEC/ban-gop-1.md" || grep -q "^- Lớp 1 · gộp từ · .*$(ma "$b")" "$TH" 2>/dev/null; then co=1; fi
    done
    [ "$co" = 1 ] || loi "chưa rõ ban-gop-1.md lập từ bản làm nào. Ghi dòng \"- Lớp 1 · gộp từ · <ban-a> · mã <mã bản làm trong so-chay.txt>\"."
  fi
  [ "$(cat "$VIEC/lam-theo-de.txt" 2>/dev/null)" != "$(khoa 0) $(chup_de)" ] || return 0
  loi "bản làm được làm theo đề cũ hoặc nguồn cũ. Cho làm lại, hoặc ghi dòng \"- Lớp 1 · dùng lại bản làm · <mã đề cũ> → <mã đề mới> · <vì sao vẫn đáp ứng>\"."
}

# chuan_bi <lớp>: kiểm mọi điều kiện rồi in "<lượt>|<tên bản>|<ds AI>". Chưa gọi AI nào.
chuan_bi() {
  local lop="$1" n luot ban file truoc a ds="${AI:-}"
  n="$(luot_cuoi "$lop")"
  if [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$lop" "$n")"; then luot="$n"; else luot=$((n+1)); fi
  [ "$lop" != 1 ] || kiem_ban_lam
  if [ "$luot" = 1 ]; then
    if [ "$lop" = 1 ] && [ "$(so_ban_lam)" -gt 1 ]; then
      con_gia_tri 0 "$(khoa 0)" || loi "lớp 0 chưa đóng trên đề hiện tại."
      ds="${ds:-$(lop_ai_mac_dinh 1)}"; kiem_nguoi_cham 1 "$ds"; echo "1|cheo|$ds"; return
    fi
    ban="$(ban_dau_vao "$lop")"; file="$VIEC/$ban.md"
    [ -f "$file" ] || loi "chưa có $ban.md. Chỉ có một bản làm thì chép bản đó thành ban-gop-1.md."
    truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
    [ "$lop" = 0 ] || kiem_cac_lop "$truoc" "$file" || loi "chưa mở được lớp $lop trên $ban.md."
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))\$" "$TH" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    [ "$lop" = 0 ] || con_gia_tri 0 "$(khoa 0)" || loi "đề đã đổi mà lớp 0 chưa có kết quả cho đề hiện tại."
    ban="$(ban_dang_sua "$lop")"; file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
    local tinh=$((luot - $(moc_luot "$lop") + 1))
    if [ "$tinh" -gt "$SO_LUOT" ] && [ "$n" != "$luot" ] && ! dang_mo_lai "$lop" && ! grep -q "^- Lớp $lop · mở lượt $luot · ." "$TH"; then
      [ "$(khoa_luot "$lop" "$n")" != "$(khoa "$lop" "$file")" ] \
        || loi "lớp $lop đã đủ lượt trên đúng bản này. Hết Chặn và có hãng chấm Dùng được thì ghi dòng đóng. Còn Chặn thì sửa bản, hoặc đổi người, đổi căn cứ và ghi dòng \"- Lớp $lop · mở lượt $luot · <đã đổi gì>\"."
    fi
    # Trần (Minh chốt 19/12/2026): mỗi lớp tối đa 5 lượt, kể cả khi có phần mới hay bản đổi.
    # Việc bắt đầu trước ngày đó được thêm đúng một lượt xác nhận mỗi lớp, ghi dòng "lượt xác nhận".
    if [ "$luot" -gt "$TOI_DA" ] && [ "$n" != "$luot" ] && ! grep -q "^- Lớp $lop · lượt xác nhận $luot · ." "$TH"; then
      loi "lớp $lop đã đủ $TOI_DA lượt. Theo luật C5: còn Chặn thì ghi mỗi lỗi một dòng \"- Lớp $lop · còn mở · lượt $n · <lỗi>\" rồi ghi dòng đóng; bản đổi sau đó thì chấm lại bằng BAN=<tên bản>."
    fi
  fi
  if [ -z "$ds" ]; then
    if [ "$lop" != 1 ]; then ds="$(lop_ai_mac_dinh "$lop")"
    elif [ "$(so_ban_lam)" = 1 ]; then ds="$(lop_ai_mac_dinh 1)"   # một bản làm: cần người chấm khác người làm
    else ds="$(lop_ai_mac_dinh 1g)"; fi
  fi
  # Không chỉ định người chấm thì hãng nào từng nêu Chặn ở lớp này được gọi lại để xác nhận (luật C3).
  if [ -z "${AI:-}" ] && [ "$luot" -ge "$SO_LUOT" ]; then
    local x t _k; for ((x=1; x<luot; x++)); do while read -r t _k; do
      a="${t##*-boi-}"; a="${a%.md}"; case " $ds " in *" $a "*) ;; *) [ "$(chan_trong "$VIEC/cham/lop-$lop/$t" 2>/dev/null || echo 0)" = 0 ] || ds="$ds $a" ;; esac
    done < "$(can_cua "$lop" "$x")"; done
  fi
  kiem_nguoi_cham "$lop" "$ds"
  echo "$luot|$ban|$ds"
}

mo_lop() { # <lớp> <kết quả chuan_bi>: mở sổ
  local lop="$1" luot ban ds; IFS='|' read -r luot ban ds <<< "$2"
  if [ "$ban" = cheo ]; then mo_cheo "$ds"; else mo_phieu "$lop" "$luot" "$(can_cua "$lop" "$luot")" "$ban" "$VIEC/$ban.md" "$ds" "${3:-}"; fi
}
goi_lop() { goi_phieu "$1" "${2%%|*}" "$(can_cua "$1" "${2%%|*}")"; }

# Lớp 1 lượt 1 khi có nhiều bản làm: mỗi phụ bếp chấm mọi bản trừ bản của mình.
mo_cheo() {
  local ds="$1" ban chu_ban ai co k moi=""
  while read -r ban chu_ban; do
    co=0; k="$(khoa 1 "$VIEC/ban-lam/$ban.md")"
    for ai in $ds; do [ "$ai" = "$chu_ban" ] || { co=1; moi="${moi}luot-1-$ban-boi-$ai.md $k
"; }; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mo_so "$(can_cua 1 1)" "$moi"
}

# Lớp đã đủ lượt, hết Chặn trên đúng bản hiện tại: không cần chạy thêm.
xong_tren_ban() { # <lớp> <file bản>
  local n; n="$(luot_cuoi "$1")"
  [ $((n - $(moc_luot "$1") + 1)) -ge "$SO_LUOT" ] && du_phieu "$(can_cua "$1" "$n")" && dat_chan "$1" "$(can_cua "$1" "$n")" "lượt $n" "$(toi_han_luot "$1" "$n")" \
    && { co_dung_duoc "$(can_cua "$1" "$n")" || { [ "$(toi_han_luot "$1" "$n")" = 1 ] && grep -q "^- Lớp $1 · còn mở · lượt $n · ." "$TH"; }; } \
    && [ "$(khoa_luot "$1" "$n")" = "$(khoa "$1" "$2")" ]
}
dang_do() { local n; n="$(luot_cuoi "$1")"; [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$1" "$n")"; }

cho_xong() {
  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chưa xong, xem nhat-ky/. Chạy lại đúng lệnh này để bù phiếu còn thiếu; AI hết lượt thì đổi người bằng AI=… hoặc AI_LOP_<số>=…"
  [ -n "$PIDS" ] || loi "không có phiếu nào được tạo."
}

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  kiem_nguon
  if [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."; fi
  local ai a b file ds k ten
  if [ -n "${BAN:-}" ]; then
    file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; [ "$LOP" = 1 ] && ds="${AI:-$(lop_ai_mac_dinh 1g)}"
    k="$(khoa "$LOP" "$file")"
    case "$BAN" in
      *.cai-loi)
        # Đo từng người chấm, nên không cần hai hãng. Người chấm thấy tên trung tính. Phiếu cất riêng, không tính cho việc đóng lớp.
        can_lenh "$ds"; [ "$LOP" != 6 ] || kiem_anh "$k"; mkdir -p "$VIEC/cham/lop-$LOP"; echo "Lớp $LOP · kiểm người chấm · $BAN · $ds"
        for ai in $ds; do
          local lan=1; while [ -e "$VIEC/cham/lop-$LOP/kiem-nguoi-cham-$BAN-$k-lan-$lan-boi-$ai.md" ]; do lan=$((lan+1)); done
          ten="kiem-nguoi-cham-$BAN-$k-lan-$lan-boi-$ai"; echo "$BAN" > "$TAM/ten-$ten"
          cham_mot "${BAN%.cai-loi}" "$k" "$ai" "$LOP" "$VIEC/cham/lop-$LOP/$ten.md" lai & PIDS="$PIDS $!"
        done ;;
      *)
        [ "$LOP" = 0 ] || con_gia_tri 0 "$(khoa 0)" || loi "đề đã đổi mà lớp 0 chưa có kết quả cho đề hiện tại."
        if dang_mo_lai "$LOP" && [ "$(luot_cuoi "$LOP")" -lt "$TOI_DA" ]; then loi "lớp $LOP đang mở lại. Chạy thêm một lượt của lớp (không dùng BAN), ghi xử lý và dòng đóng trước."; fi
        cat_phieu_cu "$LOP"
        [ "$LOP" != 1 ] || kiem_ban_lam
        kiem_nguoi_cham "$LOP" "$ds"
        mo_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$k.can" "$BAN" "$file" "$ds"
        goi_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$k.can" ;;
    esac
  elif [ "$LOP" = 6 ]; then
    # Hai lớp đi cùng nhau: kiểm điều kiện và mở sổ của cả hai trước khi gọi AI.
    # Một lớp thiếu phiếu thì chỉ bù lớp đó. Lớp đã xong trên đúng bản này thì không chạy thêm.
    a=""; b=""; local c6=1 c7=1 dot="$VIEC/cham/dot-6-7.txt" k6="" k7=""
    if [ -f "$dot" ]; then
      # Lần trước bị ngắt khi đang mở sổ: mở lại đúng hai lượt đã ghi, trên đúng bản đã chụp.
      a="$(sed -n 's/^a=//p' "$dot")"; b="$(sed -n 's/^b=//p' "$dot")"; k6="$(sed -n 's/^k6=//p' "$dot")"; k7="$(sed -n 's/^k7=//p' "$dot")"; c6=0; c7=0
    elif dang_do 6 || dang_do 7; then dang_do 6 || c6=0; dang_do 7 || c7=0
    elif [ -f "$VIEC/ban-cuoi.md" ]; then
      if xong_tren_ban 6 "$VIEC/ban-cuoi.md"; then c6=0; fi
      if xong_tren_ban 7 "$VIEC/ban-cuoi.md"; then c7=0; fi
      [ "$c6$c7" != 00 ] || loi "lớp 6 và 7 đã đủ lượt trên đúng bản này. Ghi dòng đóng."
    fi
    if [ "$c6" = 1 ]; then a="$(chuan_bi 6)" || exit 1; k6="$(khoa 6 "$VIEC/$(echo "$a" | cut -d'|' -f2).md")"; dang_do 6 || kiem_anh "$k6"; fi
    if [ "$c7" = 1 ]; then b="$(chuan_bi 7)" || exit 1; k7="$(khoa 7 "$VIEC/$(echo "$b" | cut -d'|' -f2).md")"; fi
    mkdir -p "$VIEC/cham"; printf 'a=%s\nb=%s\nk6=%s\nk7=%s\n' "$a" "$b" "$k6" "$k7" > "$dot.tmp"; mv "$dot.tmp" "$dot"
    if [ -n "$a" ]; then mo_lop 6 "$a" "$k6"; fi
    [ -z "${THU_NGAT:-}" ] || exit 9   # chỉ dùng trong bài thử
    if [ -n "$b" ]; then mo_lop 7 "$b" "$k7"; fi
    rm "$dot"
    if [ -n "$a" ]; then goi_lop 6 "$a"; fi
    if [ -n "$b" ]; then goi_lop 7 "$b"; fi
  elif [ "$LOP" = 7 ]; then loi "lớp 7 chạy cùng lớp 6: dùng cham … 6. Chấm lại riêng thì dùng BAN=<tên bản>."
  else a="$(chuan_bi "$LOP")" || exit 1; mo_lop "$LOP" "$a"; goi_lop "$LOP" "$a"; fi
  cho_xong
  # Chấm lại sạch: gỡ yêu cầu chấm lại, và bản này thành gốc đối chiếu mới của lớp.
  case "${BAN:-}" in ""|*.cai-loi) ;; *)
    if ! bi_bac "$LOP" "$k" && [ "$LOP" != 0 ] && [ "$k" != "$(cat "$VIEC/cham/lop-$LOP/moc.txt" 2>/dev/null || khoa_luot "$LOP" "$(luot_cuoi "$LOP")")" ]; then echo "$k" > "$VIEC/cham/lop-$LOP/moc.txt"; rm -f "$VIEC/cham/lop-$LOP/can-cham-lai.txt"; fi ;;
  esac
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

# ---------- Đối chiếu hai bản (luật C2) ----------

# Với mỗi lớp đã đóng mà chưa có kết quả cho bản mới, một hãng khác Claude đọc phần khác nhau
# và kết luận lớp đó giữ được kết quả hay phải chấm lại.
khac() { local m=0; diff "$@" || m=$?; [ "$m" -le 1 ] || loi "không so được hai bản chụp: ${*: -2}"; }
de_cua() { echo "$LUU/$(echo "$1" | cut -d- -f2).md"; }

# Nội dung nguồn thêm, bỏ và sửa giữa hai phiên bản.
khac_nguon() {
  local f h h2 a b; a="$(de_cua "$1")"; b="$(de_cua "$2")"; : > "$TAM/rong"
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    h="$(awk -v f="$f" '$1=="nguồn:" && $2==f{print $3}' "$a")"; h2="$(awk -v f="$f" '$1=="nguồn:" && $2==f{print $3}' "$b")"
    [ "$h" != "$h2" ] || continue
    { [ -z "$h" ] || [ -f "$LUU/$h.md" ]; } && { [ -z "$h2" ] || [ -f "$LUU/$h2.md" ]; } || loi "mất bản chụp của nguồn $f, không đối chiếu được. Chấm lại các lớp liên quan."
    echo; echo "--- nguồn $f$([ -n "$h" ] || echo ' (mới thêm)')$([ -n "$h2" ] || echo ' (đã bỏ)')"
    khac -U4 "$([ -n "$h" ] && echo "$LUU/$h.md" || echo "$TAM/rong")" "$([ -n "$h2" ] && echo "$LUU/$h2.md" || echo "$TAM/rong")" | sed '1,2d'
  done <<< "$(cat "$a" "$b" | awk '$1=="nguồn:"{print $2}' | LC_ALL=C sort -u)"
}

# Lớp có tiêu chuẩn riêng bị đổi giữa hai phiên bản thì luôn phải chấm lại (dòng 7 của bảng C2).
lop_doi_can_cu() {
  diff <(grep '^nguồn: ' "$(de_cua "$1")") <(grep '^nguồn: ' "$(de_cua "$2")") | sed -n 's/^[<>] nguồn: \([^ ]*\) .*/\1/p' | sort -u | while read -r f; do
    case "$f" in tieu-chuan/logic.md) echo 2 ;; tri-thuc/*) echo 3 ;; tieu-chuan/nhat-quan.md) echo 4 ;; tieu-chuan/an-toan.md) echo 5 ;; tieu-chuan/ui-ux.md) echo 6 ;; tieu-chuan/ngon-ngu.md) echo 7 ;; esac
  done; true
}

# Các lớp bắt buộc chấm lại khi gặp dòng <số> của bảng ở luật C2.
lop_bat_buoc() { sed -n '/^## C\./,/^## D\./p' "$QT" | sed -n "s/^ *| $1 · [^|]*| *\([0-9, ]*\).*/\1/p" | tr ',' ' '; }

mot_doi_chieu() { # <mã cũ> <mã mới> <các lớp> <ai>
  local cu="$1" moi="$2" lops="$3" ai="$4" l ten de tho noi dong d buoc=""; ten="${cu}_$moi-lop-$(echo $lops | tr -d " ")-boi-$ai"
  de="$TAM/de-doi-chieu-$ten.md"; tho="$TAM/doi-chieu-$ten.md"; noi="$(tao_ban_sao "$ai" "$(echo "$moi" | cut -d- -f2)")"
  khac -U4 "$LUU/${cu%%-*}.md" "$LUU/${moi%%-*}.md" > "$TAM/khac-ban-$ten"; { khac -U4 "$(de_cua "$cu")" "$(de_cua "$moi")"; khac_nguon "$cu" "$moi"; } > "$TAM/khac-de-$ten"
  {
    echo "Bạn đối chiếu hai phiên bản của một bản làm trong quy trình ra đề và chấm chéo của MagentX."
    echo "Các lớp sau đã chấm xong phiên bản cũ: $lops. Với từng lớp, đọc phần khác nhau và quyết định: kết quả cũ còn dùng được cho phiên bản mới, hay lớp đó phải chấm lại."
    echo "Chỉ ghi Giữ khi phần khác nhau không chứa gì thuộc câu hỏi và căn cứ của lớp đó. Nghi ngờ thì ghi Chấm lại. Không tìm lỗi khác."
    echo "Dòng đầu ghi số của mọi dòng trong bảng ở luật C2 mà phần khác nhau gặp phải. Sau đó là đúng một bảng Markdown, mỗi lớp một dòng. Không lời dẫn:"
    echo "Dòng thay đổi: <các số từ 1 đến 7, cách nhau bằng dấu phẩy; không gặp dòng nào thì ghi 0>"
    echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"; echo "| <số> | Giữ hoặc Chấm lại | <phần nào đổi, vì sao> |"
    echo; echo "<tam-lop>"; sed -n '/^| Lớp | Ai chấm/,/^$/p' "$QT"; echo "</tam-lop>"
    echo; echo "<luat-cham-lai>"; sed -n '/^## C\./,/^## D\./p' "$QT" | sed '$d'; echo "</luat-cham-lai>"
    echo; echo "<khac-nhau-cua-ban>"; sed '1,2d' "$TAM/khac-ban-$ten"; echo "</khac-nhau-cua-ban>"
    echo; echo "<khac-nhau-cua-de-va-nguon>"; cat "$TAM/khac-de-$ten"; echo "</khac-nhau-cua-de-va-nguon>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  dong="$(sed -nE 's/^[* ]*Dòng thay đổi:[* ]*(0|[1-7]( *, *[1-7])*)[*. ]*$/\1/p' "$tho" | head -1 | tr ',' ' ')"
  [ -n "$dong" ] || { echo "  ✗ phiếu đối chiếu thiếu dòng \"Dòng thay đổi\", hoặc dòng này không chỉ gồm số và dấu phẩy: $tho" >&2; return 1; }
  for l in $lops; do
    [ "$(grep -Ec "^\| *\**(Lớp )?$l\** *\| *\**(Giữ|Chấm lại)\** *\| *[^ |]" "$tho")" = 1 ] || { echo "  ✗ phiếu đối chiếu thiếu lớp $l, thiếu căn cứ, hoặc sai khung: $tho" >&2; return 1; }
  done
  for d in $dong; do [ "$d" = 0 ] || buoc="$buoc $(lop_bat_buoc "$d")"; done
  buoc="$buoc $(lop_doi_can_cu "$cu" "$moi" | tr '\n' ' ')"
  # Lớp mà bảng C2 bắt chấm lại thì không được Giữ, dù người đối chiếu ghi Giữ.
  for l in $buoc; do
    sed -E "s/^\| *\**(Lớp )?$l\** *\| *\**Giữ\** *\|/| $l | Chấm lại | (Lệnh đổi theo bảng C2, người đối chiếu ghi Giữ)/" "$tho" > "$tho.tmp" && mv "$tho.tmp" "$tho"
  done
  # Chỉ giữ dòng của các lớp được giao; dòng thừa không có giá trị.
  { echo "<!-- Đối chiếu: $cu → $moi · lớp $lops · $ai · số lần mở lại: $(for l in $lops; do printf '%s=%s ' "$l" "$(lan_mo_lai "$l")"; done)-->"; echo "Dòng thay đổi: $dong"; echo; echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"
    for l in $lops; do grep -E "^\| *\**(Lớp )?$l\** *\|" "$tho"; done; } > "$TAM/dc-$ten"
  # Khoá lớp phải chấm lại trước, lưu phiếu sau: bị ngắt giữa chừng thì vẫn còn khoá.
  for l in $lops; do if dong_dc "$l" "Chấm lại" "$TAM/dc-$ten"; then echo "$moi" > "$VIEC/cham/lop-$l/can-cham-lai.txt"; fi; done
  mv "$TAM/dc-$ten" "$VIEC/cham/doi-chieu/$ten.md"
  so_chay "đối chiếu · xong · $cu → $moi · lớp $lops· $ai"
  grep '^|' "$VIEC/cham/doi-chieu/$ten.md"
}

buoc_doi_chieu() {
  local file="$VIEC/$LOP.md" ai="${AI:-codex}" l k cu ds=""; [ -n "$LOP" ] && [ -f "$file" ] || loi "thiếu tên bản mới, ví dụ: doi-chieu viec/... ban-gop-4"
  can_lenh "$ai"; [ "$ai" != claude ] && [ "$(so_hang "$ai")" = 1 ] || loi "đối chiếu cần đúng một hãng khác Claude."
  mkdir -p "$VIEC/cham/doi-chieu"; : > "$TAM/cap"
  for l in 1 2 3 4 5 6 7; do
    { duoc_bo "$l" || ! lop_da_dong "$l"; } && continue
    k="$(khoa "$l" "$file")"; con_gia_tri "$l" "$k" && continue
    if [ "$l" = 1 ] && [ "$(echo "$k" | cut -d- -f3)" != "$(khoa_goc3 1)" ]; then echo "  Lớp 1: bằng chứng nghiệm thu đã đổi, phải chấm lại."; continue; fi
    if [ "$l" = 6 ]; then echo "  Lớp 6: chụp ảnh mới rồi chấm lại, không đối chiếu."; continue; fi
    # So với gốc duy nhất của lớp (luật C2).
    cu="$(moc "$l")"; if [ -n "$cu" ] && ! { [ -f "$LUU/${cu%%-*}.md" ] && [ -f "$(de_cua "$cu")" ]; }; then cu=""; fi
    [ -n "$cu" ] || { echo "  Lớp $l: phải chấm lại (đã có kết luận Chấm lại, kết quả cũ bị bác, hoặc máy này không còn bản cũ để so)."; continue; }
    echo "$cu $k $l" >> "$TAM/cap"
  done
  [ -s "$TAM/cap" ] || { echo "Không có lớp nào cần đối chiếu."; return; }
  while read -r cu k; do
    ds="$(awk -v a="$cu" -v b="$k" '$1==a && $2==b{printf "%s ", $3}' "$TAM/cap")"
    echo "Đối chiếu $cu → $k · lớp $ds· $ai"
    mot_doi_chieu "$cu" "$k" "$ds" "$ai" < /dev/null & PIDS="$PIDS $!"
  done < <(awk '{print $1, $2}' "$TAM/cap" | sort -u)
  cho_xong
  echo "Xong. Lớp ghi Chấm lại thì chạy: BAN=$LOP cong-cu/chay-viec.sh cham … <lớp>"
}

buoc_lap_cuoi() {
  [ ! -f "$VIEC/ban-cuoi.md" ] || loi "đã có ban-cuoi.md. Muốn lập lại thì chuyển file cũ đi."
  local b; b="$(ban_dau_vao 5x)"; kiem_cac_lop 5 "$VIEC/$b.md" || loi "các lớp Nội dung chưa đủ kết quả cho $b.md."
  cp "$VIEC/$b.md" "$VIEC/ban-cuoi.md"
  echo "Đã chép $b.md thành ban-cuoi.md · mã $(ma "$VIEC/ban-cuoi.md"). Chụp hai khổ từ bản này vào anh/, ghi mã này vào anh/nguon.txt, rồi chạy cham … 6."
}

# ---------- Trước khi trình Minh ----------

buoc_kiem() {
  local file="$VIEC/ban-cuoi.md" m; [ -f "$file" ] || loi "chưa có ban-cuoi.md"
  m="$(khoa 1 "$file")"
  # Bản gộp từ các file trong repo: file gốc phải còn đúng như lúc gộp.
  if head -1 "$file" | grep -q 'gop-file.sh'; then
    local ds=() f; while IFS= read -r f; do ds+=("$f"); done < <(sed -n 's/^===== FILE: \(.*\) =====$/\1/p' "$file")
    (cd "$GOC" && cong-cu/gop-file.sh "$TAM/gop-lai.md" "${ds[@]}" >/dev/null) && cmp -s "$TAM/gop-lai.md" "$file" \
      || loi "file gốc trong repo đã khác ban-cuoi.md. Gộp lại rồi chấm lại."
  fi
  kiem_cac_lop 7 "$file" || loi "ban-cuoi.md (mã $m) chưa đủ điều kiện trình Minh."
  if [ -f "$VIEC/ket-qua.md" ]; then
    grep -q "mã $m" "$VIEC/ket-qua.md" || loi "ket-qua.md ghi mã khác với bản hiện tại ($m): bản hoặc đề đã đổi sau khi Minh duyệt."
  fi
  so_chay "kiểm · đủ điều kiện · mã $m"
  echo "Đủ điều kiện · ban-cuoi.md · mã $m"
  local i; printf 'Số lượt đã chấm:'; for i in 0 1 2 3 4 5 6 7; do [ "$(luot_cuoi "$i")" = 0 ] || printf ' lớp %s: %s ·' "$i" "$(luot_cuoi "$i")"; done; echo
  grep '^- Lớp 3 · không áp dụng' "$TH" || true
  if grep -q '^- Lớp [0-7] · còn mở · ' "$TH"; then echo "Lỗi Chặn còn mở, chép vào ket-qua.md để Minh thấy khi duyệt:"; grep '^- Lớp [0-7] · còn mở · ' "$TH"; fi
  local l k; for l in 1 2 3 4 5 6 7; do
    k="$(khoa "$l" "$file")"
    if ! duoc_bo "$l" && [ "$(khoa_luot "$l" "$(luot_cuoi "$l")")" != "$k" ] && [ ! -f "$VIEC/cham/lop-$l/cham-lai-$k.can" ]; then
      echo "- Lớp $l · giữ kết quả theo phiếu đối chiếu trong cham/doi-chieu/"
    fi
  done
}

case "$BUOC" in doi-chieu) buoc_doi_chieu ;; lap-cuoi) buoc_lap_cuoi ;; *) "buoc_$BUOC" ;; esac
