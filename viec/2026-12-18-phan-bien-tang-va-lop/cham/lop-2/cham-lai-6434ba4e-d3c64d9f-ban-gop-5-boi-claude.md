<!-- Bản được chấm: ban-gop-5 · mã 6434ba4e-d3c64d9f · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 6434ba4e-d3c64d9f · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Dùng được. Không còn lỗi Chặn: lập luận chính đứng vững, và phản biện mạnh nhất (quy trình quá nặng) đã có câu trả lời là trần 5 lượt, dự trù chi phí và giới hạn bản thử cho một việc. Còn ba chỗ hở thứ tự và phạm vi luật ở mức Nên sửa.

**Ảnh đã xem:** không áp dụng, lớp 2

## Lỗi lượt trước
*Lượt chấm lại. Không nhận được phiếu lượt trước nào gửi kèm.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Không có phiếu lượt trước gửi kèm | Không có | Không áp dụng | Chấm toàn bộ bản hiện tại theo tám câu của `tieu-chuan/logic.md` |

## Căn cứ đã kiểm và bằng chứng

| Căn cứ (`tieu-chuan/logic.md` phần A) | Kết quả | Bằng chứng |
|---|---|---|
| 1 · Kết luận đi ra từ căn cứ | Đạt | Chi phí lần lại được: làm 2 + lớp 1 là 4 + lớp 2 là 6 + sáu lớp × 3 = 30, khớp "khoảng 28 lượt của tám lớp" ở mục 5 của đề. Mức dự trù 40–50 cộng từ các phần đã nêu, có ghi số thật là hơn 70 phiếu |
| 2 · Tự mâu thuẫn | Đạt ở phần cốt lõi | Trần 5 lượt thống nhất ở C3, C5, C7, `bep-truong.md` C và Nhật ký 5.18. Còn lệch nhỏ ở bảng C2 với lớp 6 (Gợi ý) |
| 3 · Giả định ẩn | Phần lớn đã ghi | Đã ghi các giả định: AI không đọc ngoài bản sao, hồ sơ chống nhầm lẫn chứ không chống làm giả, chi phí là ước lượng. Chưa ghi: bếp trưởng cũng là một hãng nhận dữ liệu (Nên sửa 1) |
| 4 · Phương án khác | Đạt | Phương án "hai hãng gộp mọi thứ, lặp 3 lần" có ở mục 5 của đề, kèm lý do không chọn |
| 5 · Phản biện mạnh nhất | Đứng vững | "Quy trình quá nặng nên không ai chạy": đã có trần 5 lượt, dự trù chi phí, bản thử chỉ cho một việc, và sửa số theo `so-chay.txt` của việc kế tiếp |
| 6 · Nhân quả | Đạt | Lý do chọn nhiều hãng nêu được cơ chế: cùng một lối nghĩ thì bỏ qua cùng một chỗ. Lý do lượt 2, 3 cũng có cơ chế: lỗi do chính lần sửa sinh ra |
| 7 · Đủ, không chồng chéo | Đạt | Tám lớp mỗi lớp một câu hỏi. Lỗi ngoài lớp ghi ở mức Gợi ý |
| 8 · Thứ tự đúng phụ thuộc | Còn hai chỗ hở | Cổng dữ liệu đặt trước "lần gọi AI đầu tiên" nhưng người kiểm là AI (Nên sửa 1). Bản gộp lớp 1 lập sau lượt 1 (Nên sửa 3) |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | Không có | | |
| Nên sửa | `ra-de-va-cham-cheo.md` phần A "Cổng dữ liệu" và "Phạm vi gửi"; sơ đồ Tầng 1; phần F bước 1–3 | Quy trình đặt cổng dữ liệu "trước lần gọi AI đầu tiên", nhưng người kiểm đề thô là bếp trưởng, mà bếp trưởng là Claude. Đề thô tới tay Claude trước khi qua cổng, và trước khi có dòng Phạm vi gửi cho hãng claude. Dòng đó lại do chính bếp trưởng ghi. Thứ tự này vòng tròn | logic.md câu 8 (thứ tự phụ thuộc), câu 3 (giả định ẩn: bếp trưởng không tính là hãng nhận dữ liệu) | Ghi rõ là cổng áp từ lúc Minh đưa đề cho bếp trưởng: Minh tự che, hoặc Minh cho phép hãng claude trước khi dán đề thô. Đổi chữ "lần gọi AI đầu tiên" thành "lần gửi đầu tiên cho bất kỳ AI nào, kể cả bếp trưởng" |
| Nên sửa | `ra-de-va-cham-cheo.md` phần E, gạch thứ ba; phần F, danh sách lệnh tự từ chối | Phần E nói lượt lỗi cài là phép đo từng người chấm, nên "không cần hai hãng kể cả ở lớp Logic". Phần F lại liệt kê, không có ngoại lệ, các ca lệnh từ chối: "lớp 2 có ít hơn hai hãng; lớp chỉ có Claude chấm". Đọc theo F thì không đo riêng được Claude ở lớp nào, trong khi điều 3 phần H cần kết quả đo của mọi lớp từng để lọt | logic.md câu 2 (hai phần nói khác nhau về cùng một thứ) | Thêm vào danh sách ở phần F: "trừ lượt chấm trên bản `.cai-loi`, theo phần E" |
| Nên sửa | `ra-de-va-cham-cheo.md` phần B dòng lớp 1, đoạn chi phí; `bep-truong.md` C, gạch lớp 1 | Khi có nhiều bản làm, lượt 1 chấm các bản làm, còn `ban-gop-1.md` chỉ được chấm từ lượt 2. Dự trù "lớp 1 là 4" tức 3 lượt, vậy bản đem đóng chỉ qua 2 lượt. Phần bếp trưởng thêm khi gộp (có dòng ghi riêng) là phần mới theo C7, nên cần 3 lượt tính từ lượt 2, tức tới lượt 4. Điều này không được nói, và lệch với con số chi phí. Chặn nêu ở lượt 1 trên một bản làm không được ghép vào thì cũng không rõ cách "xác nhận trên đúng bản đem đóng" (C3) | logic.md câu 2 và câu 8; C7 "Không chắc là mới … thì coi là mới" | Ghi trong phần B: phần bếp trưởng thêm khi gộp tính lượt từ lượt 2 theo C7, và dự trù lớp 1 thành 4–5 lượt. Chặn nêu trên phần không được ghép thì hãng nêu ghi "không còn trong bản gộp" |
| Gợi ý | `bep-truong.md` D, đoạn sau bốn trường hợp; `ra-de-va-cham-cheo.md` C6 | D giải thích "không đẩy cho Minh" vì Minh không có căn cứ kỹ thuật. Nhưng C5 và C6 để lỗi Chặn kỹ thuật còn mở tới tay Minh, và Minh "quyết dùng hay chưa". Hai chỗ không trái nhau về việc làm, nhưng lý do ở D đọc như phủ định C6 | logic.md câu 2 | Viết lại D: "không đẩy việc phân xử kỹ thuật cho Minh; Minh chỉ quyết dùng hay chưa, dựa trên hậu quả và cách làm tạm đã ghi" |
| Gợi ý | `ra-de-va-cham-cheo.md` C2, bảng dòng 4 và 6 | Dòng 6 chỉ ghi lớp 7, nhưng văn bản ngay trên bảng nói lớp 6 luôn chụp lại và chấm lại "kể cả khi chỉ đổi câu chữ". Ai đọc riêng bảng sẽ giữ kết quả lớp 6 | logic.md câu 2 | Thêm một dòng ghi chú dưới bảng: "Lớp 6 luôn chấm lại khi bản đổi, không theo bảng" |
| Gợi ý | `ra-de-va-cham-cheo.md` C2 "lần chấm sạch gần nhất"; C3 gạch thứ hai "bếp trưởng trả lại" | "Chấm sạch" chưa được định nghĩa (hết Chặn, hay cả "Dùng được"?). Phiếu bị trả lại vì bỏ sót lỗi thì chưa rõ có tính là một lượt mới không | logic.md câu 3 | Định nghĩa "chấm sạch" bằng một vế. Ghi rõ là phiếu trả lại được chạy bù trong cùng lượt |
| Gợi ý | `ra-de-va-cham-cheo.md` C3 câu đầu | Luật "chỉ mở lớp sau khi mọi lớp trước có kết quả" không ghi ngoại lệ là lớp 6 và 7 chạy song song. Ngoại lệ này chỉ có ở sơ đồ và phần F | logic.md câu 2 | Thêm "trừ lớp 6 và 7, chạy song song" vào C3 |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý.

## Điểm đáng giữ
- Phép tính chi phí truy được từng phần, khớp số của đề, và ghi thẳng số thật (hơn 70 phiếu) dù số này cao hơn dự trù.
- C5 có một nguyên tắc chung cho trường hợp "Dùng được" hay xác nhận cũ mất căn cứ, thay vì liệt kê từng ca.
- C8 chọn mặc định chặt hơn cho tình huống chưa có luật, và nói rõ là danh sách tình huống chưa đủ.
- Phần H tách rõ chống nhầm lẫn với chống làm giả, và ghi những gì mốc hết bản thử chưa chứng minh được.
- Giới hạn đã biết nằm ngay phần mở đầu, trước mục A, nên Minh đọc thấy trước khi quyết.
