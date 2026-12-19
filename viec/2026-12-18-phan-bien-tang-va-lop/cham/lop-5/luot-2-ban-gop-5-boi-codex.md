<!-- Bản được chấm: ban-gop-5 · mã 42e7c341-dd450e0e · lớp 5 · lượt 2 · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 42e7c341-dd450e0e · **Lượt:** 2

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 5 An toàn

## Kết luận

**Sửa rồi dùng.** Cần có căn cứ Minh cho phép từng hãng nhận tài liệu và có điểm dừng trước khi đăng tài liệu nội bộ lên repo công khai.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn · Phạm vi Minh cho phép gửi chưa nêu nhóm tài liệu và hãng nhận | Thêm dòng `Phạm vi gửi` và quy định lệnh từ chối hãng ngoài danh sách | Chưa đóng | Phần A đã có điểm duyệt. Dòng áp dụng cho việc này ghi cả Claude và Codex, nhưng lời Minh được dẫn chỉ nhắc Mun. Vai trò bếp trưởng của Claude chưa cho biết Minh cho phép Claude nhận nhóm tài liệu nào. |
| Nên sửa · Bản sao chứa tài liệu thừa và tiến trình có thể đọc ngoài bản sao | Thu hẹp bộ tệp sao chép, chuyển giới hạn quyền đọc sang việc sau | Chưa đóng | Đã thu hẹp bộ tệp. Phần F vẫn dựa vào giả định AI tự giới hạn quyền đọc ngoài bản sao. |
| Nên sửa · Mẫu bàn giao dặn đặt mật khẩu trong tệp tạo dữ liệu | Cho tệp tạo dữ liệu đọc mật khẩu từ biến môi trường hoặc tệp trong `.gitignore` | Đã đóng | Dòng **Tài khoản thử** đã sửa và yêu cầu hồ sơ chỉ ghi cách xin tài khoản. |

## Căn cứ đã kiểm và bằng chứng

- Đã đối chiếu sáu câu ở phần A và mức lỗi ở phần B của `tieu-chuan/an-toan.md`, mục 4–5 của `AGENTS.md`, cùng giới hạn dữ liệu ở mục 6 của đề. Qua đọc bản gộp, chưa thấy dữ liệu nhạy cảm thuộc các nhóm bị cấm. Chưa xem bản hiển thị.
- Đã lần theo cổng dữ liệu, việc đổi hãng khi hết lượt, sổ chạy và điểm Minh duyệt bản cuối. Phần F quy định sổ ghi bước, giờ và mã bản. Khi thiếu hãng đủ điều kiện, quy trình cho dừng chờ. Phần B yêu cầu thử vai đủ quyền và thiếu quyền đối với phần mềm, còn đợt thử này chỉ dùng cho tài liệu vận hành. Các kết luận dựa trên bản gộp và hồ sơ xử lý được gửi kèm.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A và F, `mau/tong-hop.md` và dòng `Phạm vi gửi` của việc này | Dòng phạm vi có thể hợp lệ về hình thức dù ghi hãng ngoài lời Minh đã cho phép. Hồ sơ này liệt kê Claude và Codex dưới cùng phạm vi, trong khi lời được dẫn chỉ nhắc Mun. Khi bếp trưởng dùng dòng đó để gọi hãng thay, tài liệu có thể được gửi cho hãng chưa được Minh cho phép nhận và không thể thu hồi. | `tieu-chuan/an-toan.md` A2, A4 và B. Chính phần A yêu cầu Minh cho phép nhóm tài liệu và hãng nhận trước khi gửi. | Ghi rõ từng hãng, kể cả hãng dự phòng, được nhận nhóm tài liệu nào và dẫn lời Minh xác nhận phạm vi đó. Với dòng hiện tại, xác nhận lại phạm vi của Claude. Trước mỗi lần gửi, kể cả khi bù phiếu, bếp trưởng đối chiếu bộ tệp thực gửi với phạm vi của hãng nhận và dừng nếu thiếu xác nhận. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần A và F, `mau/de-bai.md` mục 8, `quy-trinh/ra-de.md` bước 8 | Quy trình có điểm duyệt gửi cho hãng AI nhưng thiếu điểm duyệt trước khi đăng công khai nguồn hoặc đề mẫu. Trong việc thử về phạm vi ERP, bếp trưởng có thể đưa SOP nội bộ đã che tên khách lên Git để đáp ứng yêu cầu về nguồn, rồi đẩy cùng hồ sơ lên repo công khai. SOP vẫn có thể chứa quy trình nội bộ và người ngoài có thể sao chép trước khi tệp được gỡ. | `AGENTS.md` mục 4 xác định repo công khai. `tieu-chuan/an-toan.md` A1, A4 và B yêu cầu điểm duyệt trước khi gửi ra ngoài. | Trước khi đưa nguồn nội bộ hoặc đề mẫu lên repo công khai, dùng bản đã được phép công khai hoặc trình Minh duyệt đúng bản sẽ đăng. Nếu nguồn chưa được phép công khai, dùng bản trích đã được duyệt hoặc để nguồn ngoài repo. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, đoạn về bản sao tạm | Bản sao ít tệp hơn nhưng chưa giới hạn quyền của tiến trình. Phần F dựa vào giả định AI tự giới hạn, nên quyền đọc và ghi có thể vẫn rộng hơn phần việc được giao. | `tieu-chuan/an-toan.md` A2 và B về quyền vượt nhu cầu, cùng `AGENTS.md` mục 5 về phạm vi làm việc. | Giới hạn tiến trình đọc bộ tệp được cấp và chỉ ghi vào vùng kết quả. Trong lúc chờ cấu hình, dùng môi trường chạy riêng chỉ chứa tệp đã qua cổng dữ liệu. |

## Điểm đáng giữ

- Phần A yêu cầu duyệt trước cả hãng dự phòng và đưa phiếu chấm, tổng hợp, ảnh qua cổng dữ liệu trước khi gửi.
- Luật C6 buộc sửa, chấm lại và trình lại trước khi giao dùng bản còn Chặn ở lớp An toàn. Mọi bản thay đổi sau duyệt đều phải trình lại theo mã mới.