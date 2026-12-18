<!-- Bản được chấm: ban-gop-2 · mã 92817771-6be4d6e0 · lớp 2 · lượt 15 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 92817771-6be4d6e0 · **Lượt:** 15

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Dùng được.** Bản này không có lỗi Chặn hay lỗi Nên sửa. Lớp 2 đóng được trên mã 92817771-6be4d6e0 nếu phiếu ChatGPT cùng lượt cũng không còn Chặn.

- Phiếu lượt 14 có hai lỗi Gợi ý, cả hai đã đóng.
- Bản này có một chỗ sửa mới ở C1: mở lại một lớp thì phiếu Giữ và phiếu chấm lại dựa trên lần đóng cũ hết giá trị. Phần cốt lõi của chỗ sửa đứng vững và khép đúng lỗ hổng "phiếu Giữ cũ sống lại". Có ba chỗ câu chữ chưa khớp hẳn với C2 và phần F, ghi ở mức Gợi ý.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Gợi ý: danh sách "Lệnh tự từ chối khi" ở phần F chưa có trường hợp lớp đang mở lại | Đã sửa | Đã đóng | Phần F nay mở đầu bằng "lớp cần dùng đang mở lại". Câu này khớp với C1: "mọi bước cần lớp này đều bị từ chối" |
| Gợi ý: `bang-chung.txt` chưa nói file nào vào mã, file nào không | Đã sửa | Đã đóng | C1: "mọi file đều vào mã trừ ba loại: `tong-hop.md`, `so-chay.txt` và phiếu trong `cham/`". Bếp trưởng không dùng cách tách theo dòng `repo:` mà tôi gợi ý, nhưng cách này cũng phân loại được hết. Các file của việc mà lớp 1 cần làm bằng chứng, như `loi-cai.md` và `ket-qua-bai-thu.txt`, đều vào mã. Điều này đúng: hai file đó đổi thì kết luận lớp 1 phải xét lại |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Trong quy trình 5.12: đoạn mở đầu, phần B (đoạn về `bang-chung.txt`), C1, C2, C3, C5, phần F (danh sách lệnh tự từ chối), Nhật ký 5.12.
  - Ngoài quy trình: `mau/tong-hop.md` (dòng "mở lại"), `quy-trinh/bep-truong.md` C.
  - Đã đối chiếu với mục "Lớp 2 lượt 14" trong `tong-hop.md`.
- **Chỗ sửa mới ở C1 (câu 1, 5).**
  - Phiếu ChatGPT lượt 14 nêu tình huống: lớp đóng trên mã X, có phiếu Giữ cho bản Y, rồi lớp bị mở lại và đóng lại trên đúng X. Theo bản 5.11, phiếu Giữ cũ lại dùng được.
  - Bản này ghi: "mọi phiếu Giữ, phiếu chấm lại dựa trên lần đóng cũ hết giá trị". `tong-hop.md` cho biết thêm cách lệnh làm việc này: phiếu Giữ ghi số lần mở lại của từng lớp, số lệch thì phiếu hết giá trị.
  - Lần theo tình huống trên: mở lại → phiếu Giữ cho Y hết giá trị → chạy thêm lượt trên X → đóng lại → phải đối chiếu hoặc chấm lại cho Y. Không còn đường nào để kết quả cũ tự sống lại.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Chấm lại bằng `BAN=` trên bản mới là một lần chấm độc lập. Huỷ cả phiếu đó khi lớp bị mở lại là thừa và tốn lượt."
  - Lời phản biện này không đánh đổ được thiết kế. Lý do mở lại có thể là căn cứ chấm bị sai, ví dụ luật D hay dòng lớp 0 đổi, mà phiếu chấm lại thì dùng chính căn cứ đó. Huỷ theo hướng thận trọng chỉ tốn thêm lượt, không để bản sai tới tay Minh. Đây là cái giá đúng hướng.
- **Mở lại và khoá Chấm lại (câu 2, 3).**
  - C2 ghi: "Đã có kết luận Chấm lại thì lớp đó không đối chiếu được nữa … cho tới khi có phiếu chấm lại hết Chặn." Một lượt thêm trên bản cũ X không phải phiếu chấm lại cho bản mới. Vì vậy, đọc theo C2 thì khoá vẫn giữ sau khi mở lại. Cách này đúng, vì kết luận về phần đổi không phụ thuộc lần đóng cũ.
  - Có hai chỗ câu chữ dễ làm người đọc hiểu khác:
    - Câu cuối C1, "rồi đối chiếu lại cho bản mới hơn nếu có", không nhắc tới khoá.
    - Cụm "phiếu chấm lại" ở C1 đọc được hai cách: phiếu chấm bằng `BAN=`, hoặc kết luận Chấm lại trong phiếu đối chiếu.
  - Hậu quả nhẹ: theo C2, lệnh vẫn từ chối đối chiếu khi lớp đang bị khoá. Ghi Gợi ý.
