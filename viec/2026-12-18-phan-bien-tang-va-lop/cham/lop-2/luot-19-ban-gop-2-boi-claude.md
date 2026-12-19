<!-- Bản được chấm: ban-gop-2 · mã f9931f01-2218924e · lớp 2 · lượt 19 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã f9931f01-2218924e · **Lượt:** 19

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Lỗi Nên sửa của lượt 18 ở luật C7 đã đóng. Hai lỗi Gợi ý cũng đã đóng, một lỗi Gợi ý chưa đóng. Lần sửa này sinh ra một lỗi Chặn. Bản 5.16 bỏ luật thu hẹp và đặt trần cứng "Tối đa 5 lượt mỗi lớp". Trong khi đó, luật C7 vẫn đòi đủ 3 lượt kể từ mốc khi mở lại một lớp đã đóng vì có phần mới. Hai luật này không đi cùng nhau được khi lớp bị mở lại sau lượt 3, và đó là trường hợp hay gặp. Đây là lượt xác nhận, tính là tới hạn (luật C5 và đề mục 7). Vì vậy, nếu không sửa trước khi trình, bếp trưởng ghi lỗi Chặn này thành dòng còn mở.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: ngoại lệ "sửa theo phiếu" ở C7 không giới hạn theo lớp | Đã sửa | Đã đóng | C7 nay ghi "thì không tính **đối với lớp có phiếu đó**" và "Với lớp đã đóng khác mà phần vá thuộc câu hỏi của lớp, phần vá là phần mới". Phần mở đầu luật C2 ghi "Phần đổi là phần mới thì theo luật 7". Phần C của `bep-truong.md` cũng trỏ về C7 trước khi nói tới `doi-chieu`. Đường dẫn tới `BAN=` cho phần mới đã bị chặn ở cả ba chỗ. Còn một chỗ hở nhỏ với lớp đang chạy song song, ghi ở mức Gợi ý bên dưới |
| Gợi ý: C1 và mẫu nói chạy một lượt là đủ sau dòng mở lại, còn C7 đòi 3 lượt | Không thấy sửa | Chưa đóng | C1 vẫn ghi "chạy thêm một lượt … hết Chặn thì ghi lại dòng đóng". `mau/tong-hop.md` vẫn ghi "Dòng này là đủ để chạy thêm lượt; hết Chặn thì ghi lại dòng đóng". Bản này còn thêm một chỗ lệch: C3 nay đòi thêm "ít nhất một hãng chấm Dùng được", mà C1 và mẫu không nhắc |
| Gợi ý: dòng thu hẹp lượt 16 vẫn đúng dạng mà lệnh đọc | Đã sửa | Đã đóng | `tong-hop.md` nay ghi "Dòng cũ, không còn hiệu lực: thu hẹp cho lượt 16 …". Dòng này không bắt đầu bằng "- Lớp" nữa |
| Gợi ý: C5 ghi "sửa đề theo luật 7", đúng ra là luật 2 | Bỏ luật thu hẹp | Đã đóng | Câu đó không còn trong bản. Nhật ký 5.16 ghi "Bỏ luật thu hẹp phạm vi". Không còn chỗ nào trỏ tới luật thu hẹp đã bỏ |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 5, 7, 8.
  - Trong quy trình 5.16: đoạn mở đầu, sơ đồ lượt, phần B (đoạn "Lượt cuối là lượt kiểm"), C1, C2, C3, C5, C7, C8, phần F (danh sách từ chối), Nhật ký.
  - Ngoài quy trình: `quy-trinh/bep-truong.md` 2.8 phần C và D, `mau/tong-hop.md`, các mục lớp 2 lượt 18 và lớp 0 lượt 11, 12 trong `tong-hop.md`.
- **C5 và C7 khi một lớp đã đóng bị mở lại (câu 2, 8).**
  - C5 ghi: "**Tối đa 5 lượt mỗi lớp.**" Bản 5.16 bỏ luật thu hẹp, nên không còn cách nào đếm lại trần.
  - C7 ghi: "Áp cho lớp đang chạy và cả lớp đã đóng … ghi dòng mở lại, rồi chạy đủ 3 lượt cho phần mới". Và: "lệnh đòi đủ 3 lượt kể từ lượt đó".
  - Số lượt chạy tiếp, không đếm lại từ 1. Hồ sơ cho thấy điều này: dòng "Lớp 2 · tính lượt từ 16".
  - Thử một tình huống thường gặp. Lớp 2 đóng ở lượt 3. Lớp 4 nêu một khoảng trống, và bếp trưởng thêm một bước mới thuộc câu hỏi của lớp 2. Theo C7, lớp 2 mở lại và cần 3 lượt: 4, 5, 6. Lượt 6 vượt trần ở C5.
  - Nếu lượt 5 không còn Chặn, lớp vẫn chưa đóng được, vì chưa đủ 3 lượt kể từ mốc. Lớp cũng không ghi còn mở được, vì C5 chỉ cho ghi còn mở khi "Lượt 5 vẫn còn Chặn". Lớp kẹt.
  - Nếu bếp trưởng chạy lượt 6, lần chạy đó trái điều Minh chốt ngày 19/12/2026, và Minh không được báo.
  - C1 cũng gặp đúng chỗ này: mở lại một lớp đã đóng ở lượt 5 thì lượt kế tiếp là lượt 6.
  - Quy trình không nói luật nào được ưu tiên. C8 không giúp được, vì nó chỉ xét kết quả cũ còn dùng được hay không, không xét cách đếm lượt.
  - Chính việc này cũng chạm chỗ đó. Luật "Riêng lớp 0 … hỏi Minh" thêm theo phiếu lớp 0 lượt 11. Theo C7 mới, luật này là phần mới với lớp 2. Nhưng đề chỉ cho lớp 2 một lượt xác nhận, và `tong-hop.md` không có dòng "tính lượt từ 19". Ở việc này, đề mục 7 đã quyết thay, nên không kẹt. Ở việc kế tiếp, không có đề nào quyết thay.
  - Xếp Chặn, vì đây là chỗ tự mâu thuẫn ở điều kiện đóng lớp, phần cốt lõi (`logic.md` mục B). Tình huống xảy ra khi dùng bình thường, và hậu quả là lớp không đóng được hoặc trần của Minh bị vượt.
