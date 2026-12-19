<!-- Bản được chấm: ban-gop-2 · mã 5478aadb-17f1a0b1 · lớp 2 · lượt 17 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 5478aadb-17f1a0b1 · **Lượt:** 17

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Dùng được.** Bản này không có lỗi Chặn, và bốn lỗi của phiếu lượt 16 đã đóng. Lỗi còn lại đáng sửa là lần sửa này sinh ra: dòng thu hẹp ở lượt 17 không tách phần nào sang việc sau, nên làm yếu trần 5 lượt của luật C5. Theo dòng `tính lượt từ 16`, lớp 2 đóng sớm nhất sau lượt 18.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: C8 là luật mới mà `tong-hop.md` không có dòng `tính lượt từ` | Đã sửa | Đã đóng | `tong-hop.md` có dòng `- Lớp 2 · tính lượt từ 16 · luật C8`, đúng dạng mẫu. Tính từ lượt 16 thì cần thêm lượt 17 và 18, khớp câu "lớp đóng sớm nhất sau lượt 18" |
| Nên sửa: đoạn mở đầu và C8 không nói giới hạn "chưa liệt kê hết tình huống hồ sơ hỏng" | Đã sửa | Đã đóng | Đoạn mở đầu nay ghi: "Giới hạn đã biết: … và tình huống chưa có luật (luật C8)". C8 ghi: "Danh sách tình huống hồ sơ hỏng ở luật 1 và 2 chưa đủ". Minh đọc phần đầu là thấy giới hạn này |
| Gợi ý: ngoại lệ "dòng 6" ở C6 dựa trên lời khai, `mau/ket-qua.md` bỏ bước chấm lại | Đã sửa bằng cách bỏ ngoại lệ | Đã đóng | C6 nay ghi: "Không có ngoại lệ, kể cả sửa câu chữ". `mau/ket-qua.md` ghi cùng một ý. Bỏ ngoại lệ còn chặt hơn cách tôi đề nghị, và hai file không còn nói khác nhau |
| Gợi ý: dòng 7 bảng C2 thiếu dòng của lớp ở phần B, luật D, mẫu phiếu | Đã sửa | Đã đóng | Dòng 7 nay có cả ba, ghi "(người đối chiếu xét)". Khớp với C1: mã từ lớp 1 trở đi gồm quy trình và mẫu phiếu, nên khi những phần này đổi thì việc đối chiếu được kích hoạt. Lớp 0 không đối chiếu và vẫn dùng dòng mở lại theo C1 |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 7, 8.
  - Trong quy trình 5.14: đoạn mở đầu, C1, C2 (dòng 3 và dòng 7), C5, C6, C7, C8, Nhật ký 5.14.
  - Ngoài quy trình: `mau/ket-qua.md`, `mau/tong-hop.md`, mục "Lớp 2 lượt 16" trong `tong-hop.md`.
- **C6 sau khi bỏ ngoại lệ (câu 1, 2, 8).**
  - Thứ tự là: sửa, chấm lại theo luật 2, chạy `kiem`, trình mã mới, rồi mới dùng. Thứ tự này đúng phụ thuộc.
  - Lúc Minh duyệt thì mọi lớp đã đóng, nên luật 2 áp dụng đầy đủ: đối chiếu từ lần chấm sạch gần nhất, hoặc chấm lại.
  - `mau/ket-qua.md` nói đúng như C6. Không còn chỗ tự mâu thuẫn.
- **C2 dòng 3 (câu 7).** Quyền của vai đổi thì nay lớp 1 cũng phải chấm lại, giống dòng 2. Hợp lý, vì quyền của vai có thể nằm trong tiêu chí nghiệm thu. Bảng không còn dòng nào chồng lên hay thiếu so với lỗi ChatGPT nêu ở lượt 16.
- **Dòng thu hẹp ở lượt 17 (câu 2, 5).**
  - Lời phản biện mạnh nhất: "Lượt 16, ChatGPT nêu lỗi Chặn ở nhánh 'sửa câu chữ sau khi duyệt'. Bếp trưởng sửa bằng cách xoá nhánh đó, rồi gọi việc xoá là thu hẹp. Nếu một lần sửa lỗi thông thường cũng được ghi là thu hẹp, thì dòng thu hẹp không còn tách gì khỏi phạm vi. Trần '5 lượt liền còn Chặn' được đếm lại chỉ bằng một dòng ghi."
  - Đối chiếu với C5: thu hẹp là "tách phần kẹt thành việc sau, ghi vào `viec-sau.md`", và mẫu ghi dạng `<phần đã tách, ghi ở viec-sau.md>`. Dòng lượt 17 không tách gì sang việc sau, không trỏ tới `viec-sau.md`, và chỉ mô tả một chỗ sửa.
  - Bếp trưởng có lý ở một vế: bỏ hẳn nhánh này đúng là bỏ một điều quy trình từng hứa với Minh. Vì vậy lời phản biện không đánh đổ kết luận chính, và không có tình huống dùng bình thường nào dẫn tới dùng nhầm bản, vì C6 nay chặt hơn.
  - Nhưng C5 chưa nói cắt bỏ thay cho tách có được tính là thu hẹp không. Hai lần thu hẹp liên tiếp (lượt 16 và 17) cho thấy chỗ hở này đang được dùng thật. Ghi Nên sửa.
