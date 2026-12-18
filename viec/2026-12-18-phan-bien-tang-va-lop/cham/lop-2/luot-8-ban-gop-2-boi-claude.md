<!-- Bản được chấm: ban-gop-2 · mã 1e898788-60c34d79 · lớp 2 · lượt 8 · claude -->
<!-- Bản được chấm: ban-gop-2 · mã 1e898788-60c34d79 · lớp 2 · lượt 8 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 1e898788-60c34d79 · **Lượt:** 8

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.6 không còn lỗi Chặn.
- **Đã đóng:** trần 5 lượt nay đếm đúng chuỗi lượt liền còn Chặn. Dòng thu hẹp đã tách khỏi dòng mở lượt. Dòng lượt 7 đã được ghi lại cho đúng.
- **Còn hai chỗ hở, đều sinh ra từ lần sửa này.** Cả hai nằm ở câu mới trong luật D về định mức Chặn cho lỗi của lệnh chạy:
  - Câu này là luật mới thêm giữa lớp, nhưng chưa được tính lượt lại theo luật C7.
  - Một vế lý do của câu không đứng vững.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: dòng mở lượt vì đổi người cũng dời trần; Chặn mới sau một lượt sạch bị tính chung với các lượt cũ | `chuan_bi` đếm lùi từ lượt `n`, dừng ở lượt sạch gần nhất hoặc ở lượt ghi trong dòng thu hẹp gần nhất. Có dòng thu hẹp riêng. C5, `mau/tong-hop.md` và hai ca thử đã sửa | Đã đóng | Ca thử mục 2: lượt 4, 5 còn Chặn, lượt 6 chạy được vì chuỗi mới dài 2 (lượt 3 sạch). Ca thử mục 5: lượt 8 sạch, lượt 9 tới 13 còn Chặn, nên lượt 14 bị từ chối dù đã ghi "mở lượt 14 · đổi người". Ghi dòng thu hẹp ở lượt 14 thì chạy được. Dòng mở lượt không còn đặt lại trần |
| Nên sửa: dòng "thu hẹp" ở lượt 7 không thu hẹp gì | Dòng được ghi lại thành "mở lượt 7 · đổi căn cứ", kèm câu nói rõ lượt đó chưa tách phần nào | Đã đóng | Theo cách 2 phiếu trước đề nghị. Dòng mở chuỗi đúng lượt 7 vẫn khớp mẫu lệnh đọc |
| Gợi ý: chấm lại sạch trên bất kỳ bản nào cũng gỡ khoá | Lệnh chỉ ghi `moc.txt` và gỡ khoá khi mã chấm lại khác gốc hiện tại | Đã đóng | Đường dễ nhầm nhất đã chặn: chạy nhầm `BAN=` lên đúng bản gốc cũ. Chấm lại sạch một bản cũ khác vẫn là một lần chấm thật trên bản đó, nên dùng nó làm gốc đúng như luật C2 viết |
| Gợi ý: vòng chọn mốc gần nhất và chú thích còn sót | Đã bỏ vòng so độ khác, chú thích ghi "gốc duy nhất của lớp (luật C2)" | Đã đóng | — |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Phần đã đọc trong quy trình: C5, C7, luật D (câu mới về lệnh chạy), phần F, Nhật ký 5.6.
  - Trong `mau/` và `tong-hop.md`: `mau/tong-hop.md`; trong `tong-hop.md` là mục lượt 7 lớp 2 và dòng thu hẹp lượt 8.
  - Trong lệnh: khối trần của `chuan_bi`, nhánh gỡ khoá ở cuối `buoc_cham`, `buoc_doi_chieu`, cùng các ca thử ở mục 2 và 5.
- **Trần mới khớp luật.**
  - C5 viết "Chỉ dòng thu hẹp hoặc một lượt sạch mới đếm lại từ đầu". Vòng `for ((i=n; i>=${hep:-1}; i--))` làm đúng như vậy.
  - Sơ đồ đầu quy trình ("lượt 4, 5 vẫn còn Chặn → thu hẹp") và danh sách từ chối ở phần F cũng nói cùng một ý.
