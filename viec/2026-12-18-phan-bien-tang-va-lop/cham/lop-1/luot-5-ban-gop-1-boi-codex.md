<!-- Bản được chấm: ban-gop-1 · mã 1e898788-c31fa288 · lớp 1 · lượt 5 · codex -->
# Phiếu chấm: ban-gop-1

**Bản được chấm:** ban-gop-1 · mã 1e898788-c31fa288 · **Lượt:** 5

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 1 Đúng đề

## Kết luận

**Sửa rồi dùng.** Lệnh `kiem` có thể từ chối một hồ sơ được miễn lớp 3 đúng cách nếu đề dẫn tài liệu tham khảo trong `tri-thuc/`. Kết quả “trượt 0” của bản này chưa được xác nhận.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phiếu lớp 6 báo chưa mở ảnh nhưng trích cụm “đã mở” vẫn được nhận | Thu hẹp phần đọc và từ chối các cụm báo chưa mở. Thêm ca thử. | Chưa đóng | Ca đã thêm bị từ chối theo mã hiện tại. Phép thử riêng cho thấy bộ đọc vẫn lấy được câu trích mẫu ở mục sau nếu câu đó nhắc đến `Ảnh đã xem`. |
| Bị ngắt khi lưu phiếu đối chiếu thì mất yêu cầu chấm lại | Ghi dấu yêu cầu chấm lại trước khi chuyển phiếu vào `cham/doi-chieu/`. | Đã đóng | Tại điểm ngắt nêu ở lượt 4, dấu yêu cầu đã có và `moc` sẽ trả về rỗng. |
| Ca thử phiếu `Giữ` mất giá trị chưa xác nhận phiếu bác có thật | Kiểm mã thoát của lệnh chấm lại và kiểm phiếu đã lưu có dòng Chặn. | Đã đóng | Ca thử kiểm hai điều này trước khi gọi `kiem`, rồi kiểm hồ sơ qua lại được sau khi gỡ phiếu bác dùng cho bài thử. |

