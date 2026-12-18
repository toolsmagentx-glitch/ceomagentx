<!-- Bản được chấm: ban-gop-2 · mã 2ca61345-feb1c72d · lớp 2 · lượt 18 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 2ca61345-feb1c72d · **Lượt:** 18

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** C7 đã yêu cầu ba lượt cho phần mới thuộc lớp đã đóng, nhưng đường chấm lại và ngoại lệ sửa theo phiếu vẫn có thể cho qua sau một lượt.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản sửa phạm vi có thể được dùng khi Minh mới duyệt bản cũ | C6 và mẫu kết quả yêu cầu chạy `kiem` và trình duyệt mã mới sau mọi lần sửa. | Đã đóng | Quyền duyệt gắn với mã bản. Đường chấm phần mới được xét ở dòng riêng bên dưới. |
| Đổi căn cứ chấm khi bản giữ nguyên vẫn có thể nhận kết quả Giữ | Dòng 7 bảng C2 buộc lớp dùng căn cứ đã đổi chấm lại. | Đã đóng | Điều kiện này vẫn áp dụng khi nội dung bản giữ nguyên. |
| C1 và F mâu thuẫn về việc dùng dòng `mở lại` để chạy thêm lượt trên cùng mã | C1, F và mẫu tổng hợp cho phép dùng dòng `mở lại` để chạy lượt tiếp. | Đã đóng | Kết quả dựa trên lần đóng đã bị bác hết giá trị từ lúc mở lại. |
| C8 có thể được tính cả những lượt trước khi luật xuất hiện | Tổng hợp ghi `tính lượt từ 16` cho C8. | Đã đóng | Lượt 18 là lượt thứ ba tính từ mốc đó. Lớp vẫn phải đáp ứng điều kiện đóng. |
| Đổi quyền của vai mà lớp 1 vẫn có thể được Giữ | Dòng 3 bảng C2 đưa lớp 1 vào danh sách phải chấm lại. | Đã đóng | Lớp 1 phải đối chiếu lại tiêu chí nghiệm thu. |
| Lần thu hẹp cho lượt 16 chưa chỉ ra cam kết nào thực sự giảm | Tổng hợp bác mốc lượt 16, xác nhận mốc lượt 17 và dẫn đến `viec-sau.md` mục 5. | Đóng sai | Lời giải thích đã rõ, nhưng dòng lượt 16 vẫn mang đúng dạng lệnh đọc để đặt lại mốc đếm. |
| Phần mới thuộc lớp đã đóng có thể chỉ được chấm một lượt | C7 yêu cầu mở lại lớp và chấm đủ ba lượt cho phần mới. | Đóng sai | C2 và luật bếp trưởng vẫn hướng lớp đã đóng sang `BAN=`. Ngoại lệ sửa theo phiếu cũng chưa xét phiếu đó thuộc lớp nào. |
| Hai dòng thu hẹp cho lượt 16 và 17 làm mốc đếm thiếu căn cứ | C5 công nhận cắt hẳn một nhánh là thu hẹp. Tổng hợp ghi nhánh bị bỏ ở lượt 17 và dẫn nơi theo dõi. | Đóng sai | Lượt 17 đã có căn cứ. Dòng lượt 16 vẫn cần chuyển sang dạng ghi lịch sử để lệnh bỏ qua. |
| Thử lại lỗi cài có thể bắt được lỗi cùng loại mà chưa kiểm đúng nguyên nhân lọt | E yêu cầu ghi nguyên nhân và cách ca thử kiểm nguyên nhân đó. H điều 3 đòi bắt hết khi thử lại. | Đã đóng | Ví dụ cài lỗi ở một nhánh khác kiểm được khả năng rà đủ các nhánh. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu trong `tieu-chuan/logic.md` với mục 1 và 7 của đề, bản 5.15 và tổng hợp gửi kèm. Lần theo hai tình huống thêm nhánh vào SOP đã duyệt và bổ sung yêu cầu sau khi lớp 0 đã đóng.
- Đối chiếu C5 với hai dòng thu hẹp, và đối chiếu E với điều 3 phần H về cách thử lại lỗi cài. Kiểm trên văn bản Markdown. Chưa chạy lệnh, mở `viec-sau.md` hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C2, C6, C7 và `quy-trinh/bep-truong.md` phần C | Khi Minh bổ sung nhánh xử lý đơn bị từ chối vào SOP đã duyệt, C7 yêu cầu mở lại lớp Logic và chấm ba lượt. C6 dẫn sang C2, còn luật bếp trưởng hướng lớp đã đóng dùng `BAN=` khi có kết luận Chấm lại. Bếp trưởng làm theo chỉ dẫn này có thể trình nhánh mới sau một phiếu sạch, trước khi có lượt kiểm bản sửa. | Logic A.2 và A.8. Đề mục 7 yêu cầu chấm nhiều lượt, có sửa và kiểm lại lỗi cũ. | Cho C2, C6 và luật bếp trưởng xét C7 trước khi chọn cách chấm. Khi có phần mới, ghi `mở lại` và `tính lượt từ`, chấm trên phiên bản chứa phần mới, rồi đóng trên mã của lượt cuối. Chỉ dùng `BAN=` trong trường hợp C7 cho phép. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C7, ngoại lệ sửa đúng chỗ phiếu nêu | Lớp 5 có thể phát hiện SOP thiếu cách xử lý khi người duyệt vắng mặt. Bếp trưởng thêm cả nhánh duyệt thay để sửa lỗi. C7 miễn tính lại lượt vì làm đúng chỗ phiếu nêu, với lý do người nêu sẽ kiểm lại. Người nêu thuộc lớp 5, trong khi lớp 2 đã đóng và chưa từng soi logic của nhánh này. Nhánh mới có thể chỉ qua một lượt Logic trước khi trình. | Logic A.1 và A.8. C7 áp mốc ba lượt theo câu hỏi của từng lớp. | Xét ngoại lệ riêng cho từng lớp. Với lớp 2, mở lại và tính ba lượt nếu nhánh mới chưa từng được lớp 2 chấm. Lớp 5 tiếp tục kiểm bản sửa theo lượt của mình. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C2 dòng 1 và C7, đoạn Minh nói thêm | C7 yêu cầu tính lượt lại cho phần mới thuộc lớp đã đóng, nhưng câu cuối chỉ bảo chạy thêm lượt lớp 0 rồi đóng lại. Khi Minh thêm một yêu cầu vận hành đáng kể vào cùng đầu ra, hai chỉ dẫn cho hai mốc đóng lớp 0. | Logic A.2. C7 áp cho cả phần mới do Minh nói thêm. | Ghi rõ lớp 0 cũng xét C7 khi lời mới làm đề có thêm yêu cầu thực chất. Ghi mốc ở lượt đầu chấm yêu cầu đó trước khi tính đủ lượt để đóng. |
| Nên sửa | Tổng hợp lớp 2, các dòng thu hẹp cho lượt 16 và 17 | Dòng lượt 16 vẫn có cú pháp dành cho lệnh dù đoạn sau tuyên bố mốc này vô hiệu. Người đọc biết dùng lượt 17, còn hồ sơ vẫn phát hai tín hiệu đếm lượt. | Logic A.1 và A.7. C5 chỉ đặt lại mốc khi thu hẹp hợp lệ hoặc có lượt sạch. Mẫu tổng hợp xác định các dòng bắt đầu bằng `- Lớp` là dòng lệnh đọc. | Giữ nội dung lượt 16 dưới dạng câu ghi lịch sử. Giữ dòng lượt 17 theo cú pháp lệnh và dẫn tới `viec-sau.md` mục 5. |

## Điểm đáng giữ

- C6 và mẫu kết quả buộc trình Minh duyệt mã mới trước khi dùng bản sửa, kể cả sửa câu chữ.
- C5 phân biệt cắt hẳn một phần với sửa lỗi trong phạm vi hiện tại. Tổng hợp đã chỉ rõ nhánh bỏ ở lượt 17.
- E và H điều 3 nối ca thử lại với nguyên nhân lọt và ghi bằng chứng trong `loi-cai.md`.