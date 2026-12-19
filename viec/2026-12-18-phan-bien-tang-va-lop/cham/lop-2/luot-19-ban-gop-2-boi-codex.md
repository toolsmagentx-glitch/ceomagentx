<!-- Bản được chấm: ban-gop-2 · mã f9931f01-2218924e · lớp 2 · lượt 19 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã f9931f01-2218924e · **Lượt:** 19

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Bản 5.16 đã chặn đường chấm một lượt cho phần mới ở lớp đã đóng, nhưng luật dừng mới còn xung đột với cách tính lượt và chưa xử lý đủ các trường hợp thiếu điều kiện đóng lớp.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản sửa phạm vi có thể được dùng khi Minh mới duyệt bản cũ | Giữ yêu cầu chạy `kiem` và trình duyệt mã mới trong C6 và mẫu kết quả. | Đã đóng | Mọi bản sửa sau duyệt đều phải trình Minh trước khi dùng. |
| Đổi căn cứ chấm khi bản giữ nguyên vẫn có thể nhận kết quả Giữ | Giữ dòng 7 bảng C2. | Đã đóng | Lớp dùng căn cứ đã đổi vẫn phải chấm lại. |
| C1 và F mâu thuẫn về việc dùng dòng `mở lại` để chạy thêm lượt trên cùng mã | Giữ đường chạy tiếp với dòng `mở lại` trong C1, F và mẫu tổng hợp. | Đã đóng | Kết quả cũ hết giá trị ngay khi mở lại. Cách đóng sau khi mở lại được xét riêng bên dưới. |
| C8 có thể được tính cả những lượt trước khi luật xuất hiện | Giữ dòng `tính lượt từ 16` cho C8. | Đã đóng | Lượt 18 là lượt thứ ba tính từ mốc này. Các điều kiện đóng lớp vẫn áp dụng riêng. |
| Đổi quyền của vai mà lớp 1 vẫn có thể được Giữ | Giữ lớp 1 ở dòng 3 bảng C2. | Đã đóng | Lớp 1 phải chấm lại khi quyền của vai đổi. |
| Lần thu hẹp cho lượt 16 chưa chỉ ra cam kết nào thực sự giảm | Chuyển dòng lượt 16 thành ghi chú lịch sử. Bản 5.16 bỏ cơ chế thu hẹp để đặt lại mốc dừng. | Đã đóng | Ghi chú nêu rõ dòng cũ hết hiệu lực và đã bỏ tiền tố `- Lớp`. |
| C2, C6 và luật bếp trưởng có thể đưa phần mới thuộc lớp đã đóng sang `BAN=` | C2 dẫn phần mới sang C7, C7 được xét trước, luật bếp trưởng ghi rõ phải mở lại và chấm đủ ba lượt. | Đã đóng | Khi lần từ C6 qua C2, nhánh mới của SOP đi vào C7 trước khi chọn cách chấm lại. |
| Ngoại lệ sửa theo phiếu có thể bỏ qua ba lượt ở lớp khác | C7 giới hạn ngoại lệ cho lớp có phiếu nêu lỗi. | Đã đóng | Nếu lớp 5 nêu thiếu nhánh duyệt thay, lớp 2 đã đóng vẫn phải mở lại để chấm nhánh mới thuộc câu hỏi Logic. |
| Hai dòng thu hẹp cho lượt 16 và 17 làm mốc đếm thiếu căn cứ | Chuyển dòng 16 thành ghi chú lịch sử, giữ dòng 17 để ghi nhận nhánh đã bỏ theo luật cũ. | Đã đóng | Hồ sơ xác định lượt 17 là mốc hợp lệ theo luật cũ. Lượt xác nhận 19 có dòng chuyển tiếp riêng theo đề mục 7. |
| C2 và C7 cho hai cách đếm khi Minh thêm yêu cầu lớn vào cùng đầu ra | Bản mới sửa đường chung qua C7, nhưng C2 và câu cuối C7 vẫn ghi chạy thêm lượt lớp 0 rồi đóng lại. | Chưa đóng | Chỉ dẫn riêng cho lớp 0 vẫn chưa nói phải tính đủ ba lượt cho yêu cầu mới. |
| Thử lại lỗi cài có thể bắt được lỗi cùng loại mà chưa kiểm đúng nguyên nhân lọt | Giữ yêu cầu ở E và H điều 3 về thử lại đúng nguyên nhân. | Đã đóng | `loi-cai.md` phải ghi nguyên nhân và cách ca thử mới kiểm nguyên nhân đó. |

## Căn cứ đã kiểm và bằng chứng

