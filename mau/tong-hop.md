# Tổng hợp: <tên việc>

Bếp trưởng ghi sau mỗi lượt chấm. Lệnh chạy đọc các dòng bắt đầu bằng "- Lớp", nên giữ đúng dạng.

Dòng ghi một lần ở đầu việc, khi có:

- Lớp 3 · không áp dụng · <việc không thuộc nghề nào có file tri thức>
- Lớp 1 · chấm bù · <nguồn của ban-gop-1.md, khi bản có sẵn từ trước bước lam>

## Lớp <số> · <tên lớp> · lượt <số>

**Bản được chấm:** <tên bản> · mã <mã phiên bản> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| | Chặn | Đã sửa / Không sửa / Chuyển việc sau | | |

Sau lượt cuối (từ lượt 3) không còn Chặn và không sửa thêm. Mã chép từ đầu phiếu của lượt cuối:

- Lớp <số> · đóng · <tên bản> · mã <mã phiên bản>

Lập `ban-gop-1.md` thì ghi nguồn, kể cả khi chỉ chép một bản làm; mỗi bản được lấy ý một dòng:

- Lớp 1 · gộp từ · <ban-a> · mã <mã bản làm trong so-chay.txt>
- Lớp 1 · bản gộp đầu tiên · mã <8 ký tự đầu của sha256 ban-gop-1.md lúc vừa lập>

Kết quả cũ của lớp bị bác mà bản không đổi (luật C1). Dòng này là đủ để chạy thêm lượt; hết Chặn thì ghi lại dòng đóng:

- Lớp <số> · mở lại · <phiếu hay bằng chứng nào sai>

Thêm phần mới giữa lớp (luật C7), tính đủ 3 lượt kể từ lượt đầu tiên chấm phần mới:

- Lớp <số> · tính lượt từ <số> · <phần mới>

Chạy thêm lượt mà bản không đổi (luật C5):

- Lớp <số> · mở lượt <số của lượt sắp chạy> · <đã đổi người hay đổi căn cứ nào>

Còn Chặn 5 lượt liền, phải thu hẹp phạm vi (luật C5):

- Lớp <số> · thu hẹp · lượt <số của lượt sắp chạy> · <phần đã tách, ghi ở viec-sau.md>
