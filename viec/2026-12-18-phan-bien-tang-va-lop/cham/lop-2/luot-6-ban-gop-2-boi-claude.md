<!-- Bản được chấm: ban-gop-2 · mã d1f9997f-9f5c461c · lớp 2 · lượt 6 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã d1f9997f-9f5c461c · **Lượt:** 6

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.4 không còn lỗi Chặn. Bản đã đóng đúng các ca mà phiếu lượt 5 nêu. Còn hai chỗ hở cùng gốc với lỗi cũ, cần sửa trước khi đóng lớp:
- Trần 5 lượt vẫn không xét lượt trước còn Chặn hay không. Ở chính việc này, lớp 0 đã ở lượt 8. Đề đổi lần nữa thì lệnh bắt thu hẹp phạm vi, dù lượt 8 không còn Chặn.
- Khoá Chấm lại chỉ chặn đúng mốc đã bị ghi Chấm lại. Lệnh vẫn đối chiếu được từ một mốc cũ hơn mà phần khác nhau chứa cùng chỗ đổi.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: C5 trái C7. `chuan_bi` đếm lượt từ lượt 1 nên từ chối lượt 6 của việc này | `chuan_bi` tính `tinh` kể từ `moc_luot`. C5 thêm câu "Số lượt ở đây tính từ phần mới nhất theo luật C7". Có bài thử "lượt i tính theo mốc" và "quá 5 lượt tính từ mốc" | Đóng sai | Ca nêu trong phiếu đã đóng: mốc 4 thì lượt 6 có `tinh` = 3 nên chạy được. Ca "lượt 4 sạch, bản không đổi" cũng chạy được lượt 5. Nhưng gốc lỗi còn nguyên: phép kiểm `TOI_DA` vẫn không xét lượt trước còn Chặn. Cách sửa (chính phiếu lượt 5 đề nghị) lại sinh lỗi khác: mỗi lần có phần mới thì trần dịch theo. Xem Nên sửa 1 |
| Nên sửa: khoá Chấm lại gắn theo mã mới | `moc` bỏ mã nào đã có phiếu đối chiếu ghi Chấm lại cho lớp đó. C2 ghi "kể cả khi bản đổi thêm" | Đã đóng | Lần theo ca X → Y (Chấm lại) → Z: X không còn là mốc. Nếu không còn mốc nào khác, lệnh báo phải chấm lại. Có bài thử "sửa thêm rồi đối chiếu lại vẫn phải chấm lại". Còn một biến thể từ mốc cũ hơn (Nên sửa 2) |
| Gợi ý: C3 nói lớp trước được kiểm "khi lớp này đóng" | C3 nay viết: kiểm lúc mở lượt 1 của lớp sau và ở bước `kiem`; giữa các lượt chỉ kiểm lớp 0 | Đã đóng | Khớp `chuan_bi` (nhánh lượt 1 gọi `kiem_cac_lop`, nhánh từ lượt 2 chỉ gọi `con_gia_tri 0`) và `buoc_kiem` |
| Gợi ý: lời khai `de-tho.md` không đổi | Ghi commit 7bc8c9b, sửa lần cuối trước lượt 1 lớp 0 | Đã đóng | Lớp 1 và người đối chiếu phần H kiểm lại được bằng Git |
| Gợi ý: phần H và đề nói phạm vi áp dụng rộng khác nhau | Phần H ghi lý do: việc thử chỉ chứng minh được tài liệu vận hành | Đã đóng | Phạm vi hẹp hơn đề, và nay có lý do |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 2, 3, 5, 8.
  - Áp trên: sơ đồ trong lớp, phần B, C1, C2, C3, C5, C7, F, H.
  - Mã đã đọc: `chuan_bi`, `moc_luot`, `lop_da_dong`, `xong_tren_ban`, `con_gia_tri`, `bi_bac`, `moc`, `doi_chieu_giu`, `buoc_doi_chieu`, `lop_bat_buoc`, `mot_doi_chieu`, `kiem_anh`, `chup_anh`, `khoa`, `chup_de`, `ma_nguon`, `mo_phieu`, cùng các ca thử ở mục 2 đến 5.
- **Trần 5 lượt không xét Chặn: lần theo lớp 0 của việc này.**
  1. Lớp 0 đã đóng ở lượt 8, không có dòng "tính lượt từ". `tong-hop.md` có các dòng mở lượt 6, 7, 8.
  2. Đề đổi, ví dụ lớp 1 lượt 3 chỉ ra một tiêu chí cần sửa. Theo C2, lớp 0 "chạy thêm lượt và đóng lại".
  3. `cham … 0` cho `chuan_bi`: n = 8, nên lượt = 9 và `tinh` = 9.
  4. Phép kiểm "bản chưa đổi" qua, vì đề đã đổi. Sau đó `[ 9 -le 5 ]` sai.
  5. Lệnh báo "Theo luật C5: thu hẹp phạm vi", dù lượt 8 không còn Chặn.
  - C5 viết "Sau lượt 5 **vẫn còn Chặn** thì phải thu hẹp phạm vi". Lệnh bỏ vế "còn Chặn".
  - Bếp trưởng thoát được theo hai cách, đều sai luật:
    - Ghi một dòng "thu hẹp" không có thật.
    - Ghi "tính lượt từ 9", rồi phải chạy ba lượt, trong khi C2 chỉ đòi chạy thêm lượt.