## Tiêu chí nghiệm thu

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|
| Bản gộp có đủ 18 file liệt kê ở mục 2 | Có | Tái tạo bản gộp từ 18 file theo đúng thứ tự, tính được mã `1e898788`. |
| Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học | Có | `quy-trinh/bep-truong.md`, phần B–E. |
| Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao | Có | `quy-trinh/ra-de.md`, phần A, bước 1–7. |
| Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm | Có | `tri-thuc/van-hanh.md` có bản đồ và chuẩn chấm lớp 3. Phần H giới hạn lần thử ở tài liệu vận hành. |
| Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng | Có | Phần B ghi câu hỏi và căn cứ cho từng lớp trong tám lớp. |
| Logic, giao diện, văn phong không bao giờ được bỏ | Một phần | Phần B bắt buộc cả ba lớp và `kiem` kiểm cả ba. Bộ đọc phiếu lớp 6 vẫn có thể lấy câu trích mẫu làm xác nhận mở ảnh. |
| Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3 | Có | Phần B và C3 quy định số lượt và cách kiểm lỗi cũ. `bang-chung/tong-hop.md` ghi lý do miễn lớp 3 cho việc thiết kế quy trình. |
| Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối | Có | Bảng phân vai có hãng khác Claude ở từng lớp. Phần C6 đặt bước Minh duyệt sau `kiem`. |
| Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt | Có | Đã đối chiếu phiếu Codex lượt 2, 3 và 4 trên các mã `92ef086a`, `c745d180`, `ccb620aa` với mục xử lý tương ứng trong `bang-chung/tong-hop.md`. |
| Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình. Chạy bài thử in ra “trượt 0” | Chưa đạt | Mã thử có ba ca gọi thẳng `kiem` với từng lỗi riêng của lớp 5 và một ca cho qua có miễn lớp 3. Ba lệnh qua kiểm cú pháp Bash. Phép thử riêng xác nhận bộ lọc miễn lớp 3 nhầm tài liệu gốc với file tri thức dùng để chấm. Bài thử đầy đủ không tạo được thư mục tạm trong môi trường chỉ đọc. Yêu cầu chạy ngoài môi trường đó bị từ chối, nên chưa xác nhận “trượt 0”. |
| Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử | Có trong mã | `lam` kiểm lớp 0 trên đúng mã đề và lời gốc, rồi giao đề từ bản chụp. Có ca thiếu lượt, đổi đề, chỉ đổi lời gốc và chấm lại còn Chặn. |
| Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ | Có trong mã | AI giả kiểm `-p`. Ca lớp 6 kiểm phiếu thay ở lượt 1, dấu trên phiếu cũ của lớp 7 còn nguyên, lớp 7 chưa mở lượt 2 và Gemini không bị gọi lại. |
| Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào | Có trong Markdown | Đoạn mở đầu và hai sơ đồ có đủ nội dung. Chưa xem bản hiển thị. |
| Quy trình ghi chi phí ước tính cho một việc | Có | Phần B ước tính khoảng 30 lượt gọi cơ bản và dự trù 40–50 lượt khi tính đối chiếu và chấm lại. |
| Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng | Một phần | Phần H ghi đủ bốn điều, bằng chứng, nguồn và mã bản gộp đầu tiên, ChatGPT đối chiếu và Minh quyết định. Phần B loại việc chấm bù khỏi bằng chứng chạy đúng thứ tự. Sổ chưa ghi khi lệnh đã dùng ngoại lệ chấm bù. |
| Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/` | Kiểm lúc trình | Bếp trưởng đối chiếu kết quả `kiem` với phiếu gọi thật của hai hãng trên hồ sơ hoàn tất. |
| Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình | Kiểm lúc trình | Bếp trưởng đối chiếu `loi-cai.md`, phiếu gốc và kết quả thử lại nếu có lỗi lọt. |

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `cong-cu/chay-viec.sh:228`, `duoc_bo` | Khi làm tài liệu thiết kế quy trình, bếp trưởng có thể dẫn `tri-thuc/van-hanh.md` ở dòng `Tài liệu gốc` để minh họa, đồng thời ghi rõ việc này chưa có file tri thức nghề dùng để chấm. Dù `tong-hop.md` ghi đúng lý do miễn, lệnh vẫn đòi phiếu lớp 3 và từ chối hồ sơ ở bước `kiem`. | Mục 7 yêu cầu cho qua khi lớp 3 được miễn đúng cách. Đã thử biểu thức trong mã. Nó khớp đường dẫn ở dòng `Tài liệu gốc` vì quét toàn bộ mục 8. Ca thử từ chối miễn hiện cũng đặt đường dẫn ở dòng này. | Xác định file dùng để chấm lớp 3 từ dòng `Tri thức nghề`. Thử hai ca gọi thẳng `kiem` trên hồ sơ đủ điều kiện: chỉ dẫn file ở `Tài liệu gốc` thì cho qua, chỉ định file ở `Tri thức nghề` thì từ chối miễn. |
| Nên sửa | `cong-cu/chay-viec.sh:378`, `cham_mot` | Phiếu có thể bỏ sót xác nhận ảnh điện thoại ở dòng `Ảnh đã xem`, rồi được nhận vì một mục sau trích mẫu “dien-thoai.png · đã mở” trong câu có nhắc đến `Ảnh đã xem`. | Mục 7 bắt buộc chấm Giao diện. Đã thử riêng câu lệnh `awk` trên phiếu có cấu trúc này. Nó bật lại vùng đọc khi gặp cụm `Ảnh đã xem` trong câu trích mẫu. Phép so khớp sau đó đọc câu trích như một xác nhận. | Nhận đúng một dòng nhãn `Ảnh đã xem` và chỉ đọc các mục ảnh ngay sau nhãn đó. Kiểm mỗi ảnh có đúng một xác nhận `đã mở`. Thêm ca thiếu xác nhận ở đúng chỗ nhưng có câu trích mẫu ở mục sau. |
| Nên sửa | `cong-cu/chay-viec.sh:373` và `:458`, sổ chạy lớp 1 | Khi nguồn đổi sau `lam` và bếp trưởng giữ bản làm cũ theo đường chấm bù, sổ vẫn ghi một lượt lớp 1 cùng dạng với lượt chạy đúng thứ tự. Người đối chiếu phải dò thêm dấu chấm bù trong `tong-hop.md` và so mã nguồn giữa các bước. | Mục 7 yêu cầu dùng sổ tự ghi giờ để phân biệt hai đường chạy. Hai nhánh cho chấm bù đều đọc `tong-hop.md`, còn dòng sổ của lớp 1 chỉ ghi lớp, lượt, mã và người chấm. | Ghi dấu `chấm bù` vào sổ lúc dùng ngoại lệ, kèm mã đề và nguồn của bước Làm nếu có. Phần H chỉ rõ ChatGPT kiểm dấu này trước khi xác nhận điều 1. |

## Điểm đáng giữ

- Hồ sơ lớp 2 có phiếu gốc trên các mã khác nhau và phần xử lý theo từng lượt để đối chiếu.
- `lam` giao cùng bản chụp đề đã qua lớp 0 và ghi mã đó vào sổ.
- Phần H gắn từng điều kiện hết bản thử với bằng chứng cụ thể và giao Minh quyết định áp dụng rộng.