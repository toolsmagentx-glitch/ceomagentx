<!-- Bản được chấm: ban-gop-2 · mã 7f4409f5-1a550697 · lớp 2 · lượt 14 · codex -->
<!-- Bản được chấm: ban-gop-2 · mã 7f4409f5-1a550697 · lớp 2 · lượt 14 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 7f4409f5-1a550697 · **Lượt:** 14

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Khi một lớp đóng lại trên cùng mã, kết quả `Giữ` dựa trên lần đóng đã bị bác phải hết hiệu lực.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Lớp 4 tìm `ban-gop-3.md` khi lớp 3 được miễn | Chỉ rõ lớp 4 nhận `ban-gop-2.md`. | Đã đóng | Phần C của luật bếp trưởng giữ đúng nhánh bàn giao. |
| Sau khi làm lại, bản gộp nhiều nguồn có thể lấy nhầm bản lưu cũ | Đối chiếu từng bản làm theo mã trong sổ trước lượt 2 lớp 1. | Đã đóng | Phần C yêu cầu so cả khung và các phần đã ghép. |
| Nhánh một bản làm có hai chỉ dẫn về đầu vào lượt 1 lớp 1 | Tách nhánh một bản và nhiều bản. | Đã đóng | Phần B của quy trình và phần C của luật bếp trưởng đều đặt bước chép bản duy nhất và ghi nguồn trước lượt 1. |
| Rút bằng chứng đã dùng để kết luận Đạt mà lớp 1 vẫn được coi là đã đóng | Thêm dòng `mở lại` để ngưng dùng kết quả cũ ngay khi phát hiện bằng chứng sai. | Đã đóng | C1 khóa các bước phụ thuộc trong lúc chờ chấm lại. Bảng dưới ghi lỗi mới về hiệu lực của phiếu `Giữ` sau khi đóng lại. |
| Hai lớp Hình thức đều chấm sạch thì có thể thiếu `ban-cuoi.md` lúc chạy `kiem` | Tách bước lập bản cuối thành lệnh `lap-cuoi`. | Đã đóng | Phần A, B, F và luật bếp trưởng C thống nhất thứ tự lập bản, chụp ảnh, rồi gọi chấm. |
| Mã lớp 0 bỏ sót căn cứ quyết định đề đủ điều kiện giao làm | Dùng dòng `mở lại` khi dòng lớp 0 hoặc luật D đổi. | Đã đóng | C1 nêu rõ hai trường hợp này và ngưng dùng lần đóng cũ trước khi giao làm, kể cả khi mã lớp 0 giữ nguyên. |
| Phiên bản và Nhật ký chưa phản ánh lần sửa | Tăng quy trình lên 5.11 và luật bếp trưởng lên 2.7, ghi Nhật ký. | Đã đóng | Hai file đều ghi lần sửa ngày 18/12/2026. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu kiểm trong `tieu-chuan/logic.md` với đề mục 7, quy trình A–C, F, H và hai mẫu `mau/phieu-cham.md`, `mau/tong-hop.md`. Lần theo thứ tự lập bản cuối, chụp ảnh và chấm, rồi kiểm tình huống bác bằng chứng sau khi đã có phiếu `Giữ` cho bản sau.
- Kết luận dựa trên văn bản `ban-gop-2`. Bếp trưởng báo có ca thử cho `lap-cuoi` và `mở lại`. Thư mục hiện tại thiếu `ket-qua-bai-thu.txt` để xác nhận kết quả. Lượt này chưa chạy bài thử hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1–C3, C6 và `mau/tong-hop.md` | Lớp 1 đóng trên bản A, sau đó một phiếu `Giữ` chuyển kết quả sang bản cuối B. Khi rà hồ sơ trước lúc trình, bếp trưởng phát hiện bằng chứng dùng để kết luận Đạt trên A sai và mở lại lớp 1. Nếu lớp 1 chấm lại A với bằng chứng thay thế và đóng trên cùng mã, quy trình mới chỉ xác nhận A. C1 khóa trong lúc lớp mở, nhưng chưa quy định hủy phiếu `Giữ` đã cấp cho B từ lần đóng bị bác. Vì mã A vẫn trùng, `kiem` có thể nhận lại phiếu cũ cho B dù chưa ai xác nhận kết quả mới áp dụng được cho B. | Logic A.1 và A.8. C2 lấy lần chấm sạch gần nhất làm gốc đối chiếu. C3 và mẫu tổng hợp dùng mã để xác nhận bản đóng, trong khi C1 cho phép mở và đóng lại khi mã giữ nguyên. | Buộc mỗi phiếu `Giữ` trỏ tới đúng lần chấm sạch làm gốc, chẳng hạn bằng số lượt và mã. Khi mở lại lớp, cho các phiếu `Giữ` dựa trên lần đóng bị bác hết hiệu lực. Thử ca đóng lại A cùng mã và xác nhận `kiem` vẫn từ chối B cho tới khi có đối chiếu mới hoặc chấm lại B. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1, C5, F và `mau/tong-hop.md` | C1 dặn ghi `mở lại` khi phát hiện bằng chứng sai mà mã giữ nguyên. F vẫn đòi dòng `mở lượt` để chạy thêm khi đã đủ lượt và bản chưa đổi. Bếp trưởng làm theo hướng dẫn `mở lại` có thể đã khóa lớp nhưng vẫn bị từ chối khi gọi chấm lại vì thiếu dòng thứ hai. | Logic A.2 và A.8. C1 nêu cách ngưng dùng kết quả. C5 và F nêu điều kiện mở lượt kế tiếp. Mẫu tổng hợp ghi hai dòng ở hai đoạn riêng. | Ghi rõ `mở lại` có đủ để mở lượt chấm lại trên cùng mã hay cần ghi thêm `mở lượt`. Đặt hướng dẫn ngay cạnh mẫu dòng `mở lại`. |

## Điểm đáng giữ

- `lap-cuoi` tạo bản để chụp trước khi mở lớp 6 và 7. Khi hai lớp chấm sạch, chính bản đã chụp được đưa qua `kiem`.
- Dòng `mở lại` cho bếp trưởng ngưng dùng kết quả ngay khi phát hiện bằng chứng sai, kể cả khi phát hiện đó không làm đổi mã.