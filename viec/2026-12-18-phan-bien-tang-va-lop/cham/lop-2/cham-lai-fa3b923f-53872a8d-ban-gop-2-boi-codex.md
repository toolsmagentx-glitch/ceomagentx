<!-- Bản được chấm: ban-gop-2 · mã fa3b923f-53872a8d · lớp 2 · lượt lai · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã fa3b923f-53872a8d · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Quy trình cần giữ được điểm dừng 5 lượt và quy định rõ cách đóng lớp khi hãng nêu lỗi vắng mặt hoặc bản đã đóng tới hạn phải sửa tiếp.

## Lỗi lượt trước

Đối chiếu ba mục được ghi trong Nhật ký 5.17. Hồ sơ hiện có thiếu phiếu lượt 19 và phần xử lý tương ứng trong `tong-hop.md`.

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Điểm dừng khi lớp có phần mới | C5 đếm lại từ mốc do C7 đặt | Đóng sai | Một lớp vẫn có thể vượt 5 lượt ngay trong phạm vi đầu ra ban đầu. |
| Lượt 5 hết Chặn mà chưa hãng nào chấm “Dùng được” | C5 yêu cầu ghi kết luận từng hãng và lỗi Nên sửa chính | Đã đóng | C5 đã xử lý nhánh này. Mẫu bàn giao còn cần cập nhật. |
| Hãng nêu lỗi hết lượt | C3 cho người nhận bàn giao xác nhận thay và ghi việc hãng cũ chưa xác nhận | Đóng sai | C3 vừa bắt buộc hãng nêu lỗi xác nhận, vừa cho đóng theo điều kiện thông thường khi hãng đó chưa xác nhận. |

## Căn cứ đã kiểm và bằng chứng

- Kiểm tám câu ở phần A và mức lỗi ở phần B của `tieu-chuan/logic.md`. Đối chiếu điều kiện đóng lớp và chuyển tiếp với mục 4 và 7 của đề bài.
- Lần theo ba tình huống trong văn bản: một bản vá được lớp khác coi là phần mới, hãng nêu Chặn hết lượt giữa chừng, và lớp sau sửa nội dung của bản mà lớp trước đã đóng tới hạn. C2, C3, C5 và C7 cho thấy các quy tắc giao nhau ở đâu. Chưa xem phiếu trên bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C5, C7 và `quy-trinh/bep-truong.md` phần C | Bản vá theo yêu cầu của một lớp có thể khởi động lại bộ đếm của lớp khác. Ví dụ sau lượt 4, lớp An toàn yêu cầu thêm một bước duyệt cho luồng cũ. Bước đó là phần mới với lớp Logic, nên lớp này phải chấm thêm ít nhất 3 lượt. Một bản vá tiếp theo lại có thể đặt mốc mới. Vì vậy, một việc bình thường vẫn có thể kéo dài qua nhiều lần đặt lại mốc mà chưa tới điểm trình đã chốt. | `tieu-chuan/logic.md` A2, A5. Đề bài mục 4 và 7 chốt tối đa 5 lượt cho mỗi lớp, có ngoại lệ chuyển tiếp riêng cho việc này. | Đếm tối đa 5 lượt cho mỗi lớp trong cùng việc. Tính phần mới vào số lượt còn lại. Nếu phần mới cần đủ 3 lượt mà ngân sách lượt không còn đủ, ghi phần chưa kiểm và xử lý theo nhánh tới hạn, hoặc tách thành việc riêng khi Minh đồng ý. Đồng bộ luật bếp trưởng với điểm dừng này. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C3, C5 và F | Khi Codex nêu Chặn rồi hết lượt, Gemini có thể bù phiếu và xác nhận bản sửa. C3 vẫn yêu cầu hãng nêu lỗi xác nhận nhưng đồng thời cho Gemini xác nhận thay. Bếp trưởng có thể đóng lớp ngay ở lượt 3 dù thiếu xác nhận bắt buộc, hoặc giữ lớp mở dù đã làm đủ theo hướng dẫn thay người. Hai cách đọc cho hai kết quả khác nhau tại cổng mở lớp sau. | `tieu-chuan/logic.md` A2, A8. Đề bài mục 4 yêu cầu hãng nêu lỗi xác nhận khi đóng lớp theo điều kiện thông thường. | Phân biệt phiếu bù với xác nhận của hãng nêu lỗi. Ghi nhận kết quả kiểm của người thay và giữ trạng thái chờ hãng gốc xác nhận. Nếu vẫn thiếu xác nhận khi tới hạn, ghi rõ việc đó lúc trình theo C5. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C2 và C5 | C5 cho đóng trên bản tới hạn còn Chặn và yêu cầu xét lại như mọi kết quả khác nếu bản đổi. C2 chỉ cho đối chiếu từ lần chấm sạch gần nhất. Ví dụ lớp 1 chưa từng có bản hết Chặn, đã đóng tới hạn, rồi lớp 2 sửa chính lỗi đó. Quy trình thiếu quy tắc chỉ rõ phải dùng bản nào làm gốc và xử lý dòng lỗi còn mở cũ thế nào trước khi đi tiếp. Dùng nhầm gốc có thể làm mất dấu lỗi hoặc báo lại lỗi đã hết. | `tieu-chuan/logic.md` A7, A8. C2 giới hạn gốc đối chiếu, còn C5 yêu cầu xét lại khi mã bản đổi. | Khi kết quả gần nhất là đóng tới hạn còn Chặn, quy định chấm lại lớp trên bản mới. Đối chiếu từng lỗi còn mở với phiếu mới và ghi rõ lỗi nào đã hết, lỗi nào còn áp dụng cho mã mới, trước khi dùng kết quả để mở lớp tiếp. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B và `mau/ke-hoach.md` | Khoảng 40–50 lượt là dự trù, nhưng bản chưa cho thấy đã cộng bao nhiêu lượt đối chiếu, chấm lại và kiểm lỗi cài. Mẫu kế hoạch nhân khoảng đó với số việc con, nên người lập kế hoạch khó điều chỉnh khi đã biết lớp nào sẽ cần thêm lượt. | `tieu-chuan/logic.md` A1, A3. Đề bài mục 7 yêu cầu ước tính chi phí cho một việc. | Ghi phép tính cho một việc vận hành điển hình. Tách số lượt làm, chấm chính, đối chiếu, chấm lại và kiểm lỗi cài. Ghi giả định cho từng khoản và cập nhật bằng sổ chạy của việc thử. |
| Gợi ý | `mau/tong-hop.md` và `mau/ket-qua.md` | Mẫu tổng hợp chỉ minh họa nhánh còn Chặn. Mẫu kết quả cũng chỉ có chỗ dành cho Chặn, nên dễ bỏ sót trường hợp lượt 5 hết Chặn nhưng chưa hãng nào chấm “Dùng được”. | C5 yêu cầu ghi trường hợp này và cho Minh thấy khi duyệt. | Thêm dòng mẫu cho trường hợp thiếu kết luận “Dùng được” và chỗ ghi kết luận của từng hãng trong hồ sơ trình. |

## Điểm đáng giữ

- Phiếu gắn mã bản và mã căn cứ. Phần H lần được từ bản làm có trong sổ tới bản Minh duyệt, đồng thời ghi rõ việc chấm bù chưa chứng minh được thứ tự chạy từ đầu.
- Lượt kiểm lỗi cài dùng bản sao riêng. Khi có lỗi lọt, bản yêu cầu tìm nguyên nhân rồi thử lại bằng một lỗi khác kiểm đúng nguyên nhân đó.