- **Dòng thu hẹp ở lượt 16 so với C8 (câu 2).**
  - Dòng lượt 16 ghi việc liệt kê hết các tình huống "ghi ở viec-sau.md mục 4", tức là một việc sau.
  - C8 nay ghi "không cố liệt kê cho hết".
  - Người đọc không biết mục 4 của `viec-sau.md` vẫn là việc sẽ làm, hay đã bỏ hẳn. Tôi không mở được `viec-sau.md` trong bản chấm, nên chỉ ghi Gợi ý.
- **Phiên bản và Nhật ký.**
  - Quy trình đã nâng lên 5.14.
  - Dòng Nhật ký chưa nhắc hai chỗ đổi trong lần sửa này: câu thêm vào C8 và câu giới hạn ở đoạn mở đầu. Chỗ này thuộc lớp 4, ghi Gợi ý.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C5, câu "Chỉ dòng thu hẹp hoặc một lượt sạch mới đếm lại từ đầu"; `tong-hop.md`, dòng `- Lớp 2 · thu hẹp · lượt 17 · bỏ hẳn nhánh sửa sau khi Minh duyệt…` | Dòng thu hẹp lượt 17 ghi một lần sửa lỗi (xoá nhánh mà phiếu chỉ ra), không tách phần nào sang `viec-sau.md`. C5 chưa nói cắt bỏ có được tính là thu hẹp không. Nếu được, thì lần sửa nào cũng đếm lại được trần 5 lượt, và trần mất tác dụng | logic.md câu 2, 5. Quy trình C5: "tách phần kẹt thành việc sau, ghi vào `viec-sau.md`". Mẫu tổng hợp: `<phần đã tách, ghi ở viec-sau.md>` | Hoặc thêm vào C5 một câu: "Cắt hẳn một cam kết khỏi bản cũng là thu hẹp, khi cam kết đó ghi vào `viec-sau.md` dưới dạng phần đã bỏ, và Minh thấy khi duyệt." Hoặc ghi phần bỏ ở lượt 17 vào `viec-sau.md` rồi sửa dòng thu hẹp để trỏ tới đó |
| Gợi ý | Quy trình C8, câu "không cố liệt kê cho hết"; `tong-hop.md`, dòng thu hẹp lượt 16 "ghi ở viec-sau.md mục 4" | Người đọc không biết việc liệt kê hết tình huống hồ sơ hỏng vẫn là việc sau (mục 4 của `viec-sau.md`) hay đã bỏ hẳn | logic.md câu 2 | C8 trỏ rõ tới `viec-sau.md` mục 4 và ghi trạng thái: "để lại cho việc sau" hoặc "đã bỏ, C8 thay thế" |
| Gợi ý | Quy trình, Nhật ký 5.14 | Nhật ký chưa ghi hai chỗ đổi: câu thêm vào C8 và câu giới hạn C8 ở đoạn mở đầu (ngoài lớp, thuộc lớp 4) | Quy trình, dòng đầu file: "Mỗi lần sửa … thêm một dòng có ngày vào Nhật ký" | Thêm vào dòng 5.14: "C8 ghi rõ danh sách chưa đủ; đoạn mở đầu nêu C8 là giới hạn đã biết" |

## Điểm đáng giữ
- **C6 không còn ngoại lệ.** Mọi bản đổi sau khi Minh duyệt đều phải duyệt lại. Bỏ ngoại lệ khép luôn chỗ dựa vào lời khai, và Minh chỉ cần xem phần đã đổi nên không tốn nhiều công.
- **Đoạn mở đầu kể đủ ba giới hạn đã biết:** lệnh chạy, việc viết phần mềm, tình huống chưa có luật. Minh thấy cả ba ngay ở phần đầu quy trình.
- **Mốc tính lượt cho C8 được ghi bằng một dòng lệnh đọc được,** nên điều kiện đóng lớp 2 (sớm nhất sau lượt 18) kiểm được, không dựa vào trí nhớ.
- **Dòng 7 của bảng C2** phủ hết các loại căn cứ chấm và nói rõ phần nào do lệnh nhận ra, phần nào do người đối chiếu xét.
