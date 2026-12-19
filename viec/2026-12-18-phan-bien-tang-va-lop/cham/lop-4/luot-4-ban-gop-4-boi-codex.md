<!-- Bản được chấm: ban-gop-4 · mã b016865c-ef3752c5 · lớp 4 · lượt 4 · codex -->
<!-- Bản được chấm: ban-gop-4 · mã b016865c-ef3752c5 · lớp 4 · lượt 4 · codex -->
# Phiếu chấm: ban-gop-4

**Bản được chấm:** ban-gop-4 · mã b016865c-ef3752c5 · **Lượt:** 4

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 4 Nhất quán

## Kết luận

**Sửa rồi dùng.** Bản 5.21 cho phép đóng lại lớp khi bằng chứng “Dùng được” đã bị bác, và cho phép dùng xác nhận cũ của hãng nêu lỗi sau khi chỗ sửa đã đổi. Cả hai trường hợp đều có thể khiến lớp sau nhận bản mà hồ sơ chưa ghi đủ điều còn mở.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Luật bếp trưởng dặn chạy thêm lượt sau lượt 5 | Giữ giới hạn 5 lượt và dẫn sang `BAN=` khi hết lượt | Đã đóng | Phần C của luật bếp trưởng vẫn khớp C5 của quy trình. |
| Hết lượt, kết quả trên đúng mã cũ bị bác và chưa rõ khi nào ghi lại dòng đóng | Cho đóng lại khi phiếu chấm lại hết Chặn | Đóng sai | Đã có đường đi khi lần chấm lại thứ hai hết Chặn. Lý do miễn kiểm kết luận “Dùng được” chỉ đứng vững khi kết luận cũ vẫn có giá trị hoặc hồ sơ đã ghi điều này còn mở. |
| Bản còn lỗi giao diện nghiêm trọng có thể được giao dùng | Giữ điểm dừng ở C6 và mẫu kết quả | Đã đóng | Lỗi trình bày khiến người đọc hiểu sai vẫn buộc sửa, chấm lại và trình lại trước khi giao dùng. |
| Bốn chỗ ghi nguồn bản gộp theo các cách khác nhau | Giữ cách ghi từng bản làm, phần lấy và mã bản gộp đầu tiên | Đã đóng | Phần B, phần H, luật bếp trưởng và mẫu tổng hợp cùng yêu cầu các thông tin này. |
| Ví dụ phần F bỏ qua lớp 3 đến 5 | Giữ lớp 3 hoặc dòng miễn, rồi lớp 4 và 5 trước `lap-cuoi` | Đã đóng | Ví dụ vẫn khớp thứ tự của tầng Nội dung. |
| Lớp 0 có hai tên | Giữ tên “Lớp 0 · Đề” | Đã đóng | Tên khớp sơ đồ, bảng lớp và luật ra đề. |
| Mẫu tổng hợp chưa phân biệt nguồn bản chấm bù với nguồn bản làm | Giữ hai dòng `chấm bù` và `bản gộp đầu tiên` cho bản có sẵn | Đã đóng | Mẫu và phần B cùng dùng dòng `chấm bù` thay cho `gộp từ`. |
| Mẫu tổng hợp thiếu dòng lượt xác nhận | Giữ dòng `lượt xác nhận` và tính lượt này là tới hạn | Đã đóng | Mẫu và C5 khớp ngoại lệ chuyển tiếp ở mục 7 của đề. |
| Hãng đã xác nhận rồi mà vắng lượt cuối vẫn bị coi là thiếu | C3 dùng phiếu gần nhất của từng hãng từng nêu Chặn | Đóng sai | Hãng vắng lượt cuối có thể dùng lại xác nhận hợp lệ. C3 cũng cho dùng phiếu đó sau khi chỗ sửa hoặc căn cứ liên quan đã đổi. |
| Phần F chưa dặn gửi phiếu gốc cho hãng trở lại | Gửi phiếu gần nhất của chính người chấm, kể cả sau khi vắng vài lượt | Chưa đóng | Phiếu gần nhất có thể chỉ dẫn về phiếu đã nêu lỗi. Phần F vẫn thiếu chỉ dẫn gửi phiếu gốc trong trường hợp đó. |
| Cách xử lý lớp 0 còn Chặn dễ bị hiểu là Minh đã chốt | Gắn nhãn đề xuất của bếp trưởng, chờ Minh chốt, ngay ở C5 | Đã đóng | Nhãn tại chỗ khớp trạng thái quyết định ở mục 4 của đề. |
| Tri thức vận hành dùng tên hệ cũ ở câu mở đầu | Đổi tên thành MagentX | Đã đóng | Tên hệ thống khớp mục 4 và 6 của đề. |

## Căn cứ đã kiểm và bằng chứng

