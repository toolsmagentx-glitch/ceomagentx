<!-- Bản được chấm: ban-gop-2 · mã 92ef086a · lớp 2 · lượt 2 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 92ef086a · **Lượt:** 2

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.0 đã đóng phần lớn lỗi của lượt 1. Còn hai chỗ tự mâu thuẫn ở khâu "đóng lớp", nên luật C6 ("Minh duyệt đúng bản mà cả tám lớp đã đóng trên đó") chưa đứng vững được.

## Lỗi lượt trước
*Lượt 1 chỉ có ChatGPT chấm, nên tôi không có phiếu lượt trước của chính mình. Lệnh không gửi phiếu nào cho tôi, dù đề chấm ghi "Bếp trưởng đã sửa bản theo phiếu lượt trước của bạn". Vì vậy tôi kiểm từng lỗi lượt 1 theo cách bếp trưởng ghi trong `tong-hop.md`.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản cuối có thể chưa từng qua đủ tám lớp | Đã sửa: C có sáu luật, bảng chấm lại, lệnh gắn mã và từ chối khi lớp trước chưa đóng | **Chưa đóng** | Lệnh chỉ kiểm có dòng "đóng" và có file lượt 3. Lệnh không so mã trong dòng đóng với mã bản đã chấm ở lượt 3, cũng không so với mã file hiện tại. Bản đóng lớp lại là bản sửa sau lượt 3, chưa ai chấm (xem lỗi Chặn 1). Luật C2 không được lệnh nào thực thi, và chính `tong-hop.md` ghi "Lớp bị ảnh hưởng đã chấm lại: chưa" |
| Kiểm an toàn đến sau khi AI đã nhận dữ liệu; bản sao chép cả file trong `.gitignore` | Cổng dữ liệu ở tầng 1, bản sao chỉ gồm file đã đưa lên Git | Đã đóng | Còn câu khẳng định vượt căn cứ về việc AI "không thấy" (Nên sửa 4), và mâu thuẫn giữa `de-tho.md` nguyên văn với cổng dữ liệu (Nên sửa 6) |
| Không lớp nào chạy thử phần mềm ERP | Có quy tắc, hoãn phần lệnh | Đã đóng | Lý do hoãn đứng vững: chưa biết nền chạy, và bản sao đang ở chế độ chỉ đọc |
| Lớp 0 không thấy lời gốc của Minh; thiếu file căn cứ | Lớp 0 nhận `de-tho.md`, bản sao đủ file Git | Đã đóng | `buoc_cham` từ chối khi thiếu `de-tho.md` |
| Lớp 1 có thể không có phiếu; lớp 2 còn một hãng; lỗi kỹ thuật đẩy cho Minh | Lệnh từ chối ba trường hợp; `bep-truong.md` D | Đóng sai (một phần) | Lối `BAN=` bỏ qua kiểm hai hãng. `bep-truong.md` D ghi "sau một lần chấm lại", còn C5 ghi "sau lượt 3" (Nên sửa 5) |
| Lỗi cài thay bản sạch; truy lỗi lọt quy ngay về lớp | Lỗi cài thành lượt chấm riêng; `ket-qua.md` có cột nguyên nhân | Đóng sai (một phần) | Lượt riêng thì đúng, nhưng tên bản lộ cho người chấm biết có lỗi cài (Nên sửa 3) |
| Thử hai cách tổ chức chấm để so | Không sửa: chưa có việc thật | Đã đóng | Lý do đứng vững |
| Chỉ lớp 1 điền bảng tiêu chí | Đã sửa | Đã đóng | |
| Lớp 6 và 7 chấm song song | Đã sửa | Đã đóng | |
| Chỉ cho nhiều hãng cùng làm khi cần so phương án | Sửa một phần | Đã đóng | Lý do giai đoạn đầu cần số liệu là hợp lý |
| Con số "khoảng 12 lượt" | Tính lại: khoảng 30 | Đã đóng | Đã tính lại: 2 + 3 + 4 + 6 + 9 + 6 = 30 |

