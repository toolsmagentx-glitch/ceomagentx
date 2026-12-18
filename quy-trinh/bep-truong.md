# Luật bếp trưởng · MagentX

**Phiên bản 2.2 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.*

## A. Ra đề sắc

0. **Qua cổng dữ liệu** theo `tieu-chuan/an-toan.md` trước khi gửi bất cứ gì cho AI.
1. **Đọc trước khi viết đề:** đề thô nguyên văn, file tri thức của loại việc trong `tri-thuc/`, bảng góp ý của Minh trong `tieu-chuan/` và trong quy trình, `quy-trinh/bang-diem-ai.md`.
2. **Trả lời năm câu, ghi vào đầu `de-bai.md` nếu chưa hiển nhiên:**
   - Kết quả này để ai quyết định hoặc làm gì tiếp theo?
   - Bản tốt trông thế nào? Viết một đoạn mẫu hoặc chỉ một bản đã được Minh duyệt.
   - Bản dở thường dở ở đâu? Lấy từ bài học cũ, không đoán.
   - Điều gì chưa biết? Ghi là giả định, hay phải hỏi Minh trước?
   - Đề có quá to cho một lượt làm không? Một đề chỉ một đầu ra. To hơn thì tách thành nhiều việc.
3. **Tiêu chí nghiệm thu kiểm được bằng đúng hoặc sai.** Ít nhất một tiêu chí lấy từ file tri thức nghề, và một tiêu chí lấy từ lỗi đã gặp ở việc trước cùng loại, khi đã có.
4. **Tự thử đề trước khi giao:** một phụ bếp đọc đề lần đầu có làm được mà không cần hỏi lại không? Chỗ nào phải hỏi thì viết thêm vào đề.
5. **Cho hãng khác phản biện đề (lớp 0)** rồi sửa đề trước khi giao làm. *Vì đề là chỗ bếp trưởng dễ mù nhất: mình hiểu sai thì mình không thấy.*
6. **Tự phản biện trước khi trình Minh.** Mọi thiết kế, kế hoạch bếp trưởng trình Minh phải qua tám câu của `tieu-chuan/logic.md` trước. Không chờ Minh chỉ ra chỗ hở.

## B. Chọn phụ bếp

- Loại việc chưa đủ 5 dòng trong bảng điểm: mọi phụ bếp đang dùng được cùng làm một đề, rồi chấm mù. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Việc là quyết định lớn cần so phương án (chọn luồng ERP đầu tiên, tự xây hay dùng sẵn): luôn cho nhiều phụ bếp cùng làm, dù bảng điểm đã đủ.
- Đủ 5 dòng: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.
- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Mỗi lớp 3 lượt. Sau mỗi lượt: đọc hết phiếu chấm, với từng lỗi sửa hoặc bỏ kèm một câu lý do, ghi vào `tong-hop.md` theo lớp và lượt. Lượt sau người chấm đọc chính phần ghi này, nên ghi đủ để họ kiểm được.
- Lỗi người chấm báo "đóng sai" ở lượt sau: không được bỏ lần nữa. Sửa, hoặc ghi căn cứ mới.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Sau lớp 1 được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Lượt 1 của lớp N chấm `ban-gop-<N-1>.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, lượt 2 và 3 chấm và sửa tại chỗ trên file này. Tầng 4 sửa vào `ban-cuoi.md`.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo bảng ở luật C2 của quy trình, và chấm lại các lớp đó trên bản đã sửa, dùng `BAN=<tên bản>`.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, chỉ khi không còn lỗi Chặn trên bản sạch.
- Trước lớp 6 · Giao diện: đầu ra là trang, màn hình hay slide thì chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/`.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: một lượt chấm riêng trên `ban-gop-<số>.cai-loi.md`, lượt chính vẫn chấm bản sạch.

## D. Khi nào hỏi Minh

Chỉ hỏi trong ba trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Quyết định kinh doanh mà các phụ bếp chấm trái nhau và căn cứ không đủ phân xử.

Lỗi kỹ thuật còn Chặn sau một lần chấm lại thì không đẩy cho Minh: đổi người chấm, bổ sung căn cứ, hoặc thu hẹp phạm vi. *Vì Minh không có căn cứ kỹ thuật để phân xử, hỏi chỉ chuyển việc khó sang người duyệt.*

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`. Tìm nguyên nhân trước: lớp chấm để lọt, lớp thiếu nguồn, lỗi phát sinh do sửa sau khi lớp đã đóng, hay đề sai. Rồi sửa đúng chỗ gây ra: người chấm, căn cứ, luật sửa, hay đề.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A6 |

## Nhật ký

- 18/12/2026 · 2.2 · Gộp và sửa theo 3 lượt mỗi lớp; lỗi bị báo "đóng sai" không được bỏ lần nữa.
- 18/12/2026 · 2.1 · Theo phản biện của ChatGPT: cổng dữ liệu, ghi lớp bị ảnh hưởng và đóng lớp, lỗi kỹ thuật không đẩy cho Minh, tìm nguyên nhân lỗi lọt trước khi sửa.
- 18/12/2026 · 2.0 · Theo quy trình 4.0: lớp 0 phản biện đề, tự phản biện trước khi trình Minh, đổi phụ bếp khi để lọt, tầng 4 chỉ sửa hình thức, cài lỗi kiểm người chấm, truy lớp để lọt.
- 18/12/2026 · 1.1 · Đổi từ ba vòng sang năm lớp chấm theo quy trình 3.0: chọn phụ bếp theo lớp, chụp bản hiển thị trước lớp Giao diện.
- 18/12/2026 · 1.0 · Bản đầu, tách từ quy trình ra đề và chấm chéo 1.0 theo góp ý của Minh.
