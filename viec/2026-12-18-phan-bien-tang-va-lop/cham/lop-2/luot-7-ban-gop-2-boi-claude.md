<!-- Bản được chấm: ban-gop-2 · mã aa0a41a8-9f5c461c · lớp 2 · lượt 7 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã aa0a41a8-9f5c461c · **Lượt:** 7

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.5 không còn lỗi Chặn. Khoá Chấm lại nay đúng theo lớp, và lỗi trần chặn nhầm lớp đã sạch đã đóng. Còn một chỗ hở mới, sinh ra từ chính lần sửa trần 5 lượt:
- Lệnh đếm trần từ **mọi** dòng mở lượt, kể cả dòng ghi đổi người. Vì vậy một lớp còn Chặn liên tục vẫn qua được lượt 6 mà không phải thu hẹp phạm vi. Bài thử của bản này đang ghi đúng hành vi đó là đạt.
- Dòng "thu hẹp" của lượt 7 lớp 2 trong chính việc này không đổi đề, trong khi C5 đòi thu hẹp "trong đề".

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: trần 5 lượt không xét lượt trước còn Chặn. Lớp sạch thì bị chặn nhầm, còn mốc C7 làm trần dịch theo | `chuan_bi` chỉ xét trần khi `! het_chan` lượt trước, và đếm từ lượt 1 hoặc từ dòng mở lượt gần nhất. C5 thêm hai câu. Có ca "lượt 9 chạy được vì lượt 8 đã sạch" và ca "quá 5 lượt mà còn Chặn, kể cả khi có phần mới" | Đóng sai | Hai ca phiếu nêu đã đóng. Lớp 0 sạch ở lượt 8, đề đổi thì lượt 9 chạy được. Dòng "tính lượt từ" không còn dời trần. Nhưng lần sửa sinh ra hai lỗi khác. (a) Dòng mở lượt ghi vì đổi người cũng dời trần. (b) Trần đếm từ lượt 1, nên Chặn mới xuất hiện sau một lượt sạch bị tính chung với các lượt cũ. Xem Nên sửa 1 |
| Nên sửa: khoá Chấm lại chỉ loại đúng mốc bị ghi Chấm lại | `moc` chỉ trả một gốc: `moc.txt` (lần chấm lại sạch gần nhất) hoặc lượt cuối. Có `can-cham-lai.txt` thì không có gốc nào | Đã đóng | Lần theo ca A → B → C (ghi Chấm lại) → D: lệnh ghi `can-cham-lai.txt`, nên `moc` rỗng và `buoc_doi_chieu` báo phải chấm lại. Không còn mốc cũ hơn để lách. Vẫn còn một biến thể nhỏ khi gỡ khoá (Gợi ý 1) |
| Gợi ý: C1 nói lớp 0 dùng mã đề gồm nguồn | C1 nay ghi "mã của riêng `de-bai.md`, không kèm nguồn", kèm lý do | Đã đóng | Khớp `khoa 0` |
| Gợi ý: ca thử có vế `grep -c` vô nghĩa | Ca cũ đã bỏ. Thay bằng ca "phiếu Giữ mất giá trị khi bản gốc bị bác sau đó" | Đã đóng | Ca mới kiểm đúng điều tên ca nói |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Áp trên: C1, C2, C5, C7, phần F (đoạn "Điều kiện để lệnh bảo đảm đúng"), `tong-hop.md` lượt 6 lớp 2.
  - Mã đã đọc: `chuan_bi`, `moc`, `mo_phieu`, `buoc_cham` (nhánh `BAN=`), `mot_doi_chieu`, `buoc_doi_chieu`, `lop_da_dong`, `con_gia_tri`, cùng các ca thử ở mục 2 và 5.
- **Mọi dòng mở lượt đều dời trần.**
  - `dau` lấy số lớn nhất trong mọi dòng `- Lớp N · mở lượt <số> · …`, không xét nội dung dòng.
  - C5 lại dùng cùng dạng dòng này cho hai việc khác nhau. Một là đổi người hay đổi căn cứ ở lượt 4, 5 khi bản không đổi. Hai là thu hẹp phạm vi sau lượt 5.
  - Lần theo bài thử, mục 2:
    1. Lượt 4 còn Chặn (`CHAN=1`).
    2. Lệnh ghi "mở lượt 5 · đổi người chấm", rồi lượt 5 vẫn còn Chặn.
    3. Bản đổi ("sửa 2b"), lệnh mở lượt 6: `dau` = 5, nên 6 − 5 = 1 < 5. Lệnh cho chạy, và ca "lượt 6" đạt.
  - Theo C5, đây chính là trường hợp "Sau lượt 5 vẫn còn Chặn thì phải thu hẹp phạm vi", vậy mà lệnh không đòi.
  - Đổi người ở lượt 4 hay 5 là cách xử lý C5 tự đề ra, nên đây là đường đi bình thường, không phải cố ý lách. Mỗi lần đổi người, trần lùi thêm 5 lượt.
