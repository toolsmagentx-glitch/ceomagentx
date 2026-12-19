#!/usr/bin/env bash
# Thử chay-viec.sh bằng AI giả trong một bản sao tạm. Không gọi AI thật, không tốn lượt.
#   cong-cu/thu-chay-viec.sh
set -uo pipefail
GOC="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d "${TMPDIR:-/tmp}/thu-XXXXXX")"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/repo" "$T/bin"
(cd "$GOC" && tar --exclude=./.git --exclude=./viec -cf - .) | (cd "$T/repo" && tar -xf -)
cd "$T/repo"; git init -q; git add -A; git -c user.name=t -c user.email=t@t commit -qm t
R=cong-cu/chay-viec.sh

# AI giả. CUT=1: bảng cụt. CHAN=1: phiếu còn Chặn. HONG="tên": AI đó lỗi. KHUNG=sai: phiếu thiếu bảng. DC="Chấm lại": kết luận đối chiếu.
cat > "$T/bin/gia" <<'G'
#!/usr/bin/env bash
ten="$(basename "$0")"; ra=/dev/stdout; de=""; cp=0
while [ $# -gt 0 ]; do case "$1" in -p) cp=1 ;; -o) ra="$2"; shift ;; -i) ANH="${ANH:-}x"; shift ;; --) ;; *) de="$1" ;; esac; shift; done
printf '%s' "$de" > "$GHI/$ten-$$.de"; printf '%s' "${ANH:-}" > "$GHI/../anh-$ten"
[ "$ten" = codex ] || [ "$cp" = 1 ] || exit 1   # claude và gemini phải được gọi bằng -p
case " ${HONG:-} " in *" $ten "*) exit 1 ;; esac
if [ -n "${DOI:-}" ]; then echo "đổi giữa chừng" >> "$DOI"; fi
if printf '%s' "$de" | grep -q 'đối chiếu hai phiên bản'; then
  { echo "Dòng thay đổi: ${DONG:-0}"; echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"; for l in 1 2 3 4 5 6 7; do echo "| $l | ${DC:-Giữ} | x |"; done; } > "$ra"; exit 0
fi
{ echo "**Ảnh đã xem:**"; [ -z "${SOT:-}" ] || { echo "## Căn cứ"; echo "Mẫu dòng Ảnh đã xem:"; }; for a in $(ls anh 2>/dev/null); do if [ "$a" = "${QUEN:-}" ]; then echo "$a · không mở được (chưa ghi được: $a · đã mở)"; elif [ "$a" = "${VIDU:-}" ]; then echo "Ví dụ: $a · đã mở"; else echo "$a · đã mở"; fi; done; echo "## Kết luận"; echo "**${KL:-Dùng được}.** x"; echo "## Lỗi của bản này"
  if [ -n "${THUA:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"; echo "| Chặn | — | Không có | — | — | ${THUA#1}"; KHUNG=sai; fi
  if [ -n "${GACHSAI:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|x|---|---|"; echo "| Chặn | — | Không có | — | — |"; KHUNG=sai; fi
  if [ -n "${GACH:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "| Chặn | — | Không có | — | — |"; KHUNG=sai; fi
  if [ -n "${CUT:-}" ]; then echo "| Mức |"; echo "| Nên sửa |"; KHUNG=sai; fi
  if [ "${KHUNG:-}" != sai ]; then
    echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"
    if [ -n "${CHAN:-}" ]; then echo "| **${NHAN:-Chặn}** | a | hỏng | b | c |"; else echo "| Chặn | — | Không có | — | — |"; echo "| Nên sửa | a | b | c | d |"; [ -z "${THIEU:-}" ] || echo "Chặn | a | hỏng | b | c |"; fi
  fi; } > "$ra"
G
chmod +x "$T/bin/gia"; for a in claude codex gemini; do cp "$T/bin/gia" "$T/bin/$a"; done
export PATH="$T/bin:$PATH" GHI="$T/ghi"; mkdir -p "$GHI"

dat=0; truot=0
ok() { dat=$((dat+1)); }; hong() { truot=$((truot+1)); echo "✗ $1"; [ -z "${2:-}" ] || echo "$2" | sed 's/^/    /'; }
duoc()   { local t="$1" out; shift; if out="$("$@" 2>&1)"; then ok; else hong "$t" "$out"; fi; }
tu_choi(){ local t="$1" mau="$2" out; shift 2; if out="$("$@" 2>&1)"; then hong "$t: đáng lẽ phải từ chối"; elif echo "$out" | grep -q "$mau"; then ok; else hong "$t: từ chối sai lý do" "$out"; fi; }
dung() { local t="$1"; shift; if "$@"; then ok; else hong "$t"; fi; }
ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
cc0() { { cat "$V/de-tho.md"; for f in quy-trinh/ra-de.md mau/de-bai.md; do echo "nguồn: $f $(ma "$f")"; done; } > "$T/cc0"; ma "$T/cc0"; }
de() { { cat "$V/de-bai.md"; git ls-files AGENTS.md tieu-chuan quy-trinh/ra-de-va-cham-cheo.md mau/phieu-cham.md | LC_ALL=C sort | while read -r f; do echo "nguồn: $f $(ma "$f")"; done; } > "$T/de-kem"; ma "$T/de-kem"; }
khoa() { [ "$1" = de-bai ] && echo "$(ma "$V/de-bai.md")-$(cc0)" || echo "$(ma "$V/$1.md")-$(de)"; }
ghi() { printf '\n## Lớp %s · x · lượt %s\n' "$1" "$2" >> "$V/tong-hop.md"; }
dong() { echo "- Lớp $1 · đóng · $2 · mã $(khoa "$2")" >> "$V/tong-hop.md"; }
cham() { "$R" cham "$V" "$1"; }
chup_anh() { mkdir -p "$V/anh"; echo "ảnh $RANDOM" > "$V/anh/may-tinh.png"; echo "ảnh" > "$V/anh/dien-thoai.png"; ma "$V/$1.md" > "$V/anh/nguon.txt"; }
qua() { local i; for i in 1 2 3; do duoc "lớp $1 lượt $i" cham "$1"; ghi "$1" "$i"; done; dong "$1" "$2"; }
moi_viec() { V="viec/$1"; mkdir -p "$V"; printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: chưa có\n' > "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; for h in claude codex gemini; do echo "- Phạm vi gửi · hãng: $h · thử · được"; done > "$V/tong-hop.md"; }

for f in chay-viec.sh gop-file.sh thu-chay-viec.sh; do echo "Bản lệnh được thử: cong-cu/$f · mã $(ma "$GOC/cong-cu/$f")"; done
echo "1. Đề và bước làm"
moi_viec a
printf '## 8. X\n' > "$V/de-bai.md"; tu_choi "đề thiếu dòng tài liệu gốc" "Tài liệu gốc" cham 0
printf '## 8. X\n- Tài liệu gốc: `KHONG-CO.md`\n' > "$V/de-bai.md"; tu_choi "đề dẫn tới file ở thư mục gốc chưa có" "chưa có trên Git" cham 0
moi_viec a
cp "$V/tong-hop.md" "$T/pv"; : > "$V/tong-hop.md"; tu_choi "chưa ghi phạm vi gửi" "Phạm vi gửi" cham 0
echo "- Phạm vi gửi · hãng: claude · thử · được" > "$V/tong-hop.md"; tu_choi "hãng chưa được Minh cho" "chưa cho gửi" cham 0; cp "$T/pv" "$V/tong-hop.md"
tu_choi "làm khi lớp 0 chưa đóng" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 1" cham 0; ghi 0 1; duoc "lớp 0 lượt 2" cham 0; ghi 0 2; dong 0 de-bai
tu_choi "có dòng đóng mà chưa đủ 3 lượt" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 3" cham 0; ghi 0 3
cp "$V/de-bai.md" "$T/de"; echo "thêm" >> "$V/de-bai.md"
tu_choi "đề đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "chấm lại lớp 0 một lượt trên đề mới" env BAN=de-bai "$R" cham "$V" 0
tu_choi "một phiếu chấm lại chưa đủ để giao làm" "lớp 0 chưa đóng" "$R" lam "$V"
cp "$T/de" "$V/de-bai.md"; echo "lời mới" >> "$V/de-tho.md"; tu_choi "chỉ lời gốc đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"
echo "lời gốc" > "$V/de-tho.md"; env CHAN=1 BAN=de-bai "$R" cham "$V" 0 >/dev/null 2>&1
tu_choi "đúng đề đã đóng nhưng chấm lại ra Chặn" "lớp 0 chưa đóng" "$R" lam "$V"; rm "$V"/cham/lop-0/cham-lai-*
cp "$T/de" "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; duoc "bước làm" "$R" lam "$V"

echo "2. Lượt, phiếu, người chấm"
tu_choi "lớp 1 chỉ có người làm chấm" "không có ai chấm" env AI=codex "$R" cham "$V" 1
sed -i.bak "s/ claude\$/ gemini/" "$V/danh-tinh.txt"; tu_choi "chấm chéo chỉ có Claude" "khác Claude" env AI=claude "$R" cham "$V" 1; mv "$V/danh-tinh.txt.bak" "$V/danh-tinh.txt"
duoc "lớp 1 chấm chéo" cham 1
tu_choi "lượt 2 khi chưa ghi xử lý" "chưa ghi xử lý" cham 1
ghi 1 1; echo "bản gộp" > "$V/ban-gop-1.md"; tu_choi "bản gộp chưa ghi nguồn" "lập từ bản làm nào" cham 1
echo "- Lớp 1 · gộp từ · ban-a · mã $(ma "$V/ban-lam/ban-a.md")" >> "$V/tong-hop.md"
duoc "lớp 1 lượt 2" cham 1; ghi 1 2; duoc "lớp 1 lượt 3" cham 1; ghi 1 3
tu_choi "lớp 2 khi lớp 1 chưa có dòng đóng" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · đóng · ban-gop-1 · mã 00000000-00000000" >> "$V/tong-hop.md"
tu_choi "dòng đóng mang mã sai" "lớp 1 chưa đóng" cham 2
dong 1 ban-gop-1
tu_choi "lớp 2 một hãng" "hai hãng" env AI="codex codex" "$R" cham "$V" 2
tu_choi "lớp khác chỉ có Claude" "khác Claude" env AI=claude BAN=ban-gop-1 "$R" cham "$V" 4
tu_choi "phiếu sai khung" "chưa xong" env KHUNG=sai "$R" cham "$V" 2
tu_choi "bảng thiếu dòng phân cách" "chưa xong" env GACH=1 "$R" cham "$V" 2
tu_choi "ô thừa, thiếu gạch kết dòng" "chưa xong" env THUA="1thừa" "$R" cham "$V" 2
tu_choi "dòng phân cách sai cú pháp" "chưa xong" env GACHSAI=1 "$R" cham "$V" 2
tu_choi "bảng lệch số cột" "chưa xong" env THUA="1thừa |" "$R" cham "$V" 2
tu_choi "hàng Chặn thiếu gạch mở" "chưa xong" env THIEU=1 "$R" cham "$V" 2
tu_choi "nhãn mức lạ" "chưa xong" env CHAN=1 NHAN="Chặn (cũ)" "$R" cham "$V" 2
tu_choi "bảng cụt" "chưa xong" env CUT=1 "$R" cham "$V" 2
tu_choi "một AI lỗi" "chưa xong" env HONG=claude "$R" cham "$V" 2
rm -f "$GHI"/*; duoc "thay AI hết lượt" env AI="codex gemini" "$R" cham "$V" 2
dung "thay người: chỉ gọi AI còn thiếu, không tăng lượt" test "$(ls "$GHI")" = "$(ls "$GHI" | grep gemini)" -a ! -f "$V/cham/lop-2/luot-2.can"
dung "đề chấm không lẫn hàng của bảng tầng" test "$(cat "$GHI"/* | grep -c '2 · Làm')" = 0
moi_cu="$V"; moi_viec g; tu_choi "Gemini hết lượt giữa chừng" "chưa xong" env AI="codex gemini" HONG=gemini "$R" cham "$V" 0
rm -f "$GHI"/*; duoc "AI khác thay Gemini" env AI="codex claude" "$R" cham "$V" 0
dung "thay Gemini: chỉ gọi Claude, vẫn lượt 1" test "$(ls "$GHI" | cut -d- -f1)" = claude -a ! -f "$V/cham/lop-0/luot-2.can" -a ! -f "$V/cham/lop-0/luot-1-de-bai-boi-gemini.md"
V="$moi_cu"
ghi 2 1; echo "sửa 2" > "$V/ban-gop-2.md"
rm -f "$GHI"/*; duoc "lớp 2 lượt 2, người chấm mới" cham 2; ghi 2 2
dung "người chấm mới nhận phiếu bàn giao" grep -q 'bàn giao cho bạn' "$GHI"/claude-*
duoc "sửa file giữa lúc chấm" env DOI="$T/repo/$V/ban-gop-2.md" "$R" cham "$V" 2; ghi 2 3; dong 2 ban-gop-2
echo "- Lớp 3 · không áp dụng · không có file tri thức" >> "$V/tong-hop.md"
tu_choi "đóng trên bản bị sửa giữa lúc chấm" "lớp 2 chưa đóng" cham 4
duoc "lớp 2 lượt 4 còn Chặn" env CHAN=1 "$R" cham "$V" 2; ghi 2 4; dong 2 ban-gop-2
tu_choi "đóng khi còn Chặn" "lớp 2 chưa đóng" cham 4; echo "- Lớp 2 · còn mở · lượt 4 · x" >> "$V/tong-hop.md"; tu_choi "ghi còn mở trước lượt 5 thì không được" "lớp 2 chưa đóng" cham 4
tu_choi "lượt 5 khi bản chưa đổi" "đã đủ lượt trên đúng bản này" cham 2
echo "- Lớp 2 · mở lượt 5 · đổi người chấm" >> "$V/tong-hop.md"; cp "$V/ban-gop-2.md" "$T/bg-l5"; duoc "lượt 5 có ghi lý do" cham 2; ghi 2 5
echo "sửa 2b" > "$V/ban-gop-2.md"; echo "- Lớp 2 · mở lượt 6 · đổi người" >> "$V/tong-hop.md"; tu_choi "lượt 6 bị từ chối dù lượt 5 đã sạch" "đã đủ 5 lượt" cham 2; echo "sửa 2" > "$V/ban-gop-2.md"; cp "$T/bg-l5" "$V/ban-gop-2.md"; dong 2 ban-gop-2
echo "- Lớp 2 · tính lượt từ 5 · phần mới nữa" >> "$V/tong-hop.md"; tu_choi "phần mới chưa đủ 3 lượt, chưa ghi" "lớp 2 chưa đóng" cham 4
echo "- Lớp 2 · còn mở · lượt 5 · phần mới mới qua 1 lượt" >> "$V/tong-hop.md"; tu_choi "ghi phần mới chưa kiểm đủ thì lớp 2 qua, chỉ còn lớp 1" "lớp 1 chưa đóng" cham 4
dung "lớp 2 đã qua" test "$("$R" cham "$V" 4 2>&1 | grep -c 'lớp 2 chưa đóng')" = 0

echo "3. Bản đổi sau khi lớp đã đóng"
tu_choi "lớp 1 chưa có kết quả cho bản mới" "lớp 1 chưa đóng" cham 4
echo "- Lớp 1 · giữ kết quả · mã $(khoa ban-gop-1) → $(khoa ban-gop-2) · chỉ đổi chữ" >> "$V/tong-hop.md"
tu_choi "lời khai giữ kết quả không được tính" "lớp 1 chưa đóng" cham 4
tu_choi "Claude tự đối chiếu" "khác Claude" env AI=claude "$R" doi-chieu "$V" ban-gop-2
duoc "đối chiếu bảo chấm lại" env DC="Chấm lại" "$R" doi-chieu "$V" ban-gop-2
tu_choi "đối chiếu bảo chấm lại thì chưa được qua" "lớp 1 chưa đóng" cham 4
cp "$V/ban-gop-2.md" "$T/bg2"; echo "thêm dòng" >> "$V/ban-gop-2.md"; rm -f "$GHI"/*; duoc "sửa thêm rồi đối chiếu tiếp" "$R" doi-chieu "$V" ban-gop-2
dung "lớp 2 được đối chiếu, lớp 1 đang khoá thì không" test -f "$(ls "$V"/cham/doi-chieu/*_"$(khoa ban-gop-2)"-lop-*-boi-codex.md)" -a "$(grep -c '^| 1 |' "$V"/cham/doi-chieu/*_"$(khoa ban-gop-2)"-lop-*-boi-codex.md)" = 0
tu_choi "lớp 1 đang khoá vẫn bị từ chối" "lớp 1 chưa đóng" cham 4; cp "$T/bg2" "$V/ban-gop-2.md"
rm -f "$GHI"/*; "$R" doi-chieu "$V" ban-gop-2 >/dev/null 2>&1; dung "không đối chiếu lại để xin kết luận khác" test -z "$(ls "$GHI")"
duoc "chấm lại lớp 1" env BAN=ban-gop-2 "$R" cham "$V" 1
duoc "lớp 4 lượt 1" cham 4; ghi 4 1; cp "$V/ban-gop-2.md" "$V/ban-gop-4.md"
duoc "lớp 4 lượt 2" cham 4; ghi 4 2; duoc "lớp 4 lượt 3" cham 4; ghi 4 3; dong 4 ban-gop-4
cp "$V/ban-gop-4.md" "$V/ban-gop-5.md"; qua 5 ban-gop-5
tu_choi "lớp 6 khi chưa lập bản cuối" "chưa có ban-cuoi" cham 6
cp "$V/tong-hop.md" "$T/th5"; echo "- Lớp 1 · mở lại · bằng chứng bị rút" >> "$V/tong-hop.md"; tu_choi "lớp đã mở lại thì kết quả cũ không dùng được" "lớp 1 chưa đóng" "$R" lap-cuoi "$V"
cp "$T/th5" "$V/tong-hop.md"; duoc "lập bản cuối" "$R" lap-cuoi "$V"; tu_choi "lập bản cuối hai lần" "đã có ban-cuoi" "$R" lap-cuoi "$V"
export AI_LOP_6="claude codex"

echo "4. Lớp 6, 7 và bước kiểm"
tu_choi "lớp 7 chạy riêng" "cùng lớp 6" cham 7
tu_choi "lớp 6 khi chưa có ảnh" "cần ảnh" cham 6
chup_anh ban-gop-1; tu_choi "ảnh chụp từ bản khác" "không chụp từ bản đang chấm" cham 6
chup_anh ban-gop-5
mv "$V/anh/dien-thoai.png" "$T/dt"; tu_choi "thiếu ảnh điện thoại" "cả hai khổ" cham 6; mv "$T/dt" "$V/anh/dien-thoai.png"
rm -f "$GHI"/*; tu_choi "điều kiện lớp 7 hỏng thì chưa gọi AI nào" "khác Claude" env AI_LOP_7=claude "$R" cham "$V" 6
dung "chưa gọi AI nào" test -z "$(ls "$GHI")"
env THU_NGAT=1 AI_LOP_6=gemini "$R" cham "$V" 6 >/dev/null 2>&1; dung "ngắt giữa hai lần mở sổ" test -f "$V/cham/lop-6/luot-1.can" -a ! -f "$V/cham/lop-7/luot-1.can"
tu_choi "Gemini hết lượt ở lớp 6" "chưa xong" env AI_LOP_6=gemini HONG=gemini "$R" cham "$V" 6
dung "mở lại đủ cặp sau khi bị ngắt" test -f "$V/cham/lop-7/luot-1.can" -a ! -f "$V/cham/dot-6-7.txt"
tu_choi "phiếu lớp 6 chỉ trích mẫu ở mục khác" "chưa xong" env SOT=1 AI_LOP_6="codex" "$R" cham "$V" 6
tu_choi "phiếu lớp 6 chỉ nêu ví dụ trong mục ảnh" "chưa xong" env VIDU=dien-thoai.png AI_LOP_6="codex" "$R" cham "$V" 6
tu_choi "phiếu lớp 6 báo không mở được một ảnh" "chưa xong" env QUEN=dien-thoai.png AI_LOP_6="codex" "$R" cham "$V" 6
P7="$V/cham/lop-7/luot-1-ban-cuoi-boi-codex.md"; echo "<!-- dấu -->" >> "$P7"; rm -f "$GHI"/*
duoc "lớp 6 thay Gemini" env AI_LOP_6="claude codex" "$R" cham "$V" 6; ghi 6 1; ghi 7 1
dung "thay ở lớp 6: phiếu mới đúng lượt 1, lớp 7 giữ phiếu cũ, không gọi Gemini" test -f "$V/cham/lop-6/luot-1-ban-cuoi-boi-claude.md" -a "$(tail -1 "$P7")" = "<!-- dấu -->" -a ! -f "$V/cham/lop-7/luot-2.can" -a -z "$(ls "$GHI" | grep gemini)"
duoc "lớp 6, 7 lượt 2" cham 6; ghi 6 2; ghi 7 2; duoc "lớp 6, 7 lượt 3" cham 6; ghi 6 3; ghi 7 3
chup_anh ban-cuoi; duoc "chỉ đổi ảnh: chỉ lớp 6 chạy thêm" cham 6; ghi 6 4
dung "Codex nhận đủ hai ảnh đính kèm" test "$(cat "$T/anh-codex")" = xx
dung "lớp 7 đã xong thì không chạy thêm" test ! -f "$V/cham/lop-7/luot-4.can"
dung "sổ chạy xếp lượt cuối của lớp 0 trước bước làm" test "$(grep -n 'lớp 0 · lượt 3' "$V/so-chay.txt" | tail -1 | cut -d: -f1)" -lt "$(grep -n 'làm · bắt đầu' "$V/so-chay.txt" | cut -d: -f1)"
echo "- Lớp 6 · đóng · ban-cuoi · mã $(awk 'NR==1{print $2}' "$V/cham/lop-6/luot-4.can")" >> "$V/tong-hop.md"; tu_choi "trình khi lớp 7 chưa đóng" "lớp 7 chưa đóng" "$R" kiem "$V"
dong 7 ban-cuoi; duoc "ca đủ điều kiện được trình" "$R" kiem "$V"
P="$V/cham/lop-5/luot-3-ban-gop-5-boi-codex.md"; cp "$P" "$T/phieu"
sed 's/Dùng được/Sửa rồi dùng/' "$T/phieu" > "$P"; tu_choi "trình khi hết Chặn mà chưa hãng nào chấm Dùng được" "lớp 5 chưa đóng" "$R" kiem "$V"; cp "$T/phieu" "$P"
sed 's/| Nên sửa | a/| Chặn | a/' "$T/phieu" > "$P"; tu_choi "trình khi phiếu cuối của đúng một lớp còn Chặn" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/phieu" "$P"; mv "$V/cham/lop-5/luot-1.can" "$T/can"; tu_choi "trình khi đúng một lớp thiếu lượt" "lớp 5 chưa đóng" "$R" kiem "$V"
mv "$T/can" "$V/cham/lop-5/luot-1.can"; duoc "trả lại như cũ thì trình được" "$R" kiem "$V"
cp "$V/tong-hop.md" "$T/th"; sed '/Lớp 5 · đóng/d' "$T/th" > "$V/tong-hop.md"; cp -R "$V/cham/lop-5" "$T/lop5"
for p in "$V"/cham/lop-5/*; do sed "s/$(khoa ban-cuoi)/11111111-22222222/" "$p" > "$T/p" && cp "$T/p" "$p"; done; echo "- Lớp 5 · đóng · x · mã 11111111-22222222" >> "$V/tong-hop.md"
tu_choi "trình khi đúng một lớp đóng trên mã khác" "lớp 5 chưa đóng" "$R" kiem "$V"
rm -r "$V/cham/lop-5"; cp -R "$T/lop5" "$V/cham/lop-5"; cp "$T/th" "$V/tong-hop.md"
sed 's#Tài liệu gốc: chưa có#Tài liệu gốc: chưa có\n- Tri thức nghề: `tri-thuc/van-hanh.md`#' "$T/de" > "$T/de2"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1; tu_choi "chấm lại trên đúng bản đã đóng ra Chặn" "lớp 5 chưa đóng" "$R" kiem "$V"
rm "$V"/cham/lop-5/cham-lai-*; duoc "bỏ phiếu thử thì trình được" "$R" kiem "$V"
cp "$T/de2" "$V/de-bai.md"; tu_choi "miễn lớp 3 khi đề có tri thức nghề" "lớp 3 chưa đóng" "$R" kiem "$V"; cp "$T/de" "$V/de-bai.md"
cp -R "$V/cham" "$T/cham-km"; cp "$V/tong-hop.md" "$T/th-km"; for i in 4 5; do echo "- Lớp 5 · mở lượt $i · đổi người" >> "$V/tong-hop.md"; duoc "lớp 5 lượt $i còn Chặn" env CHAN=1 "$R" cham "$V" 5; ghi 5 "$i"; done; dong 5 ban-gop-5
tu_choi "kiem khi chạm 5 lượt mà chưa ghi lỗi còn mở" "lớp 5 chưa đóng" "$R" kiem "$V"
P5="$V/cham/lop-5/luot-5-ban-gop-5-boi-codex.md"; cp "$P5" "$T/p5"; echo "| Chặn | z | lỗi hai | b | c |" >> "$P5"
echo "- Lớp 5 · còn mở · lượt 5 · lỗi thử" >> "$V/tong-hop.md"; tu_choi "kiem khi mới ghi một trong hai lỗi còn mở" "lớp 5 chưa đóng" "$R" kiem "$V"; cp "$T/p5" "$P5"; duoc "kiem khi đã ghi lỗi còn mở" "$R" kiem "$V"; dung "kiem in lỗi còn mở cho Minh" test "$("$R" kiem "$V" | grep -c 'còn mở · lượt 5 · lỗi thử')" = 1
rm -r "$V/cham"; cp -R "$T/cham-km" "$V/cham"; cp "$T/th-km" "$V/tong-hop.md"
echo "đổi chữ" >> "$V/ban-cuoi.md"; chup_anh ban-cuoi
tu_choi "trình khi bản cuối đã đổi" "chưa đủ điều kiện" "$R" kiem "$V"
cp "$V/ban-cuoi.md" "$T/bc2"; echo "đổi quyền" >> "$V/ban-cuoi.md"; tu_choi "dòng thay đổi vừa 0 vừa 3" "chưa xong" env DONG="0,3" "$R" doi-chieu "$V" ban-cuoi
tu_choi "dòng thay đổi sai cú pháp" "chưa xong" env DONG="1 và 3" "$R" doi-chieu "$V" ban-cuoi
duoc "người đối chiếu ghi Giữ khi đổi quyền" env DONG=3 "$R" doi-chieu "$V" ban-cuoi
dung "lệnh tự đổi thành Chấm lại theo bảng C2" grep -q '^| 5 | Chấm lại | (Lệnh đổi' "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-lop-*-boi-codex.md
dung "phiếu đối chiếu chỉ giữ dòng của lớp được giao" test "$(grep -cE "^\| (3|6) \|" "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-lop-*-boi-codex.md)" = 0
rm "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-* "$V"/cham/lop-*/can-cham-lai.txt; cp "$T/bc2" "$V/ban-cuoi.md"
duoc "đối chiếu cho giữ" "$R" doi-chieu "$V" ban-cuoi; duoc "chấm lại lớp 6 trên ảnh mới" env BAN=ban-cuoi "$R" cham "$V" 6; duoc "trình sau đối chiếu" "$R" kiem "$V"
cp "$V/ban-cuoi.md" "$T/moi"; cp "$T/bc2" "$V/ban-a-cu.md"; cp "$V/ban-gop-5.md" "$V/ban-goc5.md"
duoc "chấm lại bản gốc ra Chặn" env CHAN=1 BAN=ban-goc5 "$R" cham "$V" 5; dung "phiếu bác có Chặn" grep -q "^| \*\*Chặn" "$V"/cham/lop-5/cham-lai-*.md; tu_choi "phiếu Giữ mất giá trị khi bản gốc bị bác sau đó" "lớp 5 chưa đóng" "$R" kiem "$V"
rm "$V"/cham/lop-5/cham-lai-*; duoc "bỏ phiếu bác thì trình được" "$R" kiem "$V"
cp "$V/tong-hop.md" "$T/thm"; cp -R "$V/cham" "$T/cham-m"; cp tieu-chuan/logic.md "$T/lgc"
echo "quy tắc mới" >> tieu-chuan/logic.md; duoc "tiêu chuẩn logic đổi, bản giữ nguyên" "$R" doi-chieu "$V" ban-cuoi
dung "lớp 2 bị buộc chấm lại, lớp 4 vẫn giữ" test "$(grep -hE '^\| (2|4) \|' "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-lop-*-boi-codex.md | cut -d'|' -f2,3 | tr -d ' \n')" = "2|Chấmlại4|Giữ"
cp "$T/lgc" tieu-chuan/logic.md; rm -r "$V/cham"; cp -R "$T/cham-m" "$V/cham"
echo "- Lớp 5 · mở lại · phiếu sai" >> "$V/tong-hop.md"; tu_choi "mở lại thì phiếu Giữ bị khoá" "lớp 5 chưa đóng" "$R" kiem "$V"
tu_choi "đang mở lại thì không dùng BAN" "đang mở lại" env BAN=ban-cuoi "$R" cham "$V" 5
duoc "chạy thêm lượt trên đúng bản cũ, không cần dòng mở lượt" cham 5; ghi 5 4; dong 5 ban-gop-5
tu_choi "đóng lại cùng mã, phiếu Giữ cũ vẫn hết giá trị" "lớp 5 chưa đóng" "$R" kiem "$V"
duoc "đối chiếu mới" "$R" doi-chieu "$V" ban-cuoi; duoc "đối chiếu mới thì trình được" "$R" kiem "$V"
cp "$T/thm" "$V/tong-hop.md"; rm -r "$V/cham"; cp -R "$T/cham-m" "$V/cham"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1
tu_choi "chấm lại ra Chặn thắng phiếu đối chiếu" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/de" "$V/de-bai.md"; echo "tiêu chí mới" >> "$V/de-bai.md"
tu_choi "đề đổi thì mọi lớp hết giá trị" "lớp 2 chưa đóng" "$R" kiem "$V"
tu_choi "chấm lại khi lớp 0 chưa có kết quả cho đề mới" "lớp 0 chưa có kết quả" env BAN=ban-cuoi "$R" cham "$V" 4
duoc "đề đổi: lớp 0 chạy thêm lượt" cham 0; ghi 0 4; dong 0 de-bai; duoc "đối chiếu khi chỉ đề đổi" "$R" doi-chieu "$V" ban-cuoi

echo "5. Kiểm người chấm, khoá bí mật, một bản làm, phần mềm"
rm -f "$GHI"/*; echo "bản cài" > "$V/ban-gop-2.cai-loi.md"
duoc "kiểm người chấm" env BAN=ban-gop-2.cai-loi "$R" cham "$V" 5
mkdir -p tai-lieu-goc; echo "sop" > tai-lieu-goc/sop.md; git add tai-lieu-goc; B="$(ls -dt "${TMPDIR:-/tmp}"/st-codex-* | head -1)"; env BAN=ban-gop-2 "$R" cham "$V" 5 >/dev/null 2>&1; B="$(ls -dt "${TMPDIR:-/tmp}"/st-codex-* | head -1)"
dung "tài liệu đề không nêu thì không được chép" test ! -e "$B/tai-lieu-goc" -a -f "$B/tieu-chuan/logic.md"; git rm -rqf tai-lieu-goc
dung "không lộ bản có lỗi cài" test "$(sed -n '1,/<lop-cham>/p;/<ban-can-cham/p' "$GHI"/* | grep -c 'cai-loi')" = 0
echo "AKIA""ABCDEFGHIJKLMNOP" > "$V/ban-bi-mat.md"
tu_choi "chuỗi giống khoá bí mật" "giống khoá bí mật" env BAN=ban-bi-mat "$R" cham "$V" 5
moi_viec b; qua 0 de-bai; duoc "một phụ bếp làm" env AI=codex "$R" lam "$V"; cp "$V/ban-lam/ban-a.md" "$V/ban-gop-1.md"
duoc "một bản làm: lớp 1 chấm ban-gop-1" cham 1
dung "một bản làm: có người chấm khác người làm" test -f "$V/cham/lop-1/luot-1-ban-gop-1-boi-claude.md"
moi_viec p; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"; echo "đạt" > "$V/kq.txt"; printf 'kq.txt\ntong-hop.md\nrepo:cong-cu/gop-file.sh\n' > "$V/bang-chung.txt"
for i in 1 2 3; do duoc "lớp 1 có bằng chứng, lượt $i" cham 1; ghi 1 "$i"; done; echo "- Lớp 1 · đóng · x · mã $(awk 'NR==1{print $2}' "$V/cham/lop-1/luot-3.can")" >> "$V/tong-hop.md"
duoc "ghi thêm tong-hop không làm lớp 1 mất giá trị" cham 2; ghi 2 1; cp "$V/ban-gop-1.md" "$V/ban-gop-2.md"; duoc "lớp 2 lượt 2" cham 2; ghi 2 2; duoc "lớp 2 lượt 3" cham 2; ghi 2 3; dong 2 ban-gop-2; echo "- Lớp 3 · không áp dụng · x" >> "$V/tong-hop.md"
cp cong-cu/gop-file.sh "$T/gf"; echo "# đổi" >> cong-cu/gop-file.sh; tu_choi "bằng chứng trong repo đổi, bản giữ nguyên" "lớp 1 chưa đóng" cham 4
rm -f "$GHI"/*; "$R" doi-chieu "$V" ban-gop-2 >/dev/null 2>&1; dung "bằng chứng đổi thì không đối chiếu được" test -z "$(ls "$GHI")"
duoc "chấm lại lớp 1 trên bằng chứng mới" env BAN=ban-gop-2 "$R" cham "$V" 1; duoc "mở được lớp 4, nhận ban-gop-2 khi miễn lớp 3" cham 4; dung "lớp 4 chấm ban-gop-2" test -f "$V/cham/lop-4/luot-1-ban-gop-2-boi-codex.md"; cp "$T/gf" cong-cu/gop-file.sh
moi_viec n; qua 0 de-bai; cp quy-trinh/ra-de.md "$T/rd"; echo "luật mới" >> quy-trinh/ra-de.md; tu_choi "luật ra đề đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"; cp "$T/rd" quy-trinh/ra-de.md
echo x > "$V/ban-tu-do.md"; tu_choi "chấm lại lớp 1 khi chưa có bước làm" "chưa có bản làm nào" env BAN=ban-tu-do "$R" cham "$V" 1
moi_viec h; qua 0 de-bai; duoc "làm theo đề cũ" "$R" lam "$V"; echo "thêm" >> "$V/de-bai.md"; duoc "lớp 0 trên đề mới" cham 0; ghi 0 4; dong 0 de-bai
tu_choi "lớp 1 với bản làm theo đề cũ" "theo đề cũ" cham 1
moi_viec k; qua 0 de-bai; duoc "làm" "$R" lam "$V"; cp tieu-chuan/logic.md "$T/lg"; echo "luật mới" >> tieu-chuan/logic.md
tu_choi "tiêu chuẩn đổi sau bước làm" "nguồn cũ" cham 1; cp "$T/lg" tieu-chuan/logic.md; duoc "tiêu chuẩn như cũ thì chấm được" cham 1
mv "$V/danh-tinh.txt" "$T/dt2"; tu_choi "làm lại khi còn phiếu lớp 1 của lần trước" "đã làm rồi" "$R" lam "$V"; mv "$T/dt2" "$V/danh-tinh.txt"
moi_viec d; qua 0 de-bai; echo "bản có sẵn" > "$V/ban-gop-1.md"; tu_choi "lớp 1 khi chưa có bước làm" "chưa có bản làm nào" cham 1
echo "- Lớp 1 · chấm bù · bản có sẵn" >> "$V/tong-hop.md"; echo "de-tho.md" > "$V/bang-chung.txt"; tu_choi "một người lỗi khi có bằng chứng" "chưa xong" env AI="codex gemini" HONG=gemini "$R" cham "$V" 1
echo "ket-qua.txt" > "$V/bang-chung.txt"; duoc "chấm bù có ghi nguồn" env AI="codex gemini" "$R" cham "$V" 1
dung "bù phiếu dùng lại bộ bằng chứng của lượt" test "$(grep 'bằng chứng gửi lớp 1' "$V/so-chay.txt" | sed 's/.*lớp 1 · //; s/ · .*//' | sort -u | wc -l | tr -d ' ')" = 1; rm "$V/bang-chung.txt"; dung "sổ chạy ghi trạng thái repo lúc gửi" grep -q "repo [0-9a-f]*.*chưa đẩy" "$V/so-chay.txt"; dung "sổ chạy ghi rõ chấm bù" grep -q "chấm bù · xong · lớp 1" "$V/so-chay.txt"
echo "- Lớp 1 · tính lượt từ 4 · phần mới" >> "$V/tong-hop.md"; ghi 1 1
for i in 2 3 4 5; do echo "$i" >> "$V/ban-gop-1.md"; duoc "lượt $i" env AI="codex gemini" "$R" cham "$V" 1; ghi 1 "$i"; done; dong 1 ban-gop-1
echo 6 >> "$V/ban-gop-1.md"; echo "- Lớp 1 · mở lượt 6 · đổi người" >> "$V/tong-hop.md"; tu_choi "quá 5 lượt, kể cả có phần mới hay dòng mở lượt" "đã đủ 5 lượt" cham 1
tu_choi "phần mới mới qua 2 lượt, chưa ghi" "lớp 1 chưa đóng" cham 2; echo "- Lớp 1 · còn mở · lượt 5 · phần mới mới qua 2 lượt" >> "$V/tong-hop.md"
tu_choi "bản đổi sau lượt 5" "lớp 1 chưa đóng" cham 2; duoc "bản đổi sau lượt 5 thì chấm lại bằng BAN" env BAN=ban-gop-1 "$R" cham "$V" 1; duoc "chấm lại sạch thì mở được lớp 2" cham 2
moi_viec w; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
duoc "Claude nêu Chặn ở lượt 1" env AI="claude codex" CHAN=1 "$R" cham "$V" 1; ghi 1 1; for i in 2 3; do duoc "mặc định, lượt $i" cham 1; ghi 1 "$i"; done
dung "lượt 3 tự gọi lại Claude để xác nhận" grep -q "boi-claude" "$V/cham/lop-1/luot-3.can"
moi_viec v; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
duoc "Codex nêu Chặn ở lượt 1" env AI=codex CHAN=1 "$R" cham "$V" 1; ghi 1 1; echo y > "$V/ban-gop-1.md"
for i in 2 3; do duoc "Gemini thay, lượt $i" env AI=gemini "$R" cham "$V" 1; ghi 1 "$i"; done; dong 1 ban-gop-1
tu_choi "hãng nêu Chặn chưa xác nhận" "lớp 1 chưa đóng" cham 2; echo z > "$V/ban-gop-1.md"; rm -f "$GHI"/*; duoc "Codex trở lại" env AI="codex gemini" "$R" cham "$V" 1; dung "Codex nhận lại phiếu mình đã nêu Chặn" grep -q "phieu-luot-truoc file=\"luot-1-" "$GHI"/codex-*; ghi 1 4; echo zz > "$V/ban-gop-1.md"; duoc "Codex vắng lượt cuối" env AI=gemini "$R" cham "$V" 1; ghi 1 5; dong 1 ban-gop-1; tu_choi "hãng nêu lỗi vắng ở lượt cuối" "lớp 1 chưa đóng" cham 2; echo "- Lớp 1 · còn mở · lượt 5 · Codex chưa xác nhận trên bản cuối" >> "$V/tong-hop.md"; duoc "tới hạn và đã ghi thì đóng được" cham 2
moi_viec r; for i in 1 2 3 4 5; do echo "$i" >> "$V/de-bai.md"; duoc "lớp 0 còn Chặn, lượt $i" env CHAN=1 "$R" cham "$V" 0; ghi 0 "$i"; done; dong 0 de-bai; echo "- Lớp 0 · còn mở · lượt 5 · thiếu dữ kiện" >> "$V/tong-hop.md"
tu_choi "đề còn Chặn thì chưa được giao làm" "Hỏi Minh trước" "$R" lam "$V"; echo "- Lớp 0 · Minh cho giao làm · mã 00000000-00000000 · cho đề cũ" >> "$V/tong-hop.md"; tu_choi "lời Minh cho đề cũ không dùng cho đề này" "Hỏi Minh trước" "$R" lam "$V"; echo "- Lớp 0 · Minh cho giao làm · mã $(khoa de-bai) · thiếu dữ kiện; được" >> "$V/tong-hop.md"; duoc "Minh cho thì giao làm" "$R" lam "$V"
moi_viec u; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
for i in 1 2 3 4 5; do echo "$i" >> "$V/ban-gop-1.md"; duoc "sạch nhưng chỉ Sửa rồi dùng, lượt $i" env KL="Sửa rồi dùng" "$R" cham "$V" 1; ghi 1 "$i"; done; dong 1 ban-gop-1
tu_choi "5 lượt sạch mà chưa hãng nào chấm Dùng được, chưa ghi" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · còn mở · lượt 5 · chưa hãng nào chấm Dùng được" >> "$V/tong-hop.md"; duoc "đã ghi thì đóng được" cham 2
moi_viec s; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
for i in 1 2 3 4 5; do echo "$i" >> "$V/ban-gop-1.md"; duoc "chuyển tiếp, lượt $i" env CHAN=1 "$R" cham "$V" 1; ghi 1 "$i"; done; echo 6 >> "$V/ban-gop-1.md"
echo "- Lớp 1 · lượt xác nhận 6 · chuyển tiếp" >> "$V/tong-hop.md"; duoc "lượt xác nhận chuyển tiếp" env CHAN=1 "$R" cham "$V" 1; ghi 1 6; dong 1 ban-gop-1; echo "- Lớp 1 · còn mở · lượt 6 · x" >> "$V/tong-hop.md"; duoc "lượt xác nhận tính là tới hạn" cham 2
cp "$V/ban-gop-1.md" "$V/ban-gop-2.md"; echo "đổi" >> "$V/ban-gop-2.md"; rm -f "$GHI"/*; "$R" doi-chieu "$V" ban-gop-2 >/dev/null 2>&1; dung "lớp đóng khi còn Chặn thì không đối chiếu, phải chấm lại" test -z "$(ls "$GHI")"
moi_viec q; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
for i in 1 2 3; do duoc "chỉ Sửa rồi dùng, lượt $i" env KL="Sửa rồi dùng" "$R" cham "$V" 1; ghi 1 "$i"; done; dong 1 ban-gop-1
tu_choi "hết Chặn nhưng chưa hãng nào chấm Dùng được" "lớp 1 chưa đóng" cham 2
for i in 4 5; do echo "$i" >> "$V/ban-gop-1.md"; duoc "lượt $i còn Chặn" env CHAN=1 "$R" cham "$V" 1; ghi 1 "$i"; done; dong 1 ban-gop-1
tu_choi "đủ 5 lượt, còn Chặn mà chưa ghi còn mở" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · còn mở · lượt 5 · hỏng · chưa sửa" >> "$V/tong-hop.md"; duoc "đủ 5 lượt, đã ghi còn mở thì đóng được" cham 2
moi_viec e; sed -i.bak 's#chưa có$#`AGENTS.md`#' "$V/de-bai.md"; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"; duoc "lớp 1 lượt 1" cham 1; ghi 1 1
K1="$(awk '{print $2}' "$V/cham/lop-1/luot-1.can")"; echo "nguồn đổi" >> AGENTS.md; duoc "lớp 1 lượt 2 sau khi nguồn đổi" cham 1
dung "người chấm đọc nguồn theo bản chụp" grep -q "nguồn đổi" "$V/.tam/ban/$(grep "^nguồn: AGENTS.md" "$V/.tam/ban/$(awk '{print $2}' "$V/cham/lop-1/luot-2.can" | cut -d- -f2).md" | cut -d" " -f3).md"
dung "nguồn đổi thì mã phiên bản đổi" test "$K1" != "$(awk '{print $2}' "$V/cham/lop-1/luot-2.can")"
moi_viec c; sed -i.bak 's/tài liệu$/phần mềm chạy được/' "$V/de-bai.md"; qua 0 de-bai
tu_choi "làm phần mềm khi chưa có bước bàn giao" "chưa thu được bản chạy" "$R" lam "$V"

moi_viec m; printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: `tri-thuc/van-hanh.md`\n' > "$V/de-bai.md"; echo "- Lớp 3 · không áp dụng · chưa có tri thức nghề" >> "$V/tong-hop.md"
qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
export LC_ALL=C LANG=C; qua 1 ban-gop-1; dong_can() { echo "- Lớp $1 · đóng · x · mã $(awk 'NR==1{print $2}' "$V/cham/lop-$1/luot-3.can")" >> "$V/tong-hop.md"; }
dong_can 1; cp "$V/ban-gop-1.md" "$V/ban-gop-2.md"; qua 2 ban-gop-2; dong_can 2; duoc "miễn lớp 3 khi tri-thuc chỉ là tài liệu gốc" cham 4
dung "chạy được khi máy đặt ngôn ngữ C" test -f "$V/cham/lop-1/luot-3-ban-gop-1-boi-codex.md" -a -z "$(cat "$V"/nhat-ky/* | command grep -a 'No such file')"
echo "Đạt $dat · trượt $truot"; [ "$truot" = 0 ]