- Dùng tám câu ở `tieu-chuan/logic.md` phần A và mức lỗi ở phần B. Đối chiếu mục 4 và 7 của đề với C1–C8, luật bếp trưởng phần C, mẫu tổng hợp và hồ sơ chuyển tiếp của bản 5.16.
- Lần theo bốn tình huống dùng bình thường gồm Minh bổ sung yêu cầu vào đề đã đóng, phần mới xuất hiện ở lượt 4, lượt 5 hết Chặn nhưng thiếu kết luận “Dùng được”, và đổi hãng sau khi hãng cũ nêu Chặn.
- Kiểm trên nội dung Markdown và hồ sơ được gửi kèm. Chưa chạy lệnh hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C3, C5, C7 và `quy-trinh/bep-truong.md` phần C | Phần mới lần đầu được chấm ở lượt 4 thì đến lượt 5 mới qua hai lượt. Nếu lượt 5 còn Chặn, C5 bảo giữ bản và đóng lớp, còn C7 đòi đủ ba lượt cho phần đó. Làm theo C5 có thể đưa phần mới sang lớp sau trước khi đủ lượt. Làm theo C7 cần lượt 6, vượt trần C5. | Logic A.2, A.7 và A.8. Đề mục 7 yêu cầu cả mốc tối thiểu và tối đa. | Quy định cách tính trần khi có dòng `tính lượt từ` hoặc khi mở lại lớp đã đóng. Nếu trần vẫn tính từ lượt đầu của lớp, quy định cách xử lý phần mới xuất hiện quá muộn để đủ ba lượt trước khi chuyển lớp. Ghi rõ ngoại lệ chuyển tiếp của việc này. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C3, C5, F và `mau/tong-hop.md` | Đến lượt 5, người chấm có thể kết luận “Sửa rồi dùng” với lỗi Nên sửa và không còn Chặn. C3 dẫn sang C5 vì thiếu kết luận “Dùng được”, nhưng C5 chỉ có thủ tục cho trường hợp còn Chặn. Bếp trưởng hết lượt mà không có cách ghi để chuyển lớp. C1 và mẫu tổng hợp còn chỉ dẫn đóng khi hết Chặn ở lần mở lại, dù có thể vẫn thiếu “Dùng được”. | Logic A.2 và A.7. Đề mục 4 chốt điểm dừng và điều kiện đóng trước hạn. | Ghi cách dừng ở lượt 5 và lượt xác nhận khi thiếu “Dùng được”. Nếu được chuyển lớp, ghi rõ điều kiện còn thiếu để Minh thấy và nêu dòng hồ sơ tương ứng. Dẫn phần đóng lại ở C1 và mẫu tổng hợp về cùng điều kiện của C3 và C5. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C3, C5 và F | C3 suy ra mọi hãng nêu Chặn đã xác nhận từ việc phiếu cuối không còn Chặn. Nếu Codex nêu Chặn ở lượt 3 rồi hết lượt, F cho Gemini thay. Phiếu cuối của Gemini và Claude có thể đều sạch, trong khi hãng nêu lỗi chưa xác nhận. Bếp trưởng có thể đóng lớp trước hạn dựa vào dấu hiệu thiếu. | Logic A.1 và A.3. Đề mục 4 yêu cầu hãng nêu lỗi xác nhận. | Đối chiếu từng Chặn với phiếu xác nhận của hãng đã nêu. Phiếu của hãng thay thế vẫn dùng để chấm bản mới. Nếu tới hạn mà thiếu xác nhận, ghi lỗi và tình trạng xác nhận vào hồ sơ còn mở. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C2, dòng 1 bảng C2 và câu cuối C7 | Khi Minh thêm yêu cầu xử lý đơn bị từ chối vào cùng đề SOP, C7 coi đây là phần mới, nhưng chỉ dẫn riêng cho lớp 0 vẫn nói chạy thêm lượt rồi đóng. Người đọc có thể hiểu một lượt phản biện đủ để giao đề có yêu cầu mới. | Logic A.2 và A.8. C7 áp cả khi Minh bổ sung yêu cầu và khi lớp đã đóng. | Ghi rõ lớp 0 xét C7 khi yêu cầu mới thuộc câu hỏi của lớp. Đặt mốc từ lượt đầu chấm yêu cầu mới và áp cách tính trần đã quy định trong C5 trước khi giao làm. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C2 và C5, nhánh chấm lại bằng `BAN=` | Sau lần chấm lại thứ hai vẫn còn Chặn, C5 cho ghi lỗi còn mở, nhưng C2 vẫn yêu cầu sửa rồi chấm lại và giữ khóa đối chiếu tới khi có phiếu hết Chặn. Hồ sơ chưa nói bản nào có thể đi tiếp sau khi ghi lỗi, hoặc trạng thái đó có giá trị gì nếu bản lại đổi. | Logic A.2 và A.8. C3 và C6 cần kết quả có giá trị cho đúng phiên bản trước khi chuyển lớp hoặc trình. | Nêu rõ kết quả tới hạn có giá trị trên mã nào, cách dùng mã đó khi chuyển lớp hoặc trình, và cách xét lại nếu bản đổi. |

## Điểm đáng giữ

- C7 được xét trước khi chọn `BAN=` và giới hạn ngoại lệ sửa theo phiếu theo đúng lớp đã nêu lỗi.
- C6 và mẫu kết quả gắn quyền duyệt của Minh với mã bản, kể cả khi bản sửa chỉ đổi câu chữ.
- E và H điều 3 buộc ca thử lại kiểm đúng nguyên nhân lọt và ghi bằng chứng trong `loi-cai.md`.