- **Lượt 5 hết Chặn nhưng không hãng nào chấm "Dùng được" (câu 7).**
  - C3 ghi: "Đủ 5 lượt mà chưa được vậy thì theo luật 5."
  - C5 chỉ có nhánh "Lượt 5 vẫn còn Chặn": ghi mỗi lỗi một dòng còn mở. Khi không còn Chặn thì không có lỗi nào để ghi.
  - Phần F chỉ từ chối "chưa hãng nào chấm Dùng được trước lượt 5". Như vậy, tới lượt 5 lớp qua được mà không dòng nào cho Minh biết vì sao không hãng nào chấm "Dùng được".
  - Tình huống này dễ gặp: mọi phiếu ghi "Sửa rồi dùng" vì còn lỗi Nên sửa. Ghi Nên sửa.
- **Phần B, đoạn "Lượt cuối là lượt kiểm" (câu 2).**
  - Đoạn này ghi "Sau lượt 3 không còn Chặn, bếp trưởng chọn một: đóng lớp …". Đoạn này chưa nhắc điều kiện "có hãng chấm Dùng được" mà C3 và sơ đồ lượt đã có.
  - Lệnh có từ chối trường hợp này, nên hậu quả nhẹ. Ghi Gợi ý.
- **C3, câu "hãng nêu lỗi xác nhận đã đóng, tức là lượt cuối không phiếu nào còn Chặn" (câu 1).**
  - Vế sau yếu hơn vế trước. Khi đổi người giữa lớp, ví dụ Gemini nêu Chặn rồi hết lượt, hãng nêu lỗi không có mặt ở lượt cuối để xác nhận.
  - Phần B có ghi "Người chấm vào giữa lớp nhận mọi phiếu lượt trước làm bàn giao", nên người mới vẫn kiểm lỗi cũ. Ghi Gợi ý.
- **C5, câu "Riêng lớp 0 … hỏi Minh" (câu 2).**
  - Cùng luật C5 kết bằng câu "Chỉ hỏi Minh giữa chừng khi đó là quyết định kinh doanh, dữ kiện chỉ Minh biết, hoặc bước khó đảo ngược". Phần D của `bep-truong.md` cũng chỉ liệt kê ba trường hợp.
  - Lỗi Chặn của lớp 0, ví dụ "tiêu chí không kiểm được", không chắc rơi vào ba trường hợp đó.
  - Đề ghi rõ đây là lựa chọn thiết kế, Minh chưa chốt. Ghi Gợi ý.
- **C7 với lớp đang chạy song song (câu 7).**
  - Câu mới chỉ nói "lớp đã đóng khác". Ví dụ: lớp 6 và 7 chạy cùng lượt, và một chỗ vá theo phiếu lớp 7 thuộc câu hỏi của lớp 6.
  - Câu đầu của C7 ("Áp cho lớp đang chạy") đọc ra được là phần mới. Nhưng câu sau dễ khiến người đọc hiểu là chỉ xét lớp đã đóng. Ghi Gợi ý.