- **Áp lên chính việc này.**
  - Lớp 2: ChatGPT còn Chặn từ lượt 1 tới lượt 7. Lượt 1 dùng khung cũ và cũng có Chặn. Như vậy chuỗi đã quá 5 lượt.
  - Muốn mở lượt 8 thì phải có dòng thu hẹp. `tong-hop.md` đã có dòng "thu hẹp · lượt 8", và dòng này đặt lại chuỗi đúng cách.
  - Phần tách ra là độ bền của lệnh trước sự cố hiếm, ghi ở `viec-sau.md`. Lần này phần tách có thật, không chỉ để mở khoá.
- **Câu mới ở luật D chưa được tính lượt lại.**
  - Luật C7 viết: "Phần mới là một luật, một mục hay một kết luận chưa từng có trong bản; sửa đúng chỗ phiếu nêu thì không tính."
  - Định mức Chặn cho lỗi của lệnh chạy là một luật mới. Không phiếu nào đề nghị luật này; bếp trưởng tự thêm.
  - `tong-hop.md` không có dòng "tính lượt từ 8". Mốc hiện tại vẫn là lượt 4, nên lượt 8 được tính là lượt thứ 5.
  - Hệ quả: nếu lượt 8 sạch, lệnh cho đóng lớp 2 khi luật mới mới qua đúng một lượt chấm. Đây lại là luật đổi chính thước chấm của lớp. `tong-hop.md` tự nhận điều này ("bếp trưởng đổi thước chấm chính bản của mình"), nhưng chưa áp C7.
- **Vế lý do của câu mới ở luật D.**
  - Câu mới xếp "AI trả lời tự mâu thuẫn" vào nhóm sự cố hiếm, cùng nhóm với máy bị ngắt và file hỏng.
  - Bằng chứng trong chính `tong-hop.md` cho thấy loại này không hiếm. Phiếu ảnh tự mâu thuẫn bị nêu là Chặn ba lần: lớp 1 lượt 3, lớp 1 lượt 4, lớp 2 lượt 7.
  - Vế "sau nó còn Minh duyệt" cũng không làm lưới đỡ được. Phần D của `quy-trinh/bep-truong.md` ghi "Minh không có căn cứ kỹ thuật để phân xử". Tiền nghiệm thất bại (2) của đề cũng đặt việc chặn bản chưa chấm đủ cho lệnh, không phải cho Minh.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Đúng lúc người chấm hãng khác còn Chặn sáu lượt liền, bếp trưởng hạ định mức Chặn, nên lớp 2 đóng được nhờ đổi thước chứ không nhờ sửa."
  - Cái thật trong lời phản biện:
    - Luật mới chưa qua đủ ba lượt theo C7.
    - Lý do của luật còn một vế yếu.
  - Vì sao không đánh đổ kết luận chính:
    - Cả bốn Chặn của lượt 7 đã được sửa, không bị hạ mức.
    - Phần F đã ghi từ trước rằng lệnh không cam kết ngoài điều kiện vận hành. Câu ở luật D chủ yếu đưa giới hạn đó vào cách xếp mức.
  - Vì vậy phiếu xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình luật D, câu "Lỗi của lệnh chạy là Chặn khi…"; `tong-hop.md` sau mục Lớp 2 lượt 7 | Câu định mức Chặn cho lệnh chạy là luật mới do bếp trưởng tự thêm, không phải sửa theo phiếu. Vậy mà chưa có dòng `- Lớp 2 · tính lượt từ 8 · …`. Mốc vẫn là lượt 4, nên lượt 8 sạch là lớp 2 đóng được, trong khi luật đổi thước chấm của chính lớp này mới qua một lượt | logic.md câu 2: luật C7 nói phần mới tính lượt lại từ đầu, còn cách làm ở lượt 8 thì không | Ghi `- Lớp 2 · tính lượt từ 8 · định mức Chặn cho lỗi của lệnh chạy (luật D)` và chạy đủ 3 lượt từ lượt 8. Khi trình, nêu riêng câu này cho Minh như `tong-hop.md` đã hứa |
