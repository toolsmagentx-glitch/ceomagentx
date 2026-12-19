<!-- Bản được chấm: ban-gop-5 · mã 2e47688a-e1459ce8 · lớp 2 · lượt lai · claude -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 2e47688a-e1459ce8 · **Lượt:** lai

**Người chấm:** claude · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận
Sửa rồi dùng. Lập luận chính đứng được: thứ tự tầng, điều kiện đóng lớp, trần 5 lượt, cách xử lý khi bản hay căn cứ đổi, và các điều kiện hết bản thử đều có căn cứ và nối được với nhau. Còn ba chỗ hai phần của bản nói khác nhau về cùng một việc, nên sửa trước khi đem chạy việc thật.

**Ảnh đã xem:** không áp dụng, đây là lớp 2

## Lỗi lượt trước
*Lượt chấm lại. Không có phiếu lượt trước nào được gửi kèm, nên phiếu này soi bản hiện tại từ đầu theo `tieu-chuan/logic.md`.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Không có phiếu gửi kèm | Không áp dụng | Không áp dụng | Lượt chấm lại bằng `BAN=` |

## Căn cứ đã kiểm và bằng chứng
- **Câu 1, kết luận có căn cứ:** phép tính chi phí ở phần B khớp: 2 + 4 + 6 + 6×3 = 30. Mức dự trù 40 đến 50 lấy từ 30, cộng khoảng 5 phiếu đối chiếu, cộng 5 đến 15 lượt chấm lại. Mức trần 65 đến 75 tính lại ra khoảng 64 đến 66, vẫn nằm trong khoảng đã ghi. Cách lớp 1 có 4 lượt khi gộp có phần mới cũng nhất quán với luật C7.
- **Câu 2, tự mâu thuẫn:** đã so luật C2 (bảng và câu về lớp 6), luật C3, C5, C7, phần B, phần H và `mau/tong-hop.md`. Thấy hai chỗ mâu thuẫn, ghi ở lỗi 1 và 2.
- **Câu 3, giả định ẩn:** phần F ghi rõ là giả định việc AI không tự đọc ngoài bản sao. Phần H ghi rõ là giả định việc hồ sơ không chống người cố ý làm giả. Chỗ còn ẩn là cách hiểu "kết luận của Claude cũng tính" ở luật C3 (lỗi 3).
- **Câu 4, phương án khác:** đề mục 5 có so phương án gộp mọi lớp, khoảng 6 lượt. Luật C7 cho hai lựa chọn khi đề đổi sau bước `lam`.
- **Câu 5, phản biện mạnh nhất:** "Quy trình quá nặng, không ai chạy." Bản trả lời được: có trần 5 lượt, ước lượng chi phí, và mốc thử với đúng một việc. Phản biện này không đánh đổ được kết luận chính.
- **Câu 8, thứ tự phụ thuộc:** thứ tự đề, lớp 0, làm, nội dung, hình thức, `kiem`, duyệt khớp nhau giữa sơ đồ, phần A, luật C3 và phần F. Còn một chỗ hở ở tầng 4 khi đầu ra là file trong repo (lỗi 4).

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | Không có | | |
| Nên sửa | Luật C2: bảng dòng 4, 5, 6 và câu "Lớp 6 không đối chiếu… kể cả khi chỉ đổi câu chữ" | Bảng ghi rằng sửa câu chữ không đổi nghĩa, không đổi bố cục thì chỉ chấm lại lớp 7, sửa tên gọi thì lớp 4 và 7. Câu ngay trên bảng lại bắt lớp 6 chụp ảnh mới và chấm lại mỗi khi bản đổi. Ví dụ hay gặp: lớp 6 đóng ở lượt 3, lớp 7 lượt 4 sửa một từ. Theo bảng thì lớp 6 được giữ, theo câu kia thì không. Mà bảng là thứ lệnh dùng để "tự đổi thành Chấm lại" | `tieu-chuan/logic.md` câu 2: hai phần nói khác nhau về cùng một thứ | Ghi rõ trong bảng hoặc chú thích ngay dưới bảng: "Bản đổi thì lớp 6 luôn chấm lại, dòng nào cũng vậy". Hoặc bỏ lớp 6 khỏi câu "kể cả khi chỉ đổi câu chữ" nếu muốn theo bảng. Chọn một rồi tính vào phần chi phí |
| Nên sửa | Phần B (dòng `chấm bù`, "Dòng này thay cho dòng gộp từ"), luật C7 (đề đổi sau bước `lam`), `mau/tong-hop.md` ("Bản chấm bù thì không ghi dòng gộp từ"), phần H điều 1 | Phần B định nghĩa "chấm bù" là bản có sẵn, không qua bước `lam`, và dòng này thay cho dòng "gộp từ". Luật C7 dùng cùng dòng đó cho bản đã qua `lam` nhưng làm theo đề cũ. Tình huống bình thường: Minh nói thêm giữa chừng, bếp trưởng giữ bản làm cũ. Lúc này `ban-gop-1.md` đã có các dòng "gộp từ". Theo mẫu thì các dòng đó phải bỏ, nên mất nguồn mà phần H điều 1 đòi. Một tên đang mang hai nghĩa | Logic câu 2 và câu 7: hai trường hợp khác nhau chồng lên một nhãn | Đặt dòng riêng cho trường hợp của C7, ví dụ `- Lớp 1 · dùng bản làm theo đề cũ · <vì sao còn dùng được>`. Giữ các dòng "gộp từ". Ghi rõ ở phần H là dòng này cũng làm việc không được tính là chạy đúng thứ tự |
| Nên sửa | Luật C3, ý thứ ba: "(Minh chốt; kết luận của Claude cũng tính, vì phiếu của hãng khác Claude cùng lượt đã phải hết Chặn)" | Lý do đưa ra chưa đủ: phiếu hết Chặn chưa phải là chấm "Dùng được", vì phiếu đó vẫn có thể kết luận "Sửa rồi dùng". Như vậy một lớp có thể đóng khi chỉ Claude, cùng model với bếp trưởng, chấm "Dùng được". Điều này đi ngược lý do mở đầu của quy trình. Câu cũng gộp lời Minh chốt với cách hiểu của bếp trưởng vào một chỗ, nên người đọc không biết phần nào Minh đã chốt | Logic câu 1 và câu 3. Phần mở đầu và đề mục 5: "Claude tự chấm bản của Claude dễ bỏ qua cùng một lối nghĩ" | Tách hai phần: chép đúng lời Minh trên thẻ, rồi ghi cách hiểu "Claude cũng tính" là đề xuất của bếp trưởng, chờ Minh chốt. Hoặc đòi có ít nhất một hãng khác Claude chấm "Dùng được" |
| Nên sửa | Phần A tầng 4, `quy-trinh/bep-truong.md` phần C ("Đầu ra là chính các file trong repo thì sửa file gốc rồi tạo lại bản gộp" và "Tầng 4… sửa tại chỗ"), luật C6 | Khi đầu ra là file trong repo, ở tầng 4 có hai luật trái nhau: sửa tại chỗ trên `ban-cuoi.md`, hay sửa file gốc rồi gộp lại. Lệnh `kiem` chỉ so mã của `ban-cuoi.md`. Ví dụ: lớp 7 sửa một câu ngay trên `ban-cuoi.md`. Khi đó bản Minh duyệt khác các file thật sự giao, hoặc ngược lại | Logic câu 8: phụ thuộc giữa bản được duyệt và đầu ra thật. Luật C6: "Minh duyệt đúng bản mà mọi lớp còn giá trị trên đó" | Ghi rõ: với đầu ra là file trong repo, ở tầng 4 thì sửa file gốc, chạy `gop-file.sh`, rồi `lap-cuoi` lấy đúng bản gộp mới. `kiem` đối chiếu mã `ban-cuoi.md` với bản gộp lại từ các file đang giao |
| Gợi ý | Luật C1, ý "Kết quả cũ sai mà mã không đổi" | Mã lớp 0 không gồm `mau/phieu-cham.md`. Câu mở lại bằng tay chỉ kể "dòng lớp 0 ở phần B hay luật D". Mẫu phiếu đổi sau khi lớp 0 đóng thì không có luật nào bắt xét lại | Logic câu 7: danh sách chưa phủ hết. Nguyên tắc chung ở C1: "căn cứ đổi thì kết quả cũ phải được xét lại" | Thêm "mẫu phiếu" vào ý này, hoặc đưa `mau/phieu-cham.md` vào mã lớp 0 |
| Gợi ý | Luật C6 "Lỗi Chặn ở lớp khác thì Minh quyết dùng hay chưa", so với `quy-trinh/bep-truong.md` phần D "không đẩy cho Minh" | Người đọc có thể thấy hai câu trái nhau: lỗi kỹ thuật không đẩy cho Minh, nhưng cuối cùng Minh lại quyết có dùng bản còn lỗi hay không | Logic câu 2, mức có thể chặt hơn | Thêm nửa câu: Minh quyết dùng hay chưa dựa vào "hậu quả, cách làm tạm" ghi ở dòng còn mở, không phân xử phần kỹ thuật |
| Gợi ý | Phần H, đoạn "ChatGPT đối chiếu từng bằng chứng" | Chưa nói làm gì khi ChatGPT hết lượt lúc đối chiếu, trong khi phần F đã có luật thay người cho các lớp | Logic câu 3: giả định ẩn là ChatGPT luôn còn lượt | Ghi: hết lượt thì một hãng khác Claude còn lượt đối chiếu thay, theo phần F |

## Điểm đáng giữ
- Luật C1 có một nguyên tắc chung, "căn cứ đổi thì kết quả cũ phải được xét lại". Luật C8 làm mặc định cho tình huống chưa có luật: chọn cách chặt hơn. Nhờ hai luật này, người chấm không phải liệt kê mọi ca.
- Luật C5 xét từng điều kiện đóng còn căn cứ hay không khi chấm lại. Điều này chặn được việc dùng lại một phiếu "Dùng được" đã bị bác.
- Phép tính chi phí ghi rõ từng thành phần, nên kiểm lại được, và có ghi số thật của việc này để đối chiếu.
- Phần E tách lượt lỗi cài khỏi lượt chấm chính, và thử lại đúng nguyên nhân để lọt.
- Phần H nói thẳng giả định là hồ sơ không chống người cố ý làm giả, và nói rõ mốc này chưa chứng minh được hai điều.
