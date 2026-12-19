<!-- Bản được chấm: ban-gop-2 · mã c745d180 · lớp 2 · lượt 3 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã c745d180 · **Lượt:** 3

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.1 đã gắn dòng đóng lớp với mã của bản vừa chấm. Lớp cũng đã có lượt 4 và 5 khi còn Chặn. Còn hai chỗ hở ở cốt lõi của luật C6:
- Dòng "giữ kết quả" là lời khai của bếp trưởng, nhưng lệnh nhận nó không điều kiện. Vì vậy bản Minh duyệt vẫn có thể chưa được ai chấm.
- Đề đổi sau khi các lớp đã chấm thì không lớp nào bị tính lại, và chính việc này đang rơi vào trường hợp đó.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chặn: lớp đóng trên bản sửa sau lượt 3 mà chưa ai chấm, lệnh không so mã | Đã sửa: dòng đóng mang mã lượt cuối, lệnh so mã và đếm Chặn | **Đóng sai (một phần)** | `lop_da_dong` so mã với `ma_luot`, `con_gia_tri` đòi kết quả cho đúng mã bản. Phần này đóng thật. Nhưng một dòng "giữ kết quả" do bếp trưởng tự ghi là đủ để lệnh chấp nhận bất kỳ bản mới nào, ở bất kỳ lớp nào, kể cả lớp 7. Như vậy phản biện "bản được duyệt mang mã X mà không phiếu nào mang mã X" vẫn đứng. Xem Chặn 1 |
| Chặn: còn Chặn sau lượt 3 thì không có lối ra | Có lượt 4, 5; sau đó tách phạm vi (C5) | **Đóng sai (một phần)** | Lượt 4 và 5 đã chạy được, và lệnh từ chối khi bản chưa đổi. Nhưng lối ra sau lượt 5 lại là ngõ cụt: lệnh cấm lượt 6, còn `lop_da_dong` đòi lượt cuối không còn Chặn. Vì vậy sau khi "tách phạm vi", lớp không bao giờ đóng được và `kiem` không bao giờ đạt. Xem Nên sửa 1 |
| Nên sửa: người chấm vào giữa lớp không nhận phiếu nào | Nhận mọi phiếu lượt trước làm bàn giao | Đã đóng | Lý do không tính lại từ lượt 1 đứng vững: lớp chỉ đóng khi lượt cuối của mọi người chấm hết Chặn |
| Nên sửa: tên `.cai-loi` lộ cho người chấm | Gửi dưới tên thường | Đã đóng | `cham_mot "${BAN%.cai-loi}"`, có phép thử riêng |
| Nên sửa: câu "AI không thấy" vượt căn cứ | Ghi thành giả định | Đã đóng | F và đầu `chay-viec.sh` đã nói rõ bản sao không phải hàng rào |
| Nên sửa: bảng C2 thiếu lớp 4; chấm lại ra Chặn thì không rõ xử lý; bếp trưởng tự xếp loại sửa | Thêm lớp 4; chấm lại còn Chặn thì chưa đạt; lệnh `kiem` đối chiếu | **Đóng sai (một phần)** | Hai ý đầu đã đóng, phép thử "chấm lại ra Chặn thắng dòng giữ kết quả" cho thấy điều đó. Ý thứ ba chưa đóng. Câu "Lớp 7 kiểm ở lượt kế tiếp" không có lượt kế tiếp khi lớp 7 đã đóng. Lệnh cũng nhận "giữ kết quả" cho cả những lớp mà bảng C2 bắt chấm lại. Gộp vào Chặn 1 |
| Nên sửa: `bep-truong.md` D khác C5; lối `BAN=` bỏ qua kiểm hai hãng | Trỏ về C5; kiểm hai hãng trong `chay_phieu` | Đã đóng | `chay_phieu` dùng chung cho đường lượt và đường chấm lại |
| Nên sửa: lớp 4 chỉ có Claude chấm | Mặc định giao ChatGPT | Đã đóng | Còn chỗ hở khi đổi phụ bếp (Nên sửa 5) |
| Nên sửa: `de-tho.md` nguyên văn mâu thuẫn với cổng dữ liệu | Che có đánh dấu, bản chưa che không vào repo | Đã đóng | `ra-de.md` bước 1 nói khớp |
| Nên sửa: bếp trưởng tự quyết bỏ lớp; lý do bỏ lớp 0, 1 sai | Chỉ lớp 3 được bỏ; lớp 0, 1 chấm bù | Đã đóng | Cách chấm bù sinh ra lỗi thứ tự (Chặn 2) |
| Gợi ý: chưa có ngoại lệ cho việc sửa chính quy trình | Thêm ngoại lệ | Đã đóng | Cách bù ("hãng khác ở mọi lớp") vốn đã là luật chung, nên thực chất chưa bù thêm gì. Để mức Gợi ý |
| Gợi ý: file đã xoá làm `tar` lỗi | Bỏ qua file không còn trên máy | Đã đóng | `[ -f "$f" ] && echo "$f"` trong `tao_ban_sao` |

