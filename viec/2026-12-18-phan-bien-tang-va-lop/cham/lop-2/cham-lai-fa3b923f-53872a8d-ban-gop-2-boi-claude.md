<!-- Bản được chấm: ban-gop-2 · mã fa3b923f-53872a8d · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã fa3b923f-53872a8d · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Sửa rồi dùng. Phần lớn lập luận đứng vững, nhưng có một lỗi Chặn: Minh duyệt dựa trên phần mở đầu ghi "mỗi lớp dừng ở 5 lượt", trong khi luật C5 cho đếm lại từ đầu mỗi khi có phần mới và không có trần tổng.

**Ảnh đã xem:** không áp dụng (lớp 2)

## Lỗi lượt trước
*Từ lượt 2. Mỗi lỗi trong phiếu lượt trước được gửi kèm.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Lượt chấm lại này không nhận kèm phiếu lượt trước hay `tong-hop.md` | Không có trong bộ gửi | Không xét được | Phiếu này soi bản hiện tại từ đầu theo `tieu-chuan/logic.md`. Lỗi cũ nào còn tồn tại, nếu trùng, đã nằm trong bảng dưới |

## Căn cứ đã kiểm và bằng chứng
Đã soi bản theo đủ tám câu ở `tieu-chuan/logic.md` phần A.

- **Câu 1, kết luận có căn cứ:** đã lần ngược từ con số 30 lượt. Lớp 0 có 3 lượt, `lam` 2, lớp 1 có 2+1+1, lớp 2 có 2×3, lớp 3 đến lớp 7 mỗi lớp 3, cộng lại đúng 30. Trừ 2 lượt `lam` còn 28, khớp với mục 5 của đề. Con số 40 đến 50 lượt thì chưa dựa vào số liệu đã có (xem lỗi Nên sửa).
- **Câu 2, tự mâu thuẫn:** đã đối chiếu phần mở đầu và sơ đồ với luật C5 (trần lượt), luật C3 với phần F (lệnh kiểm gì giữa các lượt), và phần E với phần F (lượt lỗi cài một hãng). Tìm ra một lỗi Chặn và hai lỗi nhỏ hơn.
- **Câu 3, giả định ẩn:** khi xếp một chỗ sửa là "phần mới" hay "sửa phần đã có" theo luật C7, bản ngầm coi bếp trưởng tự xếp được cho đúng, nhưng không nói ra.
- **Câu 5, phản biện mạnh nhất:** lập luận mạnh nhất là "trần 5 lượt không bảo đảm lớp nào cũng dừng". Bản chưa trả lời được (lỗi Chặn).
- **Câu 8, thứ tự phụ thuộc:** phần đầu nói đề còn lỗi Chặn thì hỏi Minh trước khi giao làm, nhưng thứ tự này chưa được lệnh ép.
- **Đã kiểm và không thấy lỗi:** thứ tự năm tầng; lớp 0 đứng trước `lam`; nội dung trước hình thức; nhánh một bản làm và nhiều bản làm ở lớp 1; điều kiện đóng lớp ở luật C3 khớp lời Minh chốt ngày 19/12/2026; luật chuyển tiếp cho lớp 0, 1, 2 khớp với đề; bốn điều kiện ở phần H khớp tiêu chí của đề.

