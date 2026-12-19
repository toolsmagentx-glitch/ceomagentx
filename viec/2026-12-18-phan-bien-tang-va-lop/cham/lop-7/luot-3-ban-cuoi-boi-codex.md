<!-- Bản được chấm: ban-cuoi · mã 94537b54-9ded22d4 · lớp 7 · lượt 3 · codex -->
# Phiếu chấm: ban-cuoi

**Bản được chấm:** ban-cuoi · mã 94537b54-9ded22d4 · **Lượt:** 3

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 7 Văn phong

## Kết luận

**Sửa rồi dùng.** Năm lỗi lượt trước đã đóng. Chỉ dẫn mới ở C5 xác định được bản cần sửa nhưng chỉ sai tên tệp khi lớp 6 hoặc 7 còn lượt.

## Lỗi lượt trước

Phiếu lượt 2 không có lỗi Chặn. Đã đối chiếu cả sáu lỗi Nên sửa trên bản 5.32.

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chưa rõ bản nào dùng cho lượt chính tiếp theo khi chấm lại phát hiện Chặn | C5 yêu cầu sửa bản vừa chấm lại, lưu thành `ban-gop-<số>.md` rồi chạy lượt chính tiếp theo | Đóng sai | Ví dụ lớp 4 ở phiếu trước đã có đường đi rõ. Tên tệp mới chỉ dẫn sai ở tầng 4, nơi lớp 6 và 7 cùng chấm `ban-cuoi.md`. |
| Có thể hiểu rằng ghi đủ điều còn mở thì được đóng dù lớp còn lượt | Thêm điều kiện “lớp đã tới hạn” vào C1 và mẫu tổng hợp | Đã đóng | Cả hai chỗ đều gắn điều kiện tới hạn ngay với nhánh ghi còn mở rồi đóng. |
| “Nhiều nhất khoảng 75” nghe như mức trần chi phí | Nêu kịch bản ước tính và khoản chưa tính ngay ở phần mở đầu | Đã đóng | Minh đọc được cả khoảng 65 đến 75 lượt và hai khoản chưa tính trong cùng câu. |
| Dòng “Mọi lần gọi AI” gộp điều kiện về đề với điều kiện gọi thử | Tách trình tự gọi thử khỏi bảng điều kiện của từng lệnh | Đã đóng | Bước gọi thử yêu cầu kiểm máy và ghi phạm vi gửi. Điều kiện về tài liệu gốc nằm ở hàng `lam`, `cham`. |
| Mẫu kết quả dùng nhãn “duyệt” cả khi Minh trả lại | Đổi thành “Ngày Minh quyết định” và “Bản Minh xem” | Đã đóng | Hai nhãn dùng được cho cả kết luận “Duyệt” và “Trả lại”. |
| Phần mở đầu viết số lượt như quy tắc tuyệt đối | Nêu lớp 3 có thể được miễn và dẫn ngoại lệ chuyển tiếp về C5 | Đã đóng | Người đọc phần đầu thấy cả hai ngoại lệ ngay ở chỗ nêu số lượt. |

## Căn cứ đã kiểm và bằng chứng

Đã đọc `AGENTS.md`, `mau/phieu-cham.md` và `tieu-chuan/ngon-ngu.md` phần A, B, mục C6 và bảng góp ý phần D. Đã đối chiếu phần Minh đọc trước khi quyết định chạy thử, rồi lần theo chỉ dẫn từ lúc chấm lại phát hiện Chặn đến lượt chính tiếp theo và từ lúc trình đến lúc ghi quyết định của Minh. Phiếu dựa trên văn bản Markdown. Chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C5, nhánh “Lớp còn lượt” | Câu “lưu thành bản đang sửa của lớp đó (`ban-gop-<số>.md`)” dùng một tên tệp cho mọi lớp. Khi lớp 7 đã đóng ở lượt 3 rồi phát hiện Chặn lúc chấm lại bản cuối đã sửa, bếp trưởng làm theo câu này sẽ lưu bản sửa vào `ban-gop-7.md`. Tệp `ban-cuoi.md` dùng ở tầng 4 vẫn chứa lỗi, nên lượt 4 không kiểm được chỗ vừa sửa. | `tieu-chuan/ngon-ngu.md` A2, A3.2, B3. Phần A của quy trình và phần C của `quy-trinh/bep-truong.md` dùng `ban-cuoi.md` cho lớp 6 và 7. | Nêu rõ lượt chính tiếp theo chấm bản vừa sửa từ bản có Chặn. Dùng tên tệp theo lớp. Với lớp 6 và 7, cập nhật `ban-cuoi.md`, chụp lại ảnh và chấm bản đã cập nhật. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, câu hỏi trong sơ đồ lượt trước phần A | “Đủ lượt, hết Chặn, có Dùng được?” dẫn thẳng tới đóng lớp mà thiếu điều kiện hãng nêu Chặn đã xác nhận từng lỗi. Khi hãng đó vắng ở lượt 3, Minh đọc sơ đồ có thể hiểu rằng một phiếu “Dùng được” và lượt cuối hết Chặn đã đủ để đóng. | `tieu-chuan/ngon-ngu.md` A2, B5. C3 yêu cầu hãng từng nêu Chặn xác nhận trên đúng bản đem đóng. | Thêm “hãng nêu Chặn đã xác nhận” vào câu hỏi trong sơ đồ hoặc dùng “Đủ điều kiện C3?” kèm chú thích ngay dưới sơ đồ. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, C6, câu về mã trong `ket-qua.md` | Câu “ghi mã của bản được duyệt” chỉ mô tả trường hợp Minh duyệt. Mẫu đã đổi nhãn thành “Bản Minh xem”, nhưng bếp trưởng đọc C6 khi Minh trả lại vẫn có thể để trống mã, khiến người đọc sau đó khó xác định Minh đã trả lại bản nào. | `tieu-chuan/ngon-ngu.md` A3.2, B3. `mau/ket-qua.md` ghi mã cùng một trong hai kết luận “Duyệt” hoặc “Trả lại”. | Viết “Ghi mã bản Minh đã xem và quyết định Duyệt hay Trả lại vào `ket-qua.md`.” |
| Nên sửa | `quy-trinh/ra-de.md`, bước 8, và `quy-trinh/bang-diem-ai.md`, mục “Chất lượng đề” | “Sau khi Minh duyệt” dễ được hiểu là chỉ ghi bảng khi Minh chấp thuận. Bước 8 lại hỏi Minh có trả lại vì hiểu sai mục tiêu không. Người điền có thể bỏ qua đúng những việc cho thấy đề hỏi sai. | `tieu-chuan/ngon-ngu.md` A3.2, B3. Bảng có cột “Minh trả lại vì hiểu sai mục tiêu”. | Dùng “Sau khi Minh quyết định duyệt hay trả lại” ở cả hai chỗ. Giữ điều kiện chỉ lấy việc đã được duyệt làm đề mẫu. |

## Điểm đáng giữ

Phần mở đầu nói rõ Minh đang quyết có cho thử với đúng một tài liệu vận hành kế tiếp và đặt giới hạn chi phí ngay cạnh con số. Bảng ở phần F giúp bếp trưởng tra điều kiện theo từng lệnh. Nhãn “Bản Minh xem” trong mẫu kết quả xác định được bản Minh đã quyết định, kể cả khi trả lại.