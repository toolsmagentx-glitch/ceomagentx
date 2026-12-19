# Luật bếp trưởng · MagentX

**Phiên bản 2.11 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.* Ngoại lệ: việc sửa chính quy trình này do bếp trưởng làm, và hãng khác phải có mặt ở mọi lớp chấm. Với loại việc này, file căn cứ cũng là file đang sửa, nên sửa một tiêu chuẩn thì lớp dùng tiêu chuẩn đó luôn phải chấm lại (dòng 7 của bảng C2).

## A. Ra đề và tự phản biện

1. **Ra đề theo `quy-trinh/ra-de.md`**, sau khi đề thô và dữ liệu đã qua cổng dữ liệu (`tieu-chuan/an-toan.md`).
2. **Đọc trước khi viết đề:** file tri thức của loại việc trong `tri-thuc/`, đề mẫu nếu đã có, bảng góp ý của Minh trong `tieu-chuan/` và `quy-trinh/`, `quy-trinh/bang-diem-ai.md`.
3. **Tự phản biện trước khi trình Minh.** Mọi thiết kế, kế hoạch phải qua tám câu của `tieu-chuan/logic.md` trước. Không chờ Minh chỉ ra chỗ hở.

## B. Chọn phụ bếp

Xét theo thứ tự, gặp dòng nào đúng thì dùng dòng đó:

- Loại việc chưa đủ 5 việc trong bảng điểm: mọi phụ bếp đang còn lượt dùng cùng làm một đề, ít nhất hai hãng, rồi chấm mù. Lệnh mặc định gọi Claude và ChatGPT; Gemini còn lượt thì thêm bằng `AI="claude codex gemini"`. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Việc khám phá, có nhiều phương án đáng xét, hoặc là quyết định lớn (chọn luồng ERP đầu tiên, tự xây hay dùng sẵn): cho ít nhất hai hãng cùng làm, dù bảng điểm đã đủ.
- Việc thực thi đã rõ cách, loại việc đã đủ 5 việc: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.

Chọn người chấm:

- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng, và lớp nào cũng có ít nhất một hãng khác Claude, kể cả khi bảng điểm nghiêng về Claude.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Mỗi lớp ít nhất 3 lượt. Sau mỗi lượt: đọc hết phiếu chấm, với từng lỗi sửa hoặc bỏ kèm một câu lý do, ghi vào `tong-hop.md` theo lớp và lượt. Lượt sau người chấm đọc chính phần ghi này, nên ghi đủ để họ kiểm được.
- Lỗi người chấm báo "đóng sai" ở lượt sau: không được bỏ lần nữa. Sửa, hoặc ghi căn cứ mới.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Lớp 1 đi theo thứ tự riêng. **Một bản làm:** chép thành `ban-gop-1.md`, ghi nguồn, rồi lượt 1 chấm bản này. **Nhiều bản làm:** lượt 1 chấm chéo, gộp ngay sau đó thành `ban-gop-1.md`, từ lượt 2 chấm bản gộp; trước lượt 2, mở từng bản làm theo mã trong sổ và so khung cùng các phần đã ghép, để không gộp nhầm bản lưu cũ. Khi gộp được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Ghi nguồn từng bản được dùng và mã của bản gộp vừa lập vào `tong-hop.md` theo phần B của quy trình. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. Buộc phải thêm thì theo luật C7 của quy trình. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Từ lớp 2, lượt 1 của mỗi lớp chấm bản gộp mới nhất của các lớp trước, thường là `ban-gop-<N-1>.md`. Lớp 3 được miễn thì không tạo bản nào, nên lớp 4 nhận `ban-gop-2.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, từ lượt 2 chấm và sửa tại chỗ trên file này. Đầu ra là chính các file trong repo thì sửa file gốc rồi tạo lại bản gộp bằng `cong-cu/gop-file.sh`. Tầng 4 theo đúng thứ tự: chạy `lap-cuoi` để có `ban-cuoi.md`, chụp ảnh từ bản này, rồi chấm lượt 1 lớp 6 và 7; sửa, chụp lại, chấm lượt sau. Đầu ra là file trong repo thì sửa file gốc rồi gộp lại vào `ban-cuoi.md`, không sửa thẳng bản gộp; `kiem` so bản này với file gốc. Không phải sửa gì thì chính bản này đem trình.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo luật C2 của quy trình. Phần đổi là phần mới với một lớp đã đóng thì theo luật C7. Còn lại thì chạy lệnh `doi-chieu`; lớp nào phiếu đối chiếu ghi Chấm lại thì chấm lại bằng `BAN=<tên bản>`.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, theo điều kiện ở luật C3 của quy trình, với đúng mã của bản được chấm ở lượt cuối. Còn trong hạn 5 lượt mà muốn sửa thêm thì chạy thêm một lượt. Hết 5 lượt mà còn thiếu điều kiện thì ghi từng điều còn mở rồi đóng (luật C5); sửa bản sau đó thì chấm lại bằng `BAN=`.
- Trước khi trình Minh, chạy `cong-cu/chay-viec.sh kiem viec/<việc>`. Lệnh chưa báo đủ điều kiện thì chưa trình.
- Trước mỗi lượt lớp 6 · Giao diện: chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/` (`may-tinh…`, `dien-thoai…`, đuôi `.png` hay `.jpg`), ghi mã bản vào `anh/nguon.txt`. Áp cho cả Markdown.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: một lượt chấm riêng trên `ban-gop-<số>.cai-loi.md`, lượt chính vẫn chấm bản sạch.

