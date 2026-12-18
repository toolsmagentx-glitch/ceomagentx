<!-- Bản được chấm: ban-gop-1 · mã ccb620aa-e8fa55b6 · lớp 1 · lượt 1 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã ccb620aa-e8fa55b6 · **Lượt:** 1

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** Lệnh còn có thể giao làm khi lớp 0 chưa đóng trên đề hiện tại và báo đủ điều kiện trình khi phiếu chấm lại còn Chặn.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Không có | — | — | Đây là lượt 1. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 18 file liệt kê ở mục 2 | Có | Đủ 4 file quy trình, 4 file tiêu chuẩn và tri thức, 6 mẫu, 3 lệnh và `AGENTS.md`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md`, phần B–E. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao | Có | `quy-trinh/ra-de.md`, phần A, bước 1–7. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ vận hành và chuẩn chấm lớp 3. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Bảng ở phần B của quy trình nêu câu hỏi và căn cứ cho từng lớp. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Có | Phần B quy định cả ba lớp luôn chạy. `kiem` kiểm kết quả của cả ba. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Chưa đạt | Quy trình ghi đúng điều kiện và đề cho miễn lớp 3 ở việc này. Lệnh chỉ kiểm có dòng miễn kèm lý do, nên cũng cho miễn khi đề đã nêu file tri thức áp dụng. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Bảng phân vai mặc định có hãng khác Claude ở cả tám lớp. Quy trình đặt bước Minh duyệt sau `kiem`. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Chưa xác nhận | Nhật ký nhắc các lượt phản biện. Bản gộp và thư mục chấm không có ba phiếu cùng `tong-hop.md` của việc để đối chiếu. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Chạy bài thử in ra “trượt 0” | Chưa đạt | `kiem` có thể bỏ qua phiếu chấm lại còn Chặn trên đúng mã đã đóng. Ca sai mã sửa nội dung bản cuối, khiến nhiều lớp cùng lệch mã. Đã kiểm cú pháp Bash, chưa chạy bộ thử đầy đủ để xác nhận “trượt 0”. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Chưa đạt | Có ca từ chối trước khi đóng và sau khi đổi đề. Chưa có ca lớp 0 đã đóng trên đề cũ rồi có một phiếu chấm lại trên đề mới. Trường hợp đó được `lam` chấp nhận. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có | Có phân vai và hướng dẫn thay người. AI giả yêu cầu `-p`. Ca lớp 6 kiểm phiếu bù ở lượt 1 và kiểm dấu trên phiếu lớp 7 vẫn còn. Đã đọc ca thử trong mã. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có | Phần mở đầu và hai sơ đồ nêu vai trò, thứ tự các tầng, tám lớp, vòng chấm và vị trí Minh duyệt. Đã đọc Markdown nguồn, chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ước tính khoảng 30 lượt gọi AI với hai phụ bếp làm và ba lượt mỗi lớp, chưa tính lượt phát sinh. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng | Chưa đạt | Phần H ghi đủ bốn điều kiện, nguồn bản gộp đầu tiên, người đối chiếu và quyền quyết định của Minh. Sổ có thể ghi “lớp 0 đã đóng” sau khi `lam` chỉ xác nhận có một phiếu chấm lại trên đề mới. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Đề giao bếp trưởng đối chiếu kết quả `kiem` và phiếu gọi thật khi việc hoàn tất. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Đề giao bếp trưởng đối chiếu `loi-cai.md`, phiếu và kết quả thử lại nếu có lỗi lọt. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `cong-cu/chay-viec.sh`, `buoc_lam`, `con_gia_tri` | Khi Minh bổ sung yêu cầu sau lúc lớp 0 đóng, một phiếu chấm lại đạt trên đề mới đủ để `lam` giao việc dù lớp 0 chưa đóng trên mã đó. Sổ chạy vẫn ghi lớp 0 đã đóng, nên hồ sơ có thể xác nhận sai thứ tự. | Mục 7 yêu cầu lớp 0 đóng trên đúng đề hiện tại trước khi giao làm và sổ chứng minh được thứ tự. | Cho `lam` kiểm mã của lượt đóng lớp 0 trực tiếp với mã đề hiện tại. Thêm ca đã có một phiếu chấm lại trên đề mới nhưng chưa đóng lớp 0 và kiểm rằng `lam` từ chối. |
| Chặn | `cong-cu/chay-viec.sh`, `con_gia_tri` | Khi bếp trưởng chấm lại một lớp trên `ban-cuoi.md` để xác minh lỗi vừa phát hiện, `kiem` vẫn có thể báo đủ điều kiện dù phiếu chấm lại còn Chặn. Hàm trả kết quả đạt ngay khi mã bản cuối trùng mã đã đóng, trước khi đọc sổ chấm lại. | Mục 7 yêu cầu `kiem` từ chối trình khi phiếu cuối còn Chặn. | Khi có sổ chấm lại cho mã hiện tại, kiểm đủ phiếu và hết Chặn trước khi dùng kết quả đóng cũ. Thêm ca bản cuối giữ nguyên mã và phiếu chấm lại còn Chặn. |
| Chặn | `cong-cu/chay-viec.sh`, `duoc_bo` | Khi dùng lại `tong-hop.md` làm khung cho việc vận hành, một dòng miễn lớp 3 còn sót lại có thể khiến `kiem` cho trình tài liệu chưa qua chấm chuyên môn, dù đề đã nêu file tri thức nghề. | Mục 7 chỉ cho miễn lớp 3 khi việc không có file tri thức nghề và có ghi lý do. | Đối chiếu dòng miễn với mục 8 của đề hiện tại. Thêm ca có file tri thức nghề nhưng vẫn có dòng miễn và kiểm rằng `kiem` từ chối. |
| Chặn | Hồ sơ lớp 2 của việc này và Nhật ký của `quy-trinh/ra-de-va-cham-cheo.md` | Chưa có bằng chứng để xác nhận ChatGPT đã phản biện ba bản khác nhau và các lỗi đã được xử lý giữa các lượt. Khi trình Minh, bếp trưởng chưa thể chứng minh tiêu chí này bằng phiếu gắn mã bản. | Mục 7 yêu cầu ít nhất ba phiếu của ChatGPT trên ba bản khác nhau và ghi xử lý giữa các lượt trong `tong-hop.md`. | Nộp đường dẫn ba phiếu cùng mã của ba bản và các mục xử lý tương ứng. Thực hiện bổ sung lượt nào còn thiếu. |
| Nên sửa | `cong-cu/thu-chay-viec.sh`, mục 4, ca “trình khi bản cuối đã đổi” | Sửa `ban-cuoi.md` làm nhiều lớp cùng lệch mã. Ca thử có thể đạt nhờ một lớp khác chặn, dù lệnh bỏ sót lớp đang cần kiểm. | Mục 7 yêu cầu mỗi ca gọi thẳng `kiem` và chỉ làm hỏng đúng một điều. | Giữ nguyên đề và bản cuối, cho đúng một lớp có đủ ba lượt và hết Chặn trên mã cũ, rồi kiểm thông báo từ chối nêu đúng lớp đó. Khôi phục dữ liệu thử, chạy cả bộ và ghi kết quả “trượt 0”. |

## Điểm đáng giữ

- Phần mở đầu cho Minh thấy năm tầng, tám lớp và lúc duyệt. Phần H ghi rõ Minh chỉ cho chạy từng việc trong thời gian thử.
- Ca Gemini hết lượt kiểm đúng điểm bàn giao giữa hai lớp chạy song song. Lớp 6 có phiếu bù trong lượt hiện tại, còn phiếu lớp 7 được giữ qua lần chạy lại.