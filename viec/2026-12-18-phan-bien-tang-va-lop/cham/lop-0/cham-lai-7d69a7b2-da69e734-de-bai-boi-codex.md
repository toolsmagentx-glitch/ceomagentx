<!-- Bản được chấm: de-bai · mã 7d69a7b2-da69e734 · lớp 0 · lượt lai · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 7d69a7b2-da69e734 · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề bám mục tiêu của Minh, nhưng các ca nghiệm thu vẫn có thể cho qua một quy trình đóng lớp sớm dù thiếu điều kiện Minh đã chốt.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phiếu lượt trước chưa được cung cấp | Chưa đối chiếu được | Chưa xác định | Thư mục hiện tại chỉ có mẫu phiếu. |

## Căn cứ đã kiểm và bằng chứng

- **Lời gốc của Minh và thẻ ngày 19/12/2026.** Mục 1 và 2 giữ đúng thứ tự ưu tiên: làm rõ luật bếp trưởng, tổ chức các vai gọi qua CLI và thử trước với tài liệu vận hành hướng tới ERP. Mục 7 yêu cầu ba phiếu của ChatGPT trên ba bản khác nhau, kèm ghi nhận xử lý giữa các lượt.
- **`quy-trinh/ra-de.md`, phần B.** Phụ bếp có thể nói lại mục tiêu và biết Minh sẽ quyết định gì ở lần trình này. Mục 5 giải thích vì sao chọn ba lượt cho mỗi lớp. Khi thử câu hỏi “đạt mọi tiêu chí mà vẫn vô dụng được không?”, có trường hợp một lớp đóng ở lượt 3 dù cả ba phiếu đều kết luận “Sửa rồi dùng”.
- **`mau/de-bai.md`, mục 7.** Đã đối chiếu các tiêu chí nghiệm thu với quyết định ở mục 4 của đề và với mục đích dùng bản thử ở mục 1.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 7, tiêu chí số lượt, ca thử `kiem` và đoạn chuyển tiếp | Đề nêu đủ luật ở mục 4 nhưng tiêu chí chưa buộc kiểm hai điều kiện đóng lớp trước hạn. Trong một lượt 3 bình thường, cả ba phiếu có thể ghi “Sửa rồi dùng” và phiếu cuối hết Chặn, dù hãng đã nêu Chặn chưa xác nhận. Quy trình vẫn có thể qua mọi ca thử được yêu cầu, đóng lớp và chuyển tiếp quá sớm. | Thẻ Minh chọn ngày 19/12/2026 và mục 4 yêu cầu ít nhất một hãng chấm “Dùng được” và hãng nêu Chặn xác nhận đã đóng. Các ca ở mục 7 chỉ kiểm số lượt, mã bản và Chặn trong phiếu cuối. | Thêm ca thử tại bước đóng lớp, mỗi ca thiếu đúng một điều: chưa có phiếu “Dùng được” hoặc hãng nêu Chặn chưa xác nhận trên bản đóng. Trước hạn, cả hai ca phải bị từ chối. Khi tới hạn, kể cả lượt xác nhận chuyển tiếp, từng điều còn thiếu phải được ghi và hiện khi trình Minh. |
| Nên sửa | Mục 1, 4 và 7, ngoại lệ lớp 0 | Đề vừa ghi Minh chỉ duyệt bản cuối, vừa đề xuất hỏi Minh trước khi giao làm nếu lớp 0 còn Chặn. Tiêu chí `lam` chỉ thử trường hợp lớp 0 chưa đóng. Khi lớp 0 đã đóng ở hạn lượt mà vẫn còn Chặn, phụ bếp phải suy ra có được nhận việc hay phải chờ Minh. | Mục 4 gọi đây là lựa chọn chưa chốt, còn mục 7 không kiểm nhánh này. `quy-trinh/ra-de.md` phần B, câu 2 yêu cầu ghi rõ dữ kiện bếp trưởng đã biết để phụ bếp khỏi đoán. | Ghi rõ Minh được đề nghị duyệt ngoại lệ này cùng bản thử. Nếu áp dụng ngoại lệ, thêm hai ca `lam` trên đề đã đóng nhưng còn Chặn: thiếu lời Minh trên đúng mã đề thì từ chối, có lời Minh trên đúng mã thì cho chạy. |
| Nên sửa | Mục 7, bằng chứng bản thử sẵn sàng cho việc kế tiếp | Các ca lệnh riêng lẻ và hồ sơ chấm bù có thể cùng đạt mà chưa chứng minh được các bước nối với nhau khi khởi động một việc mới. Chẳng hạn, `lam` có thể chạy xong nhưng hồ sơ nó tạo ra chưa đủ để mở lớp 1 theo luồng bình thường. | Mục 1 xin phép dùng bản thử cho một việc thật. Mục 7 xác nhận hồ sơ hiện tại không chứng minh được thứ tự chạy từ đầu. `quy-trinh/ra-de.md` phần B, câu 5 yêu cầu tìm trường hợp đạt tiêu chí mà đầu ra vẫn không dùng được. | Thêm một ca liền mạch bằng AI giả trên hồ sơ mới, từ lời thô qua lớp 0, `lam`, các lớp chấm đến `kiem`. Dùng sổ chạy và mã bản để đối chiếu từng lần bàn giao. Giữ nguyên yêu cầu chạy bằng AI thật ở mốc hết bản thử. |

## Điểm đáng giữ

- Giới hạn quyết định lần này vào đúng một việc thử. Mục 1 và 7 nói rõ bằng chứng nào hồ sơ chấm bù cung cấp được và điều gì phải đợi việc vận hành thật.
- Yêu cầu ba phiếu ChatGPT trên ba bản khác nhau và ghi cách xử lý giữa các lượt. Điều này kiểm được việc sửa theo phản biện của Mun, thay vì chỉ đếm số lần gọi.
- Nêu rõ bằng chứng hiện có cho từng CLI và cách thay người khi Gemini hết lượt.