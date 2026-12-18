<!-- Bản được chấm: ban-gop-2 · mã 2ca61345-feb1c72d · lớp 2 · lượt 18 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 2ca61345-feb1c72d · **Lượt:** 18

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Dùng được.** Bản này không có lỗi Chặn. Ba lỗi của phiếu lượt 17 đã đóng. Lần sửa này sinh ra một lỗi Nên sửa: luật C7 nay áp cho lớp đã đóng, nhưng vẫn giữ ngoại lệ "sửa theo phiếu thì không tính". Vì vậy phần mới sinh ra khi sửa theo phiếu của một lớp khác vẫn chỉ được lớp đã đóng chấm một lượt. Đây là lượt thứ ba tính từ mốc `tính lượt từ 16`, nên theo phiếu của tôi lớp 2 đóng được trên mã này.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: C5 chưa nói cắt bỏ có được tính là thu hẹp không, và dòng thu hẹp lượt 17 không tách gì sang `viec-sau.md` | Đã sửa | Đã đóng | C5 nay có ba câu: "Cắt hẳn một phần khỏi bản cũng là thu hẹp, và cũng ghi ở `viec-sau.md` là đã bỏ. Sửa xong lỗi mà không tách, không cắt gì thì không phải thu hẹp." Dòng lượt 17 trỏ tới `viec-sau.md` mục 5. Muốn tính cắt bỏ là thu hẹp thì phải ghi vào hồ sơ mà Minh thấy khi duyệt, nên trần 5 lượt không còn đếm lại được chỉ bằng một dòng ghi |
| Gợi ý: C8 chưa nói việc liệt kê hết tình huống hồ sơ hỏng là việc sau hay đã bỏ | Đã sửa | Đã đóng | C8 trỏ tới "`viec-sau.md` của việc thiết kế quy trình, mục 4" và ghi "không cố liệt kê cho hết". Kết hợp với câu mới ở C5 ("ghi ở `viec-sau.md` là đã bỏ"), câu này đọc được là đã bỏ. Tôi không có `viec-sau.md` trong bản chấm nên chưa xem được mục 4 ghi gì |
| Gợi ý: Nhật ký 5.14 thiếu hai chỗ đổi | Đã sửa | Đã đóng | Dòng Nhật ký 5.15 ghi: "C8 và đoạn mở đầu ghi rõ danh sách tình huống chưa đủ" |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 7, 8.
  - Trong quy trình 5.15: đoạn mở đầu, C1, C2, C5, C7, C8, phần E, phần H, Nhật ký.
  - Ngoài quy trình: `mau/tong-hop.md`, các mục "Lớp 2 lượt 16" và "Lớp 2 lượt 17" trong `tong-hop.md`.
- **C7 áp cho lớp đã đóng (câu 1, 5, 7).**
  - Câu mới: "Áp cho lớp đang chạy và cả lớp đã đóng mà phần mới thuộc câu hỏi của lớp đó: ghi dòng mở lại, rồi chạy đủ 3 lượt cho phần mới."
  - Cùng luật vẫn giữ ngoại lệ: "sửa đúng chỗ phiếu nêu, kể cả bằng một luật mới để lấp khoảng trống phiếu chỉ ra, thì không tính, vì người nêu kiểm chỗ đó ở lượt sau."
  - Lý do của ngoại lệ chỉ đúng cho lớp của người nêu. Thử một tình huống: lớp 5 chỉ ra khoảng trống, bếp trưởng thêm một bước duyệt mới, và lớp 2 đã đóng. Người nêu là người chấm lớp 5, không phải người chấm Logic, nên không ai chấm lập luận của bước mới ở lượt sau.
  - Bước mới này được miễn tính lại lượt, nên đi qua đường đối chiếu. Dòng 2 của bảng C2 bắt chấm lại bằng `BAN=`, tức đúng một lượt.
  - Chỗ hở ChatGPT nêu ở lượt 17 ("phần mới thuộc lớp đã đóng chỉ được chấm một lượt") vì vậy mới đóng một phần. Phần còn mở lại là trường hợp hay gặp nhất: sau khi lớp đóng, phần mới thường do phiếu của lớp sau sinh ra.
  - Mỗi lớp đã đóng vẫn được chấm lại một lượt, nên không có bản nào tới tay Minh mà chưa ai kiểm. Vì vậy tôi không xếp Chặn. Ghi Nên sửa.
- **C1 và C7 nói khác nhau về số lượt sau dòng mở lại (câu 2).**
  - C1 ghi: "Muốn dùng lại: chạy thêm một lượt … hết Chặn thì ghi lại dòng đóng". Mẫu tổng hợp cũng ghi: "Dòng này là đủ để chạy thêm lượt; hết Chặn thì ghi lại dòng đóng".
  - C7 đòi đủ 3 lượt khi mở lại vì phần mới.
  - Lệnh đọc dòng `tính lượt từ`, nên khi bếp trưởng ghi đủ hai dòng thì không đóng sớm được. Nhưng người đọc C1 trước sẽ hiểu một lượt là đủ. Ghi Gợi ý.
