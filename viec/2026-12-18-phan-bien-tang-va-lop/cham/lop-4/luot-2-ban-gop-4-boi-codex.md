<!-- Bản được chấm: ban-gop-4 · mã ea8bef83-8113d356 · lớp 4 · lượt 2 · codex -->
<!-- Bản được chấm: ban-gop-4 · mã ea8bef83-8113d356 · lớp 4 · lượt 2 · codex -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã ea8bef83-8113d356 · **Lượt:** 2

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 4 Nhất quán

## Kết luận

**Sửa rồi dùng.** Cần thống nhất điều kiện đóng lại lớp đã hết lượt và áp đủ chuẩn UI/UX ở bước giao bản để dùng.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Luật bếp trưởng dặn chạy thêm lượt sau lượt 5 | Chỉ cho chạy thêm khi còn trong hạn. Sau đó áp C5 và dùng `BAN=` khi bản đổi | Đã đóng | Phần C của luật bếp trưởng đã bỏ chỉ dẫn chạy lượt 6. C5 ghi ngoại lệ chuyển tiếp riêng. |
| Hết lượt mà kết quả trên đúng mã cũ bị bác thì thiếu đường xử lý | C1, C5 và mẫu tổng hợp chuyển sang chấm lại bằng `BAN=` | Đóng sai | Đã có cách chấm lại. Điều kiện ghi lại dòng đóng vẫn xung đột giữa C1, C3 và C5 khi lần chấm lại thứ hai còn Chặn. |
| Bản còn lỗi giao diện nghiêm trọng có thể được giao dùng | C6 và mẫu kết quả đặt điểm dừng trước khi giao bản còn lỗi hiển thị nặng | Chưa đóng | Đã chặn được ca bảng vỡ trên điện thoại. Phần B của chuẩn UI/UX còn yêu cầu sửa các lỗi nghiêm trọng về cách người đọc hiểu và sử dụng bản thật. |
| Bốn chỗ ghi nguồn bản gộp theo các cách khác nhau | Ghi từng bản được dùng, phần lấy từ bản đó và mã bản gộp đầu tiên | Đã đóng | Phần B, phần H, luật bếp trưởng và mẫu đã khớp cho nhánh gộp bản làm. Nhánh chấm bù còn một chỉ dẫn cần bổ sung ở mẫu. |
| Ví dụ phần F bỏ qua lớp 3 đến 5 | Bổ sung lớp 3 hoặc dòng miễn, rồi lớp 4 và 5 trước `lap-cuoi` | Đã đóng | Ví dụ đã nêu điều kiện hoàn tất lớp trước khi mở lớp sau. |
| Lớp 0 có hai tên | Đổi nhãn sơ đồ thành “Lớp 0 · Đề” | Đã đóng | Tên trên sơ đồ khớp bảng phần B và luật ra đề. |

## Căn cứ đã kiểm và bằng chứng

