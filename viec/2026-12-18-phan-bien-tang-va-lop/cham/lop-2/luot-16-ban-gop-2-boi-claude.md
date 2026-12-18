<!-- Bản được chấm: ban-gop-2 · mã b43d2d1c-dfee028c · lớp 2 · lượt 16 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã b43d2d1c-dfee028c · **Lượt:** 16

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Dùng được.** Bản này không có lỗi Chặn. Lớp 2 chỉ đóng được ở lượt này khi bếp trưởng xử lý xong lỗi Nên sửa về luật C8: C8 có phải "phần mới" theo luật C7 không, và nếu phải thì cần thêm lượt.

- Ba lỗi Gợi ý của phiếu lượt 15 đều đã đóng.
- Bản 5.13 có ba chỗ sửa mới:
  - C6: sửa sau khi Minh duyệt thì phải trình lại.
  - C2 thêm dòng 7: căn cứ chấm đổi thì lớp dùng căn cứ đó phải chấm lại.
  - Thêm luật C8: tình huống chưa có luật thì chọn cách chặt hơn.
- C6 và dòng 7 đứng vững.
- C8 đúng hướng nhưng còn hai điểm yếu:
  - C8 được thêm cùng lúc với dòng thu hẹp mà chưa tính lượt theo C7.
  - Phần đầu quy trình chưa cho Minh biết C8 thay cho một việc đã tách ra.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Gợi ý: phần F từ chối khi bản chưa đổi mà không có dòng mở lượt, trái với C1 và mẫu cho lớp đang mở lại | Đã sửa | Đã đóng | Phần F nay ghi: "không có dòng mở lượt hay mở lại". Câu này khớp với C1 và `mau/tong-hop.md` |
| Gợi ý: cụm "phiếu chấm lại" ở C1 đọc được hai cách, và câu cuối C1 không nhắc khoá Chấm lại | Đã sửa | Đã đóng | C1 nay ghi: "mọi phiếu Giữ, mọi phiếu chấm bằng `BAN=` dựa trên lần đóng cũ hết giá trị". Câu cuối thêm "theo luật 2". C2 có khoá Chấm lại, nên người đọc lần được về khoá |
| Gợi ý: C1 không nói lượt chạy thêm chấm bản nào | Đã sửa | Đã đóng | C1 nay ghi: "chạy thêm một lượt của lớp trên bản hiện có của lớp đó". Mỗi lớp có file `ban-gop-<N>.md` riêng, nên cụm này chỉ đúng một bản |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Trong quy trình 5.13: đoạn mở đầu, C1, C2 (bảng, dòng 7 mới), C5, C6, C7, C8, phần F, Nhật ký 5.13.
  - Ngoài quy trình: `mau/ket-qua.md`, `mau/tong-hop.md`.
  - Đối chiếu với mục "Lớp 2 lượt 15" trong `tong-hop.md`.
- **C6: sửa sau khi Minh duyệt (câu 1, 8).**
  - Lỗi Chặn của ChatGPT ở lượt 15: bản sửa sau khi Minh duyệt có thể được dùng mà Minh chưa duyệt lại.
  - C6 nay ghi: "Sửa sau khi Minh duyệt thì thành bản khác, Minh chưa duyệt bản đó", rồi đi theo thứ tự chấm lại theo C2, chạy `kiem`, trình mã mới. Thứ tự đúng phụ thuộc. Lỗ hổng đã khép.
  - Còn một chỗ chưa nói: ngoại lệ "chỉ sửa câu chữ không đổi nghĩa (dòng 6)" do ai xếp loại. Khi đó mọi lớp đã đóng, nên C2 vẫn buộc chạy đối chiếu. Người đối chiếu thuộc hãng khác và ghi số dòng, nên trên thực tế người xếp loại không phải bếp trưởng.
  - Nhưng C6 và `mau/ket-qua.md` không nối ngoại lệ này với phiếu đối chiếu. `mau/ket-qua.md` cũng bỏ bước chấm lại và `kiem` trong trường hợp này. Ghi Gợi ý.
