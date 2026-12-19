<!-- Bản được chấm: ban-gop-2 · mã c6cde136-73040fe3 · lớp 2 · lượt 10 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã c6cde136-73040fe3 · **Lượt:** 10

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.8 không còn lỗi Chặn.
- **Đã đóng:**
  - Ngoại lệ "luật ra đề đổi thì lớp 0 vẫn giữ" đã bỏ. Luật ra đề nay nằm trong mã lớp 0.
  - Phần F đã ghi giới hạn khi máy bị ngắt.
- **Cách sửa sinh ra hai chỗ hở mới, đều mức Nên sửa:**
  - C1 nay viết thành nguyên tắc chung "căn cứ đổi thì kết quả cũ phải được xét lại". Nhưng hai căn cứ đang nằm ngoài mã mà bản không nói ra: chính file quy trình (luật D, bảng lớp) và bộ bằng chứng của lớp 1.
  - C1 nói mã lớp 0 gồm luật ra đề và mẫu đề. Còn C2 và phần F vẫn chỉ nói "đề hay lời gốc đổi" mới làm lớp 0 phải đóng lại.
- **Lần thu hẹp mới, tách phần soi mã lệnh, lặp lại đúng lỗi của lượt trước:** phần tách chỉ ghi ở `tong-hop.md`, chưa ghi vào văn bản quy trình.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: C1 xử lý ngược nhau giữa đổi tiêu chuẩn và đổi luật ra đề, kèm một giả định ẩn: luật D và bảng lớp ở phần B đổi giữa chừng thì phiếu cũ vẫn tính | Rút lại quyết định lượt 8. Luật ra đề và mẫu đề vào mã lớp 0. Thêm câu "Nguyên tắc chung cho mọi lớp: căn cứ đổi thì kết quả cũ phải được xét lại" | Chưa đóng | Vế mâu thuẫn chính đã đóng: tiêu chuẩn và luật ra đề nay theo cùng một nguyên tắc. Vế giả định ẩn chưa đóng, và nay nặng hơn. Trước đây đó là điều bản không nói ra. Nay bản tuyên bố nguyên tắc cho mọi lớp, trong khi `quy-trinh/ra-de-va-cham-cheo.md` vẫn không nằm trong mã nào. Ghi lại ở bảng dưới, gộp với chỗ hở về `bang-chung.txt` |
| Nên sửa: phần đã thu hẹp ở lượt 8 (lệnh bị ngắt giữa chừng) chưa vào văn bản quy trình | Phần F thêm câu "Máy bị ngắt giữa chừng: lệnh đã xử lý các ca từng gặp, chưa cam kết cho mọi ca; thấy lạ thì chạy lại lượt đó" | Đã đóng | Người đọc bản nay thấy giới hạn này ngay ở phần F. Đoạn mở đầu quy trình cũng trỏ Minh tới phần F |
| Gợi ý: `duoc_bo` bỏ sót dòng Tri thức nghề khi đường dẫn không có dấu \` | Bếp trưởng ghi đã sửa trong lệnh | Đã đóng | Mã lệnh không nằm trong bản chấm lần này (đề mục 2). Phiếu nhận theo `tong-hop.md`, không kiểm lại |
| Gợi ý: thiếu dấu phẩy ở C1 "mục 8 của đề `AGENTS.md`" | Viết "mục 8 của đề, `AGENTS.md` và mọi file trong `tieu-chuan/`" | Đã đóng | — |
| Gợi ý: cột Mức ở `tong-hop.md` lượt 8 ghi gộp hai hãng | Từ lượt 9 ghi mức của từng hãng | Đã đóng | Dòng đầu mục Lớp 2 lượt 9 ghi "ChatGPT: Chặn, Claude: Nên sửa". Dòng lượt 8 cũ vẫn để nguyên, chấp nhận được vì đó là sổ |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Trong quy trình 5.8: đoạn mở đầu, phần B (đoạn trước bảng, dòng lớp 0), C1, C2, C3, C5, C7, luật D, phần F, phần H, Nhật ký 5.8.
  - Đối chiếu với đề mục 2 và mục 7 (bản đã thu hẹp), và `tong-hop.md` từ Lớp 2 lượt 9 tới Lớp 0 lượt 10.
- **Luật ra đề vào mã lớp 0 (câu 2).**
  - C1 ghi: "Lớp 0 dùng mã của `de-bai.md` và mã các căn cứ của nó: lời gốc của Minh, `quy-trinh/ra-de.md`, `mau/de-bai.md`." Câu này khớp dòng lớp 0 ở phần B.
  - Từ đây, đổi tiêu chuẩn và đổi luật ra đề được xử lý cùng một cách. Mâu thuẫn của lượt 9 đã hết.
  - Phần G trỏ lỗi lọt ở lớp 0 về `quy-trinh/ra-de.md`. Mỗi lần học như vậy sẽ mở lại lớp 0 của mọi việc đang chạy. Cái giá này nay giống hệt khi sửa `tieu-chuan/`, nên không còn là mâu thuẫn.
- **Nguyên tắc chung nói rộng hơn điều được bảo đảm (câu 1, 2, 3).**
  - C1 tuyên bố: "Nguyên tắc chung cho mọi lớp: căn cứ đổi thì kết quả cũ phải được xét lại."
  - Mã đề của lớp 1 tới 7 chỉ gồm nguồn ở mục 8, `AGENTS.md` và `tieu-chuan/`. Nguồn liệt kê ở cuối đề bài của việc này khớp đúng như vậy.
  - Hai căn cứ mà người chấm thực sự nhận lại nằm ngoài mã:
    - Luật D và dòng lớp ở phần B của `quy-trinh/ra-de-va-cham-cheo.md`. Phần F ghi lệnh gửi "dòng của lớp đó trong phần B", và đề chấm lượt này dán nguyên luật D.
    - `bang-chung.txt` của lớp 1. Ở lượt 9, bếp trưởng chủ động không đưa file này vào mã, vì "`tong-hop.md` đổi sau mỗi lượt".
  - Lý do của bếp trưởng có thể đứng vững. Nhưng bản không ghi hai ngoại lệ này, nên câu "cho mọi lớp" sai với chính cơ chế.
  - Ngay việc này đã có tiền lệ: luật D đổi giữa lượt 7 và lượt 9.
- **Căn cứ lớp 0 nói ba cách (câu 2).**
  - C1: mã lớp 0 gồm đề, lời gốc, luật ra đề, mẫu đề.
  - C2: "Lớp 0 không đối chiếu: đề hay lời gốc đổi thì chạy thêm lượt lớp 0 và đóng lại." Dòng 1 của bảng C2 cũng chỉ nói "Đề".
  - Phần F: lệnh từ chối "`lam` khi lớp 0 chưa đóng trên đúng đề và đúng lời gốc hiện tại".
  - Khi chỉ `quy-trinh/ra-de.md` đổi, C1 làm mã lớp 0 đổi, còn C2 và F không bảo phải làm gì. Bếp trưởng đọc C2 sẽ không chạy lại lớp 0. Lệnh, nếu theo C1, sẽ từ chối mà văn bản không giải thích vì sao.
- **Thu hẹp lần hai: tách phần soi mã lệnh (câu 1, 3, 5).**
  - `tong-hop.md` ghi "Lớp 2 · thu hẹp · lượt 10 · tách soi mã lệnh chạy thành việc riêng". Đề mục 2 nói rõ phần tách.
  - Phần F của quy trình vẫn mô tả lệnh như cơ chế bảo đảm: "Lệnh tự từ chối khi: …", C3 "Lệnh tự so mã và đếm lỗi Chặn". Bản không có câu nào nói mã lệnh chưa được soi, chỉ mới thử bằng bài thử.
  - Đoạn mở đầu nói "giới hạn đã biết của lệnh chạy ở phần F". Minh đọc phần F sẽ không thấy giới hạn lớn nhất này.
  - Đây đúng là lỗi đã đóng ở lượt này với lần thu hẹp trước, nay lặp lại ở lần thu hẹp mới.
- **Lý do thu hẹp lần hai (câu 1).**
  - C5 chỉ bắt thu hẹp khi còn Chặn 5 lượt liền. Lớp 2 mới đếm lại từ dòng thu hẹp lượt 8, nên tới lượt 10 chưa tới mức bắt buộc.
  - C5 cũng không cấm thu hẹp sớm. Bếp trưởng dựa vào lớp 1 đã đủ 5 lượt liền còn Chặn, và vào việc Chặn của lớp 2 dồn ở mã lệnh. Lý do này có căn cứ, không phải lỗi.
- **Thứ tự phụ thuộc (câu 8).**
  - Đề đổi, nên lớp 0 chạy lượt 9, 10 và đóng lại trên mã f18b15a0-720c4dff trước khi lớp 1 và 2 chạy tiếp. Trình tự này đúng C2 và C7.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Lớp 2 đóng được vì phần chứa hầu hết lỗi Chặn đã bị cắt khỏi bản chấm. Trong khi đó, bảo đảm cốt lõi của quy trình (bản cuối qua đủ các lớp) vẫn dựa vào lệnh."
  - Vì sao không đánh đổ kết luận chính:
    - Đề chốt phạm vi này từ trước khi chấm, và có lý do.
    - Lệnh vẫn có tiêu chí nghiệm thu bằng bài thử: 180 ca, kết quả gắn mã file lệnh.
    - Minh trình một bản thử, không trình bản áp dụng rộng.
    - `viec-sau.md` ghi phần tách.
  - Cái thật trong lời phản biện: văn bản quy trình chưa nói giới hạn này. Vì vậy phiếu xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C1, câu "Nguyên tắc chung cho mọi lớp: căn cứ đổi thì kết quả cũ phải được xét lại" | Câu này nói cho mọi lớp, nhưng hai căn cứ người chấm nhận vẫn nằm ngoài mã: chính `quy-trinh/ra-de-va-cham-cheo.md` (luật D, dòng lớp ở phần B), và `bang-chung.txt` của lớp 1, được bỏ có chủ ý ở lượt 9. Minh góp ý làm đổi luật D giữa một việc thì phiếu cũ vẫn tính, trái với câu đã viết. Lỗi cũ lượt 9 (vế giả định ẩn) chưa đóng, nay thành tự mâu thuẫn | logic.md câu 2 và câu 3. Phần F: lệnh gửi dòng phần B cho người chấm. `tong-hop.md` lượt 9: bộ bằng chứng không vào mã | Ghi rõ hai ngoại lệ ngay sau câu nguyên tắc: "Không nằm trong mã: luật chạy trong `quy-trinh/ra-de-va-cham-cheo.md` và `bang-chung.txt`. Đổi giữa việc thì áp từ lượt sau, phiếu đã có giữ nguyên, vì …" Kèm một câu lý do |
| Nên sửa | Quy trình C2 câu "Lớp 0 không đối chiếu: đề hay lời gốc đổi…" và dòng 1 bảng C2; phần F, câu "`lam` khi lớp 0 chưa đóng trên đúng đề và đúng lời gốc hiện tại" | C1 nói mã lớp 0 gồm cả `quy-trinh/ra-de.md` và `mau/de-bai.md`. C2 và F chỉ nói đề và lời gốc. Khi chỉ luật ra đề đổi, bếp trưởng đọc C2 sẽ không chạy lại lớp 0, còn mã lớp 0 thì đã đổi | logic.md câu 2: ba chỗ nói khác nhau về cùng một điều kiện | Ở C2 và F viết "đề, lời gốc hoặc căn cứ lớp 0 (`quy-trinh/ra-de.md`, `mau/de-bai.md`) đổi" |
| Nên sửa | Quy trình phần F, đoạn "Điều kiện để lệnh bảo đảm đúng"; đoạn mở đầu "giới hạn đã biết của lệnh chạy ở phần F" | Lần thu hẹp lớp 2 lượt 10 (tách soi mã lệnh) chỉ ghi ở `tong-hop.md`, `viec-sau.md` và đề. Phần F vẫn mô tả lệnh như cơ chế bảo đảm mà không nói mã lệnh chưa được soi, chỉ mới thử bằng bài thử. Minh đọc phần F theo lời trỏ ở đầu quy trình sẽ không thấy giới hạn lớn nhất | logic.md câu 1 (bản nhận nhiều hơn điều đã bảo đảm) và câu 3. Phiếu lượt 9, lỗi thứ hai: cùng loại, đã đóng cho lần thu hẹp trước | Thêm vào F: "Mã lệnh chưa được soi riêng; hiện chỉ kiểm bằng `cong-cu/thu-chay-viec.sh`. Soi mã là việc sau, xem `viec-sau.md` của việc thiết kế quy trình." |
| Gợi ý | Quy trình phần B, đoạn "Việc chỉ có một bản làm thì chép bản đó thành `ban-gop-1.md`"; `mau/tong-hop.md` | Lệnh từ chối lớp 1 khi bản gộp không rõ nguồn. Nhưng trường hợp chỉ một bản làm (ví dụ các AI khác hết lượt) không được dặn ghi dòng nào: không phải "gộp từ" nhiều bản, cũng không phải "chấm bù". Phần H điều 1 lại đòi ghi bản gộp lấy từ bản làm nào | logic.md câu 7 (các trường hợp phủ hết chưa) | Ghi: một bản làm cũng ghi dòng `- Lớp 1 · gộp từ · <ban-a> · mã <…>` và dòng `bản gộp đầu tiên` |
| Gợi ý | Quy trình phần F, "thấy lạ thì chạy lại lượt đó" | "Thấy lạ" không nói dấu hiệu nào. Ngoài lớp, ghi cho lớp 7 | ngon-ngu.md (lớp 7) | Nêu một hai dấu hiệu, ví dụ lượt thiếu phiếu so với `luot-<số>.can`, hoặc sổ chạy có bước mở mà không có bước xong |

## Điểm đáng giữ
- **Rút lại quyết định sai thay vì bảo vệ nó.** Ngoại lệ ở lượt 8 bị hai hãng chỉ ra là trái phần B, và bếp trưởng bỏ hẳn. Nay một nguyên tắc dùng cho cả tiêu chuẩn lẫn luật ra đề.
- **Thứ tự sau khi đề đổi đúng phụ thuộc.** Lớp 0 chạy lại và đóng trên đề mới trước khi lớp 1, 2 chạy tiếp.
- **Thu hẹp có căn cứ và có chỗ ghi.** Tách phần soi mã lệnh có lý do: các lỗi Chặn dồn ở mã lệnh. Phần tách có tiêu chí nghiệm thu thay thế bằng bài thử gắn mã file, và có mục trong `viec-sau.md`.
- **Phần F đã nói thật về giới hạn khi máy bị ngắt.** Bản không còn hứa nhiều hơn điều lệnh đã làm được.
