<!-- Bản được chấm: ban-gop-4 · mã 6ece7992-2652e1f7 · lớp 4 · lượt 3 · codex -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã 6ece7992-2652e1f7 · **Lượt:** 3

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 4 Nhất quán

## Kết luận

**Sửa rồi dùng.** Quy trình và mẫu tổng hợp cần thống nhất cách đóng lại lớp đã hết lượt khi phiếu mới hết Chặn nhưng vẫn thiếu điều kiện đóng.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Luật bếp trưởng dặn chạy thêm lượt sau lượt 5 | Dẫn về C5 và dùng `BAN=` sau khi hết lượt | Đã đóng | Phần C của luật bếp trưởng chỉ cho chạy thêm lượt trong hạn. |
| Hết lượt, kết quả trên đúng mã cũ bị bác và chưa rõ khi nào ghi lại dòng đóng | C1 và mẫu cho ghi lại dòng đóng sau khi đã ghi hết điều còn mở theo C5 | Đóng sai | Ca lần chấm lại thứ hai vẫn còn Chặn đã có đường xử lý. Điều kiện mới còn vướng ở ca phiếu hết Chặn nhưng chưa có hãng kết luận “Dùng được”. |
| Bản còn lỗi giao diện nghiêm trọng có thể được giao dùng | C6 và mẫu kết quả bổ sung trường hợp trình bày khiến người đọc hiểu sai | Đã đóng | Ca nhầm số kế hoạch với số thực tế phải sửa, chấm lại và trình lại trước khi giao dùng. |
| Bốn chỗ ghi nguồn bản gộp theo các cách khác nhau | Thống nhất ghi từng bản làm được dùng, phần lấy và mã bản gộp đầu tiên | Đã đóng | Phần B, phần H, luật bếp trưởng và mẫu tổng hợp khớp nhau về nguồn phải ghi. |
| Ví dụ phần F bỏ qua lớp 3 đến 5 | Nêu lớp 3 hoặc dòng miễn, rồi lớp 4 và 5 trước `lap-cuoi` | Đã đóng | Ví dụ giữ đúng thứ tự của tầng Nội dung. |
| Lớp 0 có hai tên | Đổi nhãn sơ đồ thành “Lớp 0 · Đề” | Đã đóng | Tên khớp sơ đồ, bảng lớp và luật ra đề. |
| Mẫu tổng hợp chưa phân biệt nguồn bản chấm bù với nguồn bản làm | Ghi rõ bản chấm bù dùng dòng `chấm bù` và dòng `bản gộp đầu tiên` | Đã đóng | Hai dòng cần ghi khớp phần B của quy trình. |
| Mẫu tổng hợp thiếu dòng lượt xác nhận | Thêm dòng `lượt xác nhận` và nêu lượt này tính là tới hạn | Đã đóng | Mẫu đã cho ghi điều còn mở theo số của lượt xác nhận, đúng C5 và mục 7 của đề. |

## Căn cứ đã kiểm và bằng chứng

