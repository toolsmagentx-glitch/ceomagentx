<!-- Bản được chấm: ban-gop-5 · mã 2e47688a-e1459ce8 · lớp 2 · lượt lai · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 2e47688a-e1459ce8 · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

Sửa rồi dùng. Quy trình có một nhánh cho chuyển lớp khi còn Chặn trước hạn 5 lượt và hai chỉ dẫn trái nhau khi dùng lại bản làm sau khi sửa đề.

## Lỗi lượt trước

Hồ sơ được cung cấp thiếu phiếu Logic lượt trước và phần xử lý tương ứng trong `tong-hop.md`. Chưa xác nhận được trạng thái từng lỗi cũ. Bảng dưới ghi các lỗi còn thấy trên bản hiện tại.

## Căn cứ đã kiểm và bằng chứng

- Áp tám câu kiểm ở `tieu-chuan/logic.md` phần A và mức lỗi ở phần B. Đối chiếu điều kiện đóng lớp với đề bài mục 4 và 7.
- Lần theo ba tình huống dùng bình thường trên bản Markdown: lớp đã đóng ở lượt 3 nhưng bản sửa phát sinh Chặn, đề được sửa sau bước `lam` nhưng bản làm vẫn dùng được, và việc thử có nhiều bản được Minh xem hoặc sử dụng. Các điều khoản liên quan nằm ở phần B, C3, C5, C7, F và H của quy trình.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C3 và C5, đoạn chấm lại bằng `BAN=` | Một lớp đóng sạch ở lượt 3. Lớp sau sửa phạm vi, làm lớp trước phải chấm lại. Nếu hai lần chấm lại đều còn Chặn, C5 cho ghi còn mở và đi tiếp dù lớp vẫn ở lượt 3. Khi trình, `kiem` phải từ chối theo đề bài, trong khi bếp trưởng đã tiếp tục chấm các lớp sau theo C5. | `tieu-chuan/logic.md` A2, A8. Đề bài mục 7 yêu cầu `kiem` từ chối khi phiếu cuối còn Chặn mà lớp chưa tới hạn. | Còn lượt mà `BAN=` phát hiện Chặn thì mở lại lớp và dùng lượt chính tiếp theo. Chỉ cho đi tiếp với Chặn còn mở khi lớp đã tới hạn theo C5 hoặc đã hết lượt xác nhận chuyển tiếp. Ghi cùng một điều kiện cho mở lớp sau và `kiem`. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, phần B, C7 và F | Sau `lam`, Minh có thể thu hẹp đề mà bản làm cũ vẫn đáp ứng. C7 cho ghi chấm bù và chấm tiếp, nhưng phần B chỉ mô tả chấm bù cho bản có sẵn trước `lam`, còn F yêu cầu từ chối bản làm theo đề cũ. Bếp trưởng làm đúng nhánh giữ bản của C7 vẫn gặp điều kiện từ chối ở F. | `tieu-chuan/logic.md` A2, A8. C7 cho dùng lại bản cũ sau khi lớp 0 đóng trên đề mới. | Quy định rõ nhánh dùng lại ở cả B, C7 và F. Ghi mã đề cũ, mã đề mới, mã bản làm và lý do bản vẫn đáp ứng, rồi cho mở lớp 1 sau khi lớp 0 có kết quả trên đề mới. Giữ dấu chấm bù trong sổ để phần H loại đúng trường hợp này. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, C5 và `mau/tong-hop.md`, cách xử lý dòng còn mở | Quy tắc kết thúc dòng còn mở chỉ mô tả cách hãng nêu lỗi xác nhận. Một điều còn mở như “chưa có hãng nào chấm Dùng được” có thể được đáp ứng ở lần chấm lại sau, nhưng thiếu cách kết thúc dòng cũ. Vì `kiem` in mọi dòng còn mở, Minh có thể thấy một thiếu sót đã được xử lý như thể nó vẫn còn. | `tieu-chuan/logic.md` A1, A7. C5 liệt kê cả lỗi Chặn lẫn điều kiện đóng còn thiếu. | Ghi bằng chứng kết thúc cho từng loại điều còn mở. Với thiếu kết luận “Dùng được”, dẫn phiếu mới trên đúng mã. Với thiếu lượt cho phần mới, dẫn các lượt hợp lệ. Với lỗi Chặn, giữ yêu cầu xác nhận của chính hãng nêu lỗi. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, H điều 1–2 và `mau/ket-qua.md`, mục “Dùng vào việc” | Hồ sơ có mã bản qua `kiem`, mã bản Minh duyệt và lời xác nhận đã dùng tài liệu. Mục “Dùng vào việc” thiếu mã bản đã dùng. Nếu Minh đã xem nhiều bản, người đối chiếu có thể xác nhận đủ hồ sơ mà vẫn chưa biết bản dùng thật có phải bản qua quy trình hay không. | `tieu-chuan/logic.md` A1, A5. Đề bài mục 7 yêu cầu bằng chứng cho từng điều kiện hết bản thử. | Ghi mã bản ở mục “Dùng vào việc” và yêu cầu người đối chiếu nối mã đó với lần `kiem` và lần Minh duyệt tương ứng. |

## Điểm đáng giữ

Luật gắn phiếu với phiên bản của bản và của đề tạo căn cứ để phát hiện kết quả hết giá trị. Phần H yêu cầu lần bản gộp đầu tiên về bản làm đã ghi trong sổ và loại việc chấm bù khỏi bằng chứng chạy đúng thứ tự. Phần E dùng bản sao có lỗi cài để kiểm người chấm, đồng thời giữ lượt chấm chính trên bản sạch.