- **Chặn mới sau lượt sạch bị tính chung với lượt cũ.**
  - Ca thử "quá 5 lượt mà còn Chặn, kể cả khi có phần mới": lượt 8 sạch, lượt 9 mới có Chặn, và lượt 10 đã bị bắt thu hẹp phạm vi.
  - Ngoài đời, ca này xảy ra khi Minh nói thêm sau khi lớp 0 đóng ở lượt 3, như C7 mô tả. Lớp 0 khi đó chạy lượt 4. Lượt 4 và 5 còn Chặn thì lượt 6 bị bắt tách phần mới của Minh thành việc sau, dù mới qua hai lượt.
  - C5 viết "Còn lỗi Chặn sau lượt 3 … rồi chạy lượt 4, 5". Câu này ngụ ý trần dành cho một lỗi kẹt qua nhiều lượt, không phải số lượt tuyệt đối của lớp. Lệnh và ca thử lại hiểu theo số tuyệt đối.
  - Phiếu lượt 6 của tôi có đề nghị "tính theo lượt tuyệt đối". Đề nghị đó chưa xét ca này, nên ở đây tôi sửa lại cách sửa (Nên sửa 1).
- **Lượt 7 lớp 2 của chính việc này.**
  - Lượt 6 ChatGPT còn 5 Chặn và không có dòng mở lượt nào trước đó, nên lệnh đòi dòng mở lượt 7. Lệnh đúng.
  - Dòng đã ghi là "thu hẹp phạm vi bảo đảm của lệnh". Nhưng C5 đòi "thu hẹp phạm vi **trong đề**, tách phần kẹt thành việc sau".
  - Mã đề không đổi: 9f5c461c ở cả lượt 6 và lượt 7.
  - Cả 5 lỗi Chặn của lượt 6 đều ghi "Đã sửa", nên không có phần kẹt nào bị tách ra.
  - Dòng này vì thế chỉ để mở khoá lệnh. Nó không phải một lần thu hẹp theo nghĩa của C5. Luật và cách làm nói khác nhau về cùng một bước.
- **Điều kiện vận hành ở phần F.**
  - Các giả định đã ghi rõ: một bếp trưởng, mỗi lúc một lệnh, không sửa file khi lệnh đang chạy. Đây là giả định ẩn đã được lộ ra, đúng câu 3.
  - Ca thử "sửa file giữa lúc chấm" vẫn đạt. Điều này khớp câu "lệnh vẫn cố chụp bản trước khi gửi, nhưng không cam kết".
- **Khoá Chấm lại.**
  - `mot_doi_chieu` ghi `can-cham-lai.txt` cho mỗi lớp có kết luận Chấm lại, kể cả khi lệnh tự đổi theo bảng C2.
  - Khoá chỉ được gỡ ở hai chỗ: chấm lại sạch qua `BAN=`, và mở lượt mới qua `mo_phieu`. Mở lượt mới là chấm đủ trên bản hiện tại, nên gỡ khoá ở đó là hợp lý.
