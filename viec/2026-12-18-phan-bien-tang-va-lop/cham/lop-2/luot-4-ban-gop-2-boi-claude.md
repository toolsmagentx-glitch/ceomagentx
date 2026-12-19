<!-- Bản được chấm: ban-gop-2 · mã ccb620aa-e8fa55b6 · lớp 2 · lượt 4 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã ccb620aa-e8fa55b6 · **Lượt:** 4

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.2 đã đóng hai lỗi Chặn của lượt 3:
- Dòng "giữ kết quả" do bếp trưởng tự khai đã được thay bằng phiếu đối chiếu của một hãng khác Claude.
- Mã phiên bản đã gồm cả mã đề.

Bản không còn lỗi Chặn, nhưng còn bảy chỗ hở mức Nên sửa. Hai chỗ đáng sửa trước:
- Lý do "ba lượt" chưa áp cho phần mới thêm giữa lớp. Phần H và luật D của chính việc này đang rơi vào trường hợp đó.
- Lớp 6 không chạy tiếp được khi lớp 7 đã đủ lượt mà bản không đổi.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn: dòng "giữ kết quả" là lời khai, lệnh nhận không điều kiện | Bỏ lời khai. Thay bằng phiếu đối chiếu do hãng khác Claude đọc phần khác nhau. Không bắt lớp 7 chấm lại mọi lần | Đã đóng | `con_gia_tri` chỉ nhận ba đường: đóng đúng mã, chấm lại hết Chặn, hoặc phiếu đối chiếu ghi Giữ. `buoc_doi_chieu` từ chối Claude. Bài thử "lời khai giữ kết quả không được tính" cho thấy điều này. Lý do không bắt lớp 7 chấm lại đứng vững: câu lệnh đối chiếu dặn "Nghi ngờ thì ghi Chấm lại", và bảng C2 xếp câu chữ đổi vào lớp 7. Bản Minh duyệt nay luôn có một phiếu của người ngoài mang đúng mã. Còn một đường lách khi chạy đối chiếu lại (Nên sửa 2) |
| Chặn: đề đổi mà phiếu các lớp sau vẫn còn giá trị | Mã phiên bản gồm mã đề. `lam` và mọi lượt kiểm lớp 0 trên đề hiện tại | Đã đóng | `khoa` ghép mã bản với mã đề. `chuan_bi` kiểm `con_gia_tri 0` ở mọi lượt. Có bài thử "đề đổi thì mọi lớp hết giá trị". `tong-hop.md` đã ghi thứ tự chấm bù. Chưa rõ lớp 1 chấm bù trên bản nào (Nên sửa 3) |
| Nên sửa: sau lượt 5 không có lối ra | Dòng "mở lượt" kèm điều đã đổi | Đã đóng | Có bài thử "lượt 6 sau khi thu hẹp". Sơ đồ đầu quy trình vẫn ghi "tối đa lượt 5" (Nên sửa 7) |
| Nên sửa: `ra-de.md` bước 5 trái `bep-truong.md` B; "5 dòng" và "5 việc" | Một luật ở bep-truong B, mốc là 5 việc cùng loại | Đã đóng | Ba file nói khớp nhau |
| Nên sửa: thêm file luật mới giữa lớp 2, chưa có luật cho lời Minh nói thêm | Luật C7. Phần ra đề tính lượt 1 là lượt 3 | **Đóng sai (một phần)** | Luật mới chỉ áp cho lời Minh, và lệnh không thực thi. Phần H, sổ chạy và câu mới trong luật D vào bản ở lượt 4 theo phiếu lớp 0. Vì vậy cùng loại lỗi vẫn lặp lại ngay trong việc này. Xem Nên sửa 1 |
| Nên sửa: đếm Chặn dựa trên ô Mức đúng một chữ | Loại phiếu sai khung, đếm mọi ô bắt đầu bằng Chặn | Đã đóng | Trong `chan_trong`: "Chặn (cũ)" được đếm; mức lạ hoặc thiếu bảng thì phiếu bị loại; dòng "Không có" có các ô "—" không bị đếm |
| Nên sửa: lệnh không chặn lớp chỉ có Claude chấm | `kiem_nguoi_cham` từ chối | Đã đóng | Còn một nhánh bị bỏ qua (Gợi ý 2) |
| Gợi ý: thiếu ca "có dòng đóng mà chưa đủ 3 lượt" | Thêm ca | Đã đóng | — |
| Gợi ý: `kiem_nguon` bỏ qua file ở thư mục gốc | Khớp cả đuôi file | Đã đóng | Có ca `KHONG-CO.md` |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.** `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8. Áp trên sơ đồ đầu quy trình, phần B, C1 đến C7, F, H, `bep-truong.md` B và C, `ra-de.md` bước 3 và 5. Mã đã đọc: `khoa`, `ma_anh`, `chan_trong`, `lop_da_dong`, `moc`, `doi_chieu_giu`, `con_gia_tri`, `chuan_bi`, `buoc_cham` (nhánh lớp 6), `buoc_doi_chieu`, `buoc_kiem`, `kiem_nguoi_cham`, cùng bài thử.
- **Lớp 6 kẹt khi lớp 7 không đổi.** Lần theo mã:
  1. Lượt 3 xong, lớp 6 còn Chặn, lớp 7 hết Chặn.
  2. Bếp trưởng chụp lại ảnh, hoặc ghi "- Lớp 6 · mở lượt 4". `ban-cuoi.md` không đổi.
  3. `cham … 6` thấy `! dang_do 6` đúng, nên gọi `chuan_bi 7`.
  4. Với lớp 7, `khoa_luot 7 3` bằng `khoa 7`, và không có dòng mở lượt 4 cho lớp 7.
  5. Lệnh báo "đã đủ lượt trên đúng bản này" và `exit 1`. Lớp 6 không chạy.
- **Đối chiếu chạy lại.** `doi_chieu_giu` trả về đúng ngay khi gặp một phiếu ghi Giữ. Hàm không xét phiếu ghi Chấm lại cho cùng lớp và cùng mã mới. `buoc_doi_chieu` chỉ bỏ qua lớp đã `con_gia_tri`, nên sau một phiếu "Chấm lại" thì chạy lại được.
- **Lớp 1 chấm bù trên bản nào.** `tong-hop.md` ghi: bản làm duy nhất là quy trình 4.0, lưu ở `ban-lam/ban-a.md`, "trước đây tên là ban-gop-1". Khi thiếu `ban-gop-1.md`, `chuan_bi 1` báo: "Chỉ có một bản làm thì chép bản đó thành ban-gop-1.md".
- **Chi phí, tính lại.**
  - Không kể đối chiếu: 3 + 2 + 4 + 6 + 3 + 3 + 3 + 3 + 3 = 30, khớp với B.
  - `moc` chỉ nhận mã của lượt cuối và mã đã chấm lại, không nhận mã đã được giữ qua đối chiếu. Vì vậy cứ mỗi lần mở lớp sau, lệnh phải so lại từng lớp đã đóng với bản đóng lớp gốc.
  - Số cặp đối chiếu khoảng 1 + 2 + 3 + 4 + 5 = 15. Phần khác nhau dồn dần, nên tới `ban-cuoi.md` các lớp 1 đến 5 nhiều khả năng bị ghi Chấm lại.
- **`chan_trong`.** Đã thử trong đầu các ca: "Chặn (cũ)", "Không có." có dấu chấm, chữ đậm, bảng thiếu. Kết quả đều đúng chiều an toàn.
- **Phản biện mạnh nhất (câu 5):** "Bản Minh duyệt mang mã X mà không người ngoài nào đọc X." Bản này đã trả lời được: mỗi lớp còn giá trị cho X đều có phiếu đóng, phiếu chấm lại, hoặc phiếu đối chiếu mang đúng X, do hãng khác Claude viết. Chỗ còn hở là chạy đối chiếu lại tới khi được Giữ. Chỗ này chỉ xảy ra khi bếp trưởng chủ động hỏi ý thứ hai, nên xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C7; `bep-truong.md` C ("không thêm ý mới"); `tong-hop.md` lớp 2 lượt 3 ("lớp 2 chỉ đóng sớm nhất sau lượt 5"); `lop_da_dong` | Lỗi cũ, đóng sai một phần. Lý do có ba lượt là để lượt 3 bắt lỗi do lần sửa thứ hai sinh ra. Lý do này chỉ được giữ cho lời mới của Minh, và chỉ bằng lời. (a) Phần mới sinh ra vì đề đổi không thuộc C7. Ở việc này, phần H, sổ chạy, và câu "Lỗi Chặn phải nêu tình huống dùng bình thường" ở luật D vào bản ở lượt 4. Nếu đóng sau lượt 5 như `tong-hop.md` ghi, các phần này chỉ được lớp Logic soi hai lượt. Câu mới ở D lại chính là thước xếp mức của mọi lớp. (b) `lop_da_dong` chỉ đếm tổng số lượt. Bếp trưởng quên C7 và ghi dòng đóng sớm thì `kiem` vẫn cho qua | logic.md câu 2 (C7 và `tong-hop.md` trái với lý do ba lượt ở phần B), câu 3 | C7 áp cho mọi phần mới thêm vào giữa lớp, không chỉ lời Minh. Thêm dòng `- Lớp <số> · tính lượt từ <số> · <phần mới>` và cho `lop_da_dong` đọc dòng này: đòi lượt cuối trừ mốc cộng 1 không dưới 3. Ở việc này, ghi mốc lượt 4 cho phần H, sổ chạy và luật D |
| Nên sửa | Quy trình C2 ("Bếp trưởng không tự khai"), C4; `doi_chieu_giu`; `buoc_doi_chieu` | Phiếu đối chiếu đầu ghi Chấm lại. Bếp trưởng thấy sửa nhỏ nên chạy lại với `AI=gemini` để lấy ý thứ hai, việc mà C4 không cấm. Phiếu sau ghi Giữ là lệnh cho qua, vì `doi_chieu_giu` bỏ qua phiếu Chấm lại. Kết quả: không cần chấm lại, `tong-hop.md` không ghi lý do chọn, trái C2 và C4 | logic.md câu 2, câu 5 | Đã có phiếu Chấm lại cho cùng lớp và cùng mã mới thì chỉ phiếu chấm lại mới gỡ được. Hoặc `buoc_doi_chieu` từ chối đối chiếu lại một lớp đã có kết luận |
| Nên sửa | `buoc_cham` nhánh lớp 6; `chuan_bi` (kiểm "đã đủ lượt trên đúng bản này"); quy trình C5 | Sau lượt 3, lớp 7 hết Chặn, lớp 6 còn Chặn. Bếp trưởng làm đúng C5 cho lớp 6 mà không đổi `ban-cuoi.md`: chụp lại ảnh, hoặc đổi người và ghi dòng mở lượt cho lớp 6. `cham … 6` vẫn gọi `chuan_bi 7`, lớp 7 từ chối, cả lệnh dừng. Lớp 6 không mở được lượt 4 nên không đóng được. Lối duy nhất là ghi dòng mở lượt giả cho lớp 7, mà quy trình không nói | logic.md câu 2 (C5 nói đổi người hay đổi căn cứ là đủ để chạy tiếp), câu 8 | Lớp 7 đã đủ lượt trên đúng bản và hết Chặn thì `cham … 6` chỉ chạy lớp 6. Thêm ca thử: lớp 6 còn Chặn, chỉ đổi ảnh |
| Nên sửa | `tong-hop.md` ("lớp 1 chạy khi lớp 0 đã đóng"); `chuan_bi` lớp 1 ("chép bản đó thành ban-gop-1.md") | Thứ tự chấm bù có ghi, nhưng chưa nói lớp 1 chấm bản nào. Bản làm duy nhất là quy trình 4.0. Làm theo lời lệnh nhắc thì ba lượt lớp 1 rơi vào bản 4.0. Bản hiện tại chỉ nhận một phiếu chấm lại của một hãng, sau khi đối chiếu ghi Chấm lại. Như vậy tiêu chí "mỗi lớp ít nhất 3 lượt" chỉ đạt về hình thức ở lớp 1 | logic.md câu 8, câu 3 | Ghi vào `tong-hop.md`: `ban-gop-1.md` của lần chấm bù lập lại bằng `gop-file.sh` từ file hiện tại, kèm mã. Ba lượt lớp 1 chấm bản này. Sửa từ lớp 1 thì đối chiếu lại lớp 2 theo C2 |
| Nên sửa | Quy trình B ("Bản thật"); `khoa` lớp 6; `ma_anh` | Mã lớp 6 gồm mã ảnh, nhưng không có gì nối ảnh với bản được chụp. Ví dụ: `ban-cuoi.md` sửa bố cục theo lớp 6 lượt 2, bếp trưởng quên chụp lại. Lượt 3 chấm ảnh cũ dưới mã bản mới, phiếu đúng mã, lớp 6 đóng trên ảnh của bản khác. Đây là giả định ẩn "ảnh luôn chụp từ bản hiện tại" | logic.md câu 3 | Lúc chụp, ghi mã bản vào `anh/nguon.txt`. Lệnh từ chối lớp 6 khi mã này khác mã `ban-cuoi.md` hiện tại |
| Nên sửa | Quy trình B ("Không có ảnh thì lớp 6 không được kết luận Dùng được. Đầu ra là văn bản Markdown thì chấm trên bản GitHub hiển thị"); `cham_mot` | Việc kế tiếp là tài liệu Markdown. Lệnh chỉ gửi chữ thô, nên người chấm không xem được bản GitHub hiển thị: bảng, sơ đồ mermaid. Không rõ câu "không có ảnh" có áp cho Markdown không. Nếu áp, lớp 6 không bao giờ ra "Dùng được". Nếu không áp, lớp 6 chấm chữ thô mà quy trình gọi là bản hiển thị, trái AGENTS.md mục 1 ("Chưa xem được hiển thị thì nói rõ") | logic.md câu 2, câu 3 | Markdown cũng chụp bản GitHub hiển thị vào `anh/`, khổ máy tính và điện thoại. Hoặc ghi rõ: lớp 6 chấm chữ thô và phải nói chưa xem hiển thị |
| Nên sửa | Quy trình B ("khoảng 30 lượt, chưa kể lượt thêm và chấm lại do luật C2"); `mau/ke-hoach.md` ("× khoảng 30"); `moc` | Đối chiếu không phải "lượt thêm" mà gần như luôn có, vì lớp nào cũng sửa bản. `moc` không nhận mã đã được giữ, nên phần khác nhau dồn dần, tới `ban-cuoi.md` các lớp 1 đến 5 nhiều khả năng phải chấm lại. Tôi ước khoảng 10 đến 15 lượt đối chiếu, cộng tới 6 lượt chấm lại, tức khoảng 40 đến 50 lượt. Minh và mẫu kế hoạch đều dùng con số 30. Đề đặt tiêu chí chi phí để chặn thất bại "quy trình quá nặng", nên con số này cần đúng | logic.md câu 1, câu 3; đề mục 7, tiền nghiệm (1) | Ghi chi phí thành một khoảng, gồm đối chiếu và chấm lại dự kiến. Sửa `mau/ke-hoach.md` theo. Ghi lý do không đưa mã đã giữ vào `moc`: so dồn an toàn hơn nhưng tốn hơn |
| Nên sửa | Sơ đồ đầu quy trình ("lượt 4, tối đa lượt 5"); C5; `chuan_bi` | Phần Minh đọc ghi lượt 5 là trần. C5 và lệnh lại cho chạy lượt 6 trở đi sau khi thu hẹp phạm vi | logic.md câu 2 | Sửa sơ đồ: "lượt 4, 5; còn Chặn thì thu hẹp phạm vi rồi chấm tiếp (C5)" |
| Gợi ý | Quy trình F ("Lệnh tự từ chối khi: có lớp trước chưa đóng hoặc chưa có kết quả cho bản đang chấm") | Lệnh chỉ kiểm điều này ở lượt 1. Từ lượt 2, lệnh chỉ kiểm lớp 0, đúng theo thiết kế ở C2. Câu ở F nói quá điều lệnh làm | logic.md câu 2 | Viết thành "khi mở lượt 1 của một lớp" |
| Gợi ý | `chuan_bi` nhánh chấm chéo lớp 1 (trả về trước `kiem_nguoi_cham`) | Ngoài lớp. Khi `AI=claude` và người làm là các hãng khác, lớp 1 lượt 1 chỉ có Claude chấm, mà lệnh không báo | Quy trình B ("lớp nào cũng có hãng khác Claude") | Gọi `kiem_nguoi_cham 1` trước khi trả về "cheo" |
| Gợi ý | `ma_anh` | Ngoài lớp. Mã ảnh gồm đường dẫn tuyệt đối. Chuyển repo sang thư mục khác thì mã lớp 6 đổi và lớp mất giá trị | Sự thật kiểm được (`find "$VIEC/anh"` với `$VIEC` tuyệt đối) | Băm theo đường dẫn tương đối trong `anh/` |

## Điểm đáng giữ
- **Không còn lời khai.** Mọi lớp còn giá trị cho bản cuối đều có một phiếu mang đúng mã, do hãng khác Claude viết. Câu lệnh đối chiếu dặn "Nghi ngờ thì ghi Chấm lại". Phiếu chấm lại còn Chặn thắng phiếu đối chiếu, và có bài thử cho điều này.
- **Mã gồm cả mã đề, và bản gửi đi lấy từ bản chụp theo mã.** Đề đổi, hay file bị sửa giữa lúc chấm, đều làm phiếu cũ mất giá trị một cách tự động.
- **`chan_trong` lệch về phía an toàn.** Mức lạ, bảng thiếu hay dòng Chặn bỏ trống đều làm phiếu bị loại hoặc bị đếm là Chặn.
- **Đổi người ngay trong lượt.** Phiếu đã có của đúng phiên bản được giữ, và có bài thử cho cả lớp 6 chạy kèm lớp 7.
- **Phần H nói rõ giới hạn.** Hồ sơ chống nhầm lẫn, không chống cố ý làm giả. Thứ tự chứng minh bằng sổ do lệnh tự ghi giờ. Việc này tự loại mình khỏi bằng chứng cho điều 1.
- **Một nguồn cho luật chọn phụ bếp.** Luật chọn phụ bếp gom về `bep-truong.md` B, với một mốc là 5 việc cùng loại.
