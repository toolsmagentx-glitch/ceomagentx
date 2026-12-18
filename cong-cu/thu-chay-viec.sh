#!/usr/bin/env bash
# Thử chay-viec.sh bằng AI giả trong một bản sao tạm. Không gọi AI thật, không tốn lượt.
#   cong-cu/thu-chay-viec.sh
set -uo pipefail
GOC="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d "${TMPDIR:-/tmp}/thu-XXXXXX")"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/repo" "$T/bin"
(cd "$GOC" && tar --exclude=./.git --exclude=./viec -cf - .) | (cd "$T/repo" && tar -xf -)
cd "$T/repo"; git init -q; git add -A; git -c user.name=t -c user.email=t@t commit -qm t
R=cong-cu/chay-viec.sh; V=viec/thu; mkdir -p "$V"

# AI giả: trả phiếu theo biến CHAN, lỗi nếu tên nằm trong HONG, ghi lại đề đã nhận.
cat > "$T/bin/gia" <<'G'
#!/usr/bin/env bash
ten="$(basename "$0")"; ra=/dev/stdout; de=""
while [ $# -gt 0 ]; do case "$1" in -o) ra="$2"; shift ;; *) de="$1" ;; esac; shift; done
printf '%s' "$de" > "$GHI/$ten-$$.de"
case " ${HONG:-} " in *" $ten "*) exit 1 ;; esac
{ echo "## Lỗi của bản này"; echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"
  if [ -n "${CHAN:-}" ]; then echo "| **Chặn** | a | hỏng | b | c |"; else echo "| Chặn | | Không có | | |"; fi; } > "$ra"
G
chmod +x "$T/bin/gia"; for a in claude codex gemini; do cp "$T/bin/gia" "$T/bin/$a"; done
export PATH="$T/bin:$PATH" GHI="$T/ghi"; mkdir -p "$GHI"

dat=0; truot=0
duoc()   { local t="$1"; shift; if out="$("$@" 2>&1)"; then dat=$((dat+1)); else truot=$((truot+1)); echo "✗ $t"; echo "$out" | sed 's/^/    /'; fi; }
tu_choi(){ local t="$1" mau="$2"; shift 2; if out="$("$@" 2>&1)"; then truot=$((truot+1)); echo "✗ $t: đáng lẽ phải từ chối"
           elif echo "$out" | grep -q "$mau"; then dat=$((dat+1)); else truot=$((truot+1)); echo "✗ $t: từ chối sai lý do"; echo "$out" | sed 's/^/    /'; fi; }
ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
ghi() { printf '\n## Lớp %s · x · lượt %s\n' "$1" "$2" >> "$V/tong-hop.md"; }
dong() { echo "- Lớp $1 · đóng · $2 · mã $(ma "$V/$2.md")" >> "$V/tong-hop.md"; }
cham() { "$R" cham "$V" "$1"; }
qua() { local i; for i in 1 2 3; do duoc "lớp $1 lượt $i" cham "$1"; ghi "$1" "$i"; done; dong "$1" "$2"; }

