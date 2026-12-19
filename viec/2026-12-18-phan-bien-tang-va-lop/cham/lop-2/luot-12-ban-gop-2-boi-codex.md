<!-- Bản được chấm: ban-gop-2 · mã aa8d8619-19c35252 · lớp 2 · lượt 12 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã aa8d8619-19c35252 · **Lượt:** 12

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Cần khóa kết quả lớp 1 ngay khi bằng chứng nghiệm thu mất hiệu lực và quy định cách lập `ban-cuoi.md` khi hai lớp Hình thức đều không yêu cầu sửa.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Lớp 4 tìm `ban-gop-3.md` khi lớp 3 được miễn | Quy định lớp 4 nhận `ban-gop-2.md`. | Đã đóng | `quy-trinh/bep-truong.md` phần C chỉ rõ bản bàn giao trong nhánh miễn. |
| Sau khi làm lại, bản gộp nhiều nguồn có thể lấy nhầm bản lưu cũ và chỉ bị phát hiện ở phần H | Đối chiếu từng bản làm theo mã trong sổ trước lượt 2 lớp 1. | Đã đóng | Phần C của luật bếp trưởng yêu cầu so cả phần lấy làm khung và các phần ghép trước khi gửi bản gộp đi chấm. |
| Thay hoặc rút bằng chứng đã dùng để kết luận Đạt sau khi lớp 1 đóng | C1 yêu cầu chấm lại lớp 1 và miễn chấm lại nếu chỉ thêm ghi chép xử lý. | Chưa đóng | C1 đã chỉ rõ lúc phải chấm lại. C2–C3 và C6 chưa khóa kết quả cũ trong thời gian chờ phiếu mới trên cùng mã bản và mã đề. |
| Nhánh một bản làm có hai chỉ dẫn về đầu vào lượt 1 lớp 1 | Tách nhánh một bản và nhánh nhiều bản trong luật bếp trưởng. | Đã đóng | Phần C yêu cầu chép và ghi nguồn trước lượt 1 nếu chỉ có một bản làm, khớp với phần B của quy trình. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu ở phần A và cách phân mức ở phần B của `tieu-chuan/logic.md` với đề mục 4, 5, 7, các phần B, C, F, H của quy trình và phần C của luật bếp trưởng. Lần theo nhánh miễn lớp 3, hai nhánh lập bản gộp, trường hợp thay bằng chứng nghiệm thu và trường hợp hai lớp Hình thức đều chấm sạch.
- Bản được chấm là bản gộp trong đề gửi. Kết quả thử lệnh được dẫn theo tổng hợp của bếp trưởng. Thư mục được cấp thiếu `ket-qua-bai-thu.txt` để đối chiếu mã lệnh với kết quả chạy. Lượt này chưa chạy bài thử và chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1–C3, C6 và F | Trước khi trình, bếp trưởng phát hiện kết quả bài thử đã dùng để nghiệm thu thuộc bản lệnh cũ và rút kết quả đó. C1 yêu cầu chấm lại, nhưng mã bản và mã đề giữ nguyên. C3 và C6 vẫn có thể dựa vào dòng đóng cũ trong lúc chưa có phiếu mới. Khi đó bản có thể được trình dù một tiêu chí nghiệm thu đã mất bằng chứng. | Logic A.1 và A.8. Đề mục 7 yêu cầu kết quả bài thử khớp với mã các lệnh đang giao. | Ghi việc mất hiệu lực của bằng chứng vào sổ ngay khi phát hiện. Quy định các cổng mở lớp và `kiem` từ chối dùng kết quả lớp 1 cũ cho đến khi phiếu chấm lại xác nhận tiêu chí bị ảnh hưởng trên bộ bằng chứng hiện tại. Thử ca chỉ thay hoặc rút bằng chứng, giữ nguyên mã bản và mã đề. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` A, C6 và F · `quy-trinh/bep-truong.md` phần C | Lượt đầu lớp 6 và 7 nhận bản từ tầng Nội dung. Hướng dẫn chỉ nói sửa vào `ban-cuoi.md`. Khi cả hai lớp đã đủ lượt và không yêu cầu sửa, bếp trưởng đi đến `kiem` mà chưa có bước bắt buộc lập `ban-cuoi.md`. Lệnh thiếu tệp để kiểm tra ngay trên một nhánh hoàn tất bình thường. | Logic A.2 và A.8. C6 cần mã của `ban-cuoi.md`, còn phần B cho phép đóng lớp trên bản vừa chấm khi không sửa thêm. | Giao bếp trưởng lập `ban-cuoi.md` từ bản Nội dung đã đủ kết quả trước lượt đầu lớp 6 và 7. Dùng cùng bản đó để chụp ảnh, chấm hai lớp và chạy `kiem` nếu nội dung giữ nguyên. Đồng bộ ví dụ ở F và kiểm một ca cả hai lớp chấm sạch. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1–C2 · ngoại lệ mã lớp 0 | Lý do bỏ quy trình khỏi mã lớp 0 chỉ xét đề có đúng lời Minh. Lớp 0 còn kết luận đề đã đủ để giao làm theo luật chấm. Nếu luật đổi cách xử lý một lỗi thiếu dữ kiện quyết định từ Nên sửa thành Chặn, kết quả cũ có thể vẫn được dùng để giao làm dù căn cứ đóng lớp đã đổi. | Logic A.1 và A.2. Phần B đặt cả câu hỏi về khả năng giao làm, phần D quyết định lỗi nào cản đóng lớp. | Gắn phần luật quyết định hiệu lực phiếu và điều kiện đóng lớp 0 vào mã lớp 0, hoặc ghi rõ cách xét lại kết quả cũ khi một thay đổi ở hai phần này ảnh hưởng đến quyết định giao làm. |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` · dòng phiên bản và Nhật ký | Bản có sửa quy tắc sau lượt 11, nhưng vẫn mang phiên bản 5.9 và Nhật ký chỉ ghi đến lượt 10 lớp Logic. Người đọc dùng số phiên bản sẽ khó phân biệt hai bản. | Quy tắc cập nhật ở đầu chính tài liệu. | Tăng số phiên bản và ghi các thay đổi sau lượt 11 vào Nhật ký ngày 18/12/2026. |

## Điểm đáng giữ

- Luật bếp trưởng đưa bước đối chiếu nguồn bản gộp lên trước lượt 2 lớp 1, khi còn có thể sửa nhầm nguồn trước khi chấm.
- Nhánh miễn lớp 3 chỉ rõ bản lớp 4 nhận. Hai nhánh một bản làm và nhiều bản làm cũng đã có thứ tự riêng.
- Phần H yêu cầu lần từ bản làm qua bản gộp tới bản qua `kiem`, kèm xác nhận của Minh về việc tài liệu đã được dùng vào đâu.