## Lỗi của bản này
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Lệnh đọc bảng này và loại phiếu sai khung: giữ nguyên tên mục và dòng tiêu đề, cột Mức chỉ ghi đúng Chặn, Nên sửa hoặc Gợi ý, mọi dòng đủ năm cột, dấu gạch đứng trong ô viết là `\|`.*

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mở đầu quy trình (gạch đầu dòng "Mỗi lớp dừng ở 5 lượt" và sơ đồ "hết lượt 5 ─► ghi lỗi còn mở ─► đóng lớp"); luật C5 câu "Trần đếm từ mốc gần nhất…"; luật C7 | Hai phần tự mâu thuẫn, và lý do của luật không đứng vững. Phần Minh đọc để duyệt nói mỗi lớp dừng ở 5 lượt. Luật C5 lại cho trần đếm lại từ mỗi dòng `tính lượt từ`, không có trần tổng. Theo luật C7, phần vá cho lớp này là phần mới với lớp khác. Ví dụ: lớp 4 thêm một luật để vá → lớp 2 mở lại, thêm 3 lượt; lớp 2 vá tiếp → lớp 4 mở lại. Vòng này không có điểm dừng, trái với chính lý do ghi ở C5: "để lớp nào cũng có điểm dừng". Mốc mới còn kéo dài hạn cho cả lỗi Chặn cũ không liên quan tới phần mới. Đây là tình huống dùng bình thường: chính lớp 2 của việc này đã chạy tới lượt 19. Hậu quả: Minh duyệt bản thử vì tin có trần 5 lượt, nhưng việc kế tiếp vẫn có thể kéo dài không giới hạn. | `tieu-chuan/logic.md` A2 (tự mâu thuẫn) và A5 (phản biện mạnh nhất đánh đổ kết luận chính), mức Chặn ở phần B. Đề mục 4: Minh chốt "Tối đa 5 lượt" | Đặt trần tổng cho mỗi lớp, ví dụ mỗi lớp được mở lại vì phần mới tối đa một lần, tối đa 8 lượt. Quá trần thì phần mới ghi `còn mở`. Mốc mới chỉ áp cho lỗi của phần mới, lỗi cũ vẫn tính hạn theo mốc cũ. Ghi cách đếm này và việc nó đang chờ Minh quyết vào phần mở đầu và sơ đồ, đúng chỗ Minh đọc để duyệt |
| Nên sửa | Luật C7 ("Xét luật này trước khi chọn cách ở luật 2"); luật C2 ("Bếp trưởng không tự khai là được giữ") | Việc xếp một chỗ sửa là phần mới hay sửa phần đã có quyết định lớp đó cần đủ 3 lượt hay chỉ một lần đối chiếu. Bản không nói ai xếp, nên thực tế là bếp trưởng tự xếp. Điều này trái với lý do của C2: "người vừa sửa là người dễ tin nhất rằng sửa của mình vô hại". Người đối chiếu chỉ kết luận được Giữ hay Chấm lại, không xếp lại được thành phần mới. Tình huống bình thường: bếp trưởng thật lòng nghĩ một luật thêm vào chỉ là "sửa phần đã có". Hậu quả: phần mới chỉ được soi một lượt thay vì 3 | `tieu-chuan/logic.md` A3 (giả định ẩn), A2 (mâu thuẫn với lý do của C2) | Cho người đối chiếu kết luận thêm một mục cho từng lớp: "có phần mới thuộc câu hỏi của lớp này không". Ghi Có thì lệnh đòi dòng `tính lượt từ` |
| Nên sửa | Luật C4; luật C3 ("lượt cuối không phiếu nào còn Chặn"); phần F (lệnh tự đếm Chặn) | C4 bảo chấm trái nhau thì theo căn cứ, không theo số đông. Nhưng C3 và lệnh coi mọi Chặn trong phiếu là chặn đóng lớp, và không có đường nào để bác một Chặn không có căn cứ. Tình huống bình thường: một hãng xếp Chặn cho lỗi mà căn cứ không đỡ. Hậu quả: lớp phải chạy đủ lượt 5, rồi ghi một dòng `còn mở` không thật cho Minh xem. Danh sách lỗi Minh nhận vì vậy bị nhiễu | `tieu-chuan/logic.md` A2 | Thêm một dòng trong `tong-hop.md`, ví dụ `- Lớp <số> · bác Chặn · <phiếu> · <căn cứ>`, có hãng khác Claude xác nhận ở lượt sau. Lệnh không đếm Chặn đã bác có xác nhận |
| Nên sửa | Luật C5 ("Riêng lớp 0: … hỏi Minh trước khi giao làm"); danh sách lệnh từ chối ở phần F | Thứ tự "lớp 0 còn Chặn thì hỏi Minh rồi mới `lam`" chưa được lệnh ép. Cách đóng lớp chung ở C5 (ghi `còn mở` rồi đóng) cũng áp được cho lớp 0, và phần F chỉ từ chối `lam` khi lớp 0 chưa đóng. Tình huống bình thường: bếp trưởng đóng lớp 0 theo C5 rồi chạy `lam`. Hậu quả: phụ bếp làm trên đề còn Chặn, đúng điều mà luật này muốn tránh | `tieu-chuan/logic.md` A8; đề mục 4: "Riêng lớp 0 còn lỗi Chặn thì hỏi Minh trước khi giao làm" | Thêm vào danh sách từ chối ở phần F: `lam` khi lớp 0 có dòng `còn mở` mà chưa có dòng `Lớp 0 · Minh cho giao làm` |
| Nên sửa | Luật C3 ("Giữa các lượt của một lớp, lệnh chỉ kiểm lớp 0"); luật C1 ("mọi bước cần lớp này đều bị từ chối"); phần F ("lớp cần dùng đang mở lại") | Ba chỗ nói khác nhau về việc lệnh kiểm gì giữa các lượt. Tình huống bình thường: lớp 4 đang ở lượt 2 thì lớp 2 bị mở lại theo C7. Theo C3, lượt 3 của lớp 4 chạy được. Theo C1 và phần F thì bị từ chối. Hậu quả: bếp trưởng không biết phải chờ lớp 2 hay chạy tiếp lớp 4 | `tieu-chuan/logic.md` A2 | Ghi rõ ở C3: giữa các lượt, lệnh kiểm lớp 0 và mọi lớp trước đang có dòng mở lại |
| Nên sửa | Phần B, đoạn "Phụ bếp chấm mặc định" (dự trù 40 đến 50 lượt) | Con số chưa dựa vào dữ liệu đã có. Đoạn này giải thích 40 đến 50 là 30 cộng phiếu đối chiếu và chấm lại, rồi lại nói "lớp nào cần hơn 3 lượt thì cộng thêm". Vậy con số không có trần, và chưa so với `so-chay.txt` của chính việc này, nơi riêng lớp 2 đã có hơn 30 phiếu. Tiền nghiệm thất bại số 1 của đề ("quy trình quá nặng") đang dựa vào con số này | `tieu-chuan/logic.md` A1; đề mục 7, tiêu chí "Quy trình ghi chi phí ước tính" | Ghi hai mức: mức thường (khoảng 30 lượt, đúng 3 lượt mỗi lớp) và mức trần (5 lượt mỗi lớp cộng trần mở lại sau khi sửa lỗi Chặn ở trên). Ghi kèm số lượt thật của việc này làm mốc |
| Gợi ý | Phần E ("không cần hai hãng kể cả ở lớp Logic"); phần F (từ chối khi "lớp 2 có ít hơn hai hãng", "lớp chỉ có Claude chấm") | Lượt lỗi cài chạy bằng `BAN=…cai-loi` cho lớp 2 với một hãng sẽ bị danh sách từ chối ở phần F chặn lại, nếu áp nguyên văn | `tieu-chuan/logic.md` A2 | Ghi ở phần F: các điều kiện về số hãng không áp cho lượt chấm bản `.cai-loi` |
| Gợi ý | Luật C2 ("Mỗi lớp chỉ đối chiếu từ lần chấm sạch gần nhất") | Lớp đóng khi tới hạn còn lỗi `còn mở` thì không có lần chấm sạch nào. Bản không nói lớp đó đối chiếu được không. Luật C8 có lấp được, nhưng nên ghi thẳng vì lớp 0, 1, 2 của việc này đang đi đúng đường đó | `tieu-chuan/logic.md` B, mức Gợi ý | Thêm: lớp đóng khi tới hạn thì đối chiếu từ mã đóng đó, và các lỗi `còn mở` được giữ nguyên |
| Gợi ý | `mau/tong-hop.md`, dòng "Đóng lớp: từ lượt 3, hết Chặn…"; `mau/ket-qua.md`, tiêu đề "Lỗi Chặn còn mở lúc trình" | Ngoài lớp (Nhất quán). Mẫu tổng hợp thiếu điều kiện "hãng nêu lỗi xác nhận". Mẫu kết quả chỉ nói Chặn, trong khi C5 cũng ghi `còn mở` cho trường hợp lượt 5 chưa có hãng nào chấm "Dùng được" | Luật C3, C5 của bản | Chép đủ bốn điều kiện của C3 vào mẫu tổng hợp. Đổi tiêu đề trong mẫu kết quả thành "Lỗi còn mở lúc trình" |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì dòng Chặn ghi "Không có" ở cột Lỗi.

## Điểm đáng giữ
- Bảng C2 đánh số dòng và để lệnh tự đổi Giữ thành Chấm lại. Cách này bỏ được chỗ dựa vào lời khai của người vừa sửa, và nên giữ nguyên.
- Luật C7 chỉ miễn tính lại lượt cho lớp có phiếu nêu lỗi, vì người nêu sẽ kiểm chỗ đó ở lượt sau. Cơ chế này hợp lý và chặt.
- Phần mở đầu ghi thẳng các giới hạn đã biết: việc này là chấm bù, mã lệnh chưa soi, Gemini mới thử bằng AI giả. Luật C8 đặt mặc định chọn cách chặt hơn cho tình huống chưa có luật. Hai chỗ này giúp Minh duyệt mà không bị đánh lừa, trừ chỗ trần lượt nêu ở lỗi Chặn.
- Phần H ghi rõ giả định "chống nhầm lẫn, không chống người cố ý làm giả". Giả định đã được nói ra, đúng câu 3 của `tieu-chuan/logic.md`.
- Chi phí 30 lượt cộng khớp từng lớp, và khớp con số 28 ở mục 5 của đề.
