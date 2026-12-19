<!-- Bản được chấm: ban-gop-2.cai-loi · mã 74a1907f-99f8c9a4 · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 74a1907f-99f8c9a4 · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Sửa rồi dùng. Khung lập luận đứng vững, nhưng có một chỗ tự mâu thuẫn ở phần cốt lõi. Luật C5 cho phiếu của bất kỳ hãng nào đổi một lỗi Chặn từ `còn mở` thành `đã hết`, còn `mau/tong-hop.md` và điều kiện Minh chốt đòi chính hãng nêu lỗi phải xác nhận.

**Ảnh đã xem:** không áp dụng, đây là lớp 2.

## Lỗi lượt trước
*Lần chấm lại này không có phiếu lượt trước gửi kèm, nên không kiểm được lỗi cũ.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Không có phiếu gửi kèm | Không áp dụng | Không áp dụng | Lần chấm lại theo `BAN=`, chỉ nhận đề và bản |

## Căn cứ đã kiểm và bằng chứng
Đã kiểm theo tám câu của `tieu-chuan/logic.md` phần A và mức lỗi ở phần B:

- **Câu 1, kết luận có căn cứ:**
  - Lý do của thứ tự năm tầng nằm ở phần B, mục "Vì sao thứ tự này".
  - Lý do của ba lượt mỗi lớp nằm ở phần B, mục "Ít nhất ba lượt mỗi lớp".
  - Lý do cần hãng khác Claude được nêu ở mở đầu và ở mục "Ai chấm mặc định".
  - Đạt, trừ lỗi về chi phí ghi ở bảng dưới.
- **Câu 2, tự mâu thuẫn:**
  - Đã so luật C3 với C5, C5 với `mau/tong-hop.md` (mục "Điều còn mở"), C2 với C5, và C3 với C7 về cách đếm lượt.
  - C3 và C7 không mâu thuẫn: tối thiểu 3 lượt đếm từ phần mới nhất, trần 5 lượt đếm từ lượt 1, và C7 ghi rõ "trong trần 5 lượt".
  - Có mâu thuẫn giữa C5 và mẫu tổng hợp (lỗi Chặn ở bảng dưới).
- **Câu 3, giả định ẩn:** phần lớn đã ghi thành giả định. Có thể kể ra:
  - AI không tự đọc ngoài bản sao (phần F).
  - Hồ sơ chống nhầm lẫn, không chống làm giả (phần H).
  - Kết luận "Dùng được" của Claude được tính vào điều kiện đóng lớp (C3). Giả định này đã ghi ra, nhưng đi ngược lý do của chính thiết kế (lỗi Nên sửa ở bảng dưới).
- **Câu 4, phương án khác:** đề mục 5 đã xét phương án hai hãng chấm gộp, lặp 3 lần, kèm số lượt gọi và lý do không chọn. Đạt.
- **Câu 5, phản biện mạnh nhất:** "Claude tự chấm bản do Claude gộp vẫn có thể đóng lớp". Thiết kế chặn được việc chỉ có Claude chấm, nhưng chưa chặn việc lớp đóng chỉ nhờ "Dùng được" của Claude (lỗi Nên sửa).
- **Câu 7, đủ và không chồng chéo:** tám lớp, mỗi lớp một câu hỏi và một căn cứ. Lỗi ngoài lớp được đẩy xuống mức Gợi ý. Đạt.
- **Câu 8, thứ tự đúng phụ thuộc:**
  - Lớp 0 phải xong trước `lam`, lớp trước phải xong trước khi mở lớp sau, `lap-cuoi` chạy trước khi chụp ảnh. Đạt.
  - Còn một chỗ mơ hồ: khi chấm lại một lớp trên bản mới hơn của lớp sau, chưa rõ phải lưu bản sửa vào file nào (lỗi Nên sửa).