- **C2 dòng 7: căn cứ chấm đổi (câu 2).**
  - C1 cho mã đề gồm mọi file trong `tieu-chuan/` và file nguồn ở mục 8. Vì vậy căn cứ đổi thì mã đổi, và C2 áp dụng. Dòng 7 nói rõ lớp nào phải chấm lại thay vì để đối chiếu ra Giữ. Không mâu thuẫn với C1.
  - Dòng 7 chỉ nêu file trong `tieu-chuan/` và `tri-thuc/`. Phần còn lại của căn cứ lại nằm ngay trong quy trình và mẫu: dòng của từng lớp ở phần B, luật D, `mau/phieu-cham.md`. C1 chỉ xử lý riêng dòng lớp 0 và luật D (bằng dòng mở lại). Dòng của lớp 1 tới 7 ở phần B đổi thì không dòng nào trong bảng bắt chấm lại; chỉ còn C8 phủ. Ghi Gợi ý.
  - Câu "lệnh tự nhận ra" là nói về mã lệnh, thuộc phần đã tách. Không xét ở lớp này.
- **C8 và dòng thu hẹp (câu 3, 5).**
  - Số lượt hợp lệ: ChatGPT còn Chặn từ lượt 11 tới 15, tức 5 lượt liền. Theo C5 phải thu hẹp. Dòng `- Lớp 2 · thu hẹp · lượt 16 · …` đúng dạng mẫu.
  - Phản biện mạnh nhất: "C8 để bếp trưởng tự phán là 'không rõ'. Chính quy trình nói người vừa sửa dễ tin nhất rằng sửa của mình vô hại. Vậy C8 không bắt được tình huống bếp trưởng tưởng là rõ."
  - Lời phản biện này không đánh đổ được thiết kế:
    - C8 không phải chốt chặn duy nhất. Lệnh `kiem`, đối chiếu bởi hãng khác và điều 4 phần H vẫn còn.
    - Quy trình đã ghi giả định hồ sơ chống nhầm lẫn, không chống cố ý.
    - Phần thu hẹp nhận rõ là chưa liệt kê đủ.
  - Lời phản biện vẫn cho thấy C8 là một giới hạn đã biết. Phần mở đầu lại nói giới hạn của bản thử "ở phần F … và ở phần B". C8 không ghi rằng nó thay cho việc đã tách sang `viec-sau.md` mục 4. Minh đọc phần đầu sẽ không thấy giới hạn này. Ghi Nên sửa. Lượt 9, phiếu của tôi đã xếp Nên sửa cho lỗi cùng dạng ("phần thu hẹp chưa ghi vào quy trình").
- **C8 theo luật C7 (câu 2).**
  - C7 ghi: "Phần mới là một luật … chưa từng có trong bản". Chỉ được miễn khi "sửa đúng chỗ phiếu nêu, kể cả bằng một luật mới để lấp khoảng trống phiếu chỉ ra".
  - C8 không vá một chỗ cụ thể của phiếu lượt 15. Lỗi đó (sửa sau khi Minh duyệt) đã vá bằng C6. C8 là luật mặc định đi kèm dòng thu hẹp.
  - Lượt 7 sang 8 có tiền lệ cùng dạng: câu định mức Chặn được thêm cùng dòng thu hẹp, cả hai hãng xếp là luật mới chưa đủ 3 lượt, và bếp trưởng đã bỏ câu đó.
  - `tong-hop.md` lượt 15 không có dòng `tính lượt từ` và không ghi lý do miễn. Hậu quả: lớp 2 có thể đóng khi C8 mới qua một lượt chấm. Rủi ro thấp, vì C8 chỉ làm quy trình chặt hơn. Ghi Nên sửa.
