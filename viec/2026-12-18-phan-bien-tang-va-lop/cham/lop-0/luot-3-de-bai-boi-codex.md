<!-- Bản được chấm: de-bai · mã 42873466-23e1df5b · lớp 0 · lượt 3 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 42873466 · **Lượt:** 3

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề đã làm rõ phạm vi thiết kế, nhưng chưa chốt Minh đang duyệt bản thử hay duyệt để áp dụng rộng, và các tiêu chí hiện tại vẫn có thể đạt khi phép thử bắt lỗi cho kết quả bằng 0.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chấm bù chưa chứng minh ca chạy đúng thứ tự, chưa kiểm được khả năng bắt lỗi | Nêu giới hạn của ca chấm bù, thêm ca thử chặn giao làm khi lớp 0 chưa đóng, dời ca chạy đúng thứ tự bằng AI thật sang việc kế tiếp và thêm lượt chấm có lỗi cài. | Chưa đóng | Đề vẫn mô tả chạy trọn là dấu hiệu thành công và nói áp dụng cho mọi việc sau khi Minh chốt. Tiêu chí lỗi cài chỉ yêu cầu ghi số, nên bắt được 0 lỗi vẫn đạt. |
| Nghiệm thu bắt đủ ba lượt ở mọi lớp dù việc này được miễn lớp 3 | Ghi chỉ lớp 3 được miễn, nêu điều kiện và yêu cầu ca thử cho hồ sơ được miễn hợp lệ. | Đã đóng | Mục 7 và 8 xác định được lớp nào phải đủ lượt và vì sao ca này được miễn. |
| Ghi Mun chấm mọi lớp như lời Minh đã chốt và chưa giải thích đầu ra của năm tầng | Gắn yêu cầu Mun phản biện với lớp 2, ghi việc bố trí hãng khác Claude ở mọi lớp là lựa chọn thiết kế và nêu đầu ra từng tầng. | Chưa đóng | Đã làm rõ vai trò của Mun và bàn giao giữa các tầng. Mục 7 vẫn thiếu phép kiểm ba lượt có Mun. Mục 5 còn viện lời Minh làm lý do cho ba lượt mỗi lớp mà chưa giải thích lựa chọn này. |
| Muốn kết luận quy trình tốt hơn mà chưa có phép so sánh | Bỏ kết luận so sánh khỏi nghiệm thu, giữ theo dõi lỗi bắt được, lỗi lọt và số lượt gọi. | Đã đóng | Mục 4 chỉ rõ bằng chứng cần có nếu sau này muốn kết luận phương án nào tốt hơn. |
| Dòng về chấm khác hãng rơi ra ngoài bảng Markdown | Đưa dòng đó vào liền các hàng của bảng mục 5. | Đã đóng | Cấu trúc bảng liền mạch trên Markdown nguồn. |

## Căn cứ đã kiểm và bằng chứng

