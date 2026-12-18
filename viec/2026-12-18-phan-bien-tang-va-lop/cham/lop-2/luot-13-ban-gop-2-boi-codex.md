<!-- Bản được chấm: ban-gop-2 · mã 1b10f7de-2748ac67 · lớp 2 · lượt 13 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 1b10f7de-2748ac67 · **Lượt:** 13

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Cần khóa kết quả lớp 1 khi bằng chứng đã dùng bị bác và lập `ban-cuoi.md` trước khi chụp ảnh cho lượt đầu lớp 6.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Lớp 4 tìm `ban-gop-3.md` khi lớp 3 được miễn | Chỉ rõ lớp 4 nhận `ban-gop-2.md`. | Đã đóng | `quy-trinh/bep-truong.md` phần C giữ đúng nhánh bàn giao này. |
| Sau khi làm lại, bản gộp nhiều nguồn có thể lấy nhầm bản lưu cũ | Đối chiếu từng bản làm theo mã trong sổ trước lượt 2 lớp 1. | Đã đóng | Phần C yêu cầu so cả bản lấy làm khung và các phần đã ghép. |
| Nhánh một bản làm có hai chỉ dẫn về đầu vào lượt 1 lớp 1 | Tách nhánh một bản và nhiều bản. | Đã đóng | Phần B của quy trình và phần C của luật bếp trưởng đều yêu cầu chép bản duy nhất và ghi nguồn trước lượt 1. |
| Rút bằng chứng đã dùng để kết luận Đạt mà lớp 1 vẫn được coi là đã đóng | Đưa bằng chứng cố định, kết quả bài thử và ba file lệnh vào mã lớp 1. | Chưa đóng | Ca kết quả bài thử thuộc bản lệnh cũ đã có cách xử lý. Phiếu chấm và `tong-hop.md` vẫn nằm ngoài mã, kể cả khi chúng là bằng chứng trực tiếp cho một tiêu chí và kết luận về chúng bị bác sau khi lớp 1 đóng. |
| Hai lớp Hình thức đều chấm sạch thì có thể thiếu `ban-cuoi.md` lúc chạy `kiem` | Lệnh chép `ban-cuoi.md` khi mở lượt 1 lớp 6 và 7. | Đóng sai | Bản cuối đã có bước lập, nhưng phần B yêu cầu chụp trước lượt 1 và luật bếp trưởng yêu cầu chụp từ chính `ban-cuoi.md`. Bản sửa chưa đặt bước lập bản trước bước chụp. |
| Mã lớp 0 bỏ sót căn cứ quyết định đề đủ điều kiện giao làm | C1 yêu cầu bếp trưởng tự chạy thêm một lượt khi dòng lớp 0 hoặc luật D đổi. | Chưa đóng | C1 yêu cầu có lượt mới. C2 và F chưa nói phải ngưng dùng lần đóng cũ và đóng lại trước khi `lam` nếu mã lớp 0 giữ nguyên. |
| Phiên bản và Nhật ký chưa phản ánh lần sửa | Tăng lên 5.10 và ghi thay đổi sau lượt 11, 12. | Đã đóng | Dòng phiên bản và Nhật ký đã ghi lần sửa. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu kiểm và cách phân mức trong `tieu-chuan/logic.md` với đề mục 7, các phần A, B, C, F, H của quy trình và phần C của luật bếp trưởng. Lần theo ba tình huống: bác bằng chứng nghiệm thu sau khi lớp 1 đóng, chuẩn bị ảnh cho lượt đầu lớp 6 và đổi luật chấm lớp 0 khi mã đề giữ nguyên.
- Chấm văn bản `ban-gop-2` được gửi. Ca thử mới được dẫn theo tổng hợp của bếp trưởng. Thư mục hiện tại thiếu `ket-qua-bai-thu.txt` để đối chiếu kết quả với mã lệnh. Lượt này chưa chạy bài thử hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1–C3, C6 | Khi rà hồ sơ trước lúc trình, bếp trưởng phát hiện hai phiếu Logic đã dùng để kết luận Đạt thực ra chấm cùng một bản, nên hồ sơ chỉ còn chứng minh được hai bản khác nhau. Việc ghi đính chính vào `tong-hop.md` giữ nguyên mã lớp 1. Quy trình chưa có bước làm mất hiệu lực lần đóng cũ trong lúc chờ chấm lại, nên bản vẫn có thể được trình với tiêu chí này chưa đạt. | Logic A.1 và A.8. Đề mục 7 đòi ít nhất ba phiếu của ChatGPT trên ba bản khác nhau. C1 loại phiếu và `tong-hop.md` khỏi mã lớp 1. | Ghi rõ tiêu chí và bằng chứng bị bác. Ngưng dùng kết quả lớp 1 cho cổng mở lớp sau và `kiem` cho tới khi có kết quả chấm lại trên hồ sơ đã đính chính. Việc thêm ghi chép thông thường vẫn giữ nguyên hiệu lực. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` A, B và F · `quy-trinh/bep-truong.md` C | Ở lần đầu sang tầng Hình thức, bếp trưởng cần chụp hai ảnh từ `ban-cuoi.md` trước khi gọi chấm. Theo F, `ban-cuoi.md` được chép trong chính lần gọi mở lượt 1. Làm theo thứ tự đã viết thì thiếu bản để chụp trước khi gọi, hoặc thiếu ảnh khi lệnh nhận lượt. | Logic A.2 và A.8. Phần B yêu cầu ảnh đúng bản trước mỗi lượt lớp 6. Luật bếp trưởng C chỉ định `ban-cuoi.md` là bản dùng để chụp từ lượt đầu. | Quy định thứ tự thống nhất ở A, B, F và luật bếp trưởng C. Lập `ban-cuoi.md` từ bản Nội dung đã đóng, chụp hai khổ và ghi mã nguồn ảnh, rồi mới gọi chấm lớp 6 và 7. Kiểm một ca bắt đầu từ lúc chưa có `ban-cuoi.md` và đi tới `kiem` khi hai lớp chấm sạch. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1–C3 và F | Khi dòng lớp 0 hoặc luật D đổi cách xác định lỗi Chặn, C1 yêu cầu chạy thêm lượt nhưng chưa nói lần đóng cũ hết hiệu lực từ lúc nào. Trong lúc chờ phiếu mới, điều kiện theo mã ở F vẫn có thể coi đề đã sẵn sàng để giao làm. | Logic A.1 và A.8. Phần B giao lớp 0 kết luận đề đủ để làm. Phần D quy định lỗi nào cản đóng lớp. | Nếu giữ bước kiểm thủ công, yêu cầu bếp trưởng ngưng giao làm ngay khi căn cứ này đổi và chỉ tiếp tục sau khi lớp 0 đóng lại theo luật mới. Ghi rõ điều kiện đó tại C2 và F. |

## Điểm đáng giữ

- Mã lớp 1 đã gắn với kết quả bài thử và phiên bản lệnh. Người bù phiếu cũng nhận đúng bộ bằng chứng đã chụp khi mở lượt.
- Dùng chung `ban-cuoi.md` cho hai lớp Hình thức và cho `kiem` khi bản giữ nguyên giúp lần được từ ảnh đã chấm tới bản trình Minh.
- Nhánh nhiều bản làm đưa việc kiểm nguồn lên trước lượt 2 lớp 1, khi bếp trưởng còn có thể sửa việc lấy nhầm bản trước khi gửi chấm.