- **Phiên bản và Nhật ký.**
  - Quy trình đã nâng lên 5.13. Dòng Nhật ký nêu đủ ba chỗ sửa. Tên phần C đổi thành "Tám luật", khớp số luật.
  - `mau/ket-qua.md` đã sửa lời dẫn theo C6.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C8; `tong-hop.md` mục Lớp 2 lượt 15 | C8 là luật mới, không vá một chỗ cụ thể của phiếu. Theo C7 thì phải tính lượt lại cho C8, nhưng `tong-hop.md` không có dòng `tính lượt từ` và không ghi lý do miễn. Lượt 8 có tiền lệ: một luật thêm kèm dòng thu hẹp đã bị xếp là phần mới | logic.md câu 2. Quy trình C7: "Phần mới là một luật … chưa từng có trong bản" | Ghi `- Lớp 2 · tính lượt từ 16 · luật C8`. Hoặc ghi trong `tong-hop.md` vì sao C8 thuộc trường hợp miễn của C7 |
| Nên sửa | Quy trình, đoạn mở đầu "giới hạn đã biết … ở phần F … phần B", và C8 | Việc chưa liệt kê hết tình huống hồ sơ hỏng là một giới hạn đã tách sang `viec-sau.md` mục 4. Đoạn mở đầu và C8 đều không nói ra, nên Minh đọc phần đầu không thấy giới hạn này | logic.md câu 3. Đoạn mở đầu của quy trình. `tong-hop.md` lượt 15 ghi C8 "làm mặc định" thay cho phần đã tách | Thêm vào C8: "Danh sách tình huống chưa đủ, xem `viec-sau.md` mục 4." Đoạn mở đầu nhắc thêm C8 |
| Gợi ý | Quy trình C6, câu "Chỉ sửa câu chữ không đổi nghĩa (dòng 6 của bảng)"; `mau/ket-qua.md`, câu "Chỉ sửa câu chữ không đổi nghĩa thì ghi ở đây…" | C6 không nói việc xếp vào dòng 6 dựa trên phiếu đối chiếu. `mau/ket-qua.md` bỏ bước chấm lại và `kiem` trong trường hợp này. Người đọc có thể tưởng bếp trưởng tự xếp loại rồi chỉ cần báo Minh | logic.md câu 2, 3. Quy trình C2: "Bếp trưởng không tự khai là được giữ" | Viết "dòng 6 theo phiếu đối chiếu". Mẫu ghi: "vẫn chấm lại lớp 7 và chạy `kiem`, rồi báo Minh" |
| Gợi ý | Quy trình C2, bảng, dòng 7 | Dòng 7 chỉ nêu file trong `tieu-chuan/` và `tri-thuc/`. Dòng của lớp 1 tới 7 ở phần B và `mau/phieu-cham.md` cũng là căn cứ chấm, đổi thì chưa dòng nào bắt chấm lại. C1 chỉ xử lý dòng lớp 0 và luật D | logic.md câu 7. Quy trình C1: "căn cứ đổi thì kết quả cũ phải được xét lại" | Mở rộng dòng 7: "… hoặc dòng của lớp đó ở phần B, luật D, mẫu phiếu" |

## Điểm đáng giữ
- **C6 đặt quyền duyệt về đúng chỗ.** Mọi sửa đổi sau khi duyệt đều thành bản mới, và câu này đi kèm thứ tự đúng: chấm lại, chạy `kiem`, rồi trình.
- **Dòng 7 của bảng C2.** Dòng này khép trường hợp căn cứ đổi mà bản giữ nguyên, nên đối chiếu không ra Giữ nhầm cho lớp dùng căn cứ đó.
- **C8 chọn hướng thận trọng.** Khi chưa có luật, chấm thừa một lượt rẻ hơn dùng nhầm bản. Lý do này ghi ngay trong luật.
- **Thu hẹp đúng luật C5.** Đúng số lượt, đúng dạng dòng, phần tách có ghi lại, và các lỗi đã gặp đều đã sửa trước khi tách.