- **Mở lại và phần F (câu 2).**
  - C1 cho chạy thêm lượt "không cần dòng mở lượt, kể cả khi bản không đổi", và mẫu tổng hợp cũng ghi như vậy.
  - Phần F vẫn ghi lệnh từ chối khi "đã đủ lượt mà bản chưa đổi và không có dòng mở lượt", không có ngoại lệ cho lớp đang mở lại. Hai chỗ nói khác nhau về cùng một trường hợp. Hậu quả nhẹ vì C1 và mẫu đã rõ. Ghi Gợi ý.
- **Thứ tự (câu 8).**
  - Thứ tự sau khi mở lại là: chạy thêm lượt, đóng lại, rồi mới đối chiếu cho bản mới. Không bước nào cần đầu ra của một bước chưa chạy.
  - C1 chưa nói lượt thêm chấm bản nào. Thứ tự "đóng lại rồi đối chiếu cho bản mới hơn" ngầm cho biết đó là bản của lần đóng cũ. Bản này còn nguyên trong thư mục việc, vì mỗi lớp sửa ra một file `ban-gop-<N>.md` riêng. Ghi Gợi ý.
- **Phiên bản và Nhật ký.**
  - Quy trình đã nâng lên 5.12 và có dòng Nhật ký đúng chỗ sửa.
  - `bep-truong.md` không bị sửa ở lượt này, nên giữ 2.7 là đúng.
- **Tình trạng của chính việc này (câu 8).**
  - Mã bản đã đổi từ 7f4409f5 sang 92817771. Mã lớp 1 gồm cả file quy trình, nên lớp 1 phải có kết quả cho mã mới trước bước `kiem`, theo C2 và C3.
  - Đây là việc bếp trưởng phải làm, không phải lỗi thiết kế.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Gợi ý | Quy trình phần F, mục "đã đủ lượt mà bản chưa đổi và không có dòng mở lượt" | Phần F từ chối khi bản chưa đổi và không có dòng mở lượt. C1 và mẫu tổng hợp thì cho lớp đang mở lại chạy thêm lượt mà không cần dòng mở lượt. Hai chỗ nói khác nhau về cùng một trường hợp | logic.md câu 2. Quy trình C1. `mau/tong-hop.md` dòng "mở lại" | Sửa mục đó thành "… không có dòng mở lượt hay dòng mở lại" |
| Gợi ý | Quy trình C1, câu "mọi phiếu Giữ, phiếu chấm lại dựa trên lần đóng cũ hết giá trị" và câu cuối "rồi đối chiếu lại cho bản mới hơn nếu có" | Cụm "phiếu chấm lại" đọc được hai cách: phiếu chấm bằng `BAN=`, hoặc kết luận Chấm lại trong phiếu đối chiếu. Câu cuối cũng không nhắc tới khoá Chấm lại của C2. Người đọc có thể tưởng mở lại xoá luôn khoá, rồi đối chiếu lại cho phần đổi đã bị bắt chấm lại | logic.md câu 2, 3. Quy trình C2: "Đã có kết luận Chấm lại thì lớp đó không đối chiếu được nữa" | Viết "phiếu Giữ và phiếu chấm bằng `BAN=`". Thêm vào câu cuối: "lớp đang bị khoá Chấm lại theo C2 thì chấm lại, không đối chiếu" |
| Gợi ý | Quy trình C1, câu "Muốn dùng lại: chạy thêm một lượt của lớp" | Câu này không nói lượt thêm chấm bản của lần đóng cũ hay bản mới nhất. Người đọc chỉ suy ra được điều đó từ cụm "rồi đối chiếu lại cho bản mới hơn" | logic.md câu 3 | Ghi rõ "chạy thêm một lượt trên bản của lần đóng cũ" |

## Điểm đáng giữ
- **Huỷ theo hướng thận trọng.** Mở lại một lớp làm mọi kết quả dựa trên lần đóng cũ hết giá trị, thay vì xét từng phiếu xem phiếu nào còn đúng. Luật vì thế ngắn và máy kiểm được bằng số lần mở lại.
- **Một cách phân loại bằng chứng dễ kiểm.** "Mọi file vào mã trừ ba loại" đọc là hiểu, và không để sót bằng chứng mới nào ra ngoài mã.
- **Danh sách từ chối ở phần F đã có trường hợp mở lại.** Người chỉ đọc phần F nay biết lớp đang mở lại thì lệnh chặn.
- **Phiên bản và Nhật ký đi theo đúng chỗ sửa**, như các lượt trước.