printf '**Loại việc:** tài liệu\n## 8. X\n' > "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; : > "$V/tong-hop.md"
tu_choi "đề thiếu dòng tài liệu gốc" "Tài liệu gốc" cham 0
printf -- '- Tài liệu gốc: `tai-lieu-goc/khong-co.md`\n' >> "$V/de-bai.md"
tu_choi "đề dẫn tới file chưa có" "chưa có trên Git" cham 0
printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: chưa có\n' > "$V/de-bai.md"
tu_choi "làm khi lớp 0 chưa đóng" "lớp 0 chưa đóng" "$R" lam "$V"
qua 0 de-bai
duoc "bước làm" "$R" lam "$V"
tu_choi "lớp 1 chỉ có người làm chấm" "không có ai chấm" env AI=codex "$R" cham "$V" 1
duoc "lớp 1 chấm chéo" cham 1
tu_choi "lượt 2 khi chưa ghi xử lý" "chưa ghi xử lý" cham 1
ghi 1 1; echo "bản gộp" > "$V/ban-gop-1.md"
duoc "lớp 1 lượt 2" cham 1; ghi 1 2; duoc "lớp 1 lượt 3" cham 1; ghi 1 3
tu_choi "lớp 2 khi lớp 1 chưa có dòng đóng" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · đóng · ban-gop-1 · mã 00000000" >> "$V/tong-hop.md"
tu_choi "dòng đóng mang mã sai" "lớp 1 chưa đóng" cham 2
dong 1 ban-gop-1
tu_choi "lớp 2 một hãng" "hai hãng" env AI=codex "$R" cham "$V" 2
tu_choi "lớp 2 một hãng lặp tên" "hai hãng" env AI="codex codex" "$R" cham "$V" 2
tu_choi "một AI lỗi" "chưa xong" env HONG=claude "$R" cham "$V" 2
rm -f "$GHI"/*; duoc "bù phiếu thiếu" cham 2
[ "$(ls "$GHI" | wc -l | tr -d ' ')" = 1 ] && [ ! -f "$V/cham/lop-2/luot-2.can" ] && dat=$((dat+1)) || { truot=$((truot+1)); echo "✗ bù phiếu: phải gọi đúng 1 AI, không tăng lượt"; }
grep -q '2 · Làm' "$GHI"/* && { truot=$((truot+1)); echo "✗ đề chấm lẫn hàng của bảng tầng"; } || dat=$((dat+1))
ghi 2 1; echo "sửa 2" > "$V/ban-gop-2.md"
duoc "lớp 2 lượt 2" cham 2; ghi 2 2
duoc "lớp 2 lượt 3 còn Chặn" env CHAN=1 "$R" cham "$V" 2; ghi 2 3; dong 2 ban-gop-2
tu_choi "đóng khi còn Chặn" "lớp 2 chưa đóng" cham 4
tu_choi "lượt 4 khi bản chưa đổi" "đã đủ lượt trên đúng bản này" cham 2
echo "sửa 2b" > "$V/ban-gop-2.md"; duoc "lớp 2 lượt 4" cham 2; ghi 2 4; dong 2 ban-gop-2
echo "- Lớp 3 · không áp dụng · không có file tri thức" >> "$V/tong-hop.md"
tu_choi "lớp 4 khi bản đổi mà lớp 1 chưa chấm lại" "lớp 1 chưa đóng" cham 4
duoc "chấm lại lớp 1" env BAN=ban-gop-2 "$R" cham "$V" 1
duoc "lớp 4 lượt 1" cham 4; ghi 4 1; cp "$V/ban-gop-2.md" "$V/ban-gop-4.md"
duoc "lớp 4 lượt 2" cham 4; ghi 4 2; duoc "lớp 4 lượt 3" cham 4; ghi 4 3; dong 4 ban-gop-4
cp "$V/ban-gop-4.md" "$V/ban-gop-5.md"; qua 5 ban-gop-5
cp "$V/ban-gop-5.md" "$V/ban-cuoi.md"
export AI_LOP_6="claude"
tu_choi "lớp 7 chạy riêng" "cùng lớp 6" cham 7
for i in 1 2 3; do duoc "lớp 6, 7 lượt $i" cham 6; ghi 6 "$i"; ghi 7 "$i"; done
dong 6 ban-cuoi; tu_choi "kiểm khi lớp 7 chưa đóng" "lớp 7 chưa đóng" "$R" kiem "$V"
dong 7 ban-cuoi; duoc "kiểm bản cuối" "$R" kiem "$V"
cu="$(ma "$V/ban-cuoi.md")"; echo "đổi chữ" >> "$V/ban-cuoi.md"; moi="$(ma "$V/ban-cuoi.md")"
tu_choi "bản cuối đổi sau khi đóng" "chưa đủ điều kiện" "$R" kiem "$V"
for l in 1 2 4 5 6 7; do echo "- Lớp $l · giữ kết quả · mã $cu → $moi · chỉ đổi chính tả" >> "$V/tong-hop.md"; done
duoc "giữ kết quả có bằng chứng" "$R" kiem "$V"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1
tu_choi "chấm lại ra Chặn thắng dòng giữ kết quả" "lớp 5 chưa đóng" "$R" kiem "$V"
rm -f "$GHI"/*; echo "bản cài" > "$V/ban-gop-2.cai-loi.md"
duoc "kiểm người chấm" env BAN=ban-gop-2.cai-loi "$R" cham "$V" 5
grep -q 'ten="ban-gop-2"' "$GHI"/* && ! sed -n '1,/<lop-cham>/p' "$GHI"/* | grep -q 'cai-loi' && dat=$((dat+1)) || { truot=$((truot+1)); echo "✗ lộ tên bản có lỗi cài"; }
echo "AKIA""ABCDEFGHIJKLMNOP" > "$V/ban-bi-mat.md"
tu_choi "chuỗi giống khoá bí mật" "giống khoá bí mật" env BAN=ban-bi-mat "$R" cham "$V" 5
sed -i.bak 's/tài liệu$/phần mềm chạy được/' "$V/de-bai.md"; rm -rf "$V/cham/lop-0" "$V/danh-tinh.txt"; qua 0 de-bai
tu_choi "làm phần mềm khi chưa có bước bàn giao" "chưa thu được bản chạy" "$R" lam "$V"

echo "Đạt $dat · trượt $truot"; [ "$truot" = 0 ]