- **Lời gốc của Minh kèm hồ sơ.** Minh muốn xây luật bếp trưởng và hệ thống phụ bếp dùng CLI, tập trung vào vận hành trước. ERP là hướng có thể triển khai. Minh muốn soi riêng Logic, Giao diện và Văn phong, sửa rồi kiểm lại nhiều lần và có Mun phản biện thiết kế trước khi chốt.
- **`quy-trinh/ra-de.md`, phần A và năm câu phần B.** Phụ bếp có thể nói lại mục tiêu và phạm vi chính. Điểm còn phải đoán là bằng chứng đủ để Minh duyệt ở mốc nào, cách xác nhận yêu cầu riêng về Mun và kết quả bắt lỗi nào ảnh hưởng đến quyết định duyệt.
- **`mau/de-bai.md`, mục 1, 2, 4, 5 và 7.** Đề đã nêu đầu ra và các nguy cơ thất bại. Phép thử `kiem` kiểm điều kiện trình hồ sơ. Một hồ sơ đúng mã, đủ lượt và hết Chặn vẫn có thể chứa lỗi nội dung mà người chấm bỏ lọt.
- **Tổng hợp xử lý, quy trình 5.2 và bài thử lệnh.** Tổng hợp ghi bản làm có trước lớp 0 và lớp 2 chạy xen với lớp 0. Quy trình 5.2 ghi trạng thái bản thử cho tới khi có việc thật đi trọn từ lớp 0. Mã bài thử có ca chặn `lam` khi lớp 0 chưa đóng hoặc đề đã đổi, và có ca cho trình với lớp 3 được miễn. Phiếu đối chiếu trên Markdown nguồn, chưa xem bản hiển thị và chưa chạy lệnh.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 1 và đoạn giới hạn ở mục 7 | Hai mục đặt hai mốc nghiệm thu khác nhau. Mục 1 lấy một việc chạy trọn làm dấu hiệu thành công và nói áp dụng cho mọi việc sau khi Minh chốt. Mục 7 chỉ có ca chấm bù, dời ca chạy đúng thứ tự sang sau khi Minh chốt. Cùng một hồ sơ có thể được đọc là đủ duyệt bản thử hoặc chưa đủ để áp dụng. | `quy-trinh/ra-de.md` A.5 yêu cầu ghi điểm Minh duyệt, A.7 yêu cầu đóng lớp 0 trước khi giao làm, B.2 và B.3 yêu cầu đủ dữ kiện và tiêu chí nối với mục tiêu. Tổng hợp xác nhận ca này làm trước rồi chấm bù. | Ghi ngay ở mục 1 quyết định Minh cần đưa ra ở lần trình này. Nếu trình để duyệt bản thử, ghi bằng chứng cần có ở mục 7 và xác định ca kế tiếp cùng điều kiện kết thúc trạng thái bản thử. Nếu lần này xin duyệt để áp dụng rộng, đưa một ca nhỏ chạy đúng thứ tự bằng AI thật vào nghiệm thu trước khi trình. |
| Nên sửa | Mục 1 và mục 7, tiêu chí lỗi cài và tiền nghiệm thất bại số 2 | Ca lỗi cài có thể đạt dù người chấm bắt được 0 lỗi. Phần tiền nghiệm lại viện `kiem` để chặn việc bản cuối vẫn sai. Vì vậy đề chưa nói kết quả bắt lỗi và lỗi Minh phát hiện sẽ ảnh hưởng thế nào đến quyết định duyệt. | `mau/de-bai.md` mục 7 và `quy-trinh/ra-de.md` A.6, B.3, B.5. Quy trình phần E dùng lỗi cài để đo người chấm. Phần G ghi lỗi Minh phát hiện và truy nguyên nhân. | Yêu cầu lưu danh sách lỗi cài, lớp phụ trách, phiếu và đối chiếu từng lỗi bắt được hoặc bị lọt. Ghi cách xử lý khi lỗi cài bị lọt và kết quả nào phải thử lại trước mốc áp dụng. Sau duyệt, lưu lỗi Minh phát hiện và nguyên nhân trong `ket-qua.md`. |
| Nên sửa | Mục 4, 5 và 7 | Mục 4 giao Mun ba lượt phản biện ở lớp 2, nhưng mục 7 chỉ yêu cầu có hãng khác Claude. Một hồ sơ dùng hãng khác thay Mun vẫn có thể đạt. Mục 5 cũng chưa giải thích vì sao chọn ba lượt cho từng lớp thay vì ba lượt phản biện thiết kế qua nhiều lớp. | Lời Minh gọi tên Mun và yêu cầu kiểm qua lại trước khi chốt. `quy-trinh/ra-de.md` A.1, A.4 và B.4 yêu cầu phân biệt lời Minh với lựa chọn thiết kế và ghi lý do chọn. | Ở mục 7, chỉ rõ bằng chứng gồm ít nhất ba phiếu của Mun ở lớp 2 và phần xử lý giữa các lượt. Ở mục 5, giải thích vai trò của ba lượt trong từng lớp, gồm soi lần đầu, kiểm bản sửa và kiểm lại trước khi đóng. |
| Nên sửa | Mục 2, 4 và 7 | Đầu ra yêu cầu gọi được cả Gemini CLI, nhưng Gemini đang hết lượt. Tiêu chí hiện tại chỉ kiểm vai mặc định, cách thay và lượt gọi thật tới Claude Code và Codex CLI. Phụ bếp phải tự đoán cần chứng minh phần Gemini đến mức nào ở lần trình này. | Mục 2 và 4 của đề. `quy-trinh/ra-de.md` A.3, A.6 và B.2 yêu cầu xử lý dữ kiện làm đổi kết quả và đặt phép kiểm rõ. | Ghi bằng chứng bàn giao cho từng CLI. Với Gemini, chốt kiểm cách gọi và chuyển người bằng AI giả ở lần này, đồng thời ghi mốc kiểm lượt gọi thật nếu việc đó thuộc điều kiện áp dụng. |

## Điểm đáng giữ

- Giữ vận hành là hướng đầu tiên và để Minh duyệt phạm vi ERP ở việc riêng.
- Giữ phạm vi tài khoản tác vụ ở mức gọi CLI, phân vai và thay khi hết lượt. Dùng số liệu sau năm việc để quyết định có cần thêm tài khoản hay chi phí hay không.
- Giữ các lớp Logic, Giao diện và Văn phong riêng. Giữ ca thử cho điều kiện giao làm, điều kiện trình và trường hợp miễn lớp 3 hợp lệ.