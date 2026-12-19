<!-- Bản được chấm: ban-gop-2 · mã 3deb31b2-6f63e556 · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 3deb31b2-6f63e556 · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Dùng được. Lập luận cốt lõi đứng vững: năm tầng, tám lớp, bốn điều kiện đóng lớp, trần 5 lượt và luật C8 khớp với nhau và với điều Minh chốt ngày 19/12/2026. Còn ba chỗ chưa khép: lớp đã đóng mà còn Chặn có thể phải chấm lại không dừng, luật mở lại không tính tới trần 5 lượt, và `bep-truong.md` còn sót một câu theo luật cũ. Cả ba đều có đường đi theo luật C8, nên không chặn việc dùng cho một việc thử.

**Ảnh đã xem:** không áp dụng, đây là lớp 2.

## Lỗi lượt trước
*Không có phiếu lượt trước gửi kèm. Các dòng dưới lấy từ Nhật ký 5.18 và được đối chiếu với bản hiện tại.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Trần 5 lượt có thể bị đếm lại từ phần mới (bản 5.17) | Trần thành trần cứng, đếm từ lượt 1 | Đã đóng | C5 và C7 khớp nhau. `bep-truong.md` phần C còn câu cũ, xem lỗi mới bên dưới |
| Hãng nêu Chặn vắng mặt thì ai xác nhận | Hãng nêu phải tự xác nhận; vắng thì chờ hoặc chạy tới hạn | Đã đóng | C3 gạch 2 và dòng còn mở ở C5 khớp nhau |
| Lớp đóng khi còn Chặn thì bản đổi xử lý thế nào | Bản đổi phải chấm lại bằng `BAN=` | Đóng sai | Luật mới mâu thuẫn với C2 và không có điểm dừng sau lần chấm lại thứ hai, xem lỗi Nên sửa số 1 |
| Chi phí chưa ghi mức trần | Ghi trần khoảng 65 đến 75 lượt | Đã đóng | Tính lại: đủ 5 lượt mọi lớp được 48 lượt, cộng hai lần chấm lại cho mọi lớp (18 lượt) được khoảng 66. Con số khớp |

## Căn cứ đã kiểm và bằng chứng
Đã dùng đủ tám câu của `tieu-chuan/logic.md` phần A, mức lỗi theo phần B.