- Đã đọc `tieu-chuan/nhat-quan.md` và ba tài liệu gốc ở mục 8 của đề gồm `AGENTS.md`, `tieu-chuan/ui-ux.md` và `tieu-chuan/ngon-ngu.md`.
- Đối chiếu quyết định ngày 19/12/2026 ở mục 4 và 7 của đề với C1, C3, C5, phần F và `mau/tong-hop.md`. Trần 5 lượt và ngoại lệ chuyển tiếp đã khớp. Cách ghi điều còn mở sau lần chấm lại vẫn lệch giữa quy trình và mẫu.
- Đối chiếu C6 và `mau/ket-qua.md` với phần B của chuẩn UI/UX trên văn bản. Lượt này chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C3, C5 và `mau/tong-hop.md`, đoạn đóng lớp tới hạn | Sau lượt 5, bếp trưởng phát hiện một phiếu đã dùng sai bằng chứng và mở lại lớp. Lần chấm lại thứ nhất còn Chặn. Lần thứ hai hết Chặn nhưng các hãng đều kết luận “Sửa rồi dùng”. Mẫu cho ghi từng điều còn thiếu rồi đóng, còn nhánh chấm lại ở C5 chỉ cho đi tiếp khi vẫn còn Chặn. C1 lại dẫn về C5 để ghi lại dòng đóng. Bếp trưởng có thể làm đúng mẫu mà vẫn thiếu căn cứ để mở lớp sau hoặc trình Minh. | Mục 4 và 7 của đề về điều kiện đóng và điểm dừng. `tieu-chuan/nhat-quan.md` A2, A4. C3 yêu cầu có hãng chấm “Dùng được”. | Quy định tại C5 cách ghi và đóng từ lần chấm lại thứ hai cho mọi điều kiện còn thiếu, gồm thiếu kết luận “Dùng được” và thiếu xác nhận của hãng nêu lỗi. Dùng cùng dạng dòng gắn mã bản ở C1 và mẫu tổng hợp. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C3 và phần F | C3 đòi mọi hãng từng nêu Chặn có phiếu ở lượt cuối, kể cả khi hãng đó đã xác nhận lỗi đóng ở lượt trước và chỗ sửa vẫn giữ nguyên. Nếu hãng hết lượt ngay trước lượt cuối, lớp có thể phải chạy đến lượt 5 và báo thiếu xác nhận dù hồ sơ đã có xác nhận còn hiệu lực. | Mục 4 của đề yêu cầu hãng nêu lỗi xác nhận từng lỗi đã sửa. `tieu-chuan/nhat-quan.md` A2, A4. | Nêu rõ cách dùng xác nhận đã có khi phần sửa và căn cứ liên quan vẫn giữ nguyên. Nếu muốn bắt hãng nộp lại phiếu ở lượt cuối trong mọi trường hợp, ghi rõ đây là điều kiện bổ sung để Minh duyệt. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B và F, đoạn bàn giao phiếu | Phần F chỉ mô tả gửi phiếu lượt liền trước. Hãng từng nêu Chặn, vắng một lượt rồi quay lại cần đúng phiếu gốc để xác nhận lỗi của mình theo C3. Tổng hợp xử lý nói đã bổ sung cách gửi phiếu gốc, còn hướng dẫn vận hành chưa ghi bước đó. | `tieu-chuan/nhat-quan.md` A4. C3 và mục tổng hợp lần chấm lại thứ hai của lớp 1 và 2. | Ghi ở phần F rằng hãng quay lại nhận cả phiếu đã nêu các lỗi còn chờ hãng đó xác nhận. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C5, đoạn “Riêng lớp 0” | Quyền cho giao làm khi đề còn Chặn nằm ngay dưới đoạn dẫn quyết định Minh chốt ngày 19/12/2026. Người đọc có thể hiểu Minh đã duyệt cả ngoại lệ này, trong khi mục 4 của đề ghi đây là lựa chọn thiết kế đang chờ Minh chốt. | Mục 4 của đề. `tieu-chuan/nhat-quan.md` A2. | Ghi ngay tại nhánh lớp 0 rằng đây là đề xuất của bếp trưởng trong bản thử, đang chờ Minh duyệt. |
| Nên sửa | `tri-thuc/van-hanh.md`, đoạn mở đầu | Câu mở đầu gán lựa chọn tập trung vào vận hành cho “Superthinking”, trong khi tri thức này phục vụ quy trình MagentX. Mục 6 của đề dùng tên SuperThinking để chỉ hệ cũ nằm ngoài phạm vi. | Mục 4 và 6 của đề. `AGENTS.md` mục 3. `tieu-chuan/nhat-quan.md` A1, A3. | Dùng “MagentX” cho chủ thể đã chọn vận hành là loại việc đầu tiên. |

## Điểm đáng giữ

- C6 và mẫu kết quả giữ quyền của Minh đối với đúng mã đã duyệt, đồng thời đặt điểm dừng trước khi giao bản có lỗi giao diện nghiêm trọng.
- Phần H lần được bản gộp đầu tiên về từng bản làm và sổ chạy. Dòng `chấm bù` giúp nhận ra hồ sơ nào chưa đủ bằng chứng chạy đúng thứ tự.