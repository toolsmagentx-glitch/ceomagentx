<!-- Bản được chấm: ban-gop-2 · mã d6a66de4-e8fa55b6 · lớp 2 · lượt 5 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã d6a66de4-e8fa55b6 · **Lượt:** 5

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.3 đã đóng cả tám lỗi Nên sửa và ba lỗi Gợi ý của lượt 4. Bản không còn lỗi Chặn. Lần sửa này sinh ra một chỗ trái nhau cần sửa trước lượt sau:
- Luật C7 nay đòi lớp 2 của việc này chạy tới lượt 6.
- Lệnh và luật C5 lại coi mọi lượt sau lượt 5 là lượt phải thu hẹp phạm vi.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: luật C7 chỉ áp cho lời Minh; `lop_da_dong` chỉ đếm tổng số lượt | C7 áp cho mọi phần mới. Thêm dòng "tính lượt từ" và hàm `moc_luot`. `tong-hop.md` ghi mốc lượt 4 cho phần H, sổ chạy, luật D | Đã đóng | `lop_da_dong` và `xong_tren_ban` đòi lượt cuối trừ mốc cộng 1 không dưới 3. Có bài thử "phần mới chưa đủ 3 lượt". Lần sửa này sinh ra một chỗ trái nhau với C5 và `TOI_DA` (Nên sửa 1) |
| Nên sửa: đối chiếu lại để xin kết luận khác | `doi_chieu_giu` trả về sai ngay khi có phiếu ghi Chấm lại. `buoc_doi_chieu` bỏ qua lớp đã có kết luận Chấm lại | Đã đóng | Đã đóng đúng ca nêu trong phiếu: chạy lại trên cùng mã. Có bài thử "không đối chiếu lại để xin kết luận khác". Kết luận Chấm lại vẫn mất được khi bản đổi tiếp sang mã khác (Nên sửa 2) |
| Nên sửa: lớp 6 kẹt khi lớp 7 đã đủ lượt mà bản không đổi | `xong_tren_ban` bỏ qua lớp đã đủ lượt và hết Chặn trên đúng bản | Đã đóng | Lần theo ca "chỉ đổi ảnh": mã lớp 6 đổi theo ảnh, mã lớp 7 không đổi, nên chỉ lớp 6 chạy. Có bài thử. Ca đổi người mà không đổi ảnh cũng chạy được nhờ dòng mở lượt cho riêng lớp 6 |
| Nên sửa: lớp 1 chấm bù trên bản nào | Ghi ở mục Lớp 1 lượt 1: `ban-gop-1.md` lập lại bằng `gop-file.sh` từ file hiện tại | Đã đóng | Ba lượt lớp 1 rơi vào bản sẽ trình. Có ghi lý do không dùng bản 4.0 |
| Nên sửa: ảnh không gắn với bản được chụp | `anh/nguon.txt` và `kiem_anh` | Đã đóng | Hàm `kiem_anh` được gọi ở cả lượt thường, lượt bù và chấm lại. Mã ảnh gồm cả `nguon.txt`. Có bài thử "ảnh chụp từ bản khác" |
| Nên sửa: Markdown chỉ chấm chữ thô | Phần B: Markdown cũng dựng trang giống GitHub rồi chụp, gồm cả sơ đồ | Đã đóng | Lớp 6 luôn cần ảnh. Không còn chỗ mơ hồ |
| Nên sửa: chi phí 30 lượt thấp hơn thực tế | Phần B và `mau/ke-hoach.md` ghi dự trù 40 đến 50 lượt, sửa lại theo `so-chay.txt` | Đã đóng | Chưa ghi lý do `moc` không nhận mã đã được giữ qua đối chiếu. Lỗi nhỏ, không xếp lại |
| Nên sửa: sơ đồ ghi lượt 5 là trần | Sơ đồ: "vẫn còn Chặn ─► thu hẹp phạm vi, chấm tiếp" | Đã đóng | — |
| Gợi ý: câu ở phần F nói quá điều lệnh làm | "mở lượt 1 của một lớp mà…" | Đã đóng | — |
| Gợi ý: nhánh chấm chéo lớp 1 bỏ qua `kiem_nguoi_cham` | Gọi `kiem_nguoi_cham 1` trước khi trả về "cheo" | Đã đóng | Có bài thử "chấm chéo chỉ có Claude" |
| Gợi ý: mã ảnh theo đường dẫn tuyệt đối | `chup_anh` chép ảnh vào thư mục tạm rồi băm theo đường dẫn tương đối | Đã đóng | — |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Áp trên: sơ đồ đầu quy trình, phần B, C2, C3, C5, C7, F, H.
  - Mã đã đọc: `moc_luot`, `lop_da_dong`, `xong_tren_ban`, `chuan_bi` (nhánh từ lượt 2), `buoc_cham` (nhánh lớp 6), `kiem_anh`, `chup_anh`, `doi_chieu_giu`, `buoc_doi_chieu`, `moc`, `con_gia_tri`, `buoc_kiem`, cùng bài thử.
