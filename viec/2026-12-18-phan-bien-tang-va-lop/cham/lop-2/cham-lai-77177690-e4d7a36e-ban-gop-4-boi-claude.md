<!-- Bản được chấm: ban-gop-4 · mã 77177690-e4d7a36e · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã 77177690-e4d7a36e · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Dùng được. Phần lõi đứng vững trước tám câu của `tieu-chuan/logic.md`: thứ tự phụ thuộc đúng, các luật C1 đến C8 không mâu thuẫn nhau ở phần cốt lõi, và phép tính chi phí khớp với đề. Còn hai lỗ Nên sửa. Cả hai làm lệnh từ chối chứ không để bản sai lọt qua.

**Ảnh đã xem:** Không áp dụng, đây là lớp 2.

## Lỗi lượt trước
*Lượt chấm lại. Lệnh không gửi kèm phiếu lượt trước, nên không kiểm được lỗi cũ nào.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Không được gửi kèm | Không có | Không có | Lượt chấm lại bằng `BAN=`. Người chấm chỉ nhận đề và bản gộp, không nhận phiếu cũ hay `tong-hop.md` |

## Tiêu chí nghiệm thu
Lớp 2 không điền bảng tiêu chí. Dưới đây là căn cứ đã kiểm và bằng chứng.

- **Câu 1, kết luận có căn cứ:** phép tính chi phí ở phần B đúng: 2 lượt làm + 4 (lớp 1) + 6 (lớp 2) + 6 × 3 (lớp 0, 3, 4, 5, 6, 7) = 30. Bỏ 2 lượt làm còn 28, khớp với mục 5 của đề. Mức trần 65 đến 75 cũng khớp phép tính lại: 5 lượt mỗi lớp được khoảng 48, cộng hai lần chấm lại mỗi lớp được khoảng 66.
- **Câu 2, tự mâu thuẫn:** đối chiếu C2 với C5 về chấm lại khi còn Chặn, C1 với C5 về cách đóng lại sau khi mở lại, C3 với danh sách lệnh từ chối ở phần F, và C5 với `bep-truong.md` D3 về lớp 0 còn Chặn. Bốn cặp này khớp nhau. Có một chỗ chưa khớp giữa C3 và vai mặc định của lớp 1, ghi ở bảng lỗi.
- **Câu 3, giả định ẩn:** phần F, phần H và đoạn mở đầu ghi rõ các giả định: AI không đọc ngoài bản sao, hồ sơ chống nhầm lẫn chứ không chống làm giả, mã lệnh chưa được soi riêng. Còn một giả định chưa ghi, ở bảng lỗi.
- **Câu 4, phương án khác:** mục 5 của đề đã xét cách mỗi lượt hai hãng chấm gộp, và ghi lý do không chọn.
- **Câu 5, phản biện mạnh nhất:** "nhiều lớp, nhiều lượt mà vẫn để lọt lỗi". Bản trả lời bằng phần E (cài lỗi), phần G (truy nguyên nhân) và phần H (chưa chứng minh được hai điều). Câu trả lời đủ cho mức bản thử.
- **Câu 6, nhân quả:** câu "hãng khác Claude thì bớt lối nghĩ chung" có cơ chế đi kèm (khác model), không chỉ dựa vào chuyện hai điều hay đi cùng nhau.
- **Câu 7, đủ và không chồng:** tám lớp, mỗi lớp một câu hỏi, chỉ lớp 3 được miễn. Bảng C2 ghi rõ khi sửa rơi vào nhiều dòng thì gộp các lớp lại.
- **Câu 8, thứ tự:** lớp 0 đứng trước `lam`; tầng Nội dung đứng trước tầng Hình thức; `lap-cuoi` chạy trước khi chụp ảnh, chụp ảnh trước khi chấm lớp 6; `kiem` chạy trước khi trình Minh. Không phase nào là điều kiện của phase trước nó.