## Căn cứ đã kiểm và bằng chứng
- `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8, so trên phần B, C, E, F của quy trình, trên `bep-truong.md` C, D và trên mã `cong-cu/chay-viec.sh`: `lop_da_dong`, `mot_lop`, `buoc_cham`, `cham_mot`, `tao_ban_sao`.
- Sơ đồ "Trong mỗi lớp" ghi `Lượt 3 ─► sửa ─► đóng lớp`. `mau/tong-hop.md` ghi dòng đóng là "<tên bản sạch sau khi sửa> · mã".
- `lop_da_dong` chỉ dùng `grep "^- Lớp N · đóng"` và `ls luot-3-*.md`, không đọc mã.
- `mot_lop` báo lỗi "đã đủ 3 lượt" khi lượt lớn hơn 3. Lối `BAN=` không tính là lượt và không kiểm số hãng.
- Phản biện mạnh nhất (câu 5): "Bản được duyệt có mã X, nhưng không phiếu nào mang mã X." Bản hiện tại chưa trả lời được.

## Lỗi mới
| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Sơ đồ "Trong mỗi lớp"; C3; `mau/tong-hop.md` dòng đóng; `lop_da_dong` | Lớp đóng trên "bản sạch sau khi sửa" lượt 3, tức là bản chưa người chấm nào của lớp đó xem. Lý do của ba lượt được ghi là "một lần phản biện rồi sửa thì không ai kiểm bản sửa", nhưng lần sửa cuối lại rơi đúng vào chỗ hở đó. Lớp sau cũng sửa sang `ban-gop-<N+1>`, và lệnh không so mã. Vì vậy C6 không có cơ chế bảo đảm, và tiêu chí "Bản Minh duyệt chắc chắn đã qua đủ các lớp trên đúng bản đó" chưa đạt | logic.md câu 1, 2; đề mục 7 | Chọn một trong hai cách. (a) Lượt 3 chỉ được sửa lỗi Nên sửa và Gợi ý thuộc loại "không chấm lại" trong bảng C2; mọi sửa khác phải chạy thêm một lượt chấm của chính lớp đó. (b) Dòng đóng phải mang đúng mã ghi ở đầu phiếu lượt 3. Lệnh so mã này với `ma` của file hiện tại và từ chối khi lệch. Ở bước duyệt, lệnh kiểm mã trong `ket-qua.md` khớp mã ở dòng đóng của lớp 6 và 7, cùng mọi phiếu chấm lại theo C2 |
| Chặn | C3, C5 so với F (`mot_lop`: "đã đủ 3 lượt") | Lượt 3 còn lỗi Chặn thì C3 không bao giờ thoả, vì không có lượt 4. C5 cho đổi người chấm hoặc thu hẹp phạm vi, nhưng lối duy nhất của lệnh là `BAN=`. Lối này không tính là lượt, nên đúng chữ thì lớp không đóng được. Trên thực tế bếp trưởng có thể tự ghi dòng đóng sau một lần "chấm lại", lệnh vẫn nhận, và C3 bị vượt mà không ai thấy | logic.md câu 2 (tự mâu thuẫn ở phần cốt lõi), câu 8 | Định nghĩa lối ra sau lượt 3: cho lượt 4, 5 có đánh số, ghi lý do trong `tong-hop.md`, đổi người chấm nếu theo C5. C3 sửa thành "lượt cuối, tối thiểu lượt 3, không còn Chặn". `luot_ke_tiep` và `lop_da_dong` dùng lượt cuối thay cho số 3 cố định |
| Nên sửa | B "Ba lượt mỗi lớp" ("cùng người chấm nhận lại phiếu của mình"); `cham_mot` vòng `for cu in luot-$((luot-1))-*-boi-$ai.md` | Người chấm mới vào ở lượt 2 (như tôi ở việc này) không nhận phiếu nào. Lệnh vẫn gửi câu "đã sửa theo phiếu lượt trước của bạn" và không báo gì. Lỗi người đó tìm ra ở lượt cuối thì không ai kiểm lại. Ở việc này, lượt 1 lớp 2 chỉ có một hãng, trái B "Luôn ít nhất hai hãng" | logic.md câu 2, 3; bằng chứng: đề chấm này | Lệnh từ chối, hoặc chạy như lượt 1 cho người đó, khi lượt từ 2 trở đi không có phiếu lượt trước của chính người chấm. Ghi thành luật: đổi người chấm giữa lớp thì tính lại từ lượt 1 cho người đó |
| Nên sửa | E "Phụ bếp không biết có lỗi cài"; F `BAN=ban-gop-2.cai-loi`; `cham_mot` ghi `tên bản: $ban` và `<ban-can-cham ten="$ban">` | Tên bản chứa chữ "cai-loi" được gửi thẳng cho người chấm. Bản sao lại có quy trình phần E giải thích tên này. Cách đo người chấm vì thế dựa trên một giả định không đúng | logic.md câu 1, 3 | Chép bản có lỗi cài sang một tên trung tính, ví dụ `ban-gop-2.md` trong bản sao. Bảng đối chiếu tên chỉ ghi trong `loi-cai.md` |
| Nên sửa | F "Vì vậy AI không thấy bản của nhau, danh tính, lỗi cài, hay file bí mật"; `goi_ai` | Kết luận này vượt căn cứ. Thư mục chạy chỉ là chỗ đứng, không phải hàng rào. `claude -p` và `gemini -p` chạy không sandbox, còn `codex --sandbox read-only` vẫn đọc được mọi đường dẫn. Thư mục gốc repo, gồm `viec/` và file trong `.gitignore`, vẫn đọc được bằng đường dẫn tuyệt đối | logic.md câu 1, 3 | Viết đúng mức: "không nằm trong thư mục làm việc của AI". Ghi rõ giả định là AI không tự tìm ra ngoài thư mục. Nếu cần chặn thật thì chạy dưới tài khoản hoặc container riêng, và ghi đó là việc sau |
| Nên sửa | B bảng luật C2, dòng "Số liệu, kết luận, phạm vi…" | (1) Dòng này thiếu lớp 4, trong khi `nhat-quan.md` câu 3 kiểm chính "số liệu và phạm vi". (2) Luật không nói gì khi lần chấm lại tìm ra lỗi Chặn, vì chấm lại chỉ một lượt và không có luật đóng. (3) Bếp trưởng tự xếp loại sửa, kể cả "không đổi nghĩa thì không chấm lại", trong khi đó chính là chỗ người sửa dễ mù | logic.md câu 2, 3, 7 | Thêm lớp 4 vào dòng đầu. Chấm lại theo C2 theo cùng luật đóng lớp ở lỗi Chặn 2. Lớp 7 kiểm câu "không đổi nghĩa" ở mỗi lần sửa thuộc loại này |
| Nên sửa | `bep-truong.md` D "còn Chặn sau một lần chấm lại"; quy trình C5 "sau lượt 3"; `buoc_cham` lối `BAN=` | Hai file nói khác nhau về thời điểm xử lý lỗi Chặn kéo dài. F khẳng định "lớp 2 có ít hơn hai hãng" thì lệnh từ chối, nhưng `AI=claude BAN=… cham 2` vẫn chạy được, vì kiểm hai hãng chỉ nằm trong `chay_lop` | logic.md câu 2 | Sửa D thành "sau lượt cuối của lớp". Chuyển kiểm hai hãng vào `cham_mot`, hoặc gọi kiểm này trong lối `BAN=` |
| Nên sửa | Mở đầu quy trình ("nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ") so với bảng B lớp 4 "Claude" | Lớp 4 chỉ có Claude chấm bản do bếp trưởng (Claude) gộp và sửa, trái chính lý do được nêu ở đầu file | logic.md câu 2 | Cho lớp 4 thêm một hãng khác, hoặc ghi lý do riêng vì sao lớp 4 được ngoại lệ |
| Nên sửa | A "Cổng dữ liệu… trước lần gọi AI đầu tiên"; A tầng 1 "`de-tho.md` nguyên văn lời Minh"; `cham_mot` lớp 0 gửi `de-tho.md` | Hai luật mâu thuẫn. `de-tho.md` phải nguyên văn, nhưng lại được gửi cho AI ở lớp 0. Nếu lời gốc có dữ liệu nhạy cảm thì hoặc bị lộ, hoặc không còn là nguyên văn | logic.md câu 2 | Ghi rõ `de-tho.md` là lời gốc đã qua cổng (đã che, đánh dấu chỗ che). Bản nguyên văn chưa che không nằm trong repo |
| Nên sửa | B "Lớp khác chỉ được bỏ khi thật sự không có gì để soi"; `lop_da_dong` nhận mọi dòng "không áp dụng" | Bếp trưởng tự quyết bỏ lớp, không ai kiểm cho đến lúc Minh duyệt. Bằng chứng ở chính việc này: lớp 0 bị bỏ với lý do "đề là lời gốc của Minh, không qua bếp trưởng viết lại", trong khi đề ghi "Ra đề: bếp trưởng" và theo đúng `mau/de-bai.md`. Lớp 1 bị bỏ với lý do "lớp 2 đối chiếu", trái D "Lớp 1 điền bảng tiêu chí" | logic.md câu 1, 3 | Lớp 0 và lớp 1 không được ghi "không áp dụng". Liệt kê đóng các trường hợp được bỏ. Mỗi dòng bỏ lớp được người chấm lớp 2 kiểm lý do |
| Gợi ý | `bep-truong.md` mở đầu "Bếp trưởng không làm bài chính" | Việc này do bếp trưởng thiết kế và là bản làm duy nhất (`tong-hop.md`, dòng lớp 1). Quy trình chưa nói việc sửa chính quy trình thì ai làm | logic.md câu 3 | Thêm một câu ngoại lệ cho việc tự sửa quy trình, kèm cách bù: lớp 1 bắt buộc, hoặc một hãng khác làm bản thứ hai |
| Gợi ý | `tao_ban_sao` | File đã đưa lên Git nhưng bị xoá ở thư mục làm việc vẫn có trong `git ls-files`. Khi đó `tar` lỗi và lệnh dừng với thông báo khó hiểu. Lỗi này thuộc lớp khác | Sự thật kiểm được | Dùng `git ls-files --cached --exclude-standard` kèm lọc file không tồn tại, hoặc `git archive HEAD` |

## Điểm đáng giữ
- Thêm trường "Lớp bị ảnh hưởng" cho mỗi lần sửa, kèm bảng chấm lại theo loại sửa ở luật C2. Đây là ý đúng, chỉ cần thêm cách thực thi.
- Phiếu gắn tên bản và mã ngay trong lệnh (`cham_mot` ghi dòng đầu phiếu). Đây là nền để sửa lỗi Chặn 1 mà không phải thiết kế lại.
- Lượt 2, 3 có trạng thái **Đã đóng / Chưa đóng / Đóng sai**, và lỗi bị báo "đóng sai" thì không được bỏ lần nữa (`bep-truong.md` C). Cơ chế này thực sự chặn kiểu sửa chiếu lệ.
- Cổng dữ liệu đặt trước lần gọi AI đầu tiên, có lý do không đảo ngược được. Bản sao chỉ gồm file đã đưa lên Git, và đã được thử bằng một file bí mật giả.
- Lỗi cài tách thành lượt riêng, lượt chính vẫn chấm bản sạch.