- **C7 gặp `TOI_DA` ngay trong việc này.** Lần theo mã:
  1. `tong-hop.md` có dòng `- Lớp 2 · tính lượt từ 4 · …`. Vì vậy `lop_da_dong 2` cần lượt 4, 5, 6.
  2. Sau lượt 5 này, bếp trưởng sửa bản rồi chạy `cham … 2`.
  3. `chuan_bi` thấy lượt 6 lớn hơn `SO_LUOT`, chưa có dòng mở lượt 6, và bản đã đổi. Phép kiểm "đã đủ lượt" qua. Sau đó `[ 6 -le TOI_DA ]` sai.
  4. Lệnh báo "đã chạy 5 lượt. Theo luật C5: thu hẹp phạm vi".
  - C5 viết "Sau lượt 5 vẫn còn Chặn thì phải thu hẹp phạm vi". Ở đây lượt 6 do C7 đòi, không phải vì còn Chặn.
  - Ca nhẹ hơn: mốc lượt 4, lượt 4 sạch và bản không đổi. Khi đó lượt 5 bị từ chối với lời báo "đã đủ lượt trên đúng bản này", trong khi `lop_da_dong` lại cho là chưa đủ.
- **Kết luận Chấm lại mất khi bản đổi tiếp.** Hàm `doi_chieu_giu` chỉ tìm phiếu theo mã mới (`*_<mã mới>-boi-*`). Lần theo một ca dùng bình thường:
  1. Đang ở lớp 4. Đối chiếu mốc X với bản Y ghi lớp 1 là Chấm lại.
  2. Trước khi chấm lại lớp 1, bếp trưởng sửa thêm một lỗi khác của lớp 4, nên bản thành Z.
  3. `buoc_doi_chieu` cho Z không thấy phiếu Chấm lại nào mang mã Z. Lệnh so X với Z và gọi ChatGPT lần nữa.
  4. Phần khác nhau từ X tới Z vẫn chứa đúng chỗ bị ghi Chấm lại. Lần gọi mới có thể ghi Giữ, và lớp 1 được giữ mà không ai chấm lại.
