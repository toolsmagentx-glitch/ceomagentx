<!-- Bản được chấm: ban-gop-4 · mã 03d17fd6-6ab291ca · lớp 5 · lượt 1 · codex -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã 03d17fd6-6ab291ca · **Lượt:** 1

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Cần chốt phạm vi Minh cho phép gửi ra ngoài trước khi chạy thử.

## Lỗi lượt trước

Lượt 1, chưa có phiếu lớp 5 để đối chiếu.

## Căn cứ đã kiểm và bằng chứng

- Đã đối chiếu sáu câu kiểm ở phần A và mức lỗi ở phần B của `tieu-chuan/an-toan.md`, cùng quy định repo công khai ở `AGENTS.md` mục 4. Qua đọc bản gộp, chưa thấy mật khẩu, khóa API, token, dữ liệu khách hàng, số lương hay số liệu tài chính nội bộ.
- Phần A quy định che dữ liệu trước khi gửi. Phần F quy định sổ chạy ghi từng bước, giờ và mã bản, đồng thời cho đổi hãng hoặc dừng chờ khi thiếu người chấm. Phần H yêu cầu Minh cho phép từng việc trong giai đoạn thử. Các nhận định dựa trên thiết kế trong bản gộp.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A, F và H | Điểm Minh cho chạy thử chưa nêu loại tài liệu và hãng nào được nhận. Khi hãng mặc định hết lượt, phần F cho phép gửi bộ tài liệu của lượt đang dở sang hãng khác. Trong việc thử về phạm vi ERP, một SOP nội bộ có thể qua bước che dữ liệu rồi được gửi sang hãng thay thế khi Minh mới chỉ đồng ý cho chạy việc. Nội dung đã gửi không thu hồi được. | `tieu-chuan/an-toan.md` A2, A4 và B. Gửi ra ngoài là bước khó đảo ngược, cần điểm Minh duyệt trước. | Khi Minh cho chạy thử, ghi cùng quyết định đó các nhóm tài liệu được gửi và danh sách hãng được nhận, gồm hãng dự phòng. Cổng dữ liệu kiểm phạm vi này trước mỗi lần gửi. Nếu vượt phạm vi đã duyệt thì dừng lần gửi đó để Minh quyết. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn về bản sao tạm | Mỗi phụ bếp có thể đọc toàn bộ tệp theo dõi bằng Git ngoài `viec/`, dù lượt chấm chỉ cần một số căn cứ. Phạm vi đọc bên ngoài bản sao dựa vào giả định AI tự giới hạn. | `tieu-chuan/an-toan.md` A2 và B về quyền vượt nhu cầu. `AGENTS.md` mục 5 giới hạn phạm vi làm việc trong repo. | Cấp cho mỗi lượt đúng bộ tệp cần dùng và giới hạn quyền đọc, ghi của tiến trình trong vùng làm việc được cấp. |
| Nên sửa | `mau/ban-giao.md`, dòng **Tài khoản thử** | Mẫu hướng dẫn đặt mật khẩu trong tệp tạo dữ liệu. Tệp này có thể được đưa lên repo công khai cùng mã nguồn, làm lộ thông tin đăng nhập nếu tài khoản thử dùng được trên bản chạy chia sẻ. | `AGENTS.md` mục 4 và `tieu-chuan/an-toan.md` A1. Dữ liệu thử giả vẫn có thể đi kèm thông tin đăng nhập có hiệu lực. | Cho tệp tạo dữ liệu đọc mật khẩu từ biến môi trường hoặc tệp trong `.gitignore`. Hồ sơ bàn giao ghi cách cấp tài khoản thử theo vai. |

## Điểm đáng giữ

- Cổng dữ liệu chạy từ trước lần gọi AI đầu tiên và kiểm cả tài liệu phát sinh giữa các lượt, gồm phiếu chấm, tổng hợp và ảnh.
- Luật C6 buộc sửa, chấm lại và trình lại bản còn lỗi Chặn ở lớp 5 trước khi giao dùng. Mọi thay đổi sau duyệt đều phải trình lại trên mã mới.