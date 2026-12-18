<!-- Bản được chấm: ban-gop-2 · mã 92817771-6be4d6e0 · lớp 2 · lượt 15 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 92817771-6be4d6e0 · **Lượt:** 15

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Quy trình còn cho phép dùng bản sửa đổi phạm vi sau duyệt mà chưa có quyết định của Minh trên bản đó.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phiếu `Giữ` cũ có thể có hiệu lực trở lại khi lớp đóng lại trên cùng mã | C1 cho phiếu `Giữ` và phiếu chấm lại dựa trên lần đóng cũ hết hiệu lực. Tổng hợp lượt 14 ghi phiếu `Giữ` được gắn với số lần mở lại của lớp. | Đã đóng | Theo C1, nếu lớp 1 đóng lại trên bản A cùng mã thì bản B vẫn cần kết quả hợp lệ mới. |
| Chưa rõ dòng `mở lại` có đủ để chạy thêm lượt trên cùng mã | C1 và mẫu tổng hợp ghi rõ chỉ cần dòng `mở lại`. | Đóng sai | Phần F vẫn ghi lệnh từ chối khi đủ lượt, bản chưa đổi và thiếu dòng `mở lượt`. Hai chỗ chỉ dẫn trái nhau cho cùng một lần chạy. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu kiểm trong `tieu-chuan/logic.md` với đề mục 1 và 7, quy trình B, C, F, H, cùng mẫu `tong-hop.md` và `ket-qua.md`. Lần theo ba tình huống dùng bình thường gồm mở lại lớp trên cùng mã, đổi căn cứ khi bản giữ nguyên và sửa phạm vi sau khi Minh duyệt.
- Kết luận dựa trên văn bản 5.12. Tổng hợp lượt 14 báo có ca thử cho hai lỗi cũ. Thư mục hiện tại thiếu `ket-qua-bai-thu.txt` để xác nhận kết quả. Lượt này chưa chạy bài thử hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C2, C6 và `mau/ket-qua.md` | Minh duyệt phạm vi ERP trên bản A. Khi chuẩn bị việc tiếp theo, bếp trưởng phát hiện thiếu một luồng và bổ sung vào bản B. C2 yêu cầu các lớp liên quan chấm lại, còn C6 và mẫu kết quả chỉ yêu cầu chấm lại trước khi dùng. Theo chỉ dẫn này, bản B có thể được dùng để giao việc dù quyết định của Minh chỉ ghi mã bản A. | Logic A.1, A.8. C6 yêu cầu Minh duyệt đúng bản. C2 nhận diện thay đổi phạm vi và bước duyệt là thay đổi cần xét lại. | Với sửa đổi làm thay đổi phạm vi, bước duyệt hoặc nội dung Minh đã quyết, chạy `kiem` trên bản sửa rồi trình Minh duyệt mã mới trước khi dùng. Ghi cùng điều kiện trong mẫu kết quả. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1, C2 và bảng C2 | C1 tạo mã mới khi căn cứ chấm đổi. Bảng C2 chỉ buộc lớp có căn cứ đổi chấm lại trong dòng sửa mục tiêu, đầu ra hoặc tiêu chí nghiệm thu. Nếu Minh bổ sung một quy tắc Logic trong `tieu-chuan/logic.md` mà đề và bản làm giữ nguyên, bảng chưa buộc lớp 2 kiểm nội dung cũ theo quy tắc mới. Phiếu `Giữ` có thể dựa vào việc bản làm giữ nguyên dù điều kiện để kết luận đạt đã đổi. | Logic A.1, A.8. C1 yêu cầu xét lại kết quả khi căn cứ đổi. C2 cho lệnh ép chấm lại theo bảng. | Bổ sung dòng riêng cho thay đổi căn cứ chấm. Khi điều kiện để kết luận đạt đổi, yêu cầu lớp liên quan chấm lại phần chịu tác động, kể cả khi bản làm giữ nguyên. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1, F và `mau/tong-hop.md` | Khi lớp đã đủ lượt và cần kiểm lại bằng chứng sai trên cùng mã, C1 và mẫu cho chạy thêm bằng dòng `mở lại`. Phần F vẫn mô tả chính lần chạy đó thuộc diện bị từ chối nếu thiếu dòng `mở lượt`. | Logic A.2. C1 và F quy định hai điều kiện khác nhau cho cùng một thao tác. | Sửa danh sách từ chối ở F để nêu rõ dòng `mở lại` đủ cho lượt chấm lại của lớp vừa mở. |

## Điểm đáng giữ

- C1 cho ngưng dùng kết quả ngay khi phát hiện phiếu hoặc bằng chứng sai, kể cả khi mã giữ nguyên. Phiếu `Giữ` dựa trên lần đóng bị bác hết hiệu lực.
- `lap-cuoi` tạo bản để chụp trước khi mở lớp 6 và 7. Khi hai lớp chấm sạch, chính bản đã được chụp và chấm đi qua `kiem`.