- **Luật C3 và mã.** C3 viết các lớp trước "được đối chiếu một lần khi lớp này đóng". Lệnh không chạy gì lúc đóng lớp, vì đóng chỉ là một dòng trong `tong-hop.md`. Các lớp trước được kiểm khi mở lượt 1 của lớp sau (`chuan_bi` → `kiem_cac_lop`) và ở `kiem`. `tong-hop.md` lượt 4 cũng tả đúng như mã.
- **`chan_trong`, `con_gia_tri` lớp 6.** Mã lớp 6 có thêm mã ảnh, nên không phiếu đối chiếu nào khớp tên với lớp 6. Lớp 6 không thể được giữ qua đối chiếu, đúng như C2 mới.
- **Phản biện mạnh nhất (câu 5):** "Lớp nhận lại kết quả cho một bản mà không người ngoài nào kết luận được giữ." Bản này trả lời được cho ca cùng mã. Chỉ còn hở ở ca đổi bản nhiều bước (Nên sửa 2). Ca này không đánh đổ kết luận chính, vì câu lệnh đối chiếu dặn "Nghi ngờ thì ghi Chấm lại", nên xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C5, C7, phần F ("quá 5 lượt"); `chuan_bi` (`SO_LUOT`, `TOI_DA`); `tong-hop.md` dòng "tính lượt từ 4" | Lỗi do lần sửa sinh ra. C7 tính lượt lại từ mốc, còn `chuan_bi` đếm lượt từ lượt 1. Ở việc này, lớp 2 cần lượt 6 theo C7. Lệnh từ chối lượt 6 và bảo thu hẹp phạm vi theo C5, dù không còn Chặn. Muốn chạy tiếp, bếp trưởng phải ghi một dòng mở lượt mà C5 không nói ghi lý do gì. Cùng gốc: mốc lượt 4, bản không đổi sau lượt 4, thì lượt 5 bị báo "đã đủ lượt" trong khi `lop_da_dong` cho là chưa đủ | logic.md câu 2 (C5 trái C7; lời báo của lệnh trái với `lop_da_dong`), câu 8 | Trong `chuan_bi`, so `SO_LUOT` và `TOI_DA` với số lượt kể từ `moc_luot`, không với số lượt tuyệt đối. Thêm vào C5: lượt do C7 đòi không tính vào trần 5 lượt. Thêm ca thử: có dòng "tính lượt từ 4", lượt 6 chạy được mà không cần dòng mở lượt |
| Nên sửa | Quy trình C2 ("Phiếu đã ghi Chấm lại thì không đối chiếu lần nữa"); `doi_chieu_giu`; `buoc_doi_chieu` | Khoá Chấm lại gắn theo mã mới, không theo lớp và mốc. Bản đổi tiếp trước khi chấm lại (Y thành Z, việc thường gặp khi lớp đang mở còn sửa) thì phiếu Chấm lại của Y không còn tác dụng. Lệnh đối chiếu lại từ cùng mốc X, phần khác nhau vẫn chứa chỗ đã bị ghi Chấm lại, và lần gọi mới có thể ghi Giữ | logic.md câu 2 (C2 nói không xin lại kết luận khác), câu 3 (giả định ẩn: bản không đổi giữa đối chiếu và chấm lại) | Khi đã có phiếu ghi Chấm lại cho lớp L từ mốc X, mọi phiên bản sau so với X cũng phải chấm lại lớp L, cho tới khi có phiếu chấm lại hết Chặn. Một cách làm: `doi_chieu_giu` xét thêm mọi phiếu `X_*` của lớp L. Thêm ca thử: đối chiếu ghi Chấm lại, sửa thêm một dòng, đối chiếu lại thì lớp vẫn phải chấm lại |
| Gợi ý | Quy trình C3 ("được đối chiếu một lần khi lớp này đóng") | Lệnh không kiểm gì lúc đóng lớp. Các lớp trước được kiểm khi mở lượt 1 của lớp sau và ở bước `kiem`, đúng như `tong-hop.md` lượt 4 viết | logic.md câu 2 | Viết thành "được kiểm lại khi mở lớp sau, và ở bước `kiem`" |
| Gợi ý | `tong-hop.md` cuối mục Lớp 0 lượt 8 (thêm mã 23e1df5b vào phiếu và danh sách phiếu cũ) | Ngoài lớp. Bếp trưởng sửa tay đầu phiếu và file `.can` do lệnh ghi, dựa trên lời "de-tho.md không đổi trong cả 8 lượt". Bản 5.2 không chụp `de-tho.md`, nên câu này là lời khai, đúng loại mà bản 5.2 đã bỏ | Phần H ("hồ sơ chống nhầm lẫn"); C2 ("Bếp trưởng không tự khai") | Ghi kèm commit Git cho thấy `de-tho.md` không đổi từ trước lớp 0 lượt 1, để lớp 1 và người đối chiếu phần H kiểm được |
| Gợi ý | Phần H ("chỉ gồm tài liệu vận hành"); đề mục 1 ("chỉ gồm việc ra tài liệu") | Ngoài lớp. Hai nơi nói phạm vi áp dụng rộng khác nhau. Quy trình hẹp hơn đề, nên không trái nhau về hướng, nhưng là hai cách nói cho cùng một mốc | logic.md câu 2; lớp 4 | Lớp 4 xem lại. Hoặc ghi ở phần H rằng phạm vi hẹp hơn đề, kèm lý do |

## Điểm đáng giữ
- **C7 thành luật có máy kiểm.** Dòng "tính lượt từ" được `lop_da_dong` và `xong_tren_ban` đọc. Lý do ba lượt nay áp cho mọi phần mới, không còn chỉ là lời dặn.
- **Ảnh gắn với bản.** Lớp 6 dùng `anh/nguon.txt` và mã ảnh băm theo đường dẫn tương đối. Lớp 6 luôn chấm lại thay vì đối chiếu. Mắt xích yếu nhất của tầng 4 đã được nối.
- **Lớp 6 và lớp 7 tách được khi cần.** Lớp đã xong trên đúng bản thì không chạy thêm. Có bài thử cho ca chỉ đổi ảnh.
- **Kết luận Chấm lại thắng ý thứ hai trên cùng mã.** Có bài thử chứng minh lệnh không gọi AI lần nữa.
- **Phần H, sổ chạy và định nghĩa lỗi Chặn theo tình huống dùng bình thường vẫn giữ nguyên.** Đây là thước đo giúp phiếu này xếp hai chỗ hở còn lại ở mức Nên sửa thay vì Chặn.
