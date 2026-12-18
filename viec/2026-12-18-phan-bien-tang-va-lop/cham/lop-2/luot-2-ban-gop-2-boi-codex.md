<!-- Bản được chấm: ban-gop-2 · mã 92ef086a · lớp 2 · lượt 2 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 92ef086a · **Lượt:** 2

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận

**Sửa rồi dùng.** Quy trình đã quy định gắn phiếu với mã bản, nhưng vẫn có thể đóng lớp khi thiếu phiếu, chuyển tiếp khi kết quả chấm đã hết hiệu lực và đưa Minh một bản chưa đủ bằng chứng.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Bản gộp hoặc bản sửa có thể làm mất kết quả đã đạt ở lớp trước | Thêm luật C1–C6, mã bản và dòng đóng lớp. Bỏ “Duyệt kèm sửa”. | **Đóng sai** | Lớp 1 đã có lượt chấm bản gộp và mẫu duyệt đã sửa đúng. C3 vẫn cho đóng sau khi sửa lượt 3. Lệnh kiểm sự hiện diện của dòng đóng và phiếu lượt 3, bỏ qua mã bản và kết quả chấm lại. |
| AI nhận dữ liệu trước bước kiểm, bản sao lấy cả tệp bí mật bị Git bỏ qua | Đặt cổng dữ liệu ở tầng 1 và chỉ sao chép tệp Git đang theo dõi. | **Chưa đóng** | Đã khép hai đường đã nêu với đề, dữ liệu đính kèm và tệp Git bỏ qua. Lượt sau còn gửi toàn bộ `tong-hop.md`, phiếu cũ và ảnh lớp 6. Quy trình chưa yêu cầu kiểm những đầu vào phát sinh này trước khi gửi, cũng chưa giới hạn tệp nguồn theo nhu cầu từng lượt. |
| Các lớp thiếu trách nhiệm chứng minh luồng ERP chạy đúng | Thêm cách mở bản chạy, dữ liệu thử, ca theo vai và phân công lớp 3, 5, 6. Hoãn phần lệnh. | **Chưa đóng** | Đã phân công đúng. Bước Làm vẫn chỉ thu Markdown và bước Chấm chưa nhận được bản chạy của việc. Có thể quy định cách bàn giao bản chạy và dữ liệu thử ngay, rồi chọn lệnh mở cụ thể khi biết nền tảng ERP. |
| Lớp 0 thiếu lời Minh và luật ra đề, lớp 4 có thể thiếu tài liệu gốc | Gửi `de-tho.md` cho lớp 0 và sao chép các tệp Git đang theo dõi. | **Chưa đóng** | Luồng thường của lớp 0 đã đủ hai đầu vào. Lớp 4 vẫn có thể chấm khi đề dẫn tới tài liệu chưa được cấp. Danh sách tệp phải có cần phân biệt việc chưa có tài liệu gốc với việc có tài liệu gốc nhưng người chấm thiếu quyền truy cập hoặc thiếu bản được cấp. |
| Số người làm lệch mặc định, lớp 1 có thể thiếu phiếu, lớp 2 có thể thiếu hãng, lỗi kỹ thuật bị đẩy sang Minh | Thêm kiểm người chấm và giữ lỗi kỹ thuật ở bếp trưởng. | **Chưa đóng** | Đã chặn cấu hình lớp 1 mà người chấm duy nhất là tác giả và đã sửa đường xử lý lỗi kỹ thuật. Lệnh Làm vẫn mặc định hai hãng, danh sách chấm chéo mặc định cũng chỉ có hai. Nhánh chấm lại bằng `BAN` bỏ qua kiểm hai hãng của Logic. |
| Lỗi cài thay bản sạch, lỗi lọt bị quy ngay về lớp | Tách lượt cài lỗi, ghi bản phát sinh và nguyên nhân vào mẫu kết quả. | **Đóng sai** | Tách bản sạch là đúng. Tên `.cai-loi` lại xuất hiện ngay trong đề gửi người chấm, làm lộ phép thử. Mẫu kết quả đã yêu cầu tìm nguyên nhân, nhưng tầng 5 và mục G vẫn chỉ đạo truy về lớp để lọt rồi sửa căn cứ. |
| Chưa có đối chiếu hai cách tổ chức chấm trên cùng một luồng | Hoãn tới khi có việc thật và đủ dữ liệu bảng điểm. | **Đã đóng** | Hoãn có căn cứ vì chưa có luồng thật để so. Bảng điểm sau năm việc có thể giúp chọn ca so, còn hiệu quả của cách tổ chức chấm vẫn là giả định cần kiểm. |
| Các lớp ngoài lớp 1 phải chép tiêu chí nghiệm thu | Sửa mẫu phiếu. | **Đã đóng** | Mẫu đã chỉ dành bảng tiêu chí cho lớp 1. |
| Giao diện và Văn phong có thể chấm song song | Cho lệnh lớp 6 chạy cả lớp 7. | **Đã đóng** | Hai lớp lấy cùng đầu vào ở lượt 1 và cùng `ban-cuoi` ở lượt sau. Cách xử lý khi một nhánh chạy lỗi được ghi ở bảng dưới. |
| Nhiều hãng cùng làm cả khi phạm vi đã rõ | Dùng nhiều hãng để lấy dữ liệu ban đầu và so phương án lớn. | **Đã đóng** | Mục B của luật bếp trưởng đã nêu điều kiện chuyển sang một người làm. Việc lệnh mặc định lệch với luật chọn người vẫn nằm ở dòng tương ứng phía trên. |
| Ước tính khoảng 12 lượt chưa tính đủ | Tính lại khoảng 30 lượt gọi AI. | **Đã đóng** | Cấu hình mặc định với đủ tám lớp cho 30 lượt gọi chính, gồm hai lượt Làm. Lượt cài lỗi và chấm lại phát sinh được cộng riêng. |