## D. Khi nào hỏi Minh

Trước mỗi việc trong thời gian thử, Minh cho chạy việc đó (phần H của quy trình) và cho biết phạm vi được gửi cho AI (phần A); lời Minh ghi ở `de-tho.md` và `tong-hop.md` của việc.

Ngoài ra chỉ hỏi trong bốn trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Đề còn lỗi Chặn khi lớp 0 đã hết lượt: hỏi trước khi giao làm (luật C5; đề xuất chờ Minh chốt).
4. Quyết định kinh doanh mà các phụ bếp chấm trái nhau và căn cứ không đủ phân xử.

Lỗi kỹ thuật còn Chặn sau lượt 3 thì xử lý theo luật C5 của quy trình, không đẩy cho Minh. *Vì Minh không có căn cứ kỹ thuật để phân xử, hỏi chỉ chuyển việc khó sang người duyệt.*

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Ghi dòng của việc này vào bảng “Chất lượng đề”, theo bước 8 của `quy-trinh/ra-de.md`.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`. Tìm nguyên nhân trước: lớp chấm để lọt, lớp thiếu nguồn, lỗi phát sinh do sửa sau khi lớp đã đóng, hay đề sai. Rồi sửa đúng chỗ gây ra: người chấm, căn cứ, luật sửa, hay đề.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

*Trên điện thoại, kéo ngang bảng để xem đủ cột.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A3 |

## Nhật ký

- 19/12/2026 · 2.11 · Tầng 4 sửa file gốc rồi gộp lại khi đầu ra là file trong repo.
- 19/12/2026 · 2.10 · Trước mỗi việc hỏi Minh phạm vi được gửi cho AI.
- 19/12/2026 · 2.9 · Sau 5 lượt thì ghi còn mở và chấm lại bằng `BAN=`, không mở lượt 6.
- 19/12/2026 · 2.8 · Điều kiện đóng lớp mới do Minh chốt; xét luật C7 trước khi chấm lại.
- 18/12/2026 · 2.7 · Thứ tự tầng 4: lập bản cuối, chụp ảnh, rồi chấm.
- 18/12/2026 · 2.6 · Thứ tự riêng của lớp 1 cho một bản làm và nhiều bản làm; bản lớp 4 nhận khi lớp 3 được miễn.
- 18/12/2026 · 2.5 · Luật chọn phụ bếp xếp theo thứ tự xét, gồm cả việc khám phá; ảnh lớp 6 gắn mã bản.
- 18/12/2026 · 2.4 · Mốc đổi phân vai thống nhất là 5 việc cùng loại. Bản đổi thì dùng phiếu đối chiếu, không tự khai giữ kết quả.
- 18/12/2026 · 2.3 · Phần ra đề chuyển sang `quy-trinh/ra-de.md`. Đóng lớp trên đúng bản vừa chấm, chạy lệnh `kiem` trước khi trình, lỗi Chặn kéo dài theo luật C5.
- 18/12/2026 · 2.2 · Gộp và sửa theo 3 lượt mỗi lớp; lỗi bị báo "đóng sai" không được bỏ lần nữa.
- 18/12/2026 · 2.1 · Theo phản biện của ChatGPT: cổng dữ liệu, ghi lớp bị ảnh hưởng và đóng lớp, lỗi kỹ thuật không đẩy cho Minh, tìm nguyên nhân lỗi lọt trước khi sửa.
- 18/12/2026 · 2.0 · Theo quy trình 4.0: lớp 0 phản biện đề, tự phản biện trước khi trình Minh, đổi phụ bếp khi để lọt, tầng 4 chỉ sửa hình thức, cài lỗi kiểm người chấm, truy lớp để lọt.
- 18/12/2026 · 1.1 · Đổi từ ba vòng sang năm lớp chấm theo quy trình 3.0: chọn phụ bếp theo lớp, chụp bản hiển thị trước lớp Giao diện.
- 18/12/2026 · 1.0 · Bản đầu, tách từ quy trình ra đề và chấm chéo 1.0 theo góp ý của Minh.
