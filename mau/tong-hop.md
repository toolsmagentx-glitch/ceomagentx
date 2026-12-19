# Tổng hợp: <tên việc>

Bếp trưởng ghi sau mỗi lượt chấm. Lệnh chạy đọc các dòng bắt đầu bằng "- Lớp", nên giữ đúng dạng.

Dòng ghi một lần ở đầu việc. Dòng Phạm vi gửi bắt buộc, mỗi hãng một dòng; các dòng sau khi có:

- Phạm vi gửi · hãng: <một hãng: claude, codex hay gemini> · <nhóm tài liệu hãng này được nhận> · <lời Minh cho đúng cặp này, hoặc: đã công khai, commit …>
- Minh cho công khai · <file> · mã <8 ký tự> · <lời Minh>
- Lớp 3 · không áp dụng · <việc không thuộc nghề nào có file tri thức>
- Lớp 1 · chấm bù · <nguồn của ban-gop-1.md, khi bản có sẵn từ trước bước lam>

## Lớp <số> · <tên lớp> · lượt <số>

**Bản được chấm:** <tên bản> · mã <mã phiên bản> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| | Chặn | Đã sửa / Không sửa / Chuyển việc sau | | |

Đóng lớp: đủ bốn điều ở luật C3, và không sửa thêm. Mã chép từ đầu phiếu của lượt cuối:

- Lớp <số> · đóng · <tên bản> · mã <mã phiên bản>

Lập `ban-gop-1.md` thì ghi nguồn, kể cả khi chỉ chép một bản làm; mỗi bản được lấy ý một dòng:

- Lớp 1 · gộp từ · <ban-a> · mã <mã bản làm trong so-chay.txt, đúng lần làm hiện tại> · <lấy phần nào>
- Lớp 1 · bếp trưởng thêm khi gộp · <phần nào, vì sao>
- Lớp 1 · bản gộp đầu tiên · mã <8 ký tự đầu của sha256 ban-gop-1.md lúc vừa lập>

Kết quả cũ của lớp bị bác mà bản không đổi (luật C1). Lớp còn lượt thì dòng này là đủ để chạy thêm lượt; hết 5 lượt thì chấm lại bằng `BAN=`; đủ bốn điều ở luật C3, hoặc chấm lại đạt (hết Chặn), hoặc đã ghi mọi điều còn mở theo luật C5, thì ghi lại dòng đóng để kết thúc lần mở lại. Trước đó xét từng điều ở luật C3 còn căn cứ không (luật C5), điều nào hết thì phải có lại hoặc ghi còn mở. Mở lại vì phần mới thì ghi thêm dòng tính lượt từ:

- Lớp <số> · mở lại · <phiếu hay bằng chứng nào sai>

Bản chấm bù thì không ghi dòng `gộp từ`: chỉ ghi dòng `chấm bù` ở đầu việc và dòng `bản gộp đầu tiên`.

Thêm phần mới giữa lớp (luật C7), tính đủ 3 lượt kể từ lượt đầu tiên chấm phần mới:

- Lớp <số> · tính lượt từ <số> · <phần mới>

Chạy thêm lượt mà bản không đổi (luật C5):

- Lớp <số> · mở lượt <số của lượt sắp chạy> · <đã đổi người hay đổi căn cứ nào>

Việc bắt đầu trước 19/12/2026 mà lớp đã quá 5 lượt, được thêm đúng một lượt, tính là tới hạn:

- Lớp <số> · lượt xác nhận <số của lượt sắp chạy> · chuyển tiếp

Khi còn thiếu điều kiện đóng (luật C3, C5): lỗi Chặn thì ghi khi đã đủ 5 lượt, hết lượt xác nhận, hoặc tới lần chấm lại thứ hai. Điều đã có nay mất căn cứ (phiếu “Dùng được”, xác nhận của hãng) thì ghi ngay từ lần chấm lại đầu tiên. Mỗi điều một dòng. Sau lượt cuối thì ghi thêm dòng đóng; sau khi chấm lại bằng `BAN=` thì không ghi dòng đóng mới, trừ khi lớp đang mở lại:

- Lớp <số> · còn mở · lượt <số> · <lỗi Chặn; hậu quả khi gặp; cách làm tạm>
- Lớp <số> · còn mở · lượt <số> · <chưa hãng nào chấm Dùng được: kết luận từng hãng, lỗi Nên sửa chính>
- Lớp <số> · còn mở · lượt <số> · <phần mới nào mới qua mấy lượt, hoặc hãng nào chưa xác nhận lỗi nào>
- Lớp <số> · còn mở · chấm lại <mã bản>-<mã đề> · <lỗi Chặn, hoặc hãng nào chưa xác nhận lỗi nào, hoặc chưa có lại hãng nào chấm Dùng được, hoặc phần mới nào mới qua mấy lượt; hậu quả; cách làm tạm>

Chính hãng nêu lỗi xác nhận đã hết thì đổi `còn mở` thành `đã hết` ngay ở dòng đó, không xoá dòng. Hãng khác thấy đã hết thì giữ `còn mở` và thêm “chờ <hãng> xác nhận”.
