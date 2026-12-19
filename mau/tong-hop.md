# Tổng hợp: [tên việc]

Bếp trưởng ghi sau mỗi lượt chấm. Lệnh chạy đọc các dòng bắt đầu bằng `- Lớp` và `- Phạm vi gửi`, nên chép nguyên dạng trong các khung dưới đây và thay phần trong ngoặc nhọn. Xoá phần hướng dẫn khi điền.

## Đầu việc

**Bắt buộc:** mỗi hãng sẽ gọi một dòng.

```
- Phạm vi gửi · hãng: <claude, codex hay gemini> · <nhóm tài liệu hãng này được nhận> · <lời Minh cho đúng cặp này, hoặc: đã công khai, commit …>
```

**Khi có:**

```
- Minh cho công khai · <file> · mã <8 ký tự> · <lời Minh>
- Lớp 3 · không áp dụng · <việc không thuộc nghề nào có file tri thức>
- Lớp 1 · chấm bù · <nguồn của ban-gop-1.md, khi bản có sẵn từ trước bước lam>
```

## Nguồn của ban-gop-1.md

Ghi lúc lập bản gộp, kể cả khi chỉ chép một bản làm. Mỗi bản được lấy ý một dòng. Bản chấm bù chỉ ghi dòng cuối.

```
- Lớp 1 · gộp từ · <ban-a> · mã <mã bản làm trong so-chay.txt, đúng lần làm hiện tại> · <lấy phần nào>
- Lớp 1 · bếp trưởng thêm khi gộp · <phần nào, vì sao>
- Lớp 1 · bản gộp đầu tiên · mã <8 ký tự đầu của sha256 lúc vừa lập>
```

Đề hay nguồn đổi sau bước `lam` mà bản làm cũ vẫn dùng được (luật C7): giữ các dòng trên, ghi thêm:

```
- Lớp 1 · dùng lại bản làm · <mã đề cũ> → <mã đề mới> · <vì sao bản vẫn đáp ứng>
```

## Mỗi lượt

```
## Lớp <số> · <tên lớp> · lượt <số>

**Bản được chấm:** <tên bản> · mã <mã phiên bản> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| … | Chặn | Đã sửa / Không sửa / Chuyển việc sau | … | … |
```

## Đóng lớp

Đủ bốn điều ở luật C3 và không sửa thêm. Mã chép từ đầu phiếu của lượt cuối.

```
- Lớp <số> · đóng · <tên bản> · mã <mã phiên bản>
```

## Chạy thêm lượt

| Khi nào | Dòng cần ghi |
|---|---|
| Có phần mới, tính đủ 3 lượt từ lượt đầu chấm phần đó (luật C7) | `- Lớp <số> · tính lượt từ <số> · <phần mới>` |
| Bản không đổi, chỉ đổi người hay đổi căn cứ (luật C5) | `- Lớp <số> · mở lượt <số của lượt sắp chạy> · <đã đổi gì>` |
| Kết quả cũ bị bác mà bản không đổi (luật C1) | `- Lớp <số> · mở lại · <phiếu hay bằng chứng nào sai>` |
| Việc bắt đầu trước 19/12/2026, lớp đã quá 5 lượt | `- Lớp <số> · lượt xác nhận <số của lượt sắp chạy> · chuyển tiếp` |

Sau dòng mở lại: lớp còn lượt thì chạy thêm lượt, hết lượt thì chấm lại bằng `BAN=`. Đủ bốn điều ở luật C3, hoặc chấm lại đạt, hoặc đã ghi mọi điều còn mở, thì ghi lại dòng đóng để kết thúc lần mở lại.

## Điều còn mở

Ghi khi lớp đã tới hạn mà còn thiếu điều kiện đóng (luật C5). Tới hạn là đủ 5 lượt hoặc hết lượt xác nhận; với lần chấm lại thì lớp phải hết lượt và đây là lần chấm lại thứ hai trở đi. Điều đã có nay mất căn cứ thì ghi ngay từ lần chấm lại đầu tiên. Mỗi điều một dòng.

```
- Lớp <số> · còn mở · lượt <số> · <điều còn thiếu; hậu quả khi gặp; cách làm tạm>
- Lớp <số> · còn mở · chấm lại <mã bản>-<mã đề> · <điều còn thiếu; hậu quả khi gặp; cách làm tạm>
```

| Điều còn thiếu | Đổi `còn mở` thành `đã hết` khi có |
|---|---|
| Lỗi Chặn, hoặc hãng nêu lỗi chưa xác nhận | Phiếu của chính hãng đó xác nhận trên đúng bản |
| Chưa hãng nào chấm “Dùng được” | Phiếu “Dùng được” trên đúng mã |
| Phần mới chưa đủ 3 lượt | Đủ lượt, hoặc phần đó đã tách khỏi bản |

Không xoá dòng. Hãng khác thấy lỗi đã hết thì giữ `còn mở` và thêm “chờ (tên hãng) xác nhận”.