## Căn cứ đã kiểm và bằng chứng

- Đối chiếu tám câu kiểm ở `tieu-chuan/logic.md`, mục A, với phần B–C của quy trình, mẫu tổng hợp và các nhánh Làm, Chấm, Chấm lại trong lệnh. Các nhận định về lệnh dựa trên việc đọc mã của bản 92ef086a. Phiếu này chưa chạy các CLI trên máy Minh hoặc xem bản hiển thị GitHub.
- Phản biện mạnh nhất nằm ngay ở lượt cuối. Hai hãng có thể chấm bản X ở lượt 3 và trả về phiếu hợp lệ. Bếp trưởng sửa X thành Y rồi ghi dòng đóng cho Y theo mẫu. `lop_da_dong` vẫn trả về thành công vì chỉ tìm dòng đóng và một phiếu lượt 3. C6 vì thế chưa chứng minh được bản Y mà Minh nhận đã qua đủ kiểm tra.

## Lỗi mới

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| **Chặn** | `quy-trinh/ra-de-va-cham-cheo.md`, sơ đồ lượt và C1–C6. `mau/tong-hop.md`. `cong-cu/chay-viec.sh`, `lop_da_dong`, `mot_lop`. | Sơ đồ và mẫu cho sửa sau lượt 3 rồi đóng ngay. Lệnh cũng có thể mở lớp tiếp theo dù kết quả chấm lại còn thiếu. Bảng C2 xếp đổi vai vào lớp 4 và 7, bỏ lớp 5 ngay cả khi đổi vai làm thay đổi quyền duyệt. | Logic A.2, A.5, A.8. Đề §7 yêu cầu Minh duyệt đúng bản đã qua các lớp. | Sau lần sửa cuối, yêu cầu xác nhận trên bản sạch rồi mới đóng. Đối chiếu phiếu, kết quả xử lý và mã bản khi chuyển lớp hoặc trình Minh. Nếu giữ kết quả cũ, ghi rõ bằng chứng phần thuộc lớp đó không đổi. Xác định lớp bị ảnh hưởng theo tác động thực tế, gồm lớp 5 khi đổi quyền. |
| **Chặn** | `cong-cu/chay-viec.sh`, `luot_ke_tiep`, `lop_da_dong`, `cham_mot`, `buoc_cham`. | Một hãng trả phiếu, hãng kia lỗi, lệnh báo lỗi nhưng phiếu đã ghi vẫn đẩy số lượt lên. Lượt sau có thể bắt đầu khi một người chấm chưa có phiếu cũ để đối chiếu. Tình huống tương tự có thể làm lớp 6 và 7 lệch lượt. | Logic A.2, A.8. Phần B yêu cầu lượt sau kiểm phiếu trước của chính người chấm và Logic có ít nhất hai hãng. | Ghi danh sách phiếu phải có cho từng lớp, lượt và mã bản. Chỉ tăng lượt khi đủ phiếu hợp lệ. Khi chạy lại, bổ sung phiếu còn thiếu. Nếu thay người giữa chừng, giao rõ phiếu bàn giao và các lỗi cần kiểm lại. |
| **Chặn** | `quy-trinh/ra-de-va-cham-cheo.md`, B và C6. `cong-cu/chay-viec.sh`, `mot_lop`, `ban_dau_vao`. | Quy trình cho lớp 1 không áp dụng, nhưng lớp 2 vẫn cần một tệp `ban-gop-*.md`. Nếu việc chỉ có một bản và chưa tạo bản gộp, lệnh mặc định dừng dù đã có lý do bỏ lớp 1. C6 cũng chưa chỉ rõ bằng chứng nào thay cho phiếu của lớp không áp dụng. | Logic A.2, A.7, A.8. Chính phần tổng hợp việc này ghi lớp 1 không áp dụng. | Ghi rõ bản nào được bàn giao khi bỏ một lớp và dùng bản đó làm đầu vào cho lớp tiếp theo. Khi trình Minh, đối chiếu mã bản cho mọi lớp áp dụng và kèm lý do của từng lớp được bỏ. |
| **Nên sửa** | `cong-cu/chay-viec.sh`, `cham_mot`. | Dòng `grep` lấy cả hàng “2 · Làm” lẫn “2 · Logic”. Hai hàng cùng xuất hiện trong đề chấm lượt này và giao hai nhiệm vụ khác nhau dưới cùng số 2. | Logic A.2. Đối chiếu mục A và bảng lớp ở mục B của quy trình. | Giới hạn vùng lấy hàng trong mục B và kiểm đề gửi đi có đúng một hàng cho lớp cần chấm. |
| **Nên sửa** | `quy-trinh/ra-de-va-cham-cheo.md`, E và F. `cong-cu/chay-viec.sh`, `cham_mot`, `buoc_cham`. | Lượt kiểm mù gửi nguyên tên bản chứa `.cai-loi`. Kết quả bắt lỗi trong điều kiện đã lộ dấu hiệu có thể dẫn tới đổi người chấm theo một phép thử lệch. | Logic A.1, A.6. Mục E yêu cầu phụ bếp không biết có lỗi cài. | Dùng tên trung tính trong mọi thông tin người chấm nhận. Ghi liên kết với bản cài lỗi ở nhật ký riêng của bếp trưởng. |

## Điểm đáng giữ

- Cổng dữ liệu đứng trước bước giao đề. Lớp An toàn vẫn có nhiệm vụ kiểm chính sản phẩm.
- Lượt 2 và 3 buộc người chấm kiểm từng lỗi cũ. Mã bản và việc bỏ “Duyệt kèm sửa” tạo căn cứ để nối kết quả chấm với quyết định của Minh.
- Với ERP, giữ yêu cầu thử trên bản chạy và phân công cụ thể cho ba lớp. Ca đủ quyền và thiếu quyền giúp đối chiếu thao tác, trạng thái và lịch sử.
- Giữ cách phân xử phiếu trái nhau bằng căn cứ và việc bếp trưởng tự xử lý lỗi kỹ thuật còn Chặn.