| Nên sửa | Quy trình luật D, vế "chỉ gặp khi máy bị ngắt, file hỏng hay AI trả lời tự mâu thuẫn" và câu lý do "sau nó còn Minh duyệt" | (a) "AI trả lời tự mâu thuẫn" bị xếp là sự cố hiếm. Nhưng phiếu ảnh tự mâu thuẫn đã bị nêu là Chặn ở lớp 1 lượt 3, lớp 1 lượt 4 và lớp 2 lượt 7, nên đây là tình huống dùng bình thường. (b) Minh duyệt bản cuối nhưng không phát hiện được lệnh bỏ sót một lớp, nên vế này không làm lưới đỡ được | logic.md câu 3 (giả định ẩn: AI hiếm khi trả lời tự mâu thuẫn) và câu 1 (lý do không đi ra từ căn cứ). `quy-trinh/bep-truong.md` D: "Minh không có căn cứ kỹ thuật để phân xử" | Bỏ "AI trả lời tự mâu thuẫn" khỏi nhóm sự cố hiếm. Dạng tự mâu thuẫn đã biết là việc lệnh phải bắt, như đã làm với phiếu ảnh. Đổi vế lý do thành: "vì phần F đã ghi lệnh không cam kết ngoài điều kiện vận hành" |
| Gợi ý | `tong-hop.md` dòng "Lớp 2 · thu hẹp · lượt 8" và đoạn ngay trên | Dòng thu hẹp chưa nêu lỗi Chặn nào của lượt 2 tới 7 thuộc phần đã tách. Người đối chiếu không lần lại được rằng phần tách chính là phần kẹt, như C5 đòi | logic.md câu 1 | Liệt kê các lỗi đã gặp thuộc nhóm "sự cố hiếm" (ngắt giữa hai lần mở sổ, ngắt khi lưu phiếu đối chiếu, sửa file giữa lúc chấm) và trỏ tới mục tương ứng ở `viec-sau.md` |
| Gợi ý | `mau/tong-hop.md` dòng `- Lớp <số> · thu hẹp · lượt <số> · …`; quy trình C5 | Mẫu không nói `<số>` là lượt sắp chạy. Ghi số của lượt cuối còn Chặn thì lượt đó vẫn bị tính vào chuỗi mới, vì vòng đếm chạy tới `i>=hep`. Ghi một số nhỏ hơn thì dòng không đặt lại chuỗi | logic.md câu 3 | Ghi rõ trong mẫu: "lượt <số của lượt sắp chạy>", đúng như câu lệnh in ra khi từ chối |
| Gợi ý | `cong-cu/chay-viec.sh`, chú thích ở `TOI_DA=5` | Chú thích "quá số này thì phải ghi lý do mở lượt" còn sót từ bản cũ. Nay `TOI_DA` là số lượt liền còn Chặn, tới đó thì phải thu hẹp | logic.md câu 2 | Viết lại: "còn Chặn chừng này lượt liền thì phải thu hẹp phạm vi (luật C5)" |

## Điểm đáng giữ
- **Trần đếm chuỗi liền còn Chặn và tách dòng thu hẹp khỏi dòng mở lượt.** Luật C5, mẫu, lệnh và hai ca thử nay nói cùng một điều, gồm cả chiều "đổi người không dời trần".
- **Ghi lại dòng lượt 7 cho thật.** Bếp trưởng nhận dòng cũ ghi nhầm, thay vì giữ để mở khoá lệnh.
- **Thu hẹp lần này có phần tách thật** (`viec-sau.md`), và bếp trưởng tự báo việc đổi thước chấm để hai người chấm soi riêng. Đó đúng là chỗ cần soi.
- **Nhánh gỡ khoá chỉ chạy khi mã chấm lại khác gốc hiện tại,** nên không gỡ khoá được bằng cách chấm lại đúng bản gốc cũ.
