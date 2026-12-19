<!-- Bản được chấm: ban-gop-5 · mã 2e47688a-e1459ce8 · lớp 5 · lượt lai · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 2e47688a-e1459ce8 · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Phần F còn cho phép gọi AI từ tài khoản đọc được tài liệu ngoài phạm vi Minh duyệt, và phần A chưa nói rõ phải duyệt lại trước khi công khai phần nội bộ mới thêm vào file đã đăng.

## Lỗi lượt trước

Phiếu lượt trước và `tong-hop.md` của việc không có trong hồ sơ được cung cấp. Bảng dưới đối chiếu các sửa đổi được ghi trong Nhật ký với bản hiện tại.

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Quyền đọc ngoài bản sao tạm, Nhật ký 5.28–5.30 | Kiểm máy trước khi gọi AI và đặt hai điều kiện chạy ở phần F | Đóng sai | Nhánh chỉ dùng nội dung công khai vẫn cho phép dùng tài khoản đọc được tài liệu chưa được phép gửi. |
| Thiếu phạm vi gửi theo hãng, Nhật ký 5.25–5.27 | Phần A yêu cầu Minh cho phép theo cặp hãng và nhóm tài liệu, kể cả hãng dự phòng | Đã đóng | Phần A yêu cầu so lại trước mỗi lần gửi, kể cả khi bù phiếu. |
| Thiếu duyệt đúng bản trước khi công khai tài liệu nội bộ, Nhật ký 5.26 | Phần A yêu cầu Minh duyệt theo mã bản trước khi commit và push | Chưa đóng | Cần ghi rõ quy tắc cũng áp dụng khi file đã công khai có thêm phần nội bộ. |
| Lỗi an toàn đã sửa nhưng hãng nêu lỗi chưa xác nhận, Nhật ký 5.29 | Luật C6 và `mau/ket-qua.md` chặn giao dùng | Đã đóng | Phải chấm lại và trình lại trước khi giao dùng. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu `tieu-chuan/an-toan.md` phần A và B với `AGENTS.md` mục 4, đề bài mục 6, các phần A, C5, C6, F, H của quy trình, `mau/tong-hop.md` và `mau/ban-giao.md`.
- Bản gộp quy định che dữ liệu trước khi gửi và dùng dữ liệu giả khi thử phần mềm. Phần F có cách thay hãng khi hết lượt và dừng khi thiếu hãng đủ điều kiện. Phần A có lời duyệt theo hãng và phần F có sổ chạy, nhưng dấu vết hiện chưa chỉ rõ phiên bản thực tế của từng tệp đã gửi.
- Kết quả dựa trên văn bản thiết kế. Chưa chạy CLI, xem bản hiển thị hoặc kiểm chứng cấu hình máy.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn về bản sao tạm và bước gọi thử | Bếp trưởng có thể chọn một đề toàn nội dung công khai rồi gọi CLI trên tài khoản vẫn đọc được bản nháp nội bộ chưa được Minh cho gửi. Nếu CLI tự nạp bản ghi nhớ chứa trích đoạn từ bản nháp, hãng có thể nhận nội dung đó ngay ở lần gọi thử. | `tieu-chuan/an-toan.md` A1, A2, A4 và B. Phần F thừa nhận bản sao tạm chưa giới hạn được quyền đọc. | Áp điều kiện từ lần gọi thử đầu tiên. Khi chưa giới hạn được quyền đọc, chỉ dùng tài khoản mà mọi tài liệu và file ghi nhớ CLI có thể đọc đều đã công khai đúng bản hoặc được Minh cho phép gửi cho từng hãng sẽ gọi. Chưa xác minh được thì dừng trước khi gọi. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A, đoạn **Đưa lên repo công khai**, và `AGENTS.md` mục 4 | Sau khi một SOP đã được đăng, bếp trưởng có thể hiểu cụm “chưa từng công khai” là chỉ xét file mới. Khi bổ sung một bước vận hành nội bộ vào SOP đó, bếp trưởng có thể commit và push phần mới mà chưa xin Minh duyệt đúng bản sửa. | `tieu-chuan/an-toan.md` A4 và B. Phần A đã phân biệt đúng từng chữ công khai với phần sửa khi gửi cho AI, nhưng đoạn về repo chưa nói rõ trường hợp cập nhật file đã đăng. | Áp quy tắc theo nội dung của bản định đăng. Trước khi commit và push, đối chiếu với bản đã công khai. Nếu có phần nội bộ chưa công khai, yêu cầu Minh duyệt mã của đúng bản định đăng. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần A, dòng ghi sổ khi gửi, và phần C1 | Khi gửi tệp đang sửa, ảnh hoặc phiếu phát sinh, mã commit và nhãn “đang sửa” không đủ để truy lại hãng đã nhận phiên bản nào của từng tệp. Khi cần rà một lượt gửi, bếp trưởng khó đối chiếu nội dung đã gửi với phạm vi Minh cho phép. | `tieu-chuan/an-toan.md` A3 và B. Phần C1 dùng bản chụp chung cho cả lượt, nhưng một số hồ sơ gửi kèm nằm ngoài mã đề. | Ghi hãng, giờ, tên và mã nội dung của từng tệp từ đúng bản chụp dùng để gửi, cùng dòng phạm vi gửi áp dụng. |

## Điểm đáng giữ

- Cổng dữ liệu áp dụng từ trước lần gọi đầu tiên và kiểm lại hồ sơ, phiếu chấm, ảnh phát sinh giữa các lượt.
- Khi bù phiếu, bếp trưởng vẫn phải so bộ tài liệu của lượt với phạm vi Minh cho phép theo từng hãng.
- Luật C6 giữ điểm dừng trước khi giao dùng nếu lớp 5 còn lỗi Chặn hoặc hãng nêu lỗi chưa xác nhận đã hết.