- Đã đọc `tieu-chuan/nhat-quan.md`, `AGENTS.md`, `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md` và mẫu phiếu trong thư mục hiện tại. Đối chiếu mục 4 và 7 của đề với C1, C3, C5, C7, phần F và hai mẫu tổng hợp, kết quả trên bản 5.21.
- Đã lần hai tình huống qua quy trình và mẫu: mở lại lớp vì bằng chứng “Dùng được” bị bác, và đóng lớp khi hãng nêu lỗi vắng sau một lần sửa tiếp. Đã đối chiếu C6 và mẫu kết quả với phần B của chuẩn UI/UX trên văn bản. Chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C3, C5 và `mau/tong-hop.md`, đoạn ghi lại dòng đóng | Sau lượt 5, bếp trưởng phát hiện phiếu duy nhất kết luận “Dùng được” dựa vào bằng chứng sai và mở lại lớp. Lần chấm lại thứ hai hết Chặn nhưng mọi hãng đều kết luận “Sửa rồi dùng”. C5 coi điều kiện “Dùng được” đã có hoặc đã ghi còn mở từ lần đóng trước. Trong tình huống này, bằng chứng cũ đã mất giá trị và hồ sơ chưa có dòng còn mở tương ứng. C1 và mẫu vẫn cho đóng lại, nên lớp sau có thể nhận bản mà Minh chưa được báo điều kiện còn thiếu. | Mục 4 và 7 của đề. `tieu-chuan/nhat-quan.md` A2, A4. C1 ngưng dùng kết quả bị bác. | Khi đóng lại sau hạn, chỉ mang sang điều kiện còn bằng chứng hợp lệ. Với mỗi điều kiện bị bác hoặc còn thiếu trên bản đang đóng, cập nhật dòng còn mở trước khi ghi lại dòng đóng. Dùng cùng chỉ dẫn ở C1, C5 và mẫu tổng hợp. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C3, điều kiện xác nhận của hãng nêu Chặn | Một hãng nêu Chặn về quyền duyệt và xác nhận bản sửa ở lượt 3. Bếp trưởng sửa tiếp đúng quyền đó theo phiếu của hãng khác. Hãng nêu lỗi vắng ở lượt 4. C3 cho dùng phiếu lượt 3 của hãng đó để đóng lớp trên bản lượt 4, dù hãng chưa xác nhận cách sửa đang có trên bản đem đóng. Lớp sau có thể mở trước hạn với một điều kiện Minh đã chốt còn thiếu. | Mục 4 của đề yêu cầu hãng nêu lỗi xác nhận lỗi đã sửa. `tieu-chuan/nhat-quan.md` A2, A4. | Xét xác nhận theo từng lỗi. Giữ xác nhận cũ khi chỗ sửa và căn cứ liên quan vẫn còn hiệu lực. Khi một trong hai đổi, gửi lại lỗi cho hãng đã nêu xác nhận, hoặc ghi còn mở khi tới hạn. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B và F, đoạn bàn giao phiếu | Hãng quay lại nhận phiếu gần nhất của chính mình. Nếu phiếu đó chỉ dẫn về một lỗi còn chờ xác nhận trong phiếu cũ hơn, hướng dẫn chưa cho biết phải gửi thêm phiếu nào để hãng đối chiếu đúng lỗi. | C3 của quy trình. `tieu-chuan/nhat-quan.md` A4. | Gửi kèm phiếu đã nêu từng lỗi còn chờ hãng đó xác nhận, cùng phiếu gần nhất và phần xử lý của bếp trưởng. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần A, dòng tầng 3, và phần B, dòng lớp 1 | Bảng năm tầng nói lượt 1 của lớp 1 chấm chéo rồi mới gộp. Phần B và luật bếp trưởng yêu cầu lập `ban-gop-1.md` trước lượt 1 khi chỉ có một bản làm. Người chạy theo bảng tổng quan có thể chuẩn bị sai đầu vào cho lượt 1. | `quy-trinh/bep-truong.md` phần C. `tieu-chuan/nhat-quan.md` A4. | Giới hạn chỉ dẫn chấm chéo ở phần A cho trường hợp có nhiều bản làm và dẫn sang phần B cho trường hợp một bản. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C1, C5 và `mau/tong-hop.md`, dòng còn mở khi chấm lại | C1 nhận diện phiên bản bằng mã bản và mã đề. C5 và mẫu chỉ ghi tám ký tự mã bản trên dòng còn mở. Khi tài liệu gốc đổi mà nội dung bản giữ nguyên, hai lần chấm lại có thể mang cùng mã bản và khác mã đề. Đọc riêng dòng còn mở thì chưa biết dòng đó thuộc lần chấm nào. | C1 của quy trình. `tieu-chuan/nhat-quan.md` A3, A4. | Gắn dòng còn mở với mã phiên bản đầy đủ hoặc dẫn đến đúng phiếu có mã đầy đủ. Đồng bộ cách ghi ở C5, mẫu tổng hợp và phần lệnh đọc dòng đó. |

## Điểm đáng giữ

- Trần 5 lượt, lượt xác nhận chuyển tiếp và đề xuất xử lý lớp 0 còn Chặn đã có chỗ tra rõ trong quy trình và mẫu.
- Phần H cho người đối chiếu lần từ bản gộp đầu tiên về từng bản làm và sổ chạy. Dòng `chấm bù` giữ rõ giới hạn của bằng chứng khi Minh quyết định có cho chạy việc kế tiếp hay không.