<!-- Bản được chấm: ban-gop-1 · mã d1f9997f-5cbb5a7e · lớp 1 · lượt 3 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã d1f9997f-5cbb5a7e · **Lượt:** 3

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** `kiem` còn có thể tính kết quả đối chiếu cho lớp không được giao và chấp nhận phiếu lớp 6 báo chưa mở được ảnh. Bước `lam` cũng cần dùng đúng bản đề đã qua cổng lớp 0 từ lúc kiểm đến lúc gửi.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Một phiếu chấm lại trên đề mới đủ để `lam` giao việc | Dùng chung `con_gia_tri` và buộc lớp 0 đóng lượt chính trên mã hiện tại. | Đã đóng | `con_gia_tri` từ chối lớp 0 nếu mã lượt chính khác mã đề và lời gốc đang kiểm. |
| `kiem` bỏ qua phiếu chấm lại còn Chặn trên đúng mã đã đóng | Kiểm `bi_bac` trước khi công nhận kết quả đóng. | Đã đóng | Sổ chấm lại thiếu phiếu hoặc còn Chặn làm mã đó mất giá trị. |
| Dòng miễn lớp 3 còn sót cho qua dù đề đã ghi file tri thức nghề | Kiểm mục 8 của đề hiện tại. | Đã đóng | `duoc_bo` từ chối miễn khi mục 8 dẫn tới `tri-thuc/`. |
| Chưa đối chiếu được ba phiếu của ChatGPT ở lớp 2 | Gửi phiếu gốc và `tong-hop.md` trong `bang-chung/`. | Đã đóng | Đã đối chiếu năm phiếu Codex với năm mã bản khác nhau và các mục xử lý tương ứng. |
| Ca thử sai mã làm nhiều lớp cùng lệch | Giữ đề và bản cuối, chỉ đổi mã trong hồ sơ lớp 5. | Đã đóng | Ca thử gọi thẳng `kiem` và chỉ đổi hồ sơ lớp 5. |
| Chấm lại đúng đề đã đóng ra Chặn mà `lam` vẫn giao | Cho `lam` kiểm `con_gia_tri 0` trước khi gửi. | Đã đóng | Phiếu chấm lại còn Chặn làm lần kiểm đầu từ chối đề. Việc đọc lại đề sau lần kiểm là lỗi riêng ở bảng dưới. |
| Kết quả đã bị bác ở bản A vẫn được đối chiếu sang bản B | Lọc `bi_bac` khi chọn mốc và khi đọc phiếu đối chiếu đã lưu. | Đã đóng | Cả `buoc_doi_chieu` và `doi_chieu_giu` dùng danh sách đã lọc từ `moc`. |
| Không mở được ba phiếu của ChatGPT ở lớp 2 | Gửi hồ sơ theo danh sách `bang-chung.txt`. | Đã đóng | Các phiếu lượt 2, 3 và 4 có ba mã bản khác nhau, ghi rõ lớp 2 và người chấm `codex`. Cả ba có mục xử lý trong `bang-chung/tong-hop.md`. |
| Ca thử lời gốc chạy trên đề đã đổi | Khôi phục đề trước khi sửa riêng `de-tho.md`. | Đã đóng | Ca thử giữ nguyên đề đã đóng và chỉ đổi lời gốc. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 18 file liệt kê ở mục 2 | Có | Đủ 18 file. Tái tạo nội dung bản gộp từ các file trong thư mục cho mã `d1f9997f`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md`, phần B–E. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao | Có | `quy-trinh/ra-de.md`, phần A, bước 1–7. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ vận hành và chuẩn chấm lớp 3. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Phần B của quy trình ghi câu hỏi và căn cứ của từng lớp. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Chưa đạt | Quy trình bắt buộc cả ba lớp. Lệnh có thể nhận phiếu lớp 6 chỉ nhắc tên ảnh để báo chưa mở được. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Có | Phần B và C3 quy định số lượt và việc kiểm lại lỗi. Hồ sơ ghi lý do miễn lớp 3 cho việc thiết kế quy trình. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Phân vai có hãng khác Claude ở cả tám lớp. Quy trình đặt bước Minh duyệt sau `kiem`. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Có | Năm phiếu trong `bang-chung/` có các mã bản `4a8fa968`, `92ef086a`, `c745d180`, `ccb620aa`, `d6a66de4`. `bang-chung/tong-hop.md` ghi xử lý sau từng lượt. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Chạy bài thử in ra “trượt 0” | Chưa đạt | Có các ca gọi thẳng `kiem`, gồm ca đủ điều kiện có miễn lớp 3. Kết quả đối chiếu vẫn có thể được tính cho lớp ngoài phạm vi phiếu. Đã kiểm cú pháp Bash. Hệ thống từ chối yêu cầu cấp quyền ghi thư mục tạm nên chưa xác nhận được “trượt 0” trên bản này. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Chưa đạt | Các ca thử bao quát đề đổi, chỉ lời gốc đổi và chấm lại ra Chặn. `lam` kiểm mã rồi đọc lại đề đang sửa để gửi. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có trong mã thử | Phần B và F ghi phân vai. AI giả kiểm `-p`. Ca lớp 6 kiểm phiếu thay trong lượt 1, dấu trên phiếu cũ của lớp 7 và việc không gọi lại Gemini. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có | Phần mở đầu và hai sơ đồ trong Markdown có đủ nội dung. Chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ước tính khoảng 30 lượt gọi cơ bản và dự trù 40–50 lượt khi tính đối chiếu và chấm lại. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng | Chưa đạt | Phần H ghi đủ bốn điều, bằng chứng, nguồn bản gộp đầu tiên, người đối chiếu và quyền quyết định của Minh. Mã ghi ở bước Làm có thể khác mã đã qua cổng hoặc mã của đề thực sự được gửi. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Bếp trưởng đối chiếu kết quả `kiem` và phiếu gọi thật của cả hai hãng trên hồ sơ hoàn tất. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Bếp trưởng đối chiếu `loi-cai.md`, phiếu và kết quả thử lại nếu có lỗi lọt. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `cong-cu/chay-viec.sh`, `mot_doi_chieu`, `dong_dc`, `doi_chieu_giu` | Khi người đối chiếu trả thêm dòng vì thấy cả bảng tám lớp trong đề chấm, lệnh lưu dòng thừa và có thể dùng nó để cho qua một lớp chưa được giao đối chiếu. Ví dụ lớp 4 được giao so từ bản A, lớp 5 được giao so từ bản khác, nhưng phiếu của lớp 4 có thêm dòng `5 · Giữ`. Nếu A cũng là mốc hợp lệ của lớp 5, `kiem` có thể tính dòng thừa cho lớp 5. | Mục 7 yêu cầu kết quả có giá trị trên đúng bản cuối. Phép kiểm trực tiếp `dong_dc` nhận dòng `Giữ` của lớp 5 dù đầu phiếu chỉ giao lớp 4. AI giả hiện trả dòng cho cả bảy lớp. | Kiểm tập lớp trong bảng khớp đúng tập được giao. Khi đọc phiếu lưu, kiểm lớp nằm trong phạm vi ghi ở đầu phiếu. Thêm ca gọi `kiem` với dòng `Giữ` thừa. |
| Chặn | `cong-cu/chay-viec.sh`, `cham_mot` lớp 6 và `het_chan` | Khi người chấm không mở được hai ảnh, họ có thể làm theo lời nhắc bằng cách báo thiếu ảnh và kết luận **Sửa rồi dùng**. Nếu bảng lỗi ghi `Không có` ở dòng Chặn, lệnh nhận phiếu và có thể cho đóng lớp Giao diện dù người chấm chưa xem bản hiển thị. | Mục 7 bắt buộc lớp Giao diện. Phép kiểm tên ảnh chỉ tìm chuỗi trong toàn phiếu. Đã kiểm trực tiếp một phiếu báo chưa mở được cả hai ảnh vẫn có đủ tên và được `chan_trong` đếm 0 Chặn. | Yêu cầu trạng thái xem từng ảnh trong mục `Ảnh đã xem`. Từ chối phiếu thiếu xác nhận hoặc báo có ảnh chưa mở được. Thêm ca thử có đủ tên ảnh nhưng ghi chưa mở được. |
| Chặn | `cong-cu/chay-viec.sh`, `buoc_lam` | Nếu bếp trưởng lưu một bản đề sửa trong lúc `lam` đang chuẩn bị lời giao, lệnh có thể gửi đề mới dù chỉ đề cũ đã đóng lớp 0. Lệnh còn tính lại mã riêng khi ghi sổ, nên sổ có thể ghi đề mới là đề đã đóng. | Mục 7 yêu cầu đóng lớp 0 trên đúng đề trước khi giao và dùng sổ tự ghi để chứng minh thứ tự. `buoc_lam` kiểm `khoa 0`, sau đó đọc lại `de-bai.md` để gửi và gọi `khoa 0` lần nữa để ghi sổ. | Chụp đề và lời gốc một lần. Dùng cùng mã để kiểm lớp 0, lấy đúng bản chụp để giao và ghi mã đó vào sổ. Thêm ca thay đề sau cổng kiểm để xác nhận nội dung gửi và mã ghi sổ vẫn khớp. |
| Nên sửa | `cong-cu/thu-chay-viec.sh`, ca “kết quả bị bác không được mang sang bản sau” | Ca thử hiện có thể đạt chỉ vì lời giao đối chiếu không giao lớp 5. Ca đó chưa kiểm đường `kiem` đọc một phiếu `Giữ` đã lưu trước khi mốc bị bác. | Mục 7 yêu cầu `kiem` từ chối kết quả hết giá trị. Phần sửa lượt này đã đổi cả đường lập phiếu và đường đọc phiếu cũ. | Lập phiếu `Giữ` từ A sang B khi A còn hợp lệ, xác nhận B qua `kiem`, rồi chấm lại A ra Chặn và gọi `kiem` trên B với các lớp khác giữ nguyên. |

## Điểm đáng giữ

- Hồ sơ lớp 2 có phiếu gốc, mã bản và cách xử lý giữa các lượt để người chấm đối chiếu trực tiếp.
- Ca sai mã chỉ đổi hồ sơ lớp 5. Ca lời gốc chỉ đổi `de-tho.md`. Hai ca giúp xác định đúng lý do lệnh từ chối.
- Phần H ghi rõ bằng chứng cho từng điều kiện hết bản thử và giữ quyền quyết định áp dụng rộng ở Minh.