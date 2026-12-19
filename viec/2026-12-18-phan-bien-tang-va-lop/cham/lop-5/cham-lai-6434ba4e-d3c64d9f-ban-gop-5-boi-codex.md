<!-- Bản được chấm: ban-gop-5 · mã 6434ba4e-d3c64d9f · lớp 5 · lượt lai · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 6434ba4e-d3c64d9f · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

Sửa rồi dùng. Trước khi chạy thử tài liệu vận hành, cần giới hạn quyền đọc của từng CLI theo phạm vi Minh đã duyệt cho hãng đó.

## Lỗi lượt trước

Không có phiếu lượt trước hoặc bản tổng hợp xử lý kèm theo. Hai dòng dưới đây đối chiếu các sửa đổi được ghi trong Nhật ký 5.28–5.29.

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| CLI có thể đọc ngoài bộ tài liệu được phép gửi | Phần F đưa kiểm máy lên trước lần gọi đầu, yêu cầu xem cấu hình CLI và gọi thử từ thư mục rỗng. | Chưa đóng | Vẫn thiếu giới hạn đọc theo từng hãng trong lượt chạy thật. |
| Lỗi Chặn an toàn đã sửa nhưng hãng nêu lỗi chưa xác nhận vẫn có thể lọt qua bước giao dùng | Luật C6 và `mau/ket-qua.md` yêu cầu sửa, chấm lại và trình lại trước khi giao dùng. | Đã đóng | Quy tắc áp dụng cả khi bản đã được trình Minh. |

## Căn cứ đã kiểm và bằng chứng

- `tieu-chuan/an-toan.md` phần A câu 1–4 và 6, phần B, cùng `AGENTS.md` mục 4. Đối chiếu cổng dữ liệu, quyền truy cập của CLI, phê duyệt gửi và công khai, dấu vết gửi, và điều kiện giao bản dùng tại phần A, F, C6 của quy trình.
- Câu 5. Phần F có cách bù phiếu khi một hãng hết lượt và điểm dừng khi thiếu hãng đủ điều kiện chấm.
- Căn cứ là nội dung bản gộp. Quyền thực tế của tài khoản và CLI trên máy chạy thử chưa được kiểm chứng trong lượt này.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A “Phạm vi gửi” và phần F | Quyền đọc của CLI có thể vượt phạm vi Minh duyệt cho từng hãng. Khi chạy một việc vận hành, bếp trưởng có thể chuẩn bị SOP chỉ được phép gửi Claude rồi gọi Codex trên cùng tài khoản máy. Dù SOP nằm ngoài bản sao của Codex, phần F vẫn để CLI có thể đọc ngoài bản sao. Nếu CLI đọc SOP để lấy ngữ cảnh, nội dung có thể được gửi sang hãng chưa được phép và không thu hồi được. | `tieu-chuan/an-toan.md` A.2, A.4 và B. Phần F ghi rõ giới hạn đọc ngoài bản sao chưa được máy ép. | Mỗi lần gọi, giới hạn quyền đọc tài liệu của CLI vào đúng bộ đã qua cổng dữ liệu và được phép gửi cho hãng đó. Trước khi gọi thật, dùng file giả ngoài phạm vi để xác nhận CLI bị từ chối đọc. Nếu chưa bảo đảm được giới hạn này, chỉ chạy với nội dung đã công khai đúng từng chữ. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần A “Phạm vi gửi” và phần F | Dấu vết gửi chưa xác định được bộ tài liệu thực gửi. Commit repo và nhãn “đang sửa” hay “chưa đẩy” chưa đủ để đối chiếu nội dung của ảnh, phiếu hoặc tệp bổ sung với phạm vi Minh duyệt, nhất là khi đổi hãng để bù phiếu. | `tieu-chuan/an-toan.md` A.3, A.4 và B. Quy trình đã chụp bộ hồ sơ theo lượt ở C1, nhưng phần A chưa yêu cầu sổ gửi gắn với bộ đó. | Với mỗi lần gửi, kể cả lần bù phiếu, ghi hãng nhận, người kiểm, giờ gửi, danh sách tệp và mã bộ đã chụp, kèm tham chiếu tới dòng phê duyệt tương ứng. |

## Điểm đáng giữ

- Minh duyệt phạm vi theo từng cặp hãng và nhóm tài liệu. Ngoại lệ công khai áp dụng cho đúng nội dung đã đẩy lên repo.
- Nội dung nội bộ cần Minh duyệt đúng bản trước khi commit và push. Cổng dữ liệu kiểm cả phiếu, ảnh và tài liệu phát sinh giữa các lượt.
- Luật C6 chặn giao dùng khi còn lỗi Chặn lớp An toàn hoặc hãng nêu lỗi chưa xác nhận đã hết.