- **Trần dịch theo mốc C7.** Bếp trưởng sửa lỗi Chặn thường phải thêm một luật hay một mục, và C7 nói phần mới đó đặt lại mốc. Từ đó `TOI_DA` tính lại từ mốc mới, nên lối ra "thu hẹp phạm vi sau lượt 5" của C5 có thể không bao giờ tới. Việc này đã gặp chuyện đó: lượt 5 lớp 2, ChatGPT còn 6 Chặn. Theo C5 trước bản 5.4, lượt 6 phải kèm thu hẹp phạm vi. Nay lượt 6 chạy thẳng, vì `tinh` = 3.
- **Khoá Chấm lại từ mốc cũ hơn.** Lần theo một ca dùng bình thường:
  1. Lớp 1 đóng trên A, tức lượt cuối.
  2. Bản đổi thành B, chấm lại sạch trên B. Lúc này `moc` = {A, B}.
  3. Bản đổi thành C. `buoc_doi_chieu` chọn B vì gần nhất, và phiếu ghi Chấm lại. B bị loại khỏi `moc`.
  4. Trước khi chấm lại, bếp trưởng sửa thêm thành D. `moc` = {A}, vì A không có phiếu đối chiếu nào ghi Chấm lại.
  5. Lệnh đối chiếu A → D. Phần khác nhau vẫn chứa chỗ đổi từ B sang C, chính chỗ đã bị ghi Chấm lại.
  - Bảng C2 do máy áp chỉ chặn được nếu người đối chiếu ghi lại đúng số dòng. Bước này vẫn là tự khai.
- **Bảng C2 do lệnh áp.**
  - `lop_bat_buoc` đọc đúng cột số của bảng thụt lề. Dòng 1 chỉ lấy lớp 1; phần "lớp nào có căn cứ bị đổi" để cho người đối chiếu.
  - Phép `sed` đổi Giữ thành Chấm lại khớp với `dong_dc`, nên `moc` thấy kết luận đã bị đổi. Ca thử "lệnh tự đổi thành Chấm lại theo bảng C2" đúng.
- **Lớp 0 dùng mã nào.**
  - C1 định nghĩa: "Mã đề gồm cả nội dung các file nguồn", rồi viết "Lớp 0 dùng mã đề và mã lời gốc".
  - `khoa 0` lại băm `de-bai.md` thô, không qua `chup_de`.
  - Lệnh làm vậy là hợp lý, vì căn cứ của lớp 0 không phải các file nguồn. Chỉ câu chữ ở C1 nói khác lệnh.
- **Kết quả bị bác, ảnh và chấm bù.**
  - `bi_bac` được xét trong `con_gia_tri` và `moc`.
  - `kiem_anh` chạy trên bộ ảnh đã chụp, kiểm đủ hai khổ và mã trong `nguon.txt`.
  - Phiếu lớp 6 phải ghi tên từng ảnh.
  - Lớp 1 lượt 1 đòi bản làm từ `lam` hoặc dòng chấm bù.
  - Không thấy chỗ trái nhau giữa luật và lệnh.
- **Phép thử "kết quả bị bác không được mang sang bản sau".**
  - Vế đầu `grep -c … | grep -vc ':0'` chạy trên một file. `grep -c` khi đó không in tên file, nên vế này không đo được điều tên ca nói.
  - Ca vẫn đạt nhờ vế thứ hai: lớp 5 không có trong đề gửi người đối chiếu.
