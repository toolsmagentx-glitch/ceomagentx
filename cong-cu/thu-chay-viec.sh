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

# AI giả. CHAN=1: phiếu còn Chặn. HONG="tên": AI đó lỗi. KHUNG=sai: phiếu thiếu bảng. DC="Chấm lại": kết luận đối chiếu.
cat > "$T/bin/gia" <<'G'
#!/usr/bin/env bash
ten="$(basename "$0")"; ra=/dev/stdout; de=""; cp=0
while [ $# -gt 0 ]; do case "$1" in -p) cp=1 ;; -o) ra="$2"; shift ;; *) de="$1" ;; esac; shift; done
printf '%s' "$de" > "$GHI/$ten-$$.de"
[ "$ten" = codex ] || [ "$cp" = 1 ] || exit 1   # claude và gemini phải được gọi bằng -p
case " ${HONG:-} " in *" $ten "*) exit 1 ;; esac
if [ -n "${DOI:-}" ]; then echo "đổi giữa chừng" >> "$DOI"; fi
if printf '%s' "$de" | grep -q 'đối chiếu hai phiên bản'; then
  { echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"; for l in 1 2 3 4 5 6 7; do echo "| $l | ${DC:-Giữ} | x |"; done; } > "$ra"; exit 0
fi
{ echo "## Lỗi của bản này"
  if [ "${KHUNG:-}" != sai ]; then
    echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"
    if [ -n "${CHAN:-}" ]; then echo "| **Chặn (cũ)** | a | hỏng | b | c |"; else echo "| Chặn | — | Không có | — | — |"; echo "| Nên sửa | a | b | c | d |"; fi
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
khoa() { [ "$1" = de-bai ] && ma "$V/de-bai.md" || echo "$(ma "$V/$1.md")-$(ma "$V/de-bai.md")"; }
ghi() { printf '\n## Lớp %s · x · lượt %s\n' "$1" "$2" >> "$V/tong-hop.md"; }
dong() { echo "- Lớp $1 · đóng · $2 · mã $(khoa "$2")" >> "$V/tong-hop.md"; }
cham() { "$R" cham "$V" "$1"; }
qua() { local i; for i in 1 2 3; do duoc "lớp $1 lượt $i" cham "$1"; ghi "$1" "$i"; done; dong "$1" "$2"; }
moi_viec() { V="viec/$1"; mkdir -p "$V"; printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: chưa có\n' > "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; : > "$V/tong-hop.md"; }

echo "1. Đề và bước làm"
moi_viec a
printf '## 8. X\n' > "$V/de-bai.md"; tu_choi "đề thiếu dòng tài liệu gốc" "Tài liệu gốc" cham 0
printf '## 8. X\n- Tài liệu gốc: `KHONG-CO.md`\n' > "$V/de-bai.md"; tu_choi "đề dẫn tới file ở thư mục gốc chưa có" "chưa có trên Git" cham 0
moi_viec a
tu_choi "làm khi lớp 0 chưa đóng" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 1" cham 0; ghi 0 1; duoc "lớp 0 lượt 2" cham 0; ghi 0 2; dong 0 de-bai
tu_choi "có dòng đóng mà chưa đủ 3 lượt" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 3" cham 0; ghi 0 3
cp "$V/de-bai.md" "$T/de"; echo "thêm" >> "$V/de-bai.md"
tu_choi "đề đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"
cp "$T/de" "$V/de-bai.md"; duoc "bước làm" "$R" lam "$V"

echo "2. Lượt, phiếu, người chấm"
tu_choi "lớp 1 chỉ có người làm chấm" "không có ai chấm" env AI=codex "$R" cham "$V" 1
duoc "lớp 1 chấm chéo" cham 1
tu_choi "lượt 2 khi chưa ghi xử lý" "chưa ghi xử lý" cham 1
ghi 1 1; echo "bản gộp" > "$V/ban-gop-1.md"
duoc "lớp 1 lượt 2" cham 1; ghi 1 2; duoc "lớp 1 lượt 3" cham 1; ghi 1 3
tu_choi "lớp 2 khi lớp 1 chưa có dòng đóng" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · đóng · ban-gop-1 · mã 00000000-00000000" >> "$V/tong-hop.md"
tu_choi "dòng đóng mang mã sai" "lớp 1 chưa đóng" cham 2
dong 1 ban-gop-1
tu_choi "lớp 2 một hãng" "hai hãng" env AI="codex codex" "$R" cham "$V" 2
tu_choi "lớp khác chỉ có Claude" "khác Claude" env AI=claude BAN=ban-gop-1 "$R" cham "$V" 4
tu_choi "phiếu sai khung" "chưa xong" env KHUNG=sai "$R" cham "$V" 2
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
tu_choi "đóng khi còn Chặn" "lớp 2 chưa đóng" cham 4
tu_choi "lượt 5 khi bản chưa đổi" "đã đủ lượt trên đúng bản này" cham 2
echo "- Lớp 2 · mở lượt 5 · đổi người chấm" >> "$V/tong-hop.md"; duoc "lượt 5 có ghi lý do" env CHAN=1 "$R" cham "$V" 2; ghi 2 5
echo "sửa 2b" > "$V/ban-gop-2.md"; tu_choi "quá 5 lượt" "thu hẹp phạm vi" cham 2
echo "- Lớp 2 · mở lượt 6 · bỏ phần x" >> "$V/tong-hop.md"; duoc "lượt 6 sau khi thu hẹp" cham 2; ghi 2 6; dong 2 ban-gop-2

echo "3. Bản đổi sau khi lớp đã đóng"
tu_choi "lớp 1 chưa có kết quả cho bản mới" "lớp 1 chưa đóng" cham 4
echo "- Lớp 1 · giữ kết quả · mã $(khoa ban-gop-1) → $(khoa ban-gop-2) · chỉ đổi chữ" >> "$V/tong-hop.md"
tu_choi "lời khai giữ kết quả không được tính" "lớp 1 chưa đóng" cham 4
tu_choi "Claude tự đối chiếu" "khác Claude" env AI=claude "$R" doi-chieu "$V" ban-gop-2
duoc "đối chiếu bảo chấm lại" env DC="Chấm lại" "$R" doi-chieu "$V" ban-gop-2
tu_choi "đối chiếu bảo chấm lại thì chưa được qua" "lớp 1 chưa đóng" cham 4
duoc "chấm lại lớp 1" env BAN=ban-gop-2 "$R" cham "$V" 1
duoc "lớp 4 lượt 1" cham 4; ghi 4 1; cp "$V/ban-gop-2.md" "$V/ban-gop-4.md"
duoc "lớp 4 lượt 2" cham 4; ghi 4 2; duoc "lớp 4 lượt 3" cham 4; ghi 4 3; dong 4 ban-gop-4
cp "$V/ban-gop-4.md" "$V/ban-gop-5.md"; qua 5 ban-gop-5
cp "$V/ban-gop-5.md" "$V/ban-cuoi.md"; export AI_LOP_6="claude codex"

echo "4. Lớp 6, 7 và bước kiểm"
tu_choi "lớp 7 chạy riêng" "cùng lớp 6" cham 7
rm -f "$GHI"/*; tu_choi "điều kiện lớp 7 hỏng thì chưa gọi AI nào" "khác Claude" env AI_LOP_7=claude "$R" cham "$V" 6
dung "chưa gọi AI nào" test -z "$(ls "$GHI")"
tu_choi "Gemini hết lượt ở lớp 6" "chưa xong" env AI_LOP_6=gemini HONG=gemini "$R" cham "$V" 6
P7="$V/cham/lop-7/luot-1-ban-gop-5-boi-codex.md"; echo "<!-- dấu -->" >> "$P7"; rm -f "$GHI"/*
duoc "lớp 6 thay Gemini" env AI_LOP_6="claude codex" "$R" cham "$V" 6; ghi 6 1; ghi 7 1
dung "thay ở lớp 6: phiếu mới đúng lượt 1, lớp 7 giữ phiếu cũ, không gọi Gemini" test -f "$V/cham/lop-6/luot-1-ban-gop-5-boi-claude.md" -a "$(tail -1 "$P7")" = "<!-- dấu -->" -a ! -f "$V/cham/lop-7/luot-2.can" -a -z "$(ls "$GHI" | grep gemini)"
for i in 2 3; do duoc "lớp 6, 7 lượt $i" cham 6; ghi 6 "$i"; ghi 7 "$i"; done
dung "sổ chạy xếp lượt cuối của lớp 0 trước bước làm" test "$(grep -n 'lớp 0 · lượt 3' "$V/so-chay.txt" | tail -1 | cut -d: -f1)" -lt "$(grep -n 'làm · bắt đầu' "$V/so-chay.txt" | cut -d: -f1)"
dong 6 ban-cuoi; tu_choi "trình khi lớp 7 chưa đóng" "lớp 7 chưa đóng" "$R" kiem "$V"
dong 7 ban-cuoi; duoc "ca đủ điều kiện được trình" "$R" kiem "$V"
P="$V/cham/lop-5/luot-3-ban-gop-5-boi-codex.md"; cp "$P" "$T/phieu"
sed 's/| Nên sửa | a/| Chặn | a/' "$T/phieu" > "$P"; tu_choi "trình khi phiếu cuối của đúng một lớp còn Chặn" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/phieu" "$P"; mv "$V/cham/lop-5/luot-1.can" "$T/can"; tu_choi "trình khi đúng một lớp thiếu lượt" "lớp 5 chưa đóng" "$R" kiem "$V"
mv "$T/can" "$V/cham/lop-5/luot-1.can"; duoc "trả lại như cũ thì trình được" "$R" kiem "$V"
echo "đổi chữ" >> "$V/ban-cuoi.md"
tu_choi "trình khi bản cuối đã đổi" "chưa đủ điều kiện" "$R" kiem "$V"
duoc "đối chiếu cho giữ" "$R" doi-chieu "$V" ban-cuoi; duoc "trình sau đối chiếu" "$R" kiem "$V"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1
tu_choi "chấm lại ra Chặn thắng phiếu đối chiếu" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/de" "$V/de-bai.md"; echo "tiêu chí mới" >> "$V/de-bai.md"
tu_choi "đề đổi thì mọi lớp hết giá trị" "lớp 2 chưa đóng" "$R" kiem "$V"
cp "$T/de" "$V/de-bai.md"

echo "5. Kiểm người chấm, khoá bí mật, một bản làm, phần mềm"
rm -f "$GHI"/*; echo "bản cài" > "$V/ban-gop-2.cai-loi.md"
duoc "kiểm người chấm" env BAN=ban-gop-2.cai-loi "$R" cham "$V" 5
dung "không lộ bản có lỗi cài" test "$(sed -n '1,/<lop-cham>/p;/<ban-can-cham/p' "$GHI"/* | grep -c 'cai-loi')" = 0
echo "AKIA""ABCDEFGHIJKLMNOP" > "$V/ban-bi-mat.md"
tu_choi "chuỗi giống khoá bí mật" "giống khoá bí mật" env BAN=ban-bi-mat "$R" cham "$V" 5
moi_viec b; qua 0 de-bai; duoc "một phụ bếp làm" env AI=codex "$R" lam "$V"; cp "$V/ban-lam/ban-a.md" "$V/ban-gop-1.md"
duoc "một bản làm: lớp 1 chấm ban-gop-1" cham 1
dung "một bản làm: có người chấm khác người làm" test -f "$V/cham/lop-1/luot-1-ban-gop-1-boi-claude.md"
moi_viec c; sed -i.bak 's/tài liệu$/phần mềm chạy được/' "$V/de-bai.md"; qua 0 de-bai
tu_choi "làm phần mềm khi chưa có bước bàn giao" "chưa thu được bản chạy" "$R" lam "$V"

echo "Đạt $dat · trượt $truot"; [ "$truot" = 0 ]