- **Dòng thu hẹp lượt 16 (câu 2).**
  - `tong-hop.md` ghi dòng này "không dùng làm mốc đếm", nhưng vẫn giữ nguyên dạng `- Lớp 2 · thu hẹp · lượt 16 …`.
  - Mẫu tổng hợp nói lệnh đọc mọi dòng bắt đầu bằng "- Lớp". Như vậy lời ghi chú và cái lệnh đọc được không khớp nhau.
  - Bây giờ mốc đếm đã nằm ở lượt 17, nên chỗ lệch này không còn đổi kết quả đếm. Ghi Gợi ý.
- **C5, câu "Phần tách ra mà đề có nêu thì sửa đề theo luật 7" (câu 2, 8).**
  - Thu hẹp thì bớt phạm vi, không thêm phần mới.
  - Đường đúng cho đề đổi là luật 2 (dòng 1 của bảng C2: lớp 0 đóng lại trước). Lần thu hẹp ở lớp 2 lượt 10 cũng đã đi đúng đường đó.
  - Trỏ tới luật 7 không sai hậu quả, vì luật 7 cũng dẫn tới chạy lượt lớp 0 và luật 2, nhưng đi vòng. Ghi Gợi ý.
- **Phần E và phần H điều 3 (câu 2).** Hai chỗ cùng ghi "thử lại với lỗi khác kiểm đúng nguyên nhân lọt". Không còn chỗ nói khác nhau.
- **Điều kiện đóng lớp 2 (câu 8).**
  - Mốc `tính lượt từ 16` cần ba lượt 16, 17, 18.
  - Các chỗ sửa ở lượt 17 (C7, C5, E) đều sửa đúng chỗ phiếu nêu, và chính người nêu kiểm lại ở lượt này. Theo C7, chúng không dời mốc.
  - Dòng thu hẹp hợp lệ nằm ở lượt 17, nên trần 5 lượt chưa bị chạm.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C7, câu "sửa đúng chỗ phiếu nêu, kể cả bằng một luật mới … thì không tính, vì người nêu kiểm chỗ đó ở lượt sau" và câu "Áp cho lớp đang chạy và cả lớp đã đóng" | Ngoại lệ không giới hạn theo lớp. Luật mới thêm để vá khoảng trống mà phiếu lớp sau chỉ ra vẫn được miễn ở lớp đã đóng có câu hỏi bị chạm, nên lớp đó chỉ chấm lại một lượt bằng `BAN=`. Lý do "người nêu kiểm ở lượt sau" không đúng cho lớp đó | logic.md câu 1, 5. Phiếu ChatGPT lượt 17: "phần mới thuộc lớp đã đóng chỉ được chấm một lượt" | Giới hạn ngoại lệ: "chỉ miễn cho lớp có phiếu nêu chỗ đó; với lớp đã đóng khác mà phần vá thuộc câu hỏi của lớp, phần vá là phần mới". Hoặc giữ một lượt nhưng ghi rõ đây là lựa chọn có chủ ý, kèm lý do, ở C7 và dòng 2 bảng C2 |
| Gợi ý | Quy trình C1, câu "Muốn dùng lại: chạy thêm một lượt"; `mau/tong-hop.md`, dòng mở lại | C1 và mẫu nói một lượt là đủ sau dòng mở lại, còn C7 đòi 3 lượt khi mở lại vì phần mới | logic.md câu 2 | Thêm vào C1: "trừ khi mở lại vì phần mới: theo luật 7, ghi thêm dòng `tính lượt từ`" |
| Gợi ý | `tong-hop.md`, dòng `- Lớp 2 · thu hẹp · lượt 16 …` và câu "Giữ lại làm hồ sơ, không dùng làm mốc đếm" | Ghi chú nói dòng này không phải mốc, nhưng dòng vẫn đúng dạng mà lệnh đọc | logic.md câu 2. `mau/tong-hop.md`: "Lệnh chạy đọc các dòng bắt đầu bằng '- Lớp'" | Đổi dòng này thành chữ thường, không bắt đầu bằng "- Lớp", hoặc ghi chú rằng lệnh vẫn tính dòng này |
| Gợi ý | Quy trình C5, câu "Phần tách ra mà đề có nêu thì sửa đề theo luật 7" | Đề đổi do thu hẹp là bớt phạm vi, không phải phần mới. Đường đúng là luật 2, dòng 1 của bảng C2 | logic.md câu 2. Quy trình C2: "bất cứ thứ gì trong mã lớp 0 … đổi … thì chạy thêm lượt lớp 0 và đóng lại" | Đổi thành "sửa đề theo luật 2" |

## Điểm đáng giữ
- **C5 có ranh giới rõ cho thu hẹp.** Tách hoặc cắt đều phải ghi ở `viec-sau.md`. Sửa xong lỗi mà không tách, không cắt gì thì không được tính. Trần 5 lượt nay chỉ đếm lại khi phạm vi thật sự đổi và Minh thấy được phần đổi.
- **`tong-hop.md` thừa nhận dòng lượt 16 không hợp lệ, và giữ lại làm hồ sơ chứ không xoá.** Ai đọc lại cũng lần ra được vì sao mốc đếm là lượt 17.
- **Phần E và phần H điều 3 đòi thử lại đúng nguyên nhân lọt, kèm ví dụ** (lọt vì không đọc đủ các nhánh thì cài lỗi ở nhánh khác). Phép thử lại vì vậy đo đúng chỗ đã sửa.
- **C7 nói rõ khi nào dùng `BAN=` và khi nào phải đủ 3 lượt.** Ranh giới là sửa phần đã có hay thêm phần mới.
