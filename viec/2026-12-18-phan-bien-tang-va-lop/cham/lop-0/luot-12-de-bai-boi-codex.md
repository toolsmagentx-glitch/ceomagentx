<!-- Bản được chấm: de-bai · mã 7d69a7b2-f3e3f42b · lớp 0 · lượt 12 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 7d69a7b2-f3e3f42b · **Lượt:** 12

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Mục 7 cần thống nhất cách tính hạn cho hồ sơ đang chạy và kiểm đủ điều kiện đóng lớp, giao làm và trình Minh.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chưa rõ luật 5 lượt áp cho lớp nào và lớp 0 còn Chặn có được giao làm không | Mục 4 dẫn lời trên thẻ để xác định phạm vi và ghi riêng đề xuất hỏi Minh trước khi giao làm. Quy trình C5 nêu cách ghi lời Minh cho phép. | Đã đóng | Câu “Mỗi lớp có điểm dừng” xác định phạm vi áp dụng. Đề ghi rõ yêu cầu hỏi Minh là lựa chọn thiết kế đang chờ chốt. Phần nghiệm thu cổng giao làm vẫn cần bổ sung. |
| Thiếu cách chuyển tiếp cho hồ sơ đã quá 5 lượt | Mục 7 giữ phiếu cũ và cho lớp 0, 1, 2 thêm đúng một lượt xác nhận. Tổng hợp ghi lượt 12 cho lớp 0 và lượt 19 cho lớp 2. | Đóng sai | Đã có số lượt được chạy thêm, nhưng lượt xác nhận chưa được tính là tới hạn khi đóng lớp. Với mốc C7 từ lượt 16, lượt 19 của lớp 2 mới là lượt thứ tư. |
| Phần Minh đọc thiếu quyết định cần đưa ra và ba giới hạn bằng chứng | Mục 7 yêu cầu nêu quyết định và ba giới hạn ngay trước mục A. Quy trình 5.16 đã ghi các nội dung đó ở đầu. | Đã đóng | Minh đọc được việc xin phép chạy một tài liệu vận hành, việc hiện tại là chấm bù, mã lệnh chưa được soi riêng và Gemini mới được thử bằng AI giả. |
| Thiếu cặp ca gọi trực tiếp `kiem` khi chạm hạn | Mục 7 thêm cặp ca. Bài thử dùng một lỗi Chặn của lớp 5, kiểm từ chối khi thiếu dòng và cho trình khi thêm dòng. | Chưa đóng | Đã kiểm được đường trình khi chỉ có một lỗi. Tiêu chí vẫn cho phép dùng đúng một lỗi nên chưa kiểm được trường hợp đã ghi một phần danh sách. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu lời gốc của Minh gửi kèm, gồm phương án gửi ngày 18/12 và lựa chọn trên thẻ ngày 19/12, với năm câu phần B của `quy-trinh/ra-de.md`, khung `mau/de-bai.md` và các mục 1, 4, 5, 7 của đề.
- Đối chiếu đoạn chuyển tiếp với mốc lượt 16 ở lớp Logic, hai dòng lượt xác nhận trong tổng hợp, luật C3, C5, C7 và cách lệnh tính hạn. Dòng lượt xác nhận cho phép mở lượt, còn điều kiện đóng lớp vẫn tính hạn từ mốc của phần mới.
- Đọc phần đầu quy trình 5.16 và các ca thử liên quan đến `lam` và `kiem`. Chưa chạy bộ thử và chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 7, đoạn chuyển tiếp và tiêu chí việc này phải qua `kiem` | Lượt cuối được phép chạy theo đề có thể vẫn chưa tới hạn theo quy trình và lệnh. Nếu lớp Logic còn Chặn ở lượt xác nhận 19, bếp trưởng làm đúng đề, ghi lỗi còn mở và xin đóng lớp, nhưng lượt 19 mới là lượt thứ tư tính từ mốc 16. Hồ sơ bị kẹt vì điều kiện đóng cần tới hạn còn đề chỉ cho chạy đúng một lượt xác nhận. | Tổng hợp lớp 2 ghi mốc C7 từ lượt 16 và lượt xác nhận 19. Quy trình C3, C5, C7 và `cong-cu/chay-viec.sh` tính hạn từ mốc đó. `quy-trinh/ra-de.md` B.2 và B.5. | Ghi cho từng lớp 0, 1, 2 mốc đếm, số lượt xác nhận và điều kiện đóng trên đúng mã. Nêu rõ lượt xác nhận có được coi là tới hạn hay phải đủ lượt từ mốc C7. Đồng bộ đề, quy trình và lệnh, rồi yêu cầu một ca chuyển tiếp còn Chặn đi qua đúng đường nghiệm thu. |
| Chặn | Mục 4, dòng quyết định ngày 19/12 và mục 7, tiêu chí đóng lớp và chạy `kiem` | Mục 7 thiếu điều kiện nghiệm thu việc đóng trước hạn. Sau lượt 3, nếu mọi hãng đều kết luận “Sửa rồi dùng” và không còn lỗi mức Chặn trên phiếu cuối, một lệnh vẫn cho trình có thể qua toàn bộ các ca bắt buộc trong đề. Điều đó cho phép đóng lớp khi chưa hãng nào xác nhận bản dùng được. Đề cũng chưa đòi bằng chứng hãng từng nêu Chặn đã xác nhận lỗi cũ được xử lý. | Phương án gửi Minh ngày 18/12, mục 4 của đề và quy trình C3 nêu các điều kiện đóng. Bài thử hiện có ca thiếu “Dùng được” khi mở lớp kế tiếp, nhưng mục 7 chưa bắt buộc ca này khi nghiệm thu đường trình. `quy-trinh/ra-de.md` A.6 và B.5. | Tách tiêu chí đóng trước hạn và đóng khi tới hạn. Với nhánh trước hạn, yêu cầu đối chiếu từng lỗi Chặn với xác nhận của hãng đã nêu và thêm ca gọi thẳng `kiem` trên hồ sơ đủ lượt, đúng mã, hết Chặn nhưng chưa có hãng nào chấm “Dùng được”. |
| Nên sửa | Mục 4, đề xuất riêng cho lớp 0 và mục 7, tiêu chí cổng giao làm | Tiêu chí cổng giao làm chỉ yêu cầu lớp 0 đã đóng trên đúng mã. Một đề đã đóng ở lượt 5 nhưng còn Chặn vẫn có thể đạt tiêu chí này dù thiếu lời Minh cho phép giao. Bài thử hiện có cặp ca kiểm điều đó, nhưng đề chưa yêu cầu giữ phép kiểm khi nghiệm thu. | Mục 4 của đề, quy trình C5 và cặp ca gọi `lam` khi lớp 0 còn Chặn trong `cong-cu/thu-chay-viec.sh`. `quy-trinh/ra-de.md` A.7 và B.5. | Nếu giữ đề xuất, đưa cặp ca vào mục 7. Cùng một đề đã đóng đúng mã và còn Chặn phải dừng khi thiếu lời Minh. Khi Minh cho phép, hồ sơ cần ghi rõ phạm vi được giao và cách xử lý dữ kiện còn thiếu. |
| Nên sửa | Mục 7, cặp ca gọi `kiem` lúc chạm hạn | Cặp ca hiện tại kiểm thiếu toàn bộ và ghi đủ trong hồ sơ chỉ có một lỗi. Nó chưa phân biệt được hồ sơ đã ghi một lỗi nhưng còn sót lỗi thứ hai, nên tiêu chí chưa bảo đảm Minh thấy từng lỗi còn mở. | Quy trình C5 yêu cầu mỗi lỗi một dòng. Cặp ca lớp 5 trong `cong-cu/thu-chay-viec.sh` chỉ dùng một lỗi thử. `quy-trinh/ra-de.md` B.5. | Dùng cùng một hồ sơ có ít nhất hai lỗi Chặn khác nhau. Ghi một lỗi thì `kiem` từ chối. Ghi đủ thì `kiem` cho trình và in cả hai lỗi để đối chiếu với phiếu. |

## Điểm đáng giữ

- Đề giới hạn quyết định lần này ở một tài liệu vận hành có mục đích sử dụng cụ thể. Phần mềm ERP có mốc thử riêng.
- Tiêu chí luật ra đề yêu cầu lần theo chính hồ sơ của việc này từ lời thô tới mục tiêu, phương án đã xét, thứ tự làm và dấu hiệu đầu ra dùng được.
- Đề gắn kết quả chạy thử với mã của ba tệp lệnh giao kèm và dùng sổ chạy để kiểm thứ tự trong việc thật kế tiếp.