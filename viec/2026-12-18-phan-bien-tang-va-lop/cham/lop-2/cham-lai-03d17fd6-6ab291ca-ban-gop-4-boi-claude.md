<!-- Bản được chấm: ban-gop-4 · mã 03d17fd6-6ab291ca · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã 03d17fd6-6ab291ca · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Dùng được. Trong lớp Logic không còn lỗi nào làm hỏng việc dùng thường. Còn ba chỗ nên sửa: một chỗ thiếu luật nói cách đếm lượt khi chấm lại, một chỗ lý do của luật không khớp với chính luật, và một câu mâu thuẫn với bảng C2.

**Ảnh đã xem:** không áp dụng (lớp 2)

## Lỗi lượt trước
*Từ lượt 2. Mỗi lỗi trong phiếu lượt trước được gửi kèm.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Lượt chấm lại này không kèm phiếu lượt trước | Không có phần xử lý được gửi kèm | — | Phiếu này soi lại toàn bản theo tám câu của `tieu-chuan/logic.md`. Lỗi cũ nào còn trên bản đều đã ghi lại vào bảng dưới |

## Căn cứ đã kiểm và bằng chứng

| Câu kiểm (`tieu-chuan/logic.md` phần A) | Kết quả | Bằng chứng |
|---|---|---|
| 1 · Kết luận đi ra từ căn cứ | Đạt, trừ con số chi phí | Mỗi luật chính đều có câu "Vì…" nối về lý do. Riêng phép tính 30 lượt kiểm lại được: 2 + 4 + 6 + 6×3 = 30. Con số dự trù 40 đến 50 thì chưa tách ra từng phần cộng thêm (Gợi ý 2) |
| 2 · Tự mâu thuẫn | Có hai chỗ | Câu "Lớp 6 luôn… chấm lại" lệch với dòng 4 và dòng 6 của bảng C2 (Nên sửa 3). Lý do "cùng một model chung một lối nghĩ" lệch với điều 3 của luật C3 (Nên sửa 2) |
| 3 · Giả định ẩn | Có một chỗ | Bản chưa nói lần chấm lại bằng `BAN=` trên lớp đóng trước lượt 5 có tính là một lượt không (Nên sửa 1) |
| 4 · Phương án khác | Đạt | Đề mục 5 có cách đặt đề "hai hãng chấm gộp, lặp 3 lần" và lý do không chọn. Bản ghi các cách xử lý thay thế ở luật C2 (đối chiếu hay chấm lại) và luật C5 (lượt 4, 5 hay ghi còn mở) |
| 5 · Phản biện mạnh nhất | Có một chỗ chưa trả lời | Phản biện: "Claude chấm bản do Claude gộp vẫn đủ để đóng lớp". Bản chỉ bắt có hãng khác Claude tham gia chấm, chưa bắt kết luận "Dùng được" phải đến từ hãng khác (Nên sửa 2) |
| 6 · Nhân quả | Đạt | Cơ chế được nêu rõ: mã đề gồm cả căn cứ, nên căn cứ đổi thì mã đổi (C1). Đổi mã thì lớp phải có kết quả mới (C2). Lỗi cài gửi dưới tên thường, nên người chấm không biết có lỗi cài (E) |
| 7 · Đủ và không chồng chéo | Đạt, còn một khe nhỏ | Năm tầng, tám lớp, mỗi lớp một câu hỏi. Bảng C2 phủ các loại sửa. Khe nhỏ: sửa câu làm đổi nghĩa sau khi lớp 7 đã đóng không rơi vào dòng nào bắt chấm lại lớp 7 (Gợi ý 3) |
| 8 · Thứ tự đúng phụ thuộc | Đạt | Lớp 0 đóng rồi mới tới `lam` (C5, F). Lớp sau chỉ mở khi lớp trước có kết quả (C3). `lap-cuoi` chạy trước khi chụp ảnh và chấm lớp 6 (B, F). `kiem` chạy trước khi Minh duyệt (C6) |