- Đã mở `tieu-chuan/nhat-quan.md` và ba tài liệu gốc ở mục 8 của đề gồm `AGENTS.md`, `tieu-chuan/ui-ux.md` và `tieu-chuan/ngon-ngu.md`. Đối chiếu trần 5 lượt và quy định chuyển tiếp trong đề với C1, C3, C5, C7, luật bếp trưởng và mẫu tổng hợp.
- Phần H khớp mục 1 của đề về quyền cho chạy từng việc thử, bốn điều kiện để trình Minh quyết định áp dụng rộng và phạm vi tài liệu vận hành. Bằng chứng ở điều 1 đã yêu cầu đối chiếu từng bản làm được dùng.
- Đã đối chiếu điều kiện giao bản trong C6 và mẫu kết quả với phần B của chuẩn UI/UX. Lượt này chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C3, C5 và `mau/tong-hop.md`, đoạn mở lại lớp | C1 và mẫu dẫn đồng thời tới C3 và C5 để ghi lại dòng đóng. Nếu sau lượt 5 bếp trưởng phát hiện một phiếu đã dựa vào bằng chứng sai, mở lại trên đúng mã cũ và lần chấm lại thứ hai vẫn còn Chặn, C5 cho ghi còn mở và mở lớp sau. C3 lại đòi lượt cuối hết Chặn, còn C1 nói hồ sơ đang mở lại chặn lớp sau và `kiem`. Bếp trưởng chưa có chỉ dẫn rõ để kết thúc lần mở lại mà vẫn giữ điểm dừng Minh chốt. | Đề mục 4 và 7. `tieu-chuan/nhat-quan.md` A2 và A4. Quy trình C1, C3 và C5. | Ghi rõ ở C1, C5 và mẫu rằng khi đã tới hạn và lần chấm lại đủ điều kiện xử lý theo C5, bếp trưởng ghi các điều còn mở và ghi lại dòng đóng theo mã vừa chấm. Nêu rõ dòng đó kết thúc lần mở lại. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C6 và `mau/ket-qua.md`, mục Điều còn mở lúc trình | Điểm dừng chỉ nêu “lỗi hiển thị nặng”. Một bảng có thể hiển thị đủ chữ ở cả hai khổ nhưng làm người đọc nhầm số kế hoạch với số thực tế vì cách đặt và gắn nhãn cột. Nếu lớp 6 ghi lỗi này còn mở ở lượt 5, C6 có thể được đọc là vẫn cho giao bảng để ra quyết định. | Đề mục 6 giữ chuẩn đã duyệt. `AGENTS.md` mục 1 và `tieu-chuan/ui-ux.md` phần B yêu cầu sửa hết lỗi nghiêm trọng đã biết trước khi giao, gồm lỗi phát hiện khi thử dùng bản thật. | Dùng cùng điều kiện ở C6 và mẫu kết quả. Mọi lỗi nghiêm trọng thuộc lớp Giao diện theo phần B của chuẩn UI/UX phải được sửa, kiểm lại trên bản thật và trình lại trước khi giao dùng. |
| Nên sửa | `mau/tong-hop.md`, đoạn ghi nguồn `ban-gop-1.md` | Mẫu liệt kê dòng chấm bù ở đầu việc rồi hướng dẫn ghi `gộp từ` khi lập bản gộp. Phần B của quy trình quy định dòng `chấm bù` thay cho `gộp từ`, còn dòng mã bản gộp đầu tiên vẫn phải ghi. Người điền mẫu có thể ghi thêm một nguồn bản làm dù bản chấm bù chưa qua `lam`. | `quy-trinh/ra-de-va-cham-cheo.md` phần B và H. `tieu-chuan/nhat-quan.md` A4. | Ghi ngay dưới hai dòng nguồn rằng với bản chấm bù, điền dòng `chấm bù` và dòng mã bản gộp đầu tiên. |
| Nên sửa | `mau/tong-hop.md`, đoạn đóng lớp tới hạn | Mẫu thiếu dòng `lượt xác nhận` và chỉ nêu lượt 5 hoặc lần chấm lại thứ hai. Hồ sơ chuyển tiếp dùng mẫu này có thể thiếu dấu mốc cho biết lượt xác nhận được tính là tới hạn. | Đề mục 7 dành một lượt xác nhận cho lớp 0, 1 và 2 của việc này. C5 quy định dạng dòng chuyển tiếp. `tieu-chuan/nhat-quan.md` A4. | Thêm dòng mẫu `- Lớp <số> · lượt xác nhận <số> · chuyển tiếp` và dẫn tới cách ghi điều còn mở theo số lượt xác nhận. |

## Điểm đáng giữ

- C5 giữ trần 5 lượt kể cả khi bản đổi hoặc có phần mới. C7 cho ghi rõ phần mới đã được chấm bao nhiêu lượt để Minh thấy khi duyệt.
- Phần H lần nguồn qua từng bản làm, mã bản gộp đầu tiên và sổ chạy. Giữ dấu “chấm bù” để hồ sơ của việc này không bị tính nhầm là một ca vận hành đã chạy đúng thứ tự.