- **Câu 1, kết luận có căn cứ:** chi phí 28 lượt cho tám lớp tính lại khớp: lớp 0 có 3, lớp 1 có 4, lớp 2 có 6, lớp 3 tới 7 mỗi lớp 3. Mức trần cũng khớp như đã tính ở bảng trên.
- **Câu 2, tự mâu thuẫn:** đã so C1, C2, C3, C5, C7 với nhau và với `bep-truong.md` phần C, D, `mau/tong-hop.md`, `mau/ket-qua.md`. Tìm thấy hai chỗ lệch, ghi ở bảng lỗi.
- **Câu 3, giả định ẩn:** đã so phần H với giả định ở mục 4 của đề, rằng nhiều hãng và nhiều lượt đáng với chi phí. Kết quả ở lỗi Nên sửa số 3.
- **Câu 5, phản biện mạnh nhất:** “Trần 5 lượt vẫn không cho lớp một điểm dừng, vì sau khi đóng mà còn Chặn thì số lần chấm lại không có giới hạn.” Bản chỉ trả lời được một phần, xem lỗi Nên sửa số 1.
- **Câu 8, thứ tự phụ thuộc:** đã kiểm lớp 0 trước `lam`, lớp trước đóng rồi mới mở lớp sau, `lap-cuoi` trước khi chụp ảnh, và `kiem` trước khi trình. Đúng thứ tự.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | Không có | | |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C2 (câu “cho tới khi có phiếu chấm lại hết Chặn hoặc đã tới hạn ở luật 5”) và C5 gạch “Bản đổi sau đó” | Hai luật nói khác nhau và không có điểm dừng. C2 cho đối chiếu lại khi “đã tới hạn ở luật 5”. C5 lại nói lớp đóng mà còn Chặn thì “không có bản sạch để đối chiếu”, và C2 chỉ cho đối chiếu từ “lần chấm sạch gần nhất”. Sau lần chấm lại thứ hai, C5 chỉ ghi “đi tiếp” mà không nói các lần đổi bản sau đó thì sao. Theo C8 thì phải chấm lại sau mỗi lần đổi, kể cả sửa một chữ ở lớp 7. Như vậy trái với lý do của C5 là “để lớp nào cũng có điểm dừng” | `tieu-chuan/logic.md` A2, A5; C5 “để lớp nào cũng có điểm dừng” | Chọn một cách rồi ghi giống nhau ở C2 và C5. Ví dụ: sau lần chấm lại thứ hai còn Chặn, lớp được coi là tới hạn. Các lần đổi sau chỉ chấm lại khi bảng C2 bắt lớp đó chấm lại; ngoài ra lệnh `kiem` chấp nhận mã của lần chấm lại cuối cùng kèm các dòng còn mở. Bỏ vế “hoặc đã tới hạn” ở C2 nếu không có gốc để đối chiếu |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1, câu “Muốn dùng lại: chạy thêm một lượt của lớp…” | Lớp đã đủ 5 lượt mà bị mở lại thì không chạy thêm lượt được, vì C5 ghi trần cứng “không có ngoại lệ”. C1 không nói phải làm gì khi đó. C7 đã có lối ra cho trường hợp giống hệt (“hết lượt thì chấm lại bằng `BAN=` và ghi còn mở”), C1 thì không. Việc này sẽ xảy ra ngay ở việc hiện tại: lớp 0 đã quá 5 lượt, mà sửa luật D hay dòng lớp 0 ở phần B (đều nằm trong bản này) thì theo C1 phải mở lại lớp 0 | `tieu-chuan/logic.md` A2, A7; C5 “Tối đa 5 lượt mỗi lớp, không có ngoại lệ” | Thêm vào C1: “Lớp đã hết lượt thì chấm lại bằng `BAN=` trên bản hiện có, rồi ghi dòng còn mở theo C5”, giống cách viết ở C7 |
| Nên sửa | `quy-trinh/bep-truong.md` phần C, câu “Đủ 5 lượt mà còn Chặn thì ghi từng lỗi còn mở rồi đóng (luật C5), không sửa thêm. Muốn sửa thêm thì chạy thêm một lượt.” | Câu này còn sót từ luật cũ và trái hai chỗ trong quy trình. C5 cấm lượt thứ 6. C5 gạch “Bản đổi sau đó” lại cho sửa lỗi còn mở rồi chấm lại bằng `BAN=`, nên “không sửa thêm” cũng sai. Bếp trưởng làm theo `bep-truong.md` sẽ mở lượt 6 và bị lệnh từ chối, hoặc bỏ không sửa một lỗi Chặn sửa được | `tieu-chuan/logic.md` A2; C5 của quy trình | Đổi thành: “Đủ 5 lượt mà còn thiếu điều kiện thì ghi từng điều còn mở rồi đóng (luật C5). Sửa thêm sau đó thì chấm lại bằng `BAN=` trên bản mới.” |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần H | Bốn điều kiện có thể đủ chỉ sau một việc. Phần E chỉ cài lỗi ở một lớp mỗi việc, nên lúc trình Minh áp dụng rộng, bảy lớp còn lại chưa từng được kiểm người chấm. Giả định ở mục 4 của đề (nhiều hãng, nhiều lượt đáng chi phí) cũng cần 5 việc mới đo được. Phần H không nói hai điều này cho Minh biết | `tieu-chuan/logic.md` A3, A5; mục 4 của đề, dòng Giả định | Ghi vào phần H một dòng giới hạn: mốc này mới kiểm người chấm ở những lớp đã cài lỗi và chưa đo được chi phí so với lợi ích. Bảng bốn điều kiện liệt kê lớp nào đã cài lỗi và lớp nào chưa |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` C5, tiêu đề “không có ngoại lệ” và gạch cuối “Việc bắt đầu trước ngày Minh chốt…” | Tiêu đề ghi “không có ngoại lệ”, nhưng chính luật này có ngoại lệ chuyển tiếp: thêm đúng một lượt khi đã quá 5. Phần F cũng ghi lệnh từ chối khi “chạy quá 5 lượt” mà không nhắc ngoại lệ này | `tieu-chuan/logic.md` A2 | Viết “không có ngoại lệ, trừ lượt chuyển tiếp ở cuối mục này”, và thêm ngoại lệ đó vào danh sách từ chối ở phần F |
| Gợi ý | Sơ đồ trong mỗi lớp, ở đầu quy trình | Nhánh đóng lớp chỉ ghi “hết Chặn, có hãng chấm Dùng được”. Còn thiếu điều kiện hãng nêu lỗi xác nhận và dòng đóng mang đúng mã, trong khi C3 ghi đủ bốn điều. Minh đọc phần đầu sẽ thấy ít điều kiện hơn luật thật | `tieu-chuan/logic.md` A2 | Đổi nhãn thành “đủ bốn điều ở C3” |
| Gợi ý | Phần B, đoạn “Phụ bếp chấm mặc định” | Ngoài lớp này: câu “đúng 3 lượt mỗi lớp” bị lặp hai lần liền nhau | `tieu-chuan/ngon-ngu.md` | Bỏ một lần lặp |

## Điểm đáng giữ
- **C3 ghi điều kiện đóng lớp thành bốn điều kiểm được.** Mỗi điều có câu tương ứng trong dòng còn mở ở C5 và trong `mau/ket-qua.md`, nên Minh thấy đúng điều còn thiếu.
- **C8 là mặc định chặt cho tình huống chưa có luật.** Luật này thừa nhận danh sách tình huống chưa đủ thay vì cố liệt kê cho hết, nên các lỗ ở trên đều có đường đi an toàn trong lúc chờ sửa.
- **Bảng C2 đánh số dòng và do lệnh áp,** không dựa vào lời tự khai của bếp trưởng. Lối nghĩ này đáng giữ khi sửa lỗi Nên sửa số 1.
- **Phần H ghi rõ giả định “chống nhầm lẫn, không chống làm giả”** và giới hạn áp dụng rộng chỉ trong tài liệu vận hành. Kết luận nhờ vậy không vượt quá bằng chứng.