## Lỗi của bản này
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Lệnh đọc bảng này và loại phiếu sai khung: giữ nguyên tên mục và dòng tiêu đề, cột Mức chỉ ghi đúng Chặn, Nên sửa hoặc Gợi ý, mọi dòng đủ năm cột, dấu gạch đứng trong ô viết là `\|`.*

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | Không có | | |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` luật C3 điều 2 và dòng lớp 1 ở bảng phần B; `bep-truong.md` phần C | Luật C3 bắt hãng từng nêu Chặn phải có phiếu ở lượt cuối. Nhưng với nhiều bản làm, vai mặc định của lớp 1 chỉ có Claude ở lượt 1 (chấm chéo bản làm); từ lượt 2 chỉ còn ChatGPT chấm `ban-gop-1.md`. Tình huống thường gặp ở chính việc thật đầu tiên (hai bản làm theo `bep-truong.md` phần B): lượt 1 Claude nêu Chặn trên bản của ChatGPT, lượt 3 không có phiếu Claude, nên lệnh từ chối đóng lớp. Bếp trưởng chỉ còn cách chạy tới lượt 5 rồi ghi còn mở, hoặc tự đổi người mà không có luật nào nói phải đổi. Thêm nữa, lỗi đó Claude nêu trên bản làm, không phải trên bản đem đóng, nên chưa rõ "xác nhận trên đúng bản đem đóng" nghĩa là gì. Luật này chạm cả lớp 6 khi Gemini quay lại sau thời gian Claude chấm thay | `tieu-chuan/logic.md` câu 2 (hai phần nói khác nhau về cùng một thứ) và câu 8 (thứ tự phụ thuộc) | Ghi một trong hai cách. Cách một: lệnh tự thêm vào `luot-<số>.can` mọi hãng từng nêu Chặn ở lớp đó, và phép tính chi phí ở phần B cộng phần này. Cách hai: Chặn nêu ở lượt 1 chấm chéo trên bản làm được ChatGPT xác nhận trên `ban-gop-1.md`, ghi rõ là ngoại lệ của luật C3 |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B, đoạn "Phụ bếp chấm mặc định", câu "dự trù 40 đến 50 lượt" | Con số chỉ có lập luận, chưa có dữ liệu. Dữ liệu duy nhất đã có là chính việc này, và nó trái với giả định "đúng 3 lượt": Nhật ký ghi lớp Logic chạy tới lượt 19, rồi lớp 1 và lớp 2 còn chấm lại hai lần. Người phản biện sẽ hỏi: vì sao tin con số 40 đến 50 khi lần chạy thật duy nhất vượt xa? Câu trả lời có thể là trần 5 lượt nay chặn được, nhưng bản chưa nói ra | `tieu-chuan/logic.md` câu 1 và câu 5; tiêu chí "Quy trình ghi chi phí ước tính cho một việc" ở mục 7 của đề | Ghi thêm một dòng: số lượt thật của việc này lấy từ `so-chay.txt`, kèm lý do dự trù cho việc sau thấp hơn (trần 5 lượt, chuyển tiếp). Hoặc ghi rõ con số chưa kiểm bằng dữ liệu nào |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` luật C1 (mã đề) và bảng C2 dòng 7; `bep-truong.md` đoạn mở đầu (ngoại lệ "sửa chính quy trình") | Giả định ẩn: bản đem chấm và căn cứ chấm là hai thứ tách nhau. Với việc sửa chính quy trình, chúng trùng nhau: `tieu-chuan/logic.md`, `quy-trinh/ra-de.md` và `mau/de-bai.md` vừa là đầu ra vừa là căn cứ của lớp 2 và lớp 0. Sửa logic.md theo phiếu thì căn cứ của lớp 2 đổi theo bản. Sửa ra-de.md thì lớp 0 phải chấm lại bằng `BAN=de-bai`, trong khi lớp 0 đã hết lượt. Đoạn "Giới hạn đã biết" không nhắc chuyện này | `tieu-chuan/logic.md` câu 3 | Thêm vào phần giới hạn của ngoại lệ: với việc sửa quy trình, đổi một file căn cứ thì người chấm nhận cả bản cũ của căn cứ đó, và lớp dùng căn cứ ấy phải chấm lại theo dòng 7 của bảng C2 |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` sơ đồ chữ "Trong mỗi lớp" | Sơ đồ chỉ cho ra ở lượt 3 khi đủ bốn điều ở luật C3. Lượt 4 và lượt 5 chỉ có lối "hết lượt 5". Người đọc có thể hiểu là lượt 4 đã đủ điều kiện vẫn phải chạy lượt 5 | `tieu-chuan/logic.md` câu 2: sơ đồ nói khác luật C3 và C5 | Thêm nhánh: lượt 4 hoặc lượt 5 đủ bốn điều ở luật C3 thì đóng lớp |
| Gợi ý | `bep-truong.md` đoạn mở đầu, câu "hãng khác phải có mặt ở mọi lớp chấm để bù" | Lớp nào cũng phải có hãng khác Claude là luật chung cho mọi việc, nên câu "để bù" không thêm gì riêng cho ngoại lệ này. Theo luật C3 (Minh đã chốt), một phiếu "Dùng được" của Claude là đủ để đóng lớp, kể cả khi bản do Claude soạn. Không chấm lại quyết định của Minh; chỉ chưa thấy giới hạn này được ghi ra | `tieu-chuan/logic.md` câu 3; luật C7 (điều Minh đã chốt chỉ kiểm chỗ ghi) | Ghi giới hạn vào đoạn mở đầu của quy trình, hoặc nói rõ "bù" nghĩa là gì ngoài luật chung |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì dòng Chặn ghi "Không có" ở cột Lỗi.

## Điểm đáng giữ
- Luật C8 "chọn cách chặt hơn" là mặc định cho tình huống chưa có luật. Bản không cố liệt kê cho hết mọi ca hồ sơ hỏng.
- Phần H ghi rõ hai điều mốc này chưa chứng minh được, và giới hạn áp dụng rộng trong tài liệu vận hành. Kết luận không vượt quá bằng chứng.
- Luật C2 bắt một hãng khác Claude đối chiếu, không để bếp trưởng tự khai là giữ kết quả. Bảng ghi số dòng, và lệnh tự đổi thành Chấm lại khi bảng bắt. Cách này chặn đúng chỗ người vừa sửa dễ tin rằng sửa của mình vô hại.
- Phép tính chi phí ghi theo từng lớp, cộng lại kiểm được.
