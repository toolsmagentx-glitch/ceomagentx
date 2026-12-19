<!-- Bản được chấm: ban-gop-5 · mã 940fa617-ad88a055 · lớp 5 · lượt 5 · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 940fa617-ad88a055 · **Lượt:** 5

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Kiểm điều kiện cách ly trước khi gọi CLI thật và làm rõ điểm dừng khi lỗi Chặn an toàn chưa được xác nhận đã hết.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn · Phạm vi Minh cho phép gửi chưa nêu nhóm tài liệu và hãng nhận | Yêu cầu lời Minh cho từng cặp hãng và nhóm tài liệu, kể cả hãng dự phòng | Đã đóng | Phần A và `mau/tong-hop.md` giữ yêu cầu theo từng cặp. Phần A yêu cầu dừng khi lời Minh chỉ nói về vai trò hoặc số lượt. |
| Chặn · Ngoại lệ công khai chưa gắn với đúng phiên bản thực gửi, còn Nên sửa ở lượt 4 | Cho sổ chạy ghi commit lúc gửi và liệt kê các lượt đầu gửi trước khi đẩy lên | Chưa đóng | Quy tắc cho lượt mới đã rõ. Hai dòng phạm vi gửi của việc này vẫn thiếu commit và ghi mọi lượt đều đã đẩy lên. Phần xử lý lượt 4 ghi ngược lại cho các lượt đầu. Lời Minh được trích chỉ nhắc Mun. |
| Nên sửa · Tiến trình có thể đọc ngoài bản sao | Thêm phép thử đọc và sửa tệp giả ngoài thư mục rỗng | Chưa đóng | Phép thử giúp phát hiện quyền rộng. Phần F vẫn cho chạy khi phép thử thành công nếu máy không có dữ liệu nhạy cảm thật. Quyền đối với bản nháp chưa được phép gửi và hồ sơ của việc vẫn chưa được giới hạn. |
| Nên sửa · Mẫu bàn giao dặn đặt mật khẩu trong tệp tạo dữ liệu | Cho tệp tạo dữ liệu đọc mật khẩu từ biến môi trường hoặc tệp trong `.gitignore` | Đã đóng | Mẫu chỉ ghi cách xin tài khoản thử. |
| Chặn · Thiếu điểm Minh duyệt trước khi đăng nguồn hoặc đề mẫu nội bộ lên repo công khai | Yêu cầu Minh duyệt đúng bản trước khi commit và push | Đã đóng | Phần A, `AGENTS.md` mục 4 và `mau/tong-hop.md` giữ điểm duyệt, mã tệp và lời Minh. |
| Chặn · Gọi thử CLI trong repo trước khi qua cổng dữ liệu | Chuyển sang thư mục rỗng, chỉ gọi hãng đã được phép và thêm phép thử truy cập tệp bên ngoài | Đóng sai | Đã bỏ cách gọi trực tiếp từ repo. Bước mới dùng chính CLI thật để thử quyền trước khi xác nhận môi trường đủ điều kiện. Cho phép gọi một hãng chưa xác định được dữ liệu mà lần gọi có thể đọc và gửi. |

## Căn cứ đã kiểm và bằng chứng

