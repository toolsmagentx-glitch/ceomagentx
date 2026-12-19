<!-- Bản được chấm: ban-gop-2 · mã aa8d8619-19c35252 · lớp 2 · lượt 12 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã aa8d8619-19c35252 · **Lượt:** 12

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản này không còn lỗi Chặn, và lớp đóng được ở lượt này nếu bếp trưởng sửa hoặc ghi lý do không sửa cho lỗi Nên sửa còn lại.

- Phiếu lượt 11 có sáu lỗi: bốn lỗi đã đóng, một lỗi chưa đóng hẳn, một lỗi Gợi ý bếp trưởng có ghi lý do không sửa.
- **Lỗi Nên sửa còn lại:** C1 đã có luật "bằng chứng bị sửa hoặc rút thì chấm lại lớp 1". Nhưng luật này không nói rõ trường hợp kết quả bài thử **đã cũ** có tính hay không. Lý do của ngoại lệ cũng vẫn chưa đúng với kết quả bài thử.
- Lần sửa không sinh lỗi Chặn mới. Có ba điểm Gợi ý mới, trong đó có một điểm ngoài lớp: nội dung quy trình đã đổi nhưng số phiên bản vẫn là 5.9.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: C1 cho `bang-chung.txt` ra ngoài mã "vì hồ sơ việc đổi sau mỗi lượt". Lý do này không đúng với `ket-qua-bai-thu.txt` và các file lệnh. Bếp trưởng sửa lệnh sau khi lớp 1 đóng thì Đạt cũ vẫn được tính | Thêm vào C1: "Bằng chứng đã dùng để kết luận một tiêu chí Đạt mà sau đó bị sửa hoặc rút, ví dụ kết quả bài thử chạy trên bản lệnh cũ, thì chấm lại lớp 1" | Chưa đóng | Đúng hướng, và ví dụ đã nêu đúng tình huống. Còn hai chỗ hở. (1) Luật bắt đầu khi bằng chứng "bị sửa hoặc rút". Sửa lệnh mà không chạy lại bài thử thì file kết quả không bị sửa, chỉ đã cũ. Có tính là "sửa" không thì phải dựa vào ví dụ mới đoán ra. (2) Câu lý do "vì hồ sơ việc đổi sau mỗi lượt" vẫn giữ nguyên. Mức vẫn là Nên sửa |
| Nên sửa: mã lớp 0 không gồm quy trình và mẫu phiếu, trái với câu "cho mọi lớp" | Thêm ngoại lệ có lý do, theo cách hai của phiếu | Đã đóng | C1: "Mã lớp 0 không gồm quy trình này và mẫu phiếu, vì câu hỏi của lớp 0 là đề có đúng lời Minh không…". Giả định ẩn đã thành giả định ghi rõ. Phạm vi ngoại lệ hơi rộng, xem Gợi ý ở bảng dưới |
| Gợi ý: vế kết ở phần F không đi ra từ căn cứ, chưa trỏ tới `viec-sau.md` | Viết lại câu | Đã đóng | F: "bếp trưởng tự đếm Chặn trong phiếu cuối của từng lớp và đối chiếu sổ chạy. Soi mã là việc sau, xem `viec-sau.md`…" |
| Gợi ý: nhánh chấm bù chưa rõ có phải ghi dòng "gộp từ" | Thêm một câu ở phần B | Đã đóng | B: "Dòng này thay cho dòng “gộp từ” nêu dưới; mã bản gộp đầu tiên vẫn ghi." |
| Gợi ý: C7 chưa rõ một luật mới, thêm để lấp khoảng trống phiếu nêu, có tính là phần mới không | Không sửa: người nêu sẽ đọc chỗ sửa ở lượt sau, tính lại cho mỗi chỗ vá thì không lớp nào đóng được | Chưa đóng | Lý do về chi phí đứng được. Nhưng câu chữ C7 vẫn đọc được hai cách: "luật chưa từng có" là phần mới, mà "sửa đúng chỗ phiếu nêu" thì không tính. Cách đọc bếp trưởng chọn mới nằm trong `tong-hop.md`, chưa nằm trong C7. Giữ mức Gợi ý |
| Gợi ý: bảng C2 dòng 1 và phần H điều 1 còn nói "mã đề" | Sửa | Đã đóng | Phần H điều 1 nay ghi "đúng mã lớp 0". Dòng 1 bảng C2 nói về việc đề đổi, nên "Lớp 0 đóng lại trước" không còn lệch |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 7, 8.
  - Phần đã đọc kỹ trong quy trình: đoạn mở đầu, phần B (đoạn trước bảng, dòng lớp 0 và lớp 1), C1, C2, C3, C7, phần F, phần H.
  - Trong luật bếp trưởng: phần C, nhánh một bản làm và nhiều bản làm.
  - Đối chiếu với: `mau/tong-hop.md`, `tong-hop.md` mục Lớp 1 lượt 7 và Lớp 2 lượt 11, đề mục 2 và mục 7.
