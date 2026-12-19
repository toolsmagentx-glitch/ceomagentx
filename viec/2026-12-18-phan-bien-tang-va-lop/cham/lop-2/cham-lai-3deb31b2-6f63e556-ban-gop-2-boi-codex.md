<!-- Bản được chấm: ban-gop-2 · mã 3deb31b2-6f63e556 · lớp 2 · lượt lai · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 3deb31b2-6f63e556 · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Quy trình còn thiếu đường xử lý khi phải mở lại lớp đã hết lượt và có thể đóng lớp khi hãng nêu lỗi chưa xác nhận từng lỗi Chặn.

## Lỗi lượt trước

Không có phiếu lượt trước hoặc `tong-hop.md` của việc này trong hồ sơ nhận được để xác nhận trạng thái từng lỗi. Các vấn đề còn thấy trong bản hiện tại được ghi ở bảng dưới.

## Căn cứ đã kiểm và bằng chứng

- Áp tám câu kiểm ở `tieu-chuan/logic.md` phần A và mức lỗi ở phần B. Đối chiếu luật C1–C8 với phần F, luật bếp trưởng và mẫu tổng hợp.
- Lần theo ba tình huống sử dụng bình thường: phát hiện bằng chứng sai sau lượt 5, hãng từng nêu Chặn vắng một lượt rồi quay lại, và lớp đã hết lượt phải chấm lại sau khi lớp sau sửa bản.
- Đối chiếu phần E và H với điều kiện trình bản thử ở mục 7 của đề. Căn cứ đánh giá là văn bản và mẫu hồ sơ.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C5, C8 và F | Lớp đã hết lượt 5 có thể bị kẹt khi phát hiện một phiếu làm căn cứ đóng lớp kết luận sai mà mã bản vẫn giữ nguyên. C1 buộc mở lại và khóa `kiem`, C5 cấm lượt 6, còn đường `BAN=` ở C5 chỉ nêu cho bản đổi. Bếp trưởng không có bước hợp lệ để xử lý hồ sơ và trình bản thử. | `tieu-chuan/logic.md` A2, A8. Đề mục 4 và 7 yêu cầu dừng sau 5 lượt và ghi rõ điều còn mở. | Quy định nhánh riêng khi kết quả bị bác sau lượt 5 mà mã giữ nguyên. Ghi rõ cách lấy phiếu thay thế hoặc ghi điều còn mở, điều kiện gỡ trạng thái mở lại và cách giữ trần 5 lượt. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` B, C3 và F; `mau/phieu-cham.md` mục Lỗi lượt trước | C3 kiểm hãng từng nêu Chặn có phiếu ở lượt cuối, nhưng chưa buộc phiếu đó xác nhận từng lỗi. Nếu hãng nêu lỗi ở lượt 1, hãng thay chấm lượt 2, rồi hãng cũ trở lại ở lượt 3, bộ phiếu chỉ lấy từ lượt liền trước có thể thiếu lỗi gốc. Lớp vẫn đủ dấu hiệu để đóng dù người nêu chưa kiểm bản sửa. | `tieu-chuan/logic.md` A1, A8. Đề mục 4 yêu cầu hãng nêu lỗi xác nhận. | Gửi danh sách mọi Chặn chưa được hãng nêu xác nhận, kèm phiếu gốc và xử lý của bếp trưởng. Chỉ tính xác nhận khi phiếu cuối ghi trạng thái của từng lỗi trên đúng bản. Hết lượt thì ghi từng xác nhận còn thiếu. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C2 và C5; `quy-trinh/bep-truong.md` C, đoạn đóng lớp | Sau lượt 5, lần chấm lại đầu tiên trên bản sửa vẫn có thể còn Chặn. C2 làm mất giá trị kết quả cũ, còn C5 chỉ cho đi tiếp ở lần chấm lại thứ hai mà chưa nói cách xử lý nếu chưa có bản sửa tiếp. Luật bếp trưởng lại bảo chạy thêm một lượt nếu muốn sửa. Khi lớp sau đang chờ kết quả, bếp trưởng không có một đường xử lý thống nhất. | `tieu-chuan/logic.md` A2, A8. C3 yêu cầu lớp trước có kết quả cho đúng bản đem chấm. | Đồng bộ hai tài liệu. Quy định cách xử lý sau từng lần `BAN=`, điều kiện chạy lần hai và cách ghi lỗi mới phát hiện trên đúng mã bản. Ghi rõ khi nào lớp sau được mở và tách lần chấm lại khỏi số lượt chính. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` B, đoạn ước tính chi phí | Mức 40–50 lượt và khoảng 65–75 chưa có phép tính cho phiếu đối chiếu, chấm lại và thay người. Gọi 65–75 là trần dễ làm bếp trưởng dùng nó như giới hạn chi phí, dù số lần đối chiếu còn phụ thuộc số bản sửa. | `tieu-chuan/logic.md` A1, A3. `mau/ke-hoach.md` dùng khoảng này để tính chi phí kế hoạch. | Tách số lượt gọi theo cấu hình mặc định khỏi phần phát sinh. Ghi giả định cho từng khoảng và dùng sổ chạy việc thật để cập nhật. |
| Gợi ý | `quy-trinh/ra-de-va-cham-cheo.md` B, đoạn chi phí | Lặp cụm “đúng 3 lượt mỗi lớp” trong cùng câu. | Lỗi văn phong, thuộc lớp 7. | Xóa một cụm lặp. |

## Điểm đáng giữ

Mã bản và mã đề đi cùng phiếu, phần H yêu cầu lần từ bản làm đầu tiên đến mã `kiem`, và lượt kiểm bằng lỗi cài dùng bản sao riêng. Giữ ba cơ chế này để truy được bản đã chấm và kiểm người chấm độc lập với việc đóng lớp.