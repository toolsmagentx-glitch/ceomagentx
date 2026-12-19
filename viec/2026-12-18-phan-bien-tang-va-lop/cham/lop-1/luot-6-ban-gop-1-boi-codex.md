<!-- Bản được chấm: ban-gop-1 · mã c6cde136-73040fe3 · lớp 1 · lượt 6 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã c6cde136-73040fe3 · **Lượt:** 6

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** Phần H có thể cho trình quyết định áp dụng rộng khi một lỗi Minh chỉ ra vẫn chưa được sửa và thử lại, vì điều 4 chỉ tính lỗi mà một lớp đáng lẽ phải bắt.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phiếu lớp 6 báo chưa mở ảnh nhưng trích cụm “đã mở” vẫn được nhận | Thêm ca từ chối phiếu thiếu xác nhận trong mục ảnh và có câu trích mẫu ở mục sau. | Đã đóng | `cong-cu/thu-chay-viec.sh` dòng 144–146 kiểm riêng câu trích ở mục sau, câu ví dụ trong mục ảnh và lời báo không mở được ảnh. Báo cáo của đúng bộ lệnh ghi “trượt 0”. |
| Bị ngắt khi lưu phiếu đối chiếu thì mất yêu cầu chấm lại | Ghi dấu yêu cầu chấm lại trước khi chuyển phiếu vào `cham/doi-chieu/`. | Đã đóng | Giữ kết quả đã kiểm ở lượt 5 tại điểm ngắt cụ thể. Bài thử hiện tại có ca khoá vẫn có hiệu lực sau khi sửa bản, còn kiểm độ bền khi bị ngắt thuộc việc sau. |
| Ca thử phiếu `Giữ` mất giá trị chưa xác nhận phiếu bác có thật | Kiểm lệnh chấm lại chạy thành công và phiếu đã lưu có dòng Chặn trước khi gọi `kiem`. | Đã đóng | Dòng 176–179 xác nhận hồ sơ qua trước khi có phiếu bác, bị từ chối khi phiếu bác có Chặn và qua lại sau khi gỡ phiếu thử. |
| Hồ sơ được miễn lớp 3 bị từ chối khi đề chỉ dẫn file tri thức làm tài liệu gốc | Chỉ xét dòng `Tri thức nghề` khi xác định điều kiện miễn và thêm ca thử hai trường hợp. | Đã đóng | Dòng 218–221 cho mở lớp 4 khi `tri-thuc/van-hanh.md` chỉ nằm ở `Tài liệu gốc`. Dòng 167 kiểm `kiem` từ chối miễn khi file nằm ở `Tri thức nghề`. Dòng 155 có ca `kiem` cho trình khi lớp 3 được miễn hợp lệ. |
| Sổ chạy không phân biệt chấm bù | Ghi “chấm bù” vào sổ và dùng dấu này ở điều 1 phần H. | Đã đóng | Dòng 203–204 kiểm lệnh tự ghi dấu khi chấm bản có sẵn. Phần B loại việc chấm bù khỏi bằng chứng chạy đúng thứ tự. Sổ gửi kèm bắt đầu từ lượt 7 lớp 0 và thuộc việc chấm bù lần này. |
| Chưa xác nhận được kết quả “trượt 0” | Gửi `bang-chung/ket-qua-bai-thu.txt` kèm mã của ba file lệnh. | Đã đóng | Báo cáo ghi “Đạt 180 · trượt 0”. Đã tính lại và đối chiếu đủ ba mã `8902becb`, `5246a8c8`, `1e900e4f` với các file đang giao. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 15 file liệt kê ở mục 2 | Có | Đủ 15 file. Gộp lại theo thứ tự của đề cho mã `c6cde136`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md` phần B–E quy định đủ bốn việc. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao. Luật dùng được: lấy hồ sơ của chính việc này (`de-tho.md`, đề này) lần được từ lời thô tới mục tiêu thật, các cách đặt đề đã xét, lý do chọn, thứ tự làm, và ít nhất một tiêu chí phân biệt bản dùng được với bản chỉ đủ hình thức | Có | `quy-trinh/ra-de.md` phần A, bước 1–7. Lời Minh về vận hành, ERP, nhiều lớp và ít nhất ba lượt trong `bang-chung/de-tho.md` lần được tới mục tiêu ở mục 1 và lựa chọn ở mục 5 của đề. Mục 5 so hai cách tổ chức chấm, giải thích lựa chọn và ghi thứ tự làm. Yêu cầu gọi thẳng `kiem` với từng lỗi riêng ở mục 7 phân biệt lệnh dùng được với lệnh chỉ có mô tả. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ vận hành và chuẩn chấm lớp 3. Phần H giới hạn lần thử và phạm vi áp dụng rộng ở tài liệu vận hành. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Bảng phần B ghi câu hỏi và căn cứ của từng lớp từ 0 đến 7. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Có | Phần B chỉ cho miễn lớp 3. Phần B quy định lớp 6 xem bản hiển thị thật và xác nhận từng ảnh. Bài thử có các ca từ chối phiếu thiếu xác nhận ảnh hợp lệ. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Có | Phần B và C3 quy định số lượt, cách sửa và kiểm lại lỗi cũ. `bang-chung/tong-hop.md` ghi lý do miễn lớp 3 cho việc thiết kế quy trình. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Bảng phần B phân vai có hãng khác Claude ở mọi lớp. Luật C6 đặt bước Minh duyệt sau `kiem` trên đúng mã bản cuối. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Có | Đã đối chiếu phiếu Codex lượt 2, 3 và 4 trên ba bản có mã `92ef086a`, `c745d180`, `ccb620aa` với các mục xử lý tương ứng trong `bang-chung/tong-hop.md`. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Kết quả chạy bài thử in ra “trượt 0”, lưu ở `ket-qua-bai-thu.txt`, chạy sau lần sửa lệnh cuối: mã ba file lệnh ghi đầu kết quả khớp mã các file đang giao. Tiêu chí này chấm theo các ca thử và kết quả chạy, không soi thêm mã lệnh | Có | Dòng 155–163 gọi thẳng `kiem` trên hồ sơ đủ điều kiện có miễn lớp 3, rồi thử riêng ba lỗi của lớp 5 và khôi phục hồ sơ giữa các ca. Báo cáo ghi 180 đạt, 0 trượt và ba mã khớp file đang giao. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Có | Dòng 59–70 thử chưa đóng, thiếu lượt, đổi đề và đổi riêng lời gốc. Có ca `lam` chạy được sau khi khôi phục đúng hồ sơ. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có | Phần B và F quy định phân vai và cách thay người. AI giả đòi cờ `-p`, ca dòng 95–96 xác nhận có gọi Gemini thành công. Dòng 142–149 thử Gemini hết lượt ở lớp 6, lưu phiếu thay tại lượt 1 và kiểm phiếu cũ của lớp 7 còn nguyên. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có | Đoạn mở đầu và hai sơ đồ có đủ nội dung trong Markdown. Chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ước tính khoảng 30 lượt gọi cơ bản, dự trù 40–50 lượt khi tính đối chiếu và chấm lại. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng, trong phạm vi tài liệu vận hành theo phần H | Một phần | Phần H nêu bốn điều và bằng chứng, giao ChatGPT đối chiếu và Minh quyết định, có dấu chấm bù và giới hạn phạm vi. Điều 4 thu hẹp các lỗi Minh chỉ ra. Mẫu tổng hợp chỉ hướng dẫn ghi nguồn và mã bản gộp đầu tiên ở nhánh có nhiều bản làm. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Hồ sơ có phiếu Codex và sổ ghi lượt gọi hai hãng ở lớp 2. Kết quả `kiem` của bản cuối do bếp trưởng đối chiếu khi trình. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Phần E có cách đo và thử lại. Bếp trưởng đối chiếu `loi-cai.md`, phiếu gốc và kết quả thử lại khi trình. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, phần H, điều 4 | Minh có thể duyệt cho dùng tài liệu thử và chỉ ra một ngoại lệ vận hành bị bỏ sót vì đề và căn cứ chấm chưa nêu. Nếu người đối chiếu xác định lỗi bắt nguồn từ khâu ra đề và chưa có lớp nào được giao kiểm ngoại lệ đó, điều 4 có thể được đánh dấu đạt dù lỗi chưa được sửa và thử lại. Quy trình khi đó cho trình quyết định áp dụng rộng khi còn thiếu một điều kiện nghiệm thu. | Mục 7 yêu cầu lỗi Minh chỉ ra được sửa đúng nguyên nhân và thử lại. Phần G đã nêu nhiều nguyên nhân, còn điều 4 phần H chỉ tính lỗi “mà một lớp đáng lẽ bắt được”. | Giữ yêu cầu sửa và thử lại cho mọi lỗi Minh chỉ ra. Ghi trong `ket-qua.md` nguyên nhân, chỗ sửa và kết quả thử lại. Nếu lỗi do một lớp để lọt, dùng thêm `loi-cai.md` để ghi kết quả thử lỗi cùng loại. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, phần B và H. `mau/tong-hop.md`, đoạn ghi nguồn bản gộp | Khi quy trình giao một phụ bếp làm, phần B chỉ bảo chép bản làm thành `ban-gop-1.md`. Mẫu tổng hợp đặt cả hai dòng ghi nguồn và mã bản gộp đầu tiên dưới hướng dẫn gộp nhiều bản. Làm theo nhánh một bản có thể thiếu bằng chứng mà điều 1 phần H yêu cầu. | Mục 7 yêu cầu ghi nguồn bản gộp đầu tiên. Phần B cho phép nhánh một bản làm, còn phần H yêu cầu lần được từ mã bản làm tới mã bản gộp đầu tiên. | Ghi hai dòng nguồn và mã bản gộp đầu tiên cho cả hai nhánh. Với một bản làm, ghi tên và mã của bản được chép từ `ban-lam/`. |

## Điểm đáng giữ

- Ba phiếu Logic trên ba mã khác nhau có phần xử lý theo từng lượt để đối chiếu.
- Báo cáo bài thử gắn kết quả “trượt 0” với mã của đúng ba file lệnh bàn giao.
- Phần H dùng sổ chạy, mã phiếu và nguồn bản gộp để lần lại đường đi của bản cuối, đồng thời giới hạn quyết định áp dụng rộng ở tài liệu vận hành.