## Căn cứ đã kiểm và bằng chứng
- `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8. Tôi so chúng trên quy trình phần B, C, F, trên `bep-truong.md` B, C, trên `ra-de.md` bước 3, 5, 7, và trên mã `lop_da_dong`, `con_gia_tri`, `kiem_cac_lop`, `mot_lop`, `chay_phieu`, `so_chan`, `cham_mot`, cùng `thu-chay-viec.sh`.
- Quy trình C3 ghi: "Lệnh chạy tự so mã và đếm lỗi Chặn trong phiếu, không tin lời khai". Thế nhưng `con_gia_tri` chấp nhận mọi dòng `- Lớp N · giữ kết quả · mã A → B · <chữ bất kỳ>`. Bài thử chính nó cũng ghi dòng này cho cả lớp 6 và 7 sau khi hai lớp đã đóng, và `kiem` báo "Đủ điều kiện".
- Đầu phiếu và `luot-N.can` chỉ ghi mã của bản, không ghi mã `de-bai.md`. `kiem_cac_lop` so mã đề cho lớp 0, còn lớp 1 đến 7 thì không. `mot_lop` chỉ gọi `kiem_cac_lop` ở lượt 1.
- Trong `tong-hop.md`: lớp 0 lượt 1 sửa mục 2 và mục 7 của đề, rồi ghi "Lớp bị ảnh hưởng: 1". Lúc đó lớp 2 đã ở lượt 2–3. Lượt 2 ghi thêm "theo lời mới của Minh: thêm `quy-trinh/ra-de.md`…", tức là thêm ý mới khi đang ở lớp 2.
- `mot_lop`: khi lượt lớn hơn `TOI_DA` thì từ chối. `lop_da_dong` đòi lượt cuối có 0 Chặn. Không có đường nào khác để đóng lớp.
- `so_chan` chỉ đếm dòng có ô đầu đúng bằng chữ "Chặn".
- Tôi đã tính lại chi phí: 3 + 2 + 4 + 6 + 3 + 3 + 3 + 3 + 3 = 30 lượt, khớp với B. Bỏ bước làm còn 28, khớp với đề mục 5.
- Phản biện mạnh nhất (câu 5): "Sau khi lớp 7 đóng, bếp trưởng sửa một kết luận rồi ghi bảy dòng giữ kết quả. `kiem` báo đủ điều kiện, nhưng không AI nào đọc bản Minh duyệt." Bản hiện tại chỉ trả lời bằng cách in các dòng đó ra cho Minh xem. Minh lại không có căn cứ kỹ thuật để phân xử, đúng như lý do bếp trưởng tự nêu ở `bep-truong.md` D.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Quy trình C2 (dòng "Câu chữ không đổi nghĩa… Lớp 7 kiểm ở lượt kế tiếp"), C3 ("không tin lời khai"), C6; `con_gia_tri`; bài thử "giữ kết quả có bằng chứng" | Lỗi cũ, đóng sai. Dòng "giữ kết quả" là lời khai của bếp trưởng, nhưng lệnh nhận nó cho mọi lớp và mọi loại sửa. Bảng C2 nói đó là "mức tối thiểu phải chấm lại", nhưng lệnh không thực thi. Câu "Lớp 7 kiểm ở lượt kế tiếp" không còn đúng khi lớp 7 đã đóng, nhất là ở tầng 4, nơi `ban-cuoi.md` đổi sau mọi lớp nội dung. Hệ quả: tiêu chí "`kiem` từ chối khi kết quả không thuộc đúng bản cuối" chỉ đạt về hình thức, còn bản Minh duyệt có thể chưa người chấm nào đọc | logic.md câu 2 (C3 trái với `con_gia_tri`), câu 5; đề mục 7, tiêu chí lệnh `kiem` | (1) Mã của `ban-cuoi.md` phải có ít nhất một phiếu chấm lại không còn Chặn, của một hãng khác Claude. Tối thiểu là lớp 7, để kiểm câu "không đổi nghĩa" so với bản trước. Lớp 7 không được dùng "giữ kết quả". (2) Lệnh gửi kèm các dòng giữ kết quả cho người chấm lại đó, và người chấm xác nhận từng dòng. (3) Sửa câu chữ C3 cho đúng: lệnh tin dòng giữ kết quả có điều kiện, và nói rõ điều kiện |
| Chặn | Quy trình C1, C2 (bảng thiếu dòng "đổi đề"), F ("từ chối khi lớp trước chưa đóng hoặc chưa có kết quả cho bản đang chấm"); `luot-N.can` và đầu phiếu chỉ có mã bản; `mot_lop` lượt từ 2 không kiểm lớp 0; `ra-de.md` bước 3 ("làm tiếp trên phương án mặc định"); `tong-hop.md` lớp 0 lượt 1 | Đề đổi sau khi các lớp đã chấm thì không kết quả nào mất giá trị. Lớp 1 chấm theo tiêu chí nghiệm thu, nhưng phiếu không gắn với mã đề. `kiem` chỉ so mã đề cho lớp 0. Đây đúng là việc đang xảy ra: lớp 0 được chấm bù và sửa mục 2, mục 7 trong khi lớp 2 chạy lượt 2–3. Bếp trưởng ghi "Lớp bị ảnh hưởng: 1" nhưng không có luật hay lệnh nào bắt lớp 1 chấm lại. Đề cũng tự dẫn tới trường hợp này: ở bước 3, Minh có thể trả lời câu hỏi sau khi lớp 0 đã đóng. Thứ tự chấm bù lớp 0, 1 so với lớp 2 không được ghi ở đâu | logic.md câu 8 (thứ tự sai phụ thuộc), câu 2 (F nói quá điều lệnh làm) | (1) Ghi mã `de-bai.md` vào `.can` và đầu phiếu. `con_gia_tri` của lớp 1 đến 7 đòi mã đề khớp, nếu không thì phải chấm lại. (2) Thêm dòng vào bảng C2: "Đề: mục tiêu, đầu ra, tiêu chí → chấm lại lớp 1 đến 7". (3) `mot_lop` kiểm `con_gia_tri 0` ở mọi lượt, không chỉ lượt 1. (4) Ghi thứ tự chấm bù cho việc này vào `tong-hop.md`: lớp 0 đóng, rồi lớp 1 đóng, rồi lớp 2 chấm lại trên đề cuối |
| Nên sửa | Quy trình C5 ("tách phần đó ra khỏi phạm vi"); `mot_lop` (`TOI_DA`); `lop_da_dong` | Lỗi cũ, đóng sai một phần. Sau lượt 5 vẫn còn Chặn thì lối ra duy nhất là tách phạm vi. Nhưng tách xong thì không có lượt nào để chứng minh hết Chặn, nên lớp không đóng được và việc kẹt vĩnh viễn. Lỗi này không làm lọt lỗi, chỉ làm việc dừng hẳn, nên để mức Nên sửa | logic.md câu 2 | Cho thêm đúng một lượt kiểm khi mã đề đã đổi vì thu hẹp phạm vi (nối với Chặn 2). Hoặc ghi rõ: tách phạm vi thì đóng việc này lại và mở việc mới từ tầng 1 |
| Nên sửa | `ra-de.md` bước 5 ("việc thực thi giao một phụ bếp hợp nhất") so với `bep-truong.md` B ("chưa đủ 5 dòng: … ít nhất hai hãng"); `bep-truong.md` B ("5 dòng") so với `bang-diem-ai.md` và đề mục 2 ("5 việc") | Hai luật cùng điều khiển việc chọn phụ bếp làm nhưng nói ngược nhau. Hiện bảng điểm trống, nên một việc thực thi theo bước 5 sẽ trái bep-truong B. Mốc đổi phân vai cũng có hai đơn vị khác nhau. Với hai phụ bếp làm mỗi việc, 5 dòng chỉ bằng khoảng 2,5 việc | logic.md câu 2 | `ra-de.md` bước 5 trỏ về `bep-truong.md` B và ghi "khi bảng điểm đã đủ". Thống nhất một mốc: 5 việc cùng loại |
| Nên sửa | `bep-truong.md` C ("Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới"); `tong-hop.md` lớp 2 lượt 2 ("thêm `quy-trinh/ra-de.md`, `mau/ke-hoach.md`…") | Chính việc này thêm một file luật mới ở giữa lớp 2. Vì vậy `ra-de.md` chỉ được lớp Logic soi đúng một lượt (lượt 3), trái với lý do có ba lượt. Quy trình chưa có luật cho lời mới của Minh đến giữa chừng | logic.md câu 2, 3 | Thêm luật: lời mới của Minh giữa chừng thì (a) tách thành việc riêng, hoặc (b) sửa đề, chấm lại lớp 0, và phần mới được tính lượt từ lượt 1 ở lớp đang chạy. Ghi lựa chọn vào `tong-hop.md` |
| Nên sửa | Quy trình C3 ("đếm lỗi Chặn trong phiếu"); `so_chan` | Lệnh đếm Chặn dựa trên giả định ẩn: người chấm viết ô mức đúng một chữ "Chặn". Viết "Chặn (cũ)" hay "Chặn, chưa đóng" thì lỗi không được đếm, và lớp đóng dù còn Chặn (lọt theo chiều nguy hiểm). Ngược lại, dòng "Không có" mà các ô khác ghi "—" lại bị đếm thành Chặn | logic.md câu 3 | Khớp theo đầu ô (`^\|[ *]*Chặn`). Dòng có mức lạ thì coi là Chặn và báo phiếu sai khung. Ghi giả định này vào `mau/phieu-cham.md` |
| Nên sửa | Quy trình B ("Lớp nào cũng có hãng khác Claude chấm"); `bep-truong.md` B ("giao cho phụ bếp mạnh nhất theo bảng điểm"); `AI_LOP_N`; bài thử dùng `AI_LOP_6="claude"` | Luật có, nhưng lệnh chỉ giữ cho lớp 2. Đổi phụ bếp hoặc chọn theo bảng điểm đều có thể để Claude chấm một mình một lớp, mà lệnh không báo gì | logic.md câu 2 | `chay_phieu` từ chối khi danh sách người chấm chỉ có Claude. Ghi trong bep-truong B: chọn theo bảng điểm nhưng phải có ít nhất một hãng khác Claude |
| Gợi ý | `thu-chay-viec.sh` | Ngoài lớp (lớp 1). Tiêu chí đòi một ca thử cho từng điều kiện, nhưng chưa có ca "lớp có dòng đóng mà chưa đủ 3 lượt", để thấy `kiem` từ chối đúng lý do đó | Đề mục 7 | Thêm ca: chấm 2 lượt, ghi dòng đóng, rồi kiểm rằng lệnh từ chối |
| Gợi ý | Quy trình F ("đề dẫn tới file chưa có trên Git"); `kiem_nguon` | Ngoài lớp. Lệnh chỉ kiểm đường dẫn có dấu "/", nên `AGENTS.md` ở mục 8 của chính đề này không được kiểm | Sự thật kiểm được | Kiểm mọi chuỗi trong dấu backtick có đuôi `.md` hoặc `.sh` |

## Điểm đáng giữ
- Dòng đóng phải mang đúng mã ghi trong `luot-N.can`, nên lệnh không còn tin dòng đóng tự khai.
- Mỗi lượt có danh sách phiếu phải có (`.can`). Chạy lại thì chỉ bù phiếu thiếu. Bản đổi giữa chừng thì chấm lại cả lượt.
- Lượt 4, 5 chỉ mở được khi bản đã đổi. Phiếu chấm lại còn Chặn thắng dòng giữ kết quả, và có phép thử cho điều này.
- Người chấm vào giữa lớp nhận phiếu bàn giao, và đề chấm nói rõ điều đó.
- Câu về bản sao được viết đúng mức, thành giả định. Cổng dữ liệu áp cho cả thứ phát sinh giữa các lượt, có thêm `quet_khoa` làm chốt chặn cuối.
- Chỉ lớp 3 được bỏ, và lệnh in dòng bỏ lớp ra cho Minh thấy.
