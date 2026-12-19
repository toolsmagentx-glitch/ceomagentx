<!-- Bản được chấm: ban-gop-5 · mã 22a5b842-4fb35150 · lớp 5 · lượt 3 · codex -->
<!-- Bản được chấm: ban-gop-5 · mã 22a5b842-4fb35150 · lớp 5 · lượt 3 · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 22a5b842-4fb35150 · **Lượt:** 3

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Cần xác nhận từng hãng được nhận nhóm tài liệu nào và kiểm đúng phiên bản thực gửi trước khi chạy việc thử kế tiếp.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn · Phạm vi Minh cho phép gửi chưa nêu nhóm tài liệu và hãng nhận | Buộc lời Minh nhắc từng hãng, thêm trích dẫn về Claude và ghi hồ sơ đã công khai | Chưa đóng | Trích dẫn bổ sung nhắc Claude giao việc xuống Mun và yêu cầu ba lần kiểm. Đoạn trích chưa xác nhận Claude được nhận nhóm tệp nào. Hồ sơ cũng chưa chỉ ra phiên bản công khai của từng tệp đã gửi. |
| Chặn · Thiếu điểm Minh duyệt trước khi đăng nguồn hoặc đề mẫu nội bộ lên repo công khai | Thêm điểm duyệt ở phần A, `AGENTS.md` mục 4 và mẫu ghi lời duyệt theo mã tệp | Đã đóng | Phần A yêu cầu Minh duyệt đúng bản trước khi commit và push. Nguồn chưa duyệt để ngoài repo, chỉ dùng bản trích đã duyệt. |
| Nên sửa · Bản sao chứa tài liệu thừa và tiến trình có thể đọc ngoài bản sao | Thu hẹp bộ tệp sao chép, thêm điều kiện chạy thử và hoãn cấu hình giới hạn quyền | Chưa đóng | Bộ tệp đã thu hẹp. Phần F vẫn cho chọn thư mục sạch dù tiến trình có thể đọc nơi khác trên cùng máy. |
| Nên sửa · Mẫu bàn giao dặn đặt mật khẩu trong tệp tạo dữ liệu | Đọc mật khẩu từ biến môi trường hoặc tệp trong `.gitignore` | Đã đóng | `mau/ban-giao.md` chỉ yêu cầu ghi cách xin tài khoản thử trong hồ sơ. |

## Căn cứ đã kiểm và bằng chứng

- Đã đối chiếu sáu câu ở phần A và mức lỗi ở phần B của `tieu-chuan/an-toan.md`, mục 4–5 của `AGENTS.md` và mục 6 của đề. Qua đọc bản gộp, chưa thấy dữ liệu thuộc các nhóm bị cấm nêu trong đề.
- Đã lần theo bước duyệt gửi, bước duyệt công khai, cách thay hãng và dấu vết trong `so-chay.txt`. Kết luận dựa trên bản gộp và hồ sơ xử lý kèm theo. Chưa xem bản hiển thị, chưa chạy lệnh và chưa đối chiếu từng tệp đã gửi với phiên bản trên repo công khai.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A, `mau/tong-hop.md` và dòng `Phạm vi gửi` của việc này | Luật mới chỉ đòi lời Minh nhắc đến từng hãng. Dòng hiện tại lấy lời Minh nói về cách Claude giao Mun làm căn cứ cho Claude nhận cả nhóm tệp được liệt kê. Khi chạy thử tài liệu ERP, một lời phân vai tương tự có thể được dùng để gửi hồ sơ nội bộ cho hãng chưa được Minh cho nhận hồ sơ đó. Tài liệu đã gửi không thu hồi được. | `tieu-chuan/an-toan.md` A2, A4 và B. Phần A của quy trình yêu cầu Minh cho phép cả nhóm tài liệu lẫn hãng nhận. | Ghi lời Minh xác nhận mối ghép giữa từng hãng và nhóm tài liệu hãng đó được nhận, kể cả hãng dự phòng. Dừng trước khi gửi nếu căn cứ chỉ xác nhận vai trò hoặc số lượt. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A, đoạn **Phạm vi gửi**, và phần F, đoạn về bản sao tạm | Ngoại lệ cho tệp công khai chưa gắn với đúng phiên bản thực gửi. Khi bếp trưởng thêm bước phê duyệt nội bộ vào một SOP đã công khai rồi chạy lượt tiếp theo, đường dẫn vẫn là đường dẫn cũ. Bản đang sửa có thể được coi là công khai và gửi cho hãng chưa được phép nhận phần mới. | `tieu-chuan/an-toan.md` phần mở đầu, A4 và B. Cổng dữ liệu áp cả cho tệp đang sửa trên máy. Phần A của quy trình đã yêu cầu duyệt đúng phiên bản trước khi công khai. | Chỉ áp ngoại lệ khi nội dung thực gửi khớp phiên bản đã công khai. Đối chiếu trên bản chụp dùng để gửi, kể cả lúc bù phiếu. Có phần chưa công khai thì kiểm lại phạm vi Minh cho phép đối với hãng nhận. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn về bản sao tạm | Điều kiện thử cho phép dùng thư mục sạch, dù tiến trình có thể đọc ngoài thư mục và vẫn mang quyền ghi của tài khoản chạy lệnh. Phạm vi quyền còn rộng hơn bộ tệp cần cho một lượt chấm. | `tieu-chuan/an-toan.md` A2 và B, `AGENTS.md` mục 5. | Trong thời gian thử, yêu cầu môi trường chạy riêng mà tiến trình chỉ đọc được bộ tệp đã qua cổng dữ liệu và chỉ ghi được vào vùng kết quả. Bỏ lựa chọn dùng thư mục sạch trên máy vẫn cho tiến trình truy cập dữ liệu khác. |

## Điểm đáng giữ

- Điểm duyệt công khai áp cả cho đề mẫu và hồ sơ trong `viec/`, kèm mã tệp và lời Minh.
- Luật C6 buộc sửa, chấm lại và trình lại trước khi giao dùng bản còn Chặn ở lớp An toàn. Mọi bản thay đổi sau duyệt đều phải trình Minh theo mã mới.