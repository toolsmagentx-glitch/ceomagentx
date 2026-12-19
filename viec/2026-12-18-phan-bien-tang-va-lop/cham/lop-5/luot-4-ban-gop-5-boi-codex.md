<!-- Bản được chấm: ban-gop-5 · mã 8c547303-9234f3fe · lớp 5 · lượt 4 · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 8c547303-9234f3fe · **Lượt:** 4

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Đưa bước gọi thử CLI qua cổng dữ liệu trước khi chạy việc thử kế tiếp.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn · Phạm vi Minh cho phép gửi chưa nêu nhóm tài liệu và hãng nhận | Yêu cầu lời Minh cho từng cặp hãng và nhóm tài liệu, kể cả hãng dự phòng | Đã đóng | Phần A và `mau/tong-hop.md` ghi đúng cặp được phép. Phần A yêu cầu dừng khi lời Minh chỉ xác nhận vai trò hoặc số lượt. |
| Chặn · Ngoại lệ công khai chưa gắn với đúng phiên bản thực gửi | Yêu cầu nội dung trùng từng chữ với bản công khai, ghi commit và so lại trước mỗi lần gửi | Chưa đóng | Quy tắc đã sửa. Hai dòng phạm vi gửi trong hồ sơ vẫn thiếu commit. Tổng hợp lượt 3 cũng đính chính rằng một số lượt đầu gửi trước khi đẩy lên repo. Phần còn thiếu là dấu vết của các lượt đã chạy, xếp lại mức Nên sửa. |
| Nên sửa · Tiến trình có thể đọc ngoài bản sao | Yêu cầu máy hoặc tài khoản máy riêng, bỏ lựa chọn chỉ dùng thư mục sạch trên máy có dữ liệu khác | Chưa đóng | Điều kiện mới giảm nguy cơ lộ dữ liệu thật. Phần F vẫn dựa vào giả định tiến trình tự giới hạn vùng đọc và chưa giới hạn vùng ghi. |
| Nên sửa · Mẫu bàn giao dặn đặt mật khẩu trong tệp tạo dữ liệu | Cho tệp tạo dữ liệu đọc mật khẩu từ biến môi trường hoặc tệp trong `.gitignore` | Đã đóng | `mau/ban-giao.md` chỉ ghi cách xin tài khoản thử. |
| Chặn · Thiếu điểm Minh duyệt trước khi đăng nguồn hoặc đề mẫu nội bộ lên repo công khai | Giữ điểm duyệt đúng bản trước khi commit và push | Đã đóng | Phần A, `AGENTS.md` mục 4 và `mau/tong-hop.md` vẫn quy định điểm duyệt và cách ghi lời duyệt kèm mã tệp. |

## Căn cứ đã kiểm và bằng chứng

- Đã đối chiếu sáu câu ở phần A và mức lỗi ở phần B của `tieu-chuan/an-toan.md`, mục 4–5 của `AGENTS.md` và mục 6 của đề. Đã lần theo các bước gửi lần đầu, bù phiếu, công khai tài liệu và giao bản sau duyệt. Trong bản gộp chưa thấy dữ liệu thuộc các nhóm bị cấm nêu trong đề.
- Kết luận dựa trên bản gộp và bản tổng hợp kèm theo. Chưa đối chiếu các lần gửi với commit công khai, chưa chạy CLI và chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A và đoạn gọi thử CLI ở phần F | Phần F hướng dẫn đứng ở thư mục repo và gọi thử từng CLI trước khi mở việc. Bước thử chưa có điều kiện về vùng làm việc hay dữ liệu CLI được đọc. Khi chuẩn bị việc thử ERP, repo có thể đang chứa bản nháp SOP chưa được phép gửi. Nếu CLI nạp chỉ dẫn hoặc ngữ cảnh từ thư mục làm việc, hãng nhận có thể nhận nội dung đó ngay trong lần thử câu `ok`, trước khi bếp trưởng kiểm phạm vi gửi. | `tieu-chuan/an-toan.md` A2, A4 và B. Phần A yêu cầu qua cổng dữ liệu trước lần gọi đầu tiên. | Kiểm trạng thái CLI trong môi trường thử riêng, chỉ cho đọc bộ tệp đã kiểm. Đưa mọi lần gọi có thể đọc ngữ cảnh của repo qua cổng dữ liệu và kiểm phạm vi của hãng nhận trước khi gọi. |
| Nên sửa | Hai dòng `Phạm vi gửi` và phần xử lý lượt 3 trong `tong-hop.md` của việc này | Dòng của Claude và Codex dựa vào việc đã công khai nhưng thiếu commit. Phần xử lý lượt 3 ghi một số lượt đầu gửi cho ChatGPT trước khi đẩy lên repo. Hồ sơ hiện chưa đủ để xác nhận nội dung thực gửi của từng lượt thuộc phạm vi được phép tại thời điểm gửi. | `tieu-chuan/an-toan.md` A3, A4 và B. Phần A của bản 5.27 yêu cầu ghi commit khi dùng ngoại lệ công khai. | Bổ sung commit và bộ tệp tương ứng theo lượt khi còn bằng chứng, kể cả lượt bù. Với lượt gửi trước khi công khai, ghi căn cứ cho phép tại thời điểm gửi hoặc ghi rõ chưa xác nhận được. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn về bản sao tạm | Máy hoặc tài khoản riêng giảm nguy cơ lộ dữ liệu, nhưng quy trình chưa giới hạn quyền đọc và ghi của tiến trình. Trong một lượt bình thường, tiến trình vẫn có thể mở tệp ngoài bộ đã kiểm hoặc ghi đè hồ sơ của việc nếu tài khoản chạy lệnh có quyền. | `tieu-chuan/an-toan.md` A2 và B, `AGENTS.md` mục 5. | Trước khi thử, kiểm bằng tệp giả rằng tiến trình chỉ đọc được bộ tệp đã qua cổng dữ liệu và chỉ ghi được vào vùng kết quả của lượt. |

## Điểm đáng giữ

- Phạm vi gửi gắn với từng cặp hãng và nhóm tài liệu, kể cả hãng dự phòng. Ngoại lệ công khai gắn với đúng nội dung đã đẩy lên.
- Điểm duyệt công khai áp cả cho đề mẫu và hồ sơ trong `viec/`, kèm mã tệp và lời Minh.
- Luật C6 buộc sửa, chấm lại và trình lại trước khi giao dùng bản còn Chặn ở lớp An toàn. Bản sửa sau duyệt phải trình Minh theo mã mới.