- **Luật bằng chứng mới ở C1 (câu 1, 3).**
  - Luật bắt đầu khi bằng chứng "bị sửa hoặc rút". Ví dụ đi kèm nêu "kết quả bài thử chạy trên bản lệnh cũ". Đây là trạng thái **đã cũ**, không phải hành động sửa file.
  - Tình huống dùng bình thường: lớp 1 đóng, rồi bếp trưởng sửa lệnh theo một phiếu lớp 2 và chưa chạy lại bài thử. `ket-qua-bai-thu.txt` không đổi, mã bản và mã đề cũng không đổi, nên không có dấu hiệu nào nhắc phải chấm lại.
  - Phần H tự nhận hồ sơ "để chống nhầm lẫn và bỏ sót". Quên chạy lại bài thử chính là một kiểu bỏ sót.
  - Cách sửa rẻ nhất là cho luật bắt đầu từ việc bếp trưởng làm và biết mình đã làm, tức là sửa lệnh, thay vì từ trạng thái của file bằng chứng.
- **Ngoại lệ mã lớp 0 (câu 2, 3).**
  - Lý do của ngoại lệ đứng được với luật D và khung phiếu.
  - Nhưng ngoại lệ bỏ ra ngoài cả quy trình, gồm dòng lớp 0 ở bảng phần B. Phần F ghi người chấm "nhận … dòng của lớp đó trong phần B", và dòng đó liệt kê căn cứ cùng câu hỏi của lớp 0.
  - Thêm một căn cứ vào dòng này sẽ làm đổi câu trả lời của lớp 0, mà mã lớp 0 không đổi.
  - Ít khi gặp, nên ghi Gợi ý.
- **Nhánh lớp 1 (câu 7).**
  - Luật bếp trưởng nay tách rõ hai nhánh: một bản làm và nhiều bản làm.
  - Dòng lớp 1 ở bảng phần B vẫn chỉ tả nhánh nhiều bản làm: "Lượt 1: Claude và ChatGPT chấm chéo các bản làm".
  - Với một bản làm, dòng này không nói lượt 1 do ai chấm. Phần F có từ chối "bản làm không có ai khác chấm", nên lệnh vẫn chặn đúng. Chỉ còn bảng chưa đủ, ghi Gợi ý.
- **Thứ tự phụ thuộc (câu 8).**
  - Lớp 1 đóng trên mã 52f3accf-6fe178de. Bản nay là aa8d8619-19c35252, và mã đề cũng đổi vì quy trình nằm trong mã đề.
  - Theo C2, lớp 1 phải có phiếu đối chiếu hoặc chấm lại cho mã mới. Theo C3, lệnh kiểm việc này ở bước `kiem`.
  - Thiết kế không sai ở đây. Đây là việc bếp trưởng phải làm trước khi trình.
  - Lớp 2 tính lượt từ lượt 4 và đây là lượt 12, nên đủ ba lượt theo C7.
- **Lần sửa có sinh mâu thuẫn mới không (câu 2).**
  - Không thấy mâu thuẫn trong nội dung.
  - Có một chỗ lệch với chính luật của file: dòng 2 của quy trình ghi "Mỗi lần sửa: tăng số phiên bản…". Bản này đã đổi C1, phần B và phần F so với bản chấm ở lượt 11, mà vẫn là 5.9 và không có dòng Nhật ký mới.
  - `tong-hop.md` lượt 11 ghi "(quy trình 5.9)", nên hai nội dung khác nhau mang cùng một tên. Đây là lỗi ngoài lớp, ghi cho lớp 4.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Các ngoại lệ dần dồn lên vai bếp trưởng: bếp trưởng tự nhớ chấm lại khi bằng chứng cũ, tự đếm Chặn, tự đối chiếu sổ. Thế mà C2 lại lấy lý do 'người vừa sửa là người dễ tin nhất' để không cho bếp trưởng tự khai."
  - Vì sao không đánh đổ kết luận chính:
    - C2 cấm bếp trưởng tự **khai giữ** kết quả. Các việc ở F và C1 là bước kiểm **thêm**, không thay cho máy hay người ngoài.
    - Phần H còn đòi ChatGPT đối chiếu từng bằng chứng trước khi trình.
    - Minh chỉ duyệt bản thử cho đúng một việc kế tiếp.
  - Phần thật của lời phản biện chính là lỗi Nên sửa ở bảng dưới.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C1, hai câu "Riêng bộ bằng chứng kèm lớp 1 … vì hồ sơ việc đổi sau mỗi lượt" và "Bằng chứng đã dùng để kết luận một tiêu chí Đạt mà sau đó bị sửa hoặc rút … thì chấm lại lớp 1" | Luật bắt đầu khi file bằng chứng bị sửa hoặc rút. Sửa lệnh mà chưa chạy lại bài thử thì file không đổi, chỉ đã cũ. Lúc đó không mã nào đổi và không có dấu hiệu nào nhắc phải chấm lại, nên Đạt cũ vẫn được tính. Câu lý do của ngoại lệ vẫn chỉ đúng với `tong-hop.md` và phiếu | logic.md câu 1 và câu 3. Đề mục 7: kết quả bài thử "chạy sau lần sửa lệnh cuối". Phần H: hồ sơ chống bỏ sót | Viết: "Sửa lệnh sau khi lớp 1 đóng thì chạy lại bài thử và chấm lại lớp 1." Sửa câu lý do thành: "…vì `tong-hop.md` và phiếu đổi sau mỗi lượt; kết quả bài thử theo câu dưới." |