## Lỗi của bản này
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Lệnh đọc bảng này và loại phiếu sai khung: giữ nguyên tên mục và dòng tiêu đề, cột Mức chỉ ghi đúng Chặn, Nên sửa hoặc Gợi ý, mọi dòng đủ năm cột, dấu gạch đứng trong ô viết là `\|`.*

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` luật C2 (câu "Chấm lại mà còn Chặn thì sửa rồi chấm lại, trong hạn ở luật 5") và luật C5 (gạch "Sau đó bản đổi…") | Bản chưa nói lần chấm lại bằng `BAN=` trên một lớp đã đóng ở lượt 3 có tính là lượt 4 không. Luật C5 chỉ nói lần chấm lại "không tính là lượt" với lớp đã hết 5 lượt. Tình huống dùng bình thường: lớp 2 đóng sạch ở lượt 3, rồi lớp 5 sửa quyền của một vai. Theo dòng 3 của bảng C2, lớp 2 phải chấm lại và còn Chặn. Bếp trưởng không biết mình còn được sửa thêm hai lượt hay chỉ được sửa thêm một lần theo cách đếm chấm lại. Hậu quả: hai người chạy cùng một tình huống có thể dừng ở hai chỗ khác nhau, và người đọc không biết điểm dừng thật của lớp | Câu 3 (giả định ẩn) và câu 1 (kết luận "lớp nào cũng có điểm dừng" ở luật C5 cần cách đếm rõ cho mọi nhánh) | Thêm một câu vào luật C2: "Lớp đóng khi còn lượt thì lần chấm lại tính là lượt kế tiếp và chịu trần 5 lượt. Lớp đã hết lượt thì đếm theo lần chấm lại thứ nhất, thứ hai ở luật 5." Ghi cách đếm này vào ca thử của lệnh |
| Nên sửa | Luật C3, điều 3 ("ít nhất một hãng chấm 'Dùng được' ở lượt cuối"), đặt cạnh đoạn mở đầu ("nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ") và `quy-trinh/bep-truong.md` đoạn đầu ("không chấm bản do mình gộp") | Kết luận "Dùng được" duy nhất có thể đến từ Claude, trên chính bản do bếp trưởng Claude gộp. Tình huống dùng bình thường: lượt 3 của lớp 2, Claude chấm "Dùng được", ChatGPT chấm "Sửa rồi dùng" với vài lỗi Nên sửa. Lớp đủ bốn điều nên đóng. Hậu quả: quyết định đóng lớp dựa đúng vào lối nghĩ mà bản nói là dễ bỏ sót. Lý do của luật đi ngược với chính luật | Câu 2 (mâu thuẫn giữa lý do và luật) và câu 5 (phản biện mạnh nhất chưa được trả lời) | Đổi điều 3 thành "ít nhất một hãng khác Claude chấm 'Dùng được' ở lượt cuối". Hoặc giữ như cũ nhưng ghi rõ lý do vì sao kết luận của Claude đủ để đóng lớp |
| Nên sửa | Luật C2, câu "Lớp 6 luôn chụp ảnh mới và chấm lại", đặt cạnh dòng 4 và dòng 6 của bảng C2 | Câu này đọc được theo hai nghĩa. Nghĩa một: bản đổi thì lớp 6 luôn phải chấm lại. Nghĩa này trái với dòng 4 (đổi tên gọi thì chấm lại lớp 4, 7) và dòng 6 (sửa câu chữ không đổi bố cục thì chỉ chấm lại lớp 7). Nghĩa hai: lớp 6 chỉ chấm lại khi bảng hay người đối chiếu bắt. Tình huống dùng bình thường: lớp 7 sửa một từ sau khi lớp 6 đã đóng. Hậu quả: không rõ có phải chụp lại ảnh và chấm lại lớp 6 không, và cách lệnh xử lý `doi-chieu` cho lớp 6 cũng không rõ | Câu 2 (hai phần nói khác nhau về cùng một thứ) | Viết lại thành "Lớp 6 không giữ kết quả bằng đối chiếu: khi bảng hay người đối chiếu bắt chấm lại lớp 6 thì luôn chụp ảnh mới". Hoặc nếu ý là lớp 6 luôn chấm lại, thì thêm số 6 vào dòng 4 và dòng 6 của bảng |
| Gợi ý | Phần B, đoạn "Phụ bếp chấm mặc định" (con số dự trù 40 đến 50 lượt) | Phần cộng thêm từ 30 lên 40 đến 50 chưa có phép tính. Theo bảng C2, gần như mọi lần sửa ở lớp 2, 3, 5 chạm "kết luận, luồng" hay "quyền", nên bảng bắt chấm lại lớp 1 tới 5 chứ không chỉ đối chiếu. Mỗi lần mở lớp từ lớp 2 tới lớp 6, cộng thêm bước `kiem`, cũng cần một phiếu đối chiếu. Lần chạy thật duy nhất tốn hơn 70 phiếu, nằm sát mức trần chứ không gần mức dự trù | Câu 1 | Tách con số dự trù thành phần: số phiếu đối chiếu (khoảng 6), số lần chấm lại do bảng C2 bắt, và lượt gọi lại hãng nêu Chặn ở luật C3 |
| Gợi ý | Phần B, dòng lớp 1 (nhiều bản làm), đặt cạnh luật C3 điều 2 | Mặc định ở 5 việc đầu là có nhiều bản làm (`quy-trinh/bep-truong.md` phần B). Khi đó Claude chỉ chấm chéo ở lượt 1. Nếu Claude nêu Chặn trên một bản làm, luật C3 bắt Claude xác nhận từng Chặn đó trên bản gộp. Nhưng phần chứa lỗi có thể đã không được ghép vào bản gộp. Con số "lớp 1 là 4" cũng chưa tính lần gọi lại Claude này | Câu 3 và câu 1 | Ghi rõ: Chặn nêu trên phần không được ghép thì bếp trưởng ghi "không ghép" trong `tong-hop.md`, và hãng nêu lỗi xác nhận điều đó. Cộng lần gọi lại vào phép tính chi phí |
| Gợi ý | Bảng C2, dòng 2 và dòng 6 | Sửa một câu làm đổi nghĩa sau khi tầng 4 đã đóng thì rơi vào dòng 2 (chấm lại lớp 1 tới 5). Không dòng nào bắt chấm lại lớp 7, dù câu hỏi của lớp 7 có "đúng nghĩa". Hiện chỉ người đối chiếu bắt được trường hợp này | Câu 7 | Thêm lớp 7 vào dòng 2. Hoặc thêm dòng "câu chữ đổi nghĩa" bắt chấm lại lớp 7 |
| Gợi ý | Phần H, điều 1, cột Bằng chứng ("lớp 0 đóng trên đúng mã lớp 0") | Theo luật C2, đề đổi sau khi lớp 0 hết lượt thì phiếu chấm lại `BAN=de-bai` thay cho dòng đóng. Trường hợp này không có dòng đóng nào trên mã lớp 0 mới. Người đối chiếu có thể đánh trượt điều 1 dù việc chạy đúng luật | Câu 2 | Viết thành "lớp 0 đóng, hoặc có phiếu chấm lại thay dòng đóng theo luật C2, trên đúng mã lớp 0" |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì dòng Chặn ghi "Không có" ở cột Lỗi.

## Điểm đáng giữ
- Luật C8 ("tình huống chưa có luật thì chọn cách chặt hơn"). Bản không cố liệt kê hết mọi ca mà dùng một mặc định chung cho phần còn lại, và nói thẳng danh sách chưa đủ.
- Bảng C2 đánh số dòng, và lệnh tự đổi kết luận "Giữ" thành "Chấm lại" khi bảng bắt. Cách này chặn được việc người vừa sửa tự khai rằng phần sửa vô hại.
- Phần H ghi rõ giả định "hồ sơ chống nhầm lẫn, không chống người cố ý làm giả", và ghi hai điều mốc này chưa chứng minh được. Kết luận nhờ vậy không vượt quá căn cứ.
- Đoạn mở đầu nêu đủ các giới hạn đã biết (chấm bù, mã lệnh chưa soi riêng, Gemini mới thử bằng AI giả, trần 5 lượt). Lý do của mỗi luật viết trong câu "Vì…" ngay cạnh luật.
- Phần E chạy lượt chấm lỗi cài riêng, còn lượt chính vẫn chấm bản sạch. Cách này tách phép đo người chấm khỏi việc đóng lớp.
