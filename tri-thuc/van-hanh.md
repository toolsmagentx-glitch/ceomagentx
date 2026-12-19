# Tri thức nghề: vận hành · MagentX

**Phiên bản 1.2 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Loại việc đầu tiên hệ thống nhiều AI của MagentX tập trung làm giỏi: hệ điều hành của công ty, đích là ERP MagentX. Bếp trưởng đọc file này khi ra đề, phụ bếp đọc khi chấm lớp 3 · Chuyên môn.

## A. Bản đồ tầng Hệ điều hành

Câu hỏi của tầng: **làm sao để phối hợp đều đặn và đo được?** Chép từ bản đồ Minh gửi ngày 18/12/2026. Cột "Tài liệu của Minh" ghi mục nào Minh đã có tài liệu riêng, chưa đưa vào repo.

| Nhóm | Mục | Là gì | Tài liệu của Minh |
|---|---|---|---|
| Mục tiêu, đo lường | OKR | Chia mục tiêu công ty thành mục tiêu từng nhóm theo quý | |
| | KPI | Vài con số cho biết việc đang chạy tốt hay không | Có |
| | Dashboard | Màn hình xem nhanh các chỉ số quan trọng | |
| | Đánh giá hiệu suất | Nhìn lại kết quả và cách làm của từng người | |
| Nhịp điều hành | Kế hoạch tháng | Mỗi người chốt đầu tháng: kết quả nào, hạn nào, cần gì | |
| | Giao việc, theo dõi | Mỗi việc có một người chịu trách nhiệm, hạn và tiêu chí xong | |
| | Họp định kỳ | Nhịp gặp nhau để gỡ vướng và ra quyết định | Có |
| | Báo cáo tháng | So kết quả với kế hoạch, nêu lý do lệch và việc tháng tới | |
| Quy trình, kiểm soát | Quy trình (SOP) | Cách làm chuẩn cho việc lặp lại | Có |
| | Văn bản, biểu mẫu | Các mẫu và quy định dùng chung | |
| | Pháp lý, hợp đồng | Giữ công ty đúng luật trong mọi cam kết | |
| | Quản lý rủi ro | Biết trước cú ngã nào có thể làm công ty dừng | |
| | Cải tiến liên tục | Biến lỗi và bài học thành cách làm tốt hơn | |
| Công cụ quản trị | App quản lý việc | Nơi thấy ai đang làm gì và việc nào trễ | Có |
| | CRM | Giữ lịch sử và trạng thái từng khách | Có |
| | Phần mềm nhân sự | Hồ sơ, chấm công, nghỉ phép, lương | Có |
| | ERP | Ghi và nối dữ liệu tiền, đơn hàng, kho, nhân sự vào một hệ thống | Có |

Bản đồ có 5 tầng: Hướng đi, Dòng tạo giá trị, Nguồn lực, Hệ điều hành, Nền móng số, với Lõi AI chạy xuyên suốt. File này mới phủ tầng Hệ điều hành.

**Cách đọc cho ERP:** ba nhóm đầu là *việc* công ty phải chạy, nhóm Công cụ quản trị là *nơi* việc đó chạy. ERP tốt là nơi ba nhóm đầu chạy được trên cùng một dữ liệu, không phải một phần mềm đứng riêng.

## B. Chuẩn chuyên môn khi chấm lớp 3

Bản khởi đầu do Claude soạn từ thực hành quản trị phổ biến. Chưa phải chuẩn riêng của MagentX: Minh duyệt và bổ sung từ tài liệu của mình.

1. **Một việc một người chịu trách nhiệm.** Mọi bản ghi có người phụ trách, hạn và trạng thái.
2. **Một dữ liệu một nguồn.** Khách, học viên, đơn, nhân sự nhập một lần, nơi khác đọc lại, không chép tay.
3. **Con số truy được về gốc.** Mọi chỉ số trên dashboard và báo cáo tháng bấm vào ra được danh sách bản ghi tạo nên nó.
4. **Trạng thái có vòng đời rõ.** Mỗi loại bản ghi có các trạng thái đặt tên, và ghi rõ ai được chuyển từ trạng thái nào sang trạng thái nào.
5. **Phân quyền theo vai, không theo người.** Mỗi vai có quyền nhỏ nhất đủ làm việc. Đổi người thì đổi vai, không sửa quyền.
6. **Thao tác quan trọng để lại dấu.** Tiền, duyệt, xoá, sửa số liệu đã chốt: ghi ai làm, lúc nào, giá trị trước và sau.
7. **SOP trước, phần mềm sau.** Luồng trên phần mềm phải khớp một SOP đã viết. Chưa có SOP thì viết SOP trước.
8. **KPI tự sinh từ dữ liệu vận hành.** Không có KPI nào phải nhập tay riêng để báo cáo.
9. **Nhịp điều hành dùng số của hệ thống.** Kế hoạch tháng, họp định kỳ và báo cáo tháng mở cùng một màn hình, không dựng slide riêng.
10. **Phase đầu nhỏ mà dùng thật.** Chọn luồng tạo ra tiền hoặc tốn công tay nhất, dùng hằng ngày được rồi mới mở rộng.
11. **Dùng sẵn trước, tự xây sau.** Phần không tạo khác biệt cho MagentX thì cân nhắc dùng phần mềm có sẵn. Chọn tự xây phải ghi lý do.

## C. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “phát triển cái luồng này thông minh, và tập trung làm 1 loại việc tốt nhất … phần vận hành … làm ra một ERP chất lượng nhất” | Loại việc đầu tiên là vận hành. Có file tri thức nghề riêng làm chuẩn cho ra đề và chấm lớp Chuyên môn | Cả file |

## Nhật ký

- 19/12/2026 · 1.2 · Bỏ tên hệ cũ ở câu mở đầu.
- 18/12/2026 · 1.1 · Đổi "vòng 2" thành lớp 3 · Chuyên môn theo quy trình 3.0.
- 18/12/2026 · 1.0 · Bản đầu: bản đồ tầng Hệ điều hành từ ảnh Minh gửi, 11 chuẩn chuyên môn khởi đầu cho vòng 2.
