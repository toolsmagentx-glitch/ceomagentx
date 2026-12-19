<!-- Bản được chấm: ban-gop-2 · mã 5478aadb-17f1a0b1 · lớp 2 · lượt 17 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 5478aadb-17f1a0b1 · **Lượt:** 17

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** C2 và C7 còn thiếu đường xử lý khi bản thêm nội dung mới thuộc phạm vi của một lớp đã đóng.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản sửa phạm vi có thể được dùng khi Minh mới duyệt bản cũ | C6 và mẫu kết quả yêu cầu chấm lại theo C2, chạy `kiem` và trình duyệt mã mới với mọi lần sửa sau duyệt. | Đã đóng | Trường hợp sửa câu làm đổi bố cục cũng phải qua các bước này. |
| Đổi căn cứ chấm khi bản giữ nguyên vẫn có thể nhận kết quả Giữ | Bổ sung dòng 7 của bảng C2. | Đã đóng | Lớp dùng căn cứ đã đổi phải chấm lại, kể cả khi bản giữ nguyên. |
| C1 và F mâu thuẫn về việc dùng dòng `mở lại` để chạy thêm lượt trên cùng mã | C1, F và mẫu tổng hợp cho phép dùng dòng `mở lại` để chạy lượt tiếp. | Đã đóng | Có thể chạy lượt khôi phục trên cùng mã. Kết quả dựa trên lần đóng bị bác hết giá trị từ lúc mở lại. |
| C8 có thể được tính cả những lượt trước khi luật xuất hiện | Ghi `tính lượt từ 16` cho C8. | Đã đóng | Mốc đã có trong tổng hợp. Lớp 2 chỉ có thể đóng sớm nhất sau lượt 18 nếu đáp ứng các điều kiện đóng lớp. |
| Đổi quyền của vai mà lớp 1 vẫn có thể được Giữ | Thêm lớp 1 vào dòng 3 của bảng C2. | Đã đóng | Đổi người có quyền duyệt buộc lớp 1 đối chiếu lại tiêu chí nghiệm thu. |
| Lần thu hẹp cho lượt 16 chưa chỉ ra cam kết nào thực sự giảm | Bỏ nhánh sửa sau duyệt mà được miễn trình lại và ghi thêm dòng thu hẹp cho lượt 17. | Đóng sai | Lượt 17 có thay đổi thật, nhưng hồ sơ vẫn giữ dòng thu hẹp không đủ căn cứ ở lượt 16. Dòng lượt 17 cũng chưa ghi rõ phần kẹt được tách thành việc sau theo C5. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu trong `tieu-chuan/logic.md` với mục 1 và 7 của đề, bản 5.14 và phần xử lý lượt 15–16. Lần theo các tình huống đổi quyền, đổi căn cứ, mở lại cùng mã, thêm nội dung sau khi một lớp đã đóng và sửa sau khi Minh duyệt.
- Đối chiếu các dòng `tính lượt` và `thu hẹp` trong tổng hợp được gửi với C5, C7 và `mau/tong-hop.md`. Chưa chạy bài thử hoặc xem bản hiển thị. Các nhận định về đường xử lý dựa trên văn bản quy trình.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C2, C6 và C7 | Sau khi Minh duyệt một SOP, Minh bổ sung nhánh xử lý đơn bị từ chối. C6 đưa bản sửa qua C2. Bảng C2 buộc lớp 2 chấm lại, nhưng đường `BAN=` cho phép dùng một phiếu hết Chặn. C7 chỉ nêu phần mới thêm giữa lớp. Bếp trưởng có thể trình lại SOP sau một lần chấm Logic cho nhánh mới, trước khi có lượt kiểm lỗi do sửa nhánh đó. | Logic A.1 và A.8. Đề mục 7 yêu cầu chấm nhiều lượt, có sửa và kiểm lỗi cũ. C7 đặt mốc ba lượt cho phần mới và quy định ngoại lệ khi sửa đúng chỗ phiếu nêu. | Áp dụng mốc C7 cả khi lớp liên quan đã đóng. Nếu phần mới thuộc căn cứ của lớp đó, mở lại lớp và tính từ lượt đầu chấm phần mới. Giữ đường `BAN=` cho thay đổi đủ điều kiện chấm lại theo C2 mà không phải tính lượt từ đầu. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, C5 và phần tổng hợp lớp 2 lượt 15–16 | Hồ sơ còn hai dòng thu hẹp. Dòng cho lượt 16 dùng việc bỏ liệt kê hết tình huống hồ sơ hỏng để đặt lại số lượt, dù đề chưa từng cam kết việc đó. Dòng cho lượt 17 bỏ một nhánh thật nhưng chưa cho biết phần kẹt nào được chuyển sang việc sau. Người đọc chưa lần được mốc đếm hợp lệ theo C5. | Logic A.1 và A.7. C5 yêu cầu tách phần kẹt thành việc sau và chỉ cho tính lại khi thu hẹp hợp lệ hoặc có lượt sạch. | Ghi rõ dòng lượt 16 không dùng để tính lại. Với lượt 17, ghi phần được tách và nơi theo dõi nếu thực sự chuyển sang việc sau. Nếu chỉ bãi bỏ ngoại lệ, ghi quyết định đó và dùng lượt sạch làm mốc theo C5. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, E và H điều 3 | Một lần bắt được lỗi khác cùng loại có thể đủ để ghi đạt điều kiện 3 dù nguyên nhân lọt ban đầu còn đó. Ví dụ, người chấm từng bỏ sót việc thiếu bước duyệt ở nhánh hoàn trả, rồi bắt được lỗi thiếu bước duyệt ở luồng chính. Hai lỗi cùng loại nhưng lần thử sau chưa kiểm khả năng đọc đủ các nhánh. | Logic A.1 và A.6. Đề mục 7 yêu cầu lỗi cài bị lọt đã được thử lại và bắt hết trước khi hết bản thử. | Trong `loi-cai.md`, ghi nguyên nhân lọt và cách ca thử lại kiểm đúng nguyên nhân đó. Với ví dụ này, cài lỗi tương đương ở một nhánh khác và kiểm người chấm có rà đủ các nhánh hay không. |

## Điểm đáng giữ

- C6 và mẫu kết quả thống nhất quyền duyệt theo mã bản. Sau khi sửa, phải có kết quả chấm còn hiệu lực và quyết định của Minh trên mã mới trước khi dùng.
- Bảng C2 buộc lớp 1 kiểm lại tiêu chí nghiệm thu khi quyền của vai đổi. Dòng 7 buộc lớp liên quan chấm lại khi căn cứ đổi dù nội dung bản giữ nguyên.
- Tổng hợp đã ghi mốc lượt 16 cho C8, nên có thể đối chiếu số lượt thực sự đã chấm luật này.