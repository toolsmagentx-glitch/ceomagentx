<!-- Bản được chấm: ban-gop-1 · mã aa0a41a8-9f5c461c · lớp 1 · lượt 4 · codex -->
<!-- Bản được chấm: ban-gop-1 · mã aa0a41a8-9f5c461c · lớp 1 · lượt 4 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã aa0a41a8-9f5c461c · **Lượt:** 4

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** Lệnh vẫn có thể nhận phiếu Giao diện báo chưa mở được ảnh và có thể mất yêu cầu chấm lại nếu bị ngắt lúc lưu phiếu đối chiếu.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Dòng `Giữ` thừa được tính cho lớp chưa được giao đối chiếu | Chỉ lưu các dòng thuộc lớp được giao. | Đã đóng | `mot_doi_chieu` lọc theo danh sách được giao trước khi lưu. Ca thử cho AI giả trả cả bảy lớp rồi kiểm các dòng ngoài phạm vi đã bị bỏ. |
| Phiếu lớp 6 báo chưa mở ảnh vẫn được nhận | Yêu cầu có cụm `<tên ảnh> · đã mở` và thêm ca thử ảnh không mở được. | Chưa đóng | Lệnh tìm cụm này trong toàn phiếu. Câu giải thích phủ định hoặc câu trích mẫu vẫn có thể khớp dù dòng `Ảnh đã xem` báo ảnh chưa mở được. |
| `lam` đọc lại đề sau khi kiểm lớp 0 | Dùng bản chụp theo `k0` để kiểm, lập lời giao và ghi dòng bắt đầu trong sổ. | Đã đóng | `buoc_lam` lấy nội dung đề gửi từ bản chụp mang mã đã kiểm. Dòng bắt đầu bước Làm ghi lại chính `k0`. |
| Ca thử chưa kiểm phiếu `Giữ` đã lưu trước khi bản gốc bị bác | Thêm ca cho qua `kiem`, chấm lại bản gốc ra Chặn rồi gọi lại `kiem` trên bản đích. | Đã đóng | Ca mới đi qua đường đọc phiếu đã lưu. Sau khi bỏ phiếu bác dùng cho bài thử, ca kiểm yêu cầu bản đích qua lại được. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 18 file liệt kê ở mục 2 | Có | Tái tạo bản gộp từ 18 file theo đúng thứ tự và tính được mã `aa0a41a8`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md`, phần B–E. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao | Có | `quy-trinh/ra-de.md`, phần A, bước 1–7. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ vận hành và chuẩn chấm lớp 3. Phần H giới hạn việc thử ở tài liệu vận hành. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Phần B của quy trình ghi câu hỏi và căn cứ riêng cho tám lớp. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Chưa đạt | Quy trình bắt buộc cả ba lớp. Phép kiểm phiếu lớp 6 vẫn nhận được câu phủ định chứa cụm xác nhận mở ảnh. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Có | Phần B và C3 quy định số lượt và cách xử lý lỗi cũ. `bang-chung/tong-hop.md` ghi lý do miễn lớp 3 cho việc thiết kế quy trình. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Bảng phân vai có hãng khác Claude ở từng lớp. Phần C6 đặt bước Minh duyệt sau `kiem`. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Có | Đã đối chiếu phiếu Codex lượt 2, 3 và 4 trên ba mã `92ef086a`, `c745d180`, `ccb620aa` với các mục xử lý tương ứng trong `bang-chung/tong-hop.md`. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Chạy bài thử in ra “trượt 0” | Chưa đạt | Mã thử có các ca gọi thẳng `kiem`, mỗi ca đổi một điều kiện của lớp 5, và ca đủ điều kiện có miễn lớp 3. Ba lệnh qua kiểm cú pháp Bash. Yêu cầu cấp quyền chạy bài thử bị từ chối sau khi lệnh không tạo được thư mục tạm, nên chưa xác nhận “trượt 0” cho mã này. Đường lưu đối chiếu còn lỗi khi bị ngắt. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Có trong mã | `lam` kiểm lớp 0 trên mã đề và lời gốc, rồi giao nội dung đề từ bản chụp đã kiểm. Có ca chưa đủ lượt, đổi đề, chỉ đổi lời gốc và chấm lại còn Chặn. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có trong mã | Phần B và F ghi phân vai và cách thay. AI giả kiểm `-p`. Ca lớp 6 kiểm phiếu thay ở lượt 1, phiếu cũ của lớp 7 còn nguyên và Gemini không bị gọi lại. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có trong Markdown | Đoạn mở đầu và hai sơ đồ có đủ nội dung. Chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ghi khoảng 30 lượt gọi cơ bản và dự trù 40–50 lượt khi tính đối chiếu và chấm lại. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng | Có | Phần H ghi đủ bốn điều, bằng chứng, sổ có giờ và mã, nguồn bản gộp đầu tiên, ChatGPT đối chiếu và Minh quyết định. Phần B loại việc chấm bù khỏi bằng chứng chạy đúng thứ tự. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Bếp trưởng đối chiếu kết quả `kiem` và phiếu gọi thật của hai hãng trên hồ sơ hoàn tất. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Bếp trưởng đối chiếu `loi-cai.md`, phiếu gốc và kết quả thử lại nếu có lỗi lọt. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `cong-cu/chay-viec.sh:377`, `cham_mot` | Khi ảnh điện thoại không mở được, người chấm có thể ghi đúng trạng thái ở `Ảnh đã xem` rồi giải thích rằng họ chưa thể xác nhận “dien-thoai.png · đã mở”. Lệnh vẫn nhận phiếu và lớp 6 có thể đóng dù ảnh điện thoại chưa được xem. | Mục 7 bắt buộc lớp Giao diện. Đã thử riêng phép so khớp và bộ đọc bảng lỗi với phiếu như trên. Cả hai ảnh đều qua phép so khớp và bảng lỗi được đếm là 0 Chặn. | Chỉ đọc xác nhận trong mục `Ảnh đã xem`. Yêu cầu đúng một trạng thái `đã mở` cho mỗi ảnh và từ chối khi có trạng thái thiếu hoặc mâu thuẫn. Thêm ca báo không mở được trong mục này nhưng có trích cụm `đã mở` ở chỗ khác. |
| Chặn | `cong-cu/chay-viec.sh`, `mot_doi_chieu` và `moc` | Lệnh lưu phiếu `Chấm lại` trước khi ghi dấu bắt buộc chấm lại. Nếu phiên chạy bị ngắt giữa hai bước, khi bếp trưởng chạy lại, lệnh có thể hỏi đối chiếu lại cùng cặp bản. Một câu trả lời `Giữ` ở lần chạy lại sẽ ghi đè phiếu trước và có thể cho bản qua `kiem` mà lớp đó chưa chấm lại. | Mục 7 yêu cầu kết quả có giá trị trên đúng bản cuối. Luật C2 yêu cầu đã có kết luận `Chấm lại` thì phải có phiếu chấm lại sạch. `moc` chỉ kiểm `can-cham-lai.txt`, trong khi phiếu được ghi trước tệp này. | Dùng kết luận đã lưu để khôi phục yêu cầu chấm lại khi chạy tiếp, hoặc lưu kết luận và trạng thái bắt buộc chấm lại trong cùng một lần cập nhật. Thêm ca ngắt sau khi lưu phiếu, chạy lại rồi kiểm bản đích. |
| Nên sửa | `cong-cu/thu-chay-viec.sh`, ca phiếu `Giữ` mất giá trị | Ca thử bỏ qua mã thoát của lệnh tạo phiếu bác. Nếu lệnh đã mở sổ nhưng chưa tạo được phiếu, `kiem` vẫn từ chối và ca có thể báo đạt mà chưa kiểm được trường hợp phiếu đã lưu có Chặn. | Mục 7 yêu cầu mỗi ca kiểm từ chối chỉ hỏng đúng điều đang thử. `bi_bac` trả cùng kết quả cho sổ thiếu phiếu và sổ có phiếu còn Chặn. | Xác nhận lệnh chấm lại đã tạo phiếu trên đúng mã gốc và phiếu có Chặn, rồi mới gọi `kiem` trên bản đích. |

## Điểm đáng giữ

- Hồ sơ lớp 2 có phiếu gốc trên các mã khác nhau và mục xử lý theo lượt để đối chiếu trực tiếp.
- `lam` dùng bản chụp đã qua cổng lớp 0 cho nội dung giao và ghi mã đó vào sổ chạy.
- Phần H gắn từng điều kiện hết bản thử với bằng chứng cụ thể và giữ quyết định áp dụng rộng ở Minh.