- **Phản biện mạnh nhất (câu 5):** "Trần 5 lượt lúc thì chặn quá sớm (Chặn mới sau lượt sạch), lúc thì không bao giờ tới (mỗi lần đổi người lại lùi), nên nó không đo đúng thứ nó định đo."
  - Lời phản biện này đúng.
  - Nó không đánh đổ kết luận chính, vì lớp vẫn chỉ đóng khi lượt cuối hết Chặn. Trần là lối ra cho chi phí, không phải hàng rào chất lượng.
  - Vì vậy phiếu xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | `chuan_bi` (khối "Trần", biến `dau`); quy trình C5; `mau/tong-hop.md` dòng mở lượt; `cong-cu/thu-chay-viec.sh` ca "lượt 6" (mục 2) và ca "quá 5 lượt mà còn Chặn, kể cả khi có phần mới" (mục 5) | Đóng sai lỗi cũ. Trần nay đếm từ lượt 1 hoặc từ bất kỳ dòng mở lượt nào. (a) Dòng mở lượt ghi vì đổi người ở lượt 4, 5 (C5 cho phép) cũng dời trần, nên lớp còn Chặn từ lượt 4 tới lượt 5 vẫn chạy lượt 6 mà không thu hẹp. Ca "lượt 6" của bài thử đạt đúng như vậy. (b) Chặn mới xuất hiện sau một lượt sạch (ví dụ Minh nói thêm sau khi lớp 0 đóng ở lượt 3) bị tính chung với các lượt cũ, nên bị bắt thu hẹp sau hai lượt | logic.md câu 2: C5 nói "sau lượt 5 vẫn còn Chặn thì phải thu hẹp", lệnh cho qua; C5 nói lượt 4, 5 dành cho lỗi Chặn kéo dài, lệnh lại đếm tuyệt đối. Câu 1: tên hai ca thử nói khác điều C5 viết | Đếm chuỗi lượt **liên tiếp** còn Chặn: bắt đầu từ lượt đầu tiên có Chặn sau lượt sạch gần nhất, hoặc sau dòng thu hẹp gần nhất. Tách dòng thu hẹp khỏi dòng mở lượt, ví dụ `- Lớp N · thu hẹp · lượt <số> · <phần tách ra>`; chỉ dòng này đặt lại trần. Viết C5 và `mau/tong-hop.md` đúng như thế. Sửa ca "lượt 6" thành ca bị từ chối, và sửa ca lượt 9, 10 để Chặn mới sau lượt sạch được chạy tới lượt thứ 5 của chuỗi |
| Nên sửa | `tong-hop.md` dòng "Lớp 2 · mở lượt 7 · thu hẹp phạm vi bảo đảm của lệnh"; quy trình C5 ("thu hẹp phạm vi trong đề, tách phần kẹt thành việc sau") | Dòng thu hẹp của chính việc này không đổi đề (mã đề 9f5c461c giữ nguyên) và không tách phần kẹt nào: cả 5 Chặn của lượt 6 đều ghi "Đã sửa". Dòng chỉ để mở khoá lệnh, nên C5 và cách bếp trưởng áp nó nói khác nhau về cùng một bước | logic.md câu 2 | Chọn một trong hai. Cách 1: sửa C5 cho phép thu hẹp bảo đảm của sản phẩm, kèm một vế lý do, và ghi phần thu hẹp vào đề mục 6 hoặc thành việc sau. Cách 2: giữ C5 và ghi lại dòng lượt 7 cho đúng: lý do mở là "đổi người hoặc đổi căn cứ", vì phần kẹt đã được sửa chứ không được tách ra |
| Gợi ý | `buoc_cham` nhánh `BAN=` (ghi `moc.txt`, xoá `can-cham-lai.txt`) | Chấm lại sạch trên **bất kỳ** bản nào cũng gỡ khoá và đặt gốc đối chiếu mới, kể cả bản cũ có trước kết luận Chấm lại. Chỉ xảy ra khi chạy nhầm `BAN=` | logic.md câu 3 (giả định ẩn: chấm lại luôn trên bản mới nhất) | Chỉ gỡ khoá khi mã chấm lại khác mã cũ bị ghi Chấm lại và có trong `so-chay.txt` sau phiếu đó; hoặc so với mã ghi trong `can-cham-lai.txt` |
| Gợi ý | `buoc_doi_chieu`, chú thích "So với mốc đã chấm gần giống nhất" và vòng `it`/`n` | `moc` nay chỉ trả một mã, nên vòng chọn mốc gần nhất và chú thích còn sót từ bản cũ, dễ làm người đọc tưởng vẫn có nhiều gốc | logic.md câu 2 | Bỏ vòng so độ khác, viết lại chú thích: "So với gốc duy nhất của lớp (luật C2)" |

## Điểm đáng giữ
- **Mỗi lớp một gốc đối chiếu, khoá Chấm lại theo lớp.** Lối lách từ mốc cũ hơn đã đóng tận gốc, không chỉ vá đúng ca phiếu nêu.
- **Trần chỉ áp khi lượt trước còn Chặn.** Hướng này đúng. Chỉ cần đổi cách đếm sang chuỗi lượt liên tiếp còn Chặn và tách dòng thu hẹp ra.
- **Giả định vận hành được ghi rõ ở phần F.** Lệnh nói thẳng điều nó không cam kết, thay vì để người dùng tưởng nó chống được mọi cách chạy.
- **C1 khớp lệnh về mã lớp 0,** kèm lý do một vế.
