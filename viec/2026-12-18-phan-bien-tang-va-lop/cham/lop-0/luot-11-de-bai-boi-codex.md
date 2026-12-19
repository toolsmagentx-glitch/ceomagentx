<!-- Bản được chấm: de-bai · mã d77e1d62-6eb9e0de · lớp 0 · lượt 11 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã d77e1d62-6eb9e0de · **Lượt:** 11

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề cần làm rõ phạm vi quyết định tối đa 5 lượt và cách nghiệm thu hồ sơ đang chạy khi Minh đổi luật.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phần Minh đọc có thể thiếu quyết định cần đưa ra và ba giới hạn của bằng chứng | Thêm đoạn đầu quy trình về việc Minh cho chạy thử từng việc. Đoạn này dẫn đến các phần chi tiết. Phần F ghi mã lệnh chưa được soi riêng. | Chưa đóng | Đã nêu quyết định cho chạy thử một tài liệu vận hành. Phần đầu vẫn chưa nói việc này là chấm bù và Gemini mới được thử bằng AI giả. Tiêu chí mục 7 vẫn cho đạt khi thiếu cả hai dữ kiện đó. |
| Bếp trưởng nhận bàn giao thiếu cách kiểm CLI nào sẵn sàng | Phần F thêm lệnh gọi thử cả ba CLI, cách thay người và điều kiện dừng chờ. | Đã đóng | Người chạy đã có thể kiểm phiên hiện tại trước khi mở việc, chọn người thay và biết khi nào phải chờ đủ hãng. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu lời gốc của Minh gửi kèm, gồm lựa chọn trên thẻ ngày 19/12/2026, với năm câu ở phần B của `quy-trinh/ra-de.md` và khung `mau/de-bai.md`.
- Đối chiếu mục 1, 4 và 7 của đề với phần mở đầu, luật C3, C5, C7 và phần F, H của quy trình 5.16. Dùng hồ sơ xử lý gửi kèm để xác định các mốc chấm đã có.
- Đọc các ca liên quan trong `cong-cu/thu-chay-viec.sh` để xem chúng kiểm điều kiện nào. Chưa chạy bộ thử và chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 4, dòng quyết định ngày 19/12; mục 7, tiêu chí số lượt và cổng giao làm | Đề ghi toàn bộ cơ chế đóng lớp là quyết định Minh đã chốt. Lời gốc chỉ cho thấy Minh chọn “Đổi luật, tối đa 5 lượt” trên thẻ hỏi về lớp Logic. Theo phạm vi đề đang ghi, nếu lớp 0 tới lượt 5 vẫn phát hiện đề thiếu dữ kiện quyết định, bếp trưởng có thể ghi lỗi còn mở, đóng lớp và giao phụ bếp làm trên đề buộc họ phải đoán. | Câu hỏi và câu trả lời trên thẻ ngày 19/12. Quy trình C5 áp cho mọi lớp, còn mục 7 chỉ đòi lớp 0 đã đóng trước khi giao làm. `quy-trinh/ra-de.md` A.1, B.2 và B.4. | Dẫn đầy đủ nội dung phương án Minh đã chọn nếu hồ sơ có lưu. Ghi rõ phần nào Minh chốt, phần nào là đề xuất áp dụng sang lớp khác. Nêu điều kiện giao làm khi lớp 0 đã hết lượt mà đề vẫn còn lỗi Chặn. |
| Chặn | Mục 7, tiêu chí 3–5 lượt và tiêu chí việc này phải qua `kiem` | Đề thiếu cách áp dụng luật mới cho chính hồ sơ đang nghiệm thu. Lớp 0 đang ở lượt 11, lớp Logic đã tới lượt 18 trước khi Minh chọn luật mới. Người nghiệm thu có thể bác hồ sơ vì tổng lượt vượt 5, hoặc tự chọn mốc đếm khác để cho qua. Hai cách cho kết quả trái nhau trên cùng hồ sơ. | Hồ sơ xử lý lớp 0 lượt 10 và lớp Logic lượt 18. Mục 7 ghi tối đa 5 lượt cho mỗi lớp. Quy trình C7 có mốc tính lượt cho phần mới, nhưng đề chưa chỉ mốc hoặc cách dùng phiếu cũ cho lần đổi luật này. `quy-trinh/ra-de.md` B.2 và A.6. | Ghi cách chuyển tiếp có căn cứ cho việc này, gồm lớp nào dùng lại phiếu cũ, tính từ mốc nào, còn được chạy bao nhiêu lượt và dùng phiếu nào để nghiệm thu. |
| Nên sửa | Mục 3 và mục 7, tiêu chí phần trước mục A | Phần dành cho Minh vẫn có thể đạt tiêu chí dù thiếu các giới hạn ảnh hưởng đến quyết định cho chạy thử. Minh đọc phần đầu có thể chưa biết ca hiện tại là chấm bù, mã lệnh chưa được soi riêng và Gemini mới được thử bằng AI giả. | Mục 1 giao Minh quyết định có cho chạy thử. Mục 2, mục 7 và phần F ghi các giới hạn, nhưng tiêu chí phần đầu chỉ kiểm vai trò, tầng, lớp, lượt và lúc duyệt. `quy-trinh/ra-de.md` B.3 và B.5. | Bổ sung vào tiêu chí phần đầu quyết định cho chạy đúng một tài liệu vận hành và ba giới hạn bằng chứng tại thời điểm trình. |
| Nên sửa | Mục 7, tiêu chí bài thử gọi trực tiếp `kiem` | Ba ca từ chối và một ca đạt sạch vẫn có thể đạt tiêu chí mà chưa chứng minh được đường trình mới. Khi một lớp chạm hạn, đề cần kiểm được `kiem` chỉ cho trình sau khi từng lỗi còn mở đã được ghi và in ra để Minh thấy. | Quy trình C5 yêu cầu ghi từng lỗi và in khi chạy `kiem`. Bài thử có ca Chặn ở lượt 3 gọi thẳng `kiem`, còn các ca chạm lượt 5 kiểm bằng cách mở lớp kế tiếp. `quy-trinh/ra-de.md` A.6 và B.5. | Sau khi chốt phạm vi ngoại lệ, thêm cặp ca gọi thẳng `kiem` trên cùng hồ sơ đã chạm hạn. Thiếu ghi nhận cho một lỗi thì từ chối. Ghi đủ thì cho trình và in từng lỗi còn mở. |

## Điểm đáng giữ

- Đề giới hạn lần duyệt này ở một tài liệu vận hành thật, có mục đích sử dụng cụ thể. Phần mềm ERP có mốc thử riêng.
- Tiêu chí luật ra đề yêu cầu lần theo chính hồ sơ của việc này từ lời thô tới mục tiêu, phương án đã xét, thứ tự làm và dấu hiệu đầu ra dùng được.
- Đề gắn kết quả chạy thử với mã của ba tệp lệnh giao kèm và yêu cầu sổ chạy để đối chiếu thứ tự trong ca thật kế tiếp.