| Gợi ý | Quy trình C1, câu "Mã lớp 0 không gồm quy trình này và mẫu phiếu…" | Ngoại lệ bỏ ra ngoài mã cả dòng lớp 0 ở bảng phần B. Dòng đó nêu căn cứ và câu hỏi lớp 0 nhận khi chấm (phần F). Đổi dòng này thì câu trả lời của lớp 0 có thể đổi, mà lớp 0 không phải xét lại | logic.md câu 2 | Viết: "…không gồm quy trình này, trừ dòng lớp 0 ở phần B, và mẫu phiếu." Hoặc ghi: đổi dòng lớp 0 thì chạy thêm lượt lớp 0 |
| Gợi ý | Quy trình C7, "sửa đúng chỗ phiếu nêu thì không tính" | Lỗi cũ, chưa đóng. Lý do không sửa của bếp trưởng đứng được, nhưng cách đọc đã chọn chỉ nằm trong `tong-hop.md`. C7 vẫn đọc được hai cách | logic.md câu 2 | Ghi vào C7 cách đã chọn, ví dụ: "Luật mới thêm để lấp khoảng trống mà phiếu nêu thì không tính lại lượt; người nêu kiểm nó ở lượt sau." |
| Gợi ý | Quy trình phần B, dòng lớp 1 của bảng, cột "Phụ bếp chấm mặc định" | Dòng này chỉ tả nhánh nhiều bản làm. Luật bếp trưởng phần C đã tách nhánh một bản làm, nhưng bảng chưa nói lượt 1 của nhánh này do ai chấm | logic.md câu 7 | Thêm: "Một bản làm: hãng khác người làm chấm `ban-gop-1.md` từ lượt 1." |
| Gợi ý | Quy trình, dòng "Phiên bản 5.9" và Nhật ký | Ngoài lớp, ghi cho lớp 4. Nội dung C1, B, F đã đổi so với bản chấm ở lượt 11, mà phiên bản vẫn là 5.9 và không có dòng Nhật ký mới. Hồ sơ có hai nội dung khác nhau cùng tên 5.9 | Dòng 2 của chính quy trình. nhat-quan.md câu 1 | Nâng lên 5.10, thêm dòng Nhật ký có ngày, ghi các chỗ đã sửa theo lượt 11 |
| Gợi ý | `mau/tong-hop.md` | Ngoài lớp, ghi cho lớp 4. Lệnh đọc mọi dòng bắt đầu bằng "- Lớp", nhưng mẫu chưa có dạng dòng `- Lớp 1 · chấm bù · <nguồn>` và `- Lớp 3 · không áp dụng · <lý do>` mà phần B đòi | nhat-quan.md câu 4 | Thêm hai dạng dòng này vào mẫu |

## Điểm đáng giữ
- **Ngoại lệ lớp 0 có lý do gắn với câu hỏi của lớp.** Bản không nói "vì tiện", mà nói vì sao luật chấm đổi không làm câu trả lời của lớp 0 sai. Giả định ẩn của lượt trước đã thành giả định ghi rõ.
- **Ví dụ cụ thể ngay trong luật.** Câu bằng chứng ở C1 nêu luôn trường hợp "kết quả bài thử chạy trên bản lệnh cũ". Người đọc thấy ngay luật nhắm vào đâu, chỉ còn phải sửa chỗ luật bắt đầu.
- **Phần F nay nói đúng điều bếp trưởng kiểm được.** Bếp trưởng tự đếm Chặn và đối chiếu sổ, không hứa thay cho việc soi mã. Câu này cũng trỏ đúng tới `viec-sau.md`.
- **Nhánh chấm bù đã khép.** Dòng chấm bù thay cho dòng "gộp từ", và mã bản gộp đầu tiên vẫn ghi. Phần H vì vậy vẫn lần được từ bản gộp đầu tiên tới bản trình.
- **Luật bếp trưởng tách rõ hai nhánh lớp 1.** Nhánh nhiều bản làm có bước so khung trước lượt 2, nên lỗi gộp nhầm bản lưu cũ được chặn từ đầu, không phải chờ tới phần H.