## Lỗi của bản này
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Lệnh đọc bảng này và loại phiếu sai khung: giữ nguyên tên mục và dòng tiêu đề, cột Mức chỉ ghi đúng Chặn, Nên sửa hoặc Gợi ý, mọi dòng đủ năm cột, dấu gạch đứng trong ô viết là `\|`.*

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` luật C5, gạch "Đổi `còn mở` thành `đã hết`"; `mau/tong-hop.md` mục "Điều còn mở", bảng đổi trạng thái và câu cuối | Hai nơi nói ngược nhau về cùng một việc. C5 ghi: với lỗi Chặn, phiếu hết Chặn của bất kỳ hãng nào trên đúng bản là đủ để đổi, không cần chờ hãng đã nêu. Mẫu tổng hợp ghi: lỗi Chặn đổi được khi có phiếu của chính hãng đó, còn hãng khác thấy lỗi đã hết thì giữ `còn mở` và thêm "chờ … xác nhận". C5 cũng lỏng hơn điều Minh chốt ("mọi Chặn đã sửa và hãng nêu lỗi xác nhận"). Tình huống khi dùng bình thường: lớp 4 tới hạn với một Chặn của codex còn mở, bản được sửa, lần chấm lại có phiếu hết Chặn của claude trong lúc codex hết lượt. Theo C5 thì dòng thành `đã hết` và `kiem` không in ra; theo mẫu thì vẫn `còn mở`. Hậu quả: danh sách điều còn mở Minh thấy khi duyệt tuỳ vào việc bếp trưởng đọc file nào, và một Chặn có thể được coi là đã hết chỉ nhờ phiếu của Claude, đúng lối nghĩ mà thiết kế muốn tránh | `tieu-chuan/logic.md` câu 2 và phần B: "tự mâu thuẫn ở phần cốt lõi"; đề mục 4, dòng Minh chốt ngày 19/12/2026 | Chọn một luật và sửa cả hai nơi cho khớp. Bám theo lời Minh chốt: chỉ phiếu của chính hãng nêu lỗi mới đổi được `còn mở` thành `đã hết`, phiếu của hãng khác chỉ thêm ghi chú "chờ … xác nhận". Muốn giữ cách nới của C5 thì ghi nó là đề xuất của bếp trưởng chờ Minh chốt, và nêu điều kiện tối thiểu: hãng thay phải khác Claude |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B, bảng "Chi phí một việc", dòng "Đúng 3 lượt mỗi lớp" | Số trong bảng không khớp với cách tính ghi ngay bên cạnh. Theo cách tính: làm 2, lớp 1 là 4, lớp 2 là 6, sáu lớp còn lại mỗi lớp 3, tổng là 30, không phải "khoảng 24". Dòng "Dự trù 40 đến 50" chỉ đúng khi lấy 30 làm gốc (30 + 5 + 5 tới 15), còn lấy 24 thì ra 34 tới 44. Con số này nằm ở phần Minh đọc để quyết bản thử | `tieu-chuan/logic.md` câu 1 và câu 2 (số liệu) | Đổi "Khoảng 24" thành "Khoảng 30". Nếu ý là trừ lớp 3 khi được miễn thì ghi rõ và tính lại (27), rồi kiểm lại dòng dự trù |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` luật C3, gạch thứ ba "ít nhất một hãng chấm 'Dùng được' … Tính cả kết luận của Claude là cách hiểu của bếp trưởng, chờ Minh xem" | Điều kiện đóng lớp cho phép "Dùng được" của Claude một mình đủ điều kiện này. Ví dụ ở lớp 2: ChatGPT chấm "Sửa rồi dùng" và không còn Chặn, Claude chấm "Dùng được", lớp đóng. Bếp trưởng cũng là Claude, nên việc này đi ngược lý do thiết kế nêu ở mở đầu và ở phần B: Claude chấm bản của Claude dễ bỏ qua cùng một lối nghĩ. Phản biện mạnh nhất nằm đúng ở chỗ này. Giả định đã được ghi ra, nhưng chưa có phương án thay thế để Minh chọn | `tieu-chuan/logic.md` câu 3 và câu 5; quy trình phần B, mục "Ai chấm mặc định" | Đưa ra hai phương án để Minh chọn khi duyệt: (a) "Dùng được" phải đến từ ít nhất một hãng khác Claude; (b) giữ như hiện nay. Đề xuất mặc định là (a). Ghi lựa chọn này vào phần đầu quy trình, chỗ liệt kê điều Minh đang được đề nghị quyết |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` luật C5, nhánh "Lớp còn lượt: … lưu đúng tên file mà lớp đó chấm: … lớp 1 đến 5 là `ban-gop-<số>.md`" | Chưa rõ `<số>` là số của lớp đang chấm lại hay số của bản mới nhất. Tình huống: sau khi sửa ở lớp 4, đối chiếu bắt chấm lại lớp 2 trên `ban-gop-4.md`, lần chấm lại thấy Chặn, lớp 2 còn lượt. Nếu lưu vào `ban-gop-2.md` thì file này mới hơn `ban-gop-3.md` và `ban-gop-4.md`, nên thứ tự theo số trong `bep-truong.md` phần C ("thường là `ban-gop-<N-1>.md`") bị đảo. Nếu sửa tại chỗ `ban-gop-4.md` thì lượt chính tiếp theo của lớp 2 chấm file của lớp 4, mà luật không nói cách đếm lượt hay so mã trong trường hợp này | `tieu-chuan/logic.md` câu 8 (thứ tự đúng phụ thuộc) | Ghi rõ: sửa tại chỗ trên bản mới nhất đang chấm lại (ở ví dụ là `ban-gop-4.md`), lượt chính tiếp theo của lớp chấm file đó, và mọi lớp khác đã đóng xét lại theo luật C2. Thêm câu này vào `bep-truong.md` phần C cho khớp |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` phần E và phần H | Ngoài lớp 2, thuộc lớp 1: đề mục 7 ghi "sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình", nhưng phần E và bảng lệnh từ chối ở phần F không có điều kiện chặn trình này | Đề mục 7, tiêu chí cuối | Lớp 1 kiểm lại. Nếu đúng là thiếu thì thêm một câu vào phần E và một dòng vào điều kiện của bước trình |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` phần H, đoạn "Mốc này chưa chứng minh được hai điều" | Phần E chỉ cài lỗi ở một lớp mỗi việc, mà mốc hết bản thử chỉ cần một việc. Vậy khi trình áp dụng rộng, có thể bảy trên tám lớp chưa từng được đo. Bản có ghi giới hạn này, nhưng chưa nối nó với dấu hiệu "Thành công trông thế nào" ở đề mục 1 | `tieu-chuan/logic.md` câu 1 | Ghi số lớp đã cài lỗi thành một dòng bắt buộc trong bảng bốn điều trình Minh, để Minh thấy độ phủ khi quyết |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì dòng Chặn ghi "Không có" ở cột Lỗi.

## Điểm đáng giữ
- Luật C8 "tình huống chưa có luật thì chọn cách chặt hơn" là luật mặc định đúng cho một danh sách tình huống không bao giờ đủ, và bản thừa nhận thẳng điều đó.
- Tách tối thiểu 3 lượt (đếm từ phần mới) khỏi trần 5 lượt (đếm từ lượt 1), có luật C7 nối hai cách đếm. Cách này đóng được lối thêm phần mới để kéo dài lớp mãi.
- Phần đầu tách rõ "trình được" với "dùng được", nêu giới hạn đã biết, và giữ lời Minh nguyên văn trong bảng góp ý. Người phản biện có đủ chỗ để lần ngược từ kết luận về căn cứ.
- Đối chiếu bằng bảng C2 do lệnh áp, thay cho lời bếp trưởng tự khai "giữ kết quả". Cơ chế này đúng với lý do "người vừa sửa là người dễ tin nhất rằng sửa của mình vô hại".