- **Phản biện mạnh nhất (câu 5):** "Lệnh có trần 5 lượt nhưng trần không gắn với Chặn, nên vừa chặn nhầm lớp sạch, vừa không chặn được lớp kẹt."
  - Lời phản biện này đúng ở cả hai chiều.
  - Nó không đánh đổ kết luận chính, vì bản cuối vẫn chỉ đóng khi lượt cuối hết Chặn. Trần chỉ là lối ra cho chi phí, không phải hàng rào chất lượng.
  - Vì vậy phiếu xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | `chuan_bi` (phép kiểm `TOI_DA`); quy trình C5 ("Số lượt ở đây tính từ phần mới nhất"); phần F ("hoặc quá 5 lượt"); `tong-hop.md` lớp 0 | Đóng sai lỗi cũ. Trần 5 lượt chỉ đếm lượt, không xét lượt trước còn Chặn. Chiều thứ nhất: lớp 0 của việc này ở lượt 8 đã sạch. Đề đổi thì lượt 9 bị bắt "thu hẹp phạm vi", trái C2 ("chạy thêm lượt lớp 0 và đóng lại"). Chiều thứ hai: mốc C7 đặt lại trần, nên lớp còn Chặn mà mỗi lần sửa thêm một mục thì không bao giờ phải thu hẹp phạm vi. Lượt 6 lớp 2 của việc này chạy không cần thu hẹp, dù lượt 5 ChatGPT còn 6 Chặn | logic.md câu 2 (C5 nói "vẫn còn Chặn", lệnh không xét; C2 trái lời báo của lệnh), câu 3 (giả định ẩn: lớp quá 5 lượt thì còn kẹt) | Tách hai phép đếm. `SO_LUOT` tính từ `moc_luot`, giữ như hiện nay. `TOI_DA` tính theo lượt tuyệt đối (hoặc từ dòng mở lượt gần nhất), và chỉ đòi dòng mở lượt khi phiếu lượt trước còn Chặn (`! het_chan`). Viết C5 và F đúng như thế. Thêm hai ca thử: lớp sạch ở lượt 8, đề đổi, thì lượt 9 chạy được; lớp còn Chặn ở lượt 5, có dòng "tính lượt từ 5", thì lượt 6 vẫn cần dòng thu hẹp |
| Nên sửa | `moc`, `buoc_doi_chieu`; quy trình C2 ("Phiếu đã ghi Chấm lại thì không đối chiếu lần nữa từ bản cũ đó") | Khoá Chấm lại chỉ loại đúng mốc bị ghi Chấm lại. Mốc cũ hơn vẫn dùng được. Ca A (lượt cuối) → B (chấm lại sạch) → C (đối chiếu từ B ghi Chấm lại) → D: lệnh đối chiếu A → D, phần khác nhau chứa chỗ đã bị ghi Chấm lại, và lần gọi mới có thể ghi Giữ | logic.md câu 2 (C2 nói chỉ phiếu chấm lại mới gỡ được), câu 3 (giả định ẩn: chỉ có một mốc) | Khoá theo lớp, không theo mốc. Lớp L có phiếu đối chiếu ghi Chấm lại thì mọi đối chiếu sau đó cho lớp L đều bị từ chối, cho tới khi có phiếu chấm lại sạch lập sau phiếu đó. Một cách làm: `moc` bỏ mọi mã có trước phiếu Chấm lại gần nhất của lớp, xét theo thứ tự trong `so-chay.txt`. Thêm ca thử A → B → C → D như trên |
| Gợi ý | Quy trình C1 ("Lớp 0 dùng mã đề và mã lời gốc") | C1 vừa định nghĩa mã đề gồm cả nguồn. Nhưng `khoa 0` băm `de-bai.md` thô, nên đọc C1 sẽ hiểu lớp 0 hết giá trị khi một file nguồn đổi, trong khi lệnh vẫn giữ | logic.md câu 2 | Viết: "Lớp 0 dùng mã của `de-bai.md` (không kèm nguồn) và mã lời gốc", kèm một vế lý do: căn cứ của lớp 0 không phải các file nguồn |
| Gợi ý | `cong-cu/thu-chay-viec.sh`, ca "kết quả bị bác không được mang sang bản sau" | Vế đầu dùng `grep -c` trên một file, nên lọc `':0'` không có nghĩa. Ca chỉ đứng nhờ vế thứ hai | logic.md câu 1 (tên ca nói nhiều hơn điều vế đầu kiểm) | Bỏ vế đầu. Hoặc kiểm thẳng: không có phiếu đối chiếu nào mang mã mới mà có dòng lớp 5 |

## Điểm đáng giữ
- **Bảng C2 có số dòng và do lệnh áp.** Người đối chiếu chỉ ghi dòng nào bị đổi, còn lớp nào phải chấm lại thì máy suy ra. Cách này bỏ được phần phán đoán dễ sai nhất, đúng ý luật C2 "người vừa sửa dễ tin sửa của mình vô hại".
- **Kết quả bị bác không đi tiếp.** `bi_bac` được xét ở cả `con_gia_tri` và `moc`, nên một lần chấm lại ra Chặn làm mất giá trị của mã đó ở mọi đường.
- **Lớp 0 có một điều kiện duy nhất.** `lam`, `chuan_bi` và chấm lại đều dùng `con_gia_tri 0` trên đề và lời gốc hiện tại. Lớp 0 không đi đường tắt qua đối chiếu.
- **Mã đề gồm nội dung nguồn.** SOP hay tài liệu gốc đổi thì phiếu cũ tự hết giá trị. Lượt đang dở cũng không bù phiếu trên nguồn đã đổi.
- **Đếm lượt theo mốc C7 và câu C3 nay khớp với mã.** Đây là nền để sửa Nên sửa 1, chỉ cần tách trần ra khỏi phép đếm này.
