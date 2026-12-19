<!-- Bản được chấm: ban-gop-2 · mã b43d2d1c-dfee028c · lớp 2 · lượt 16 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã b43d2d1c-dfee028c · **Lượt:** 16

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Mẫu kết quả cho miễn duyệt lại rộng hơn luật C6, và luật C8 mới cần đủ ba lượt chấm trước khi đóng lớp.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản sửa phạm vi có thể được dùng khi Minh mới duyệt bản cũ | C6 và mẫu kết quả yêu cầu chấm lại theo C2, chạy `kiem` và trình Minh duyệt mã mới. | Đóng sai | Đã chặn trường hợp đổi phạm vi. Ngoại lệ mới trong mẫu chỉ xét nghĩa câu chữ, còn C6 dẫn dòng 6 của bảng C2, vốn yêu cầu giữ cả nghĩa lẫn bố cục. |
| Đổi căn cứ chấm khi bản giữ nguyên vẫn có thể nhận kết quả Giữ | Thêm dòng 7 vào bảng C2, buộc lớp dùng căn cứ đã đổi chấm lại dù bản giữ nguyên. | Đã đóng | Khi `tieu-chuan/logic.md` đổi, lớp 2 phải chấm lại. Quy tắc đã rõ trong văn bản. |
| C1 và F mâu thuẫn về việc dùng dòng `mở lại` để chạy thêm lượt trên cùng mã | F chấp nhận dòng `mở lại`. C1 và mẫu tổng hợp ghi dòng này đủ để chạy lượt tiếp. | Đã đóng | Ba chỗ đã thống nhất về điều kiện chạy lượt khôi phục của chính lớp vừa mở. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu kiểm trong `tieu-chuan/logic.md` với mục 1 và 7 của đề, các luật C1, C2, C5 đến C8, phần F và hai mẫu `tong-hop.md`, `ket-qua.md`. Lần theo các tình huống sửa sau duyệt, đổi căn cứ khi bản giữ nguyên, khôi phục lớp trên cùng mã và tính lượt cho luật mới.
- Kết luận dựa trên văn bản 5.13 và tổng hợp lượt 15. Thư mục hiện tại thiếu `ket-qua-bai-thu.txt` để xác nhận các ca thử được báo. Chưa chạy bài thử hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `mau/ket-qua.md`, đoạn sửa sau duyệt; `quy-trinh/ra-de-va-cham-cheo.md` C6 và bảng C2, dòng 5–6 | Sau khi Minh duyệt một SOP, bếp trưởng viết lại câu hướng dẫn cho rõ hơn. Nghĩa giữ nguyên nhưng câu dài hơn làm cột điều kiện duyệt tràn trên điện thoại. Mẫu cho phép ghi mã mới và báo Minh theo nhánh ngoại lệ. Theo C6, trường hợp này phải qua nhánh chấm lại, chạy `kiem` và trình duyệt mã mới. Người làm theo mẫu có thể phát hành bản mà người vận hành đọc thiếu điều kiện duyệt. | Logic A.2, A.8. C6 dẫn dòng 6 của bảng C2, trong đó ngoại lệ đòi giữ cả nghĩa lẫn bố cục. | Cho mẫu dẫn đúng dòng 6 của bảng C2. Ghi rõ mọi bản sửa đều xử lý kết quả các lớp theo C2 và chạy `kiem`. Chỉ miễn trình Minh duyệt lại khi cả nghĩa lẫn bố cục giữ nguyên. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C7, C8; tổng hợp lớp 2 lượt 15 | C8 đặt quy tắc chung cho mọi tình huống chưa có luật. Phiếu lượt 15 chỉ nêu ba chỗ cụ thể, còn tổng hợp đưa C8 vào để thay cho việc liệt kê các tình huống hồ sơ hỏng. Nếu đóng lớp sau lượt 16 bằng số lượt cũ, bản trình sẽ có một luật mới chi phối việc mở lại lớp và trình Minh duyệt lại dù luật đó mới được chấm một lượt. | Logic A.1, A.8. C7 yêu cầu đủ ba lượt cho luật mới, với ngoại lệ dành cho sửa đúng chỗ phiếu nêu. Đề mục 7 yêu cầu chấm và kiểm lại giữa các lượt. | Giữ C8 thì ghi dòng `tính lượt từ 16` và chấm đủ ba lượt có luật này. Nếu bỏ C8, giữ các sửa đổi cụ thể của lượt 15 và chấm bản sau khi bỏ. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, bảng C2 dòng 3 | Đổi người được duyệt có thể làm bản sai một tiêu chí nghiệm thu dù mục tiêu, đề và các bước của luồng giữ nguyên. Ví dụ, đề yêu cầu trưởng ca duyệt, nhưng bản sửa cho nhân viên tự duyệt. Dòng 3 bắt lớp 2–5 chấm lại, còn lớp 1 có thể được Giữ dù kết luận Đạt trước đó dựa trên đúng vai trưởng ca. | Logic A.1, A.7. Phần B giao lớp 1 đối chiếu mục 7 của đề. | Thêm lớp 1 vào các lớp phải chấm lại khi thay đổi quyền hoặc vai làm đổi căn cứ kết luận một tiêu chí nghiệm thu. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C5; dòng `thu hẹp` cho lượt 16 trong tổng hợp | Tổng hợp ghi đã sửa cả năm lỗi dẫn tới yêu cầu thu hẹp, rồi lấy việc liệt kê hết tình huống hồ sơ hỏng làm phần tách. Đề hiện hành chưa nêu cam kết liệt kê hết các tình huống này. Hồ sơ vì vậy chưa chỉ ra phạm vi nào thực sự giảm để làm căn cứ tính lại chuỗi lượt theo C5. | Logic A.1, A.7. C5 yêu cầu ghi rõ phần kẹt được tách, còn đề mục 2 đã tách việc soi mã lệnh. | Ghi rõ cam kết đang có được tách và phần còn lại vẫn dùng được thế nào. Nếu mọi lỗi đã được sửa trong phạm vi cũ, ghi nhận lượt sạch sau khi kiểm và dùng chính lượt sạch làm mốc tính lại. |

## Điểm đáng giữ

- C2 buộc lớp có căn cứ chấm thay đổi kiểm lại bản, kể cả khi nội dung bản giữ nguyên.
- C1 và F thống nhất cách khôi phục lớp trên cùng mã. Kết quả dựa trên lần đóng bị bác hết hiệu lực ngay khi mở lại.