- **Thứ tự xét luật (câu 8).** C2 xét C7 trước. Phần C của `bep-truong.md` ghi "Phần đổi là phần mới … (luật C7). Còn lại thì chạy lệnh doi-chieu". C6 dẫn qua luật 2. Thứ tự giữa ba chỗ khớp nhau.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Quy trình C5, câu "Tối đa 5 lượt mỗi lớp"; C7, câu "chạy đủ 3 lượt cho phần mới" và "lệnh đòi đủ 3 lượt kể từ lượt đó"; C1, câu "Muốn dùng lại: chạy thêm một lượt" | Bỏ luật thu hẹp làm trần 5 lượt thành trần cứng, trái với C7. Lớp đóng ở lượt 3 rồi bị mở lại vì phần mới thì cần lượt 4, 5, 6. Lượt 5 sạch thì lớp chưa đủ 3 lượt từ mốc, mà cũng không có Chặn để ghi còn mở: lớp kẹt. Chạy lượt 6 thì trái điều Minh chốt và Minh không được báo | logic.md câu 2, 8 và mục B ("tự mâu thuẫn ở phần cốt lõi"). Đề mục 4: "Tối đa 5 lượt … Áp cho mỗi lớp". Hồ sơ: "Lớp 2 · tính lượt từ 16" cho thấy số lượt chạy tiếp | Ghi rõ một cách đếm ở C5 và C7. Ví dụ: "trần 5 lượt đếm từ mốc gần nhất (dòng `tính lượt từ` hoặc `mở lại`)", hoặc "phần mới không đủ 3 lượt trước trần thì ghi `còn mở · chưa đủ lượt` để Minh thấy". Cách nào cũng chạm điều Minh chốt, nên ghi vào đề là lựa chọn thiết kế chờ Minh chốt, kèm phương án mặc định |
| Nên sửa | Quy trình C3, câu "Đủ 5 lượt mà chưa được vậy thì theo luật 5"; C5, nhánh "Lượt 5 vẫn còn Chặn" | Lượt 5 không còn Chặn nhưng không hãng nào chấm "Dùng được" thì C5 không có nhánh xử lý. Lệnh cho qua, và Minh không thấy dòng nào báo | logic.md câu 7. Phần F: chỉ từ chối "trước lượt 5" | Thêm vào C5: "Lượt 5 hết Chặn mà chưa hãng nào chấm Dùng được thì ghi `còn mở` cho các lỗi Nên sửa chính kèm kết luận của từng hãng" |
| Gợi ý | Quy trình C1, câu "Muốn dùng lại: chạy thêm một lượt … hết Chặn thì ghi lại dòng đóng"; `mau/tong-hop.md`, dòng mở lại | Lỗi cũ chưa đóng. Hai chỗ này vẫn nói một lượt là đủ sau dòng mở lại, trái với C7 (3 lượt khi mở lại vì phần mới). Hai chỗ cũng chưa nhắc điều kiện "có hãng chấm Dùng được" của C3 | logic.md câu 2 | Thêm: "trừ khi mở lại vì phần mới (luật 7); đóng lại theo đủ điều kiện ở luật 3" |
| Gợi ý | Quy trình phần B, đoạn "Lượt cuối là lượt kiểm" | Đoạn này chỉ ghi "không còn Chặn" là đóng được. Đoạn này thiếu điều kiện "có hãng chấm Dùng được" mà C3 và sơ đồ lượt đã có | logic.md câu 2 | Thêm "và có hãng chấm Dùng được", hoặc trỏ về C3 |
| Gợi ý | Quy trình C3, câu "hãng nêu lỗi xác nhận đã đóng, tức là lượt cuối không phiếu nào còn Chặn" | Khi đổi người giữa lớp, hãng nêu lỗi không có mặt để xác nhận. Vế "tức là" yếu hơn vế trước | logic.md câu 1 | Ghi: "hãng nêu lỗi, hoặc người nhận bàn giao khi đã đổi người, xác nhận đã đóng" |
| Gợi ý | Quy trình C5, câu "Riêng lớp 0 … hỏi Minh" và câu cuối "Chỉ hỏi Minh giữa chừng khi …"; `bep-truong.md` phần D | Cùng luật nói hai điều khác nhau về khi nào hỏi Minh. Luật bếp trưởng chưa có trường hợp này | logic.md câu 2 | Ghi đây là ngoại lệ thứ tư ở cả C5 và phần D của `bep-truong.md` |
| Gợi ý | Quy trình C7, câu "Với lớp đã đóng khác mà phần vá thuộc câu hỏi của lớp" | Câu chưa nói tới lớp khác đang chạy song song, ví dụ lớp 6 khi vá theo phiếu lớp 7 | logic.md câu 7 | Đổi "lớp đã đóng khác" thành "mọi lớp khác, đang chạy hay đã đóng" |

## Điểm đáng giữ
- **C7 giới hạn ngoại lệ đúng lớp có phiếu.** Lý do "người nêu kiểm ở lượt sau" nay chỉ dùng ở chỗ nó đúng.
- **C2 và phần C của `bep-truong.md` xét luật 7 trước.** Từ ba chỗ dẫn vào, không chỗ nào còn đưa phần mới vào đường `BAN=`.
- **Bỏ luật thu hẹp làm luật gọn hơn.** Lối ra khi còn Chặn nay là một: tới hạn thì ghi còn mở để Minh thấy. Chỉ cần nói rõ cách đếm trần khi có mốc mới.
- **Lượt xác nhận cho hồ sơ cũ có quy tắc riêng, tính là tới hạn.** Các lớp 0, 1, 2 có điểm dừng mà không phải chạy lại từ đầu.
- **`tong-hop.md` giữ dòng thu hẹp lượt 16 làm hồ sơ và viết lại để lệnh không đọc.** Ai đọc lại cũng lần ra được lịch sử.
