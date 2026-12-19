<!-- Bản được chấm: ban-gop-4 · mã 03d17fd6-6ab291ca · lớp 2 · lượt lai · codex -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã 03d17fd6-6ab291ca · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

Sửa rồi dùng. Cần quy định cách xác nhận lại lỗi Chặn khi một lớp đã đóng, vẫn còn lượt và bản sửa chạm vào chỗ hãng từng xác nhận.

## Lỗi lượt trước

Hồ sơ gửi chấm và thư mục hiện tại thiếu phiếu lớp 2 lượt trước cùng bản `tong-hop.md` của việc. Chưa xác minh được trạng thái từng lỗi cũ. Các vấn đề còn thấy trên bản hiện tại được ghi trong bảng dưới.

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu `tieu-chuan/logic.md` phần A và B với luồng từ mở lớp, đóng lớp, sửa bản đến `kiem`. Thử lần theo hai tình huống dùng bình thường: lớp sau sửa lại chỗ từng có lỗi Chặn và bếp trưởng thêm một quy tắc khi lớp liên quan đã hết lượt.
- Đối chiếu điều kiện đóng lớp đã chốt ở mục 4 của đề với luật C2, C3, C5, C7 và `mau/tong-hop.md`. Kiểm phép tính 30 lượt gọi cơ sở và căn cứ để dự trù phần phát sinh.
- Bằng chứng lấy từ bản gộp được gửi chấm. Phần kiểm này chỉ đọc văn bản, chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C2, C3 và C5 | Lớp 2 đóng ở lượt 3. Khi lớp 4 sửa một bước duyệt từng có lỗi Chặn, C2 buộc lớp 2 chấm lại bằng `BAN=`. Nếu hãng khác chấm lại và thấy hết Chặn, C2 chưa quy định phải lấy lại xác nhận của hãng từng nêu lỗi trước khi dùng kết quả cho bản mới. C3 chỉ nói về lượt đóng, còn C5 đặt bước xét lại căn cứ trong nhánh đã hết lượt. Bếp trưởng có thể mở lớp sau hoặc trình Minh bằng kết quả thiếu xác nhận trên đúng chỗ vừa sửa. | `tieu-chuan/logic.md` A1, A2, A8 và B. Đề bài mục 4 yêu cầu hãng nêu Chặn xác nhận đã sửa. | Đưa bước xét lại căn cứ “Dùng được” và xác nhận cũ vào C2, áp cho mọi lần `BAN=`. Nếu xác nhận mất căn cứ và lớp còn lượt, gọi lại hãng nêu lỗi trước khi dùng kết quả. Khi tới hạn, ghi rõ điều chưa xác nhận theo C5. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, C5 và C7, cùng `mau/tong-hop.md`, dòng `còn mở · chấm lại` | C7 yêu cầu ghi còn mở khi phần mới được thêm sau khi lớp hết lượt. Mẫu có chỗ ghi phần mới thiếu lượt trong dòng theo số lượt, nhưng dòng theo mã bản chấm lại chỉ liệt kê Chặn, xác nhận của hãng và kết luận “Dùng được”. Ví dụ, một quy tắc duyệt mới thêm sau lượt 5 qua một phiếu `BAN=` vẫn thiếu hai lượt, kể cả khi phiếu đã hết Chặn. | `tieu-chuan/logic.md` A7, A8. C7 và đề bài mục 7 yêu cầu ghi rõ điều còn thiếu khi tới hạn. | Thêm phần mới vào dòng `còn mở · chấm lại`, ghi rõ phần nào, đã qua bao nhiêu lượt và mã bản hiện tại. Giữ điều còn mở trong hồ sơ trình cho tới khi đủ lượt hoặc phần đó được tách khỏi bản. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, phần B, đoạn dự trù chi phí, cùng `mau/ke-hoach.md` | Mốc 30 lượt gọi có phép tính. Khoảng 40 đến 50 chưa cho biết đã tính bao nhiêu lần đối chiếu và chấm lại. Hơn 70 phiếu của việc chấm bù chủ yếu phát sinh trước khi có trần 5 lượt, nên số đó chưa đủ để ước phần phát sinh cho một tài liệu vận hành. | `tieu-chuan/logic.md` A1 và A3. Đề bài mục 7 yêu cầu ước tính chi phí cho một việc. | Giữ phép tính cơ sở, ghi số lần đối chiếu và chấm lại giả định cho hai đầu khoảng, rồi dùng `so-chay.txt` của việc kế tiếp để cập nhật dự trù. |

## Điểm đáng giữ

- Hồ sơ ở phần H cho phép lần từ bản Minh duyệt về phiếu chấm, bản gộp đầu tiên và từng bản làm. Dấu “chấm bù” giúp nhận ra việc có bản sẵn từ trước.
- C5 có lối ra khi tới hạn. Việc ghi từng điều còn mở cùng hậu quả và cách làm tạm giúp Minh quyết định trên đúng bản được trình.
- Phần E dùng bản sao riêng để cài lỗi và yêu cầu thử lại bằng lỗi khác kiểm cùng nguyên nhân. Cách này kiểm được việc sửa nguyên nhân mà vẫn giữ lượt chấm chính trên bản sạch.