- Đã đối chiếu sáu câu ở phần A và các mức lỗi ở phần B của `tieu-chuan/an-toan.md`, mục 4–5 của `AGENTS.md` và mục 6 của đề. Đã lần theo bước thử CLI, gửi tài liệu, bù phiếu, công khai và giao dùng. Chưa thấy dữ liệu thuộc các nhóm bị cấm trong bản gộp.
- Đã đối chiếu hai dòng phạm vi gửi với phần xử lý lượt 3 và lượt 4 trong hồ sơ kèm theo. Chưa đối chiếu nội dung thực gửi với commit, chưa chạy CLI và chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn gọi thử CLI | Phần F cho gọi CLI thật rồi mới dùng tệp giả để biết tiến trình có đọc được ngoài thư mục rỗng hay không. Khi chuẩn bị việc thử ERP trên máy chưa kiểm, CLI có thể nạp chỉ dẫn hoặc ngữ cảnh từ cấu hình của tài khoản. Nếu ngữ cảnh chứa bản nháp chưa được phép gửi, nội dung có thể tới hãng ngay trong lần gọi `ok`, trước khi bếp trưởng phát hiện quyền đọc rộng. | `tieu-chuan/an-toan.md` A2, A4 và B. Phần A của quy trình yêu cầu kiểm phạm vi gửi và qua cổng dữ liệu trước lần gọi đầu tiên. | Xác nhận môi trường thử chỉ cho CLI đọc dữ liệu đã kiểm trước khi gọi hãng thật. Kiểm quyền bằng tệp giả tại chỗ, rồi mới gọi thử hãng trong phạm vi đã ghi. Chưa xác nhận được thì dừng trước lần gọi. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C5–C6 và `mau/ket-qua.md` mục Điều còn mở lúc trình | C5 ghi riêng trường hợp hãng nêu Chặn chưa xác nhận. C6 và mẫu kết quả chỉ cấm giao dùng khi bản còn lỗi Chặn. Đến lượt 5, hãng nêu lỗi về phạm vi gửi có thể hết lượt, còn hãng thay không nêu Chặn. Hồ sơ khi đó chỉ ghi thiếu xác nhận. Bếp trưởng có thể giao dùng dù chưa kiểm được chỗ sửa đã ngăn gửi tài liệu ngoài phạm vi Minh cho phép. | `tieu-chuan/an-toan.md` A2, A4 và B. C3 yêu cầu hãng nêu Chặn xác nhận từng lỗi trên đúng bản. | Ghi rõ ở C6 và mẫu kết quả rằng Chặn an toàn chưa được xác nhận đã hết vẫn chặn giao dùng. Gắn điều còn mở với lỗi gốc, rồi chấm lại và trình lại trên đúng mã trước khi giao. |
| Nên sửa | `tong-hop.md` của việc này, hai dòng Phạm vi gửi và phần xử lý lượt 4 lớp 5 | Hai dòng đầu vẫn ghi mọi lượt đều đẩy lên trước khi gọi và thiếu commit. Phần xử lý lượt 4 ghi một số lượt đầu gửi cho cả ChatGPT và Claude trước khi đẩy. Lời Minh được trích chỉ nhắc Mun, nên hồ sơ chưa đủ để xác nhận phạm vi gửi cho Claude ở các lượt đó. Commit của repo lúc gửi cũng chưa tự chứng minh bộ tệp thực gửi trùng bản công khai. | `tieu-chuan/an-toan.md` A3, A4 và B. Phần A yêu cầu đúng nội dung đã công khai hoặc lời Minh cho đúng cặp hãng và nhóm tài liệu. | Sửa hai dòng đầu cho khớp hồ sơ. Với lượt dùng ngoại lệ công khai, ghi commit và bộ tệp tương ứng nếu còn bằng chứng. Với lượt gửi trước khi đẩy, ghi căn cứ theo từng hãng hoặc ghi rõ chưa xác nhận được. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn bản sao tạm và phép thử quyền | Máy riêng giúp giảm nguy cơ lộ dữ liệu thật, nhưng máy vẫn có thể chứa bản nháp và hồ sơ của việc đang chạy. Phép thử ở thư mục rỗng chưa xác nhận quyền của tiến trình trong lượt chấm. Tiến trình có thể đọc tệp ngoài bộ đã kiểm hoặc ghi đè phiếu và sổ chạy nếu tài khoản có quyền. | `tieu-chuan/an-toan.md` A2, A3 và B. `AGENTS.md` mục 5 giới hạn vùng đọc và sửa. | Kiểm trên cấu hình dùng để chấm. Giới hạn quyền đọc vào bộ tệp đã qua cổng dữ liệu và quyền ghi vào vùng kết quả của lượt. Tách quyền ghi phiếu đã lưu và sổ chạy khỏi tiến trình AI. |

## Điểm đáng giữ

- Phạm vi gửi gắn với từng cặp hãng và nhóm tài liệu, kể cả hãng dự phòng. Ngoại lệ công khai gắn với nội dung đã đẩy lên.
- Điểm duyệt công khai áp cả cho đề mẫu và hồ sơ trong `viec/`, kèm mã tệp và lời Minh.
- C6 yêu cầu trình Minh duyệt mã mới trước khi dùng bất kỳ bản sửa nào sau duyệt.