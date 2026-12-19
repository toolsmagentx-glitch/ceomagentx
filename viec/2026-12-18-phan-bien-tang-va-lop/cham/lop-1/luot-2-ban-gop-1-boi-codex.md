<!-- Bản được chấm: ban-gop-1 · mã d6a66de4-e8fa55b6 · lớp 1 · lượt 2 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã d6a66de4-e8fa55b6 · **Lượt:** 2

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** `lam` còn có thể giao việc khi phiếu chấm lại của đề hiện tại còn Chặn, `kiem` còn có thể giữ kết quả từ một bản đã bị chấm lại và còn Chặn, và hồ sơ lớp 2 còn thiếu phiếu gốc để đối chiếu.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Một phiếu chấm lại trên đề mới đủ để `lam` giao việc | Yêu cầu mã của lượt đóng lớp 0 khớp với cả đề và lời gốc hiện tại. Thêm ca thử. | Đã đóng | Một phiếu chấm lại trên mã mới không thay được lượt đóng. Bản mới còn một đường khác trên mã đã đóng, ghi ở bảng lỗi bên dưới. |
| `kiem` bỏ qua phiếu chấm lại còn Chặn trên đúng mã đã đóng | Kiểm sổ chấm lại trước khi dùng kết quả đóng cũ. Thêm ca thử. | Đã đóng | `con_gia_tri` từ chối đúng mã có phiếu chấm lại còn Chặn. Có lỗi mới khi lấy chính mã đó làm mốc đối chiếu sang bản khác. |
| Dòng miễn lớp 3 còn sót cho qua dù đề đã ghi file tri thức nghề | Đối chiếu mục 8 của đề hiện tại. Thêm ca thử. | Đã đóng | `duoc_bo` từ chối miễn khi mục 8 dẫn tới `tri-thuc/`. |
| Chưa đối chiếu được ba phiếu của ChatGPT ở lớp 2 | Chỉ ra bốn tên phiếu, các phiên bản và các mục xử lý tương ứng trong tổng hợp. | Chưa đóng | Phần tổng hợp đã đủ thông tin để tìm phiếu. Thư mục được giao thiếu các phiếu gốc, nên chưa đối chiếu được người chấm, mã bản và nội dung từng phiếu. |
| Ca thử sai mã làm nhiều lớp cùng lệch | Thêm ca chỉ đổi mã trong hồ sơ lớp 5. Báo bộ thử đạt 99, trượt 0. | Đã đóng | Ca mới giữ nguyên đề và bản cuối, đổi mã phiếu, sổ phiếu và dòng đóng của riêng lớp 5. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 18 file liệt kê ở mục 2 | Có | Đủ 18 file. Tính lại mã từ các file trong thư mục được `d6a66de4`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md`, phần B–E. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao | Có | `quy-trinh/ra-de.md`, phần A, bước 1–7. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ vận hành và chuẩn chấm lớp 3. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Bảng phần B của quy trình nêu câu hỏi và căn cứ của từng lớp. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Có | Phần B bắt buộc cả ba lớp. `kiem` kiểm kết quả của lớp 2, 6 và 7. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Có | Phần B và C3 quy định số lượt và cách kiểm lỗi cũ. `duoc_bo` đòi lý do miễn và kiểm mục 8. Tổng hợp ghi lý do miễn cho việc này. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Bảng phân vai có hãng khác Claude ở cả tám lớp. Quy trình đặt bước Minh duyệt sau `kiem`. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Chưa xác nhận | Phần tổng hợp ghi bốn lượt cùng cách xử lý. Chưa có phiếu gốc trong thư mục được giao để xác nhận ba bản khác nhau. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Chạy bài thử in ra “trượt 0” | Chưa đạt | Có các ca gọi thẳng `kiem`, gồm ca sai mã riêng lớp 5 và ca được trình khi miễn lớp 3. Kết quả có Chặn vẫn có thể được giữ sang mã mới qua đối chiếu. Đã kiểm cú pháp hai lệnh Bash. Kết quả “Đạt 99 · trượt 0” do bếp trưởng báo, chưa chạy lại toàn bộ. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Chưa đạt | Đã chặn phiếu chấm lại đạt trên đề mới chưa đóng. Khi chấm lại đúng mã đã đóng và phiếu mới còn Chặn, `lam` vẫn dùng lượt đóng cũ. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có | Phần B và F nêu vai mặc định và cách thay. Mã thử buộc Gemini nhận `-p`, kiểm phiếu thay ở lượt 1 lớp 6 và dấu trên phiếu cũ của lớp 7. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có | Phần mở và hai sơ đồ có đủ nội dung trong Markdown nguồn. Chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ghi khoảng 30 lượt với ba lượt mỗi lớp và dự trù 40 đến 50 lượt khi tính đối chiếu, chấm lại. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng | Chưa đạt | Phần H ghi đủ bốn điều, nguồn bản gộp, người đối chiếu và quyền quyết định của Minh. Sổ vẫn có thể ghi lớp 0 đã đóng khi phiếu chấm lại trên đúng mã còn Chặn. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Bếp trưởng đối chiếu kết quả `kiem` và phiếu gọi thật khi hoàn tất. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Bếp trưởng đối chiếu `loi-cai.md`, phiếu và kết quả thử lại nếu có lỗi lọt. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `cong-cu/chay-viec.sh`, `buoc_lam` | Sau khi lớp 0 đóng, bếp trưởng chấm lại đúng đề trước khi giao và nhận phiếu còn Chặn. `lam` vẫn giao đề đó và ghi vào sổ rằng lớp 0 đã đóng. | Mục 7 yêu cầu lớp 0 đóng trên đúng đề hiện tại trước khi giao, và dùng sổ để chứng minh thứ tự. `lop_da_dong` chỉ kiểm các lượt chính. | Giữ điều kiện lượt đóng khớp mã đề và lời gốc, đồng thời từ chối nếu sổ chấm lại trên mã đó thiếu phiếu hoặc còn Chặn. Thêm ca thử trên đề giữ nguyên mã. |
| Chặn | `cong-cu/chay-viec.sh`, `moc`, `buoc_doi_chieu`, `doi_chieu_giu` | Khi chấm lại bản A và phát hiện lỗi Chặn, `kiem` loại A. Nếu lần sửa tiếp theo chỉ đổi phần thuộc lớp khác, đối chiếu sang bản B vẫn có thể giữ kết quả của lớp này từ A, đưa lỗi Chặn còn nguyên tới bản trình. Phép kiểm hàm xác nhận A bị từ chối nhưng vẫn được `moc` trả về để đối chiếu. | Mục 7 yêu cầu kết quả có giá trị trên bản cuối và từ chối khi phiếu cuối còn Chặn. `moc` luôn trả mã lượt đóng chính dù sổ chấm lại của cùng mã đã phủ kết quả đó. | Loại khỏi danh sách mốc mọi mã có sổ chấm lại thiếu phiếu hoặc còn Chặn. Áp dụng khi lập và khi đọc phiếu đối chiếu đã lưu. Thêm ca `kiem` trên bản B khi phiếu đối chiếu giữ kết quả từ A đã mất giá trị. |
| Chặn | Hồ sơ lớp 2 của việc này, `cham/lop-2/` và `tong-hop.md` | Khi đối chiếu hồ sơ trước lúc trình Minh, người kiểm chỉ có tên phiếu và tóm tắt xử lý, nên chưa xác nhận được ba phiếu của ChatGPT chấm ba bản khác nhau. | Mục 7 yêu cầu có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau và ghi cách xử lý giữa các lượt. | Cấp đường dẫn mở được tới ít nhất ba phiếu gốc có ba mã bản khác nhau và các mục xử lý tương ứng trong `tong-hop.md`. |
| Nên sửa | `cong-cu/thu-chay-viec.sh`, mục 1 | Ca “lời gốc đổi sau khi lớp 0 đóng” chạy khi đề vẫn đang ở bản đã đổi. Nếu lệnh chỉ so mã đề và bỏ qua mã lời gốc, ca này vẫn đạt. | Mục 7 yêu cầu có ca thử bước giao làm. Bản 5.3 dùng cả mã đề và mã lời gốc cho lớp 0. | Khôi phục đề đã đóng trước khi sửa riêng `de-tho.md`, rồi kiểm `lam` từ chối. |

## Điểm đáng giữ

- Ca sai mã mới cô lập lớp 5, giữ nguyên đề và bản cuối để kết quả chỉ ra đúng điều kiện bị vi phạm.
- Ca thay Gemini giữ dấu trên phiếu lớp 7 và kiểm lớp 6 nhận phiếu thay trong lượt đang dở.
- Phần H giao ChatGPT đối chiếu bằng chứng và giữ quyết định áp dụng rộng ở Minh.