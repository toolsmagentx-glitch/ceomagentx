<!-- Bản được chấm: de-bai · mã ccff4a84-23e1df5b · lớp 0 · lượt 2 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã ccff4a84 · **Lượt:** 2

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề đã chốt phạm vi tài khoản tác vụ và ca chạy thử, nhưng chưa xác định khi nào hồ sơ chấm bù đủ chứng minh quy trình chạy trọn, và điều kiện nghiệm thu về số lượt xung đột với việc bỏ lớp Chuyên môn trong chính ca này.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Phạm vi tài khoản tác vụ chưa rõ | Mục 2 giao phần gọi CLI, phân vai và thay người khi hết lượt. Việc mở thêm tài khoản hoặc mua gói được để sau, có mốc xem lại. | Đã đóng | Phụ bếp biết phần phải bàn giao. Mục 4 ghi hai CLI đang dùng được và tình trạng Gemini. |
| Ca chạy thử có thể đạt chỉ bằng vài lần gọi CLI, còn thành công phụ thuộc ERP | Mục 1 và 7 chọn chính việc thiết kế quy trình làm ca chạy trọn, dùng Claude Code và Codex CLI, lưu phiếu và chạy `kiem`. | Chưa đóng | Đã gỡ phụ thuộc ERP. Đề vẫn thiếu cách xác nhận thứ tự các bước khi ca này đã làm trước rồi chấm bù lớp 0 và 1. Cũng chưa có bằng chứng nghiệm thu cho khả năng bắt lỗi. |
| Tiêu chí chặn trình bỏ sót lớp thiếu lượt hoặc phiếu cuối còn Chặn | Mục 7 yêu cầu thử riêng ba lý do từ chối và có một ca được trình. | Đã đóng | Đã bổ sung đủ ba điều kiện từng bị thiếu hoặc hở. Quy tắc áp dụng cho lớp được miễn phát sinh một lỗi riêng ở bản mới. |
| Chưa giải thích đủ các lựa chọn thiết kế và chưa rõ Mun tham gia ở đâu | Mục 4 phân biệt lựa chọn thiết kế với quyết định của Minh, đồng thời bố trí Mun ở mọi lớp. Mục 5 thêm lý do chấm khác hãng và so số lượt gọi. | Đóng sai | Đề biến việc bố trí Mun ở mọi lớp thành quyết định Minh đã chốt, dù lời gốc yêu cầu Mun soi thiết kế qua lại trước khi chốt. Mục 5 vẫn chưa giải thích vai trò riêng của năm tầng. |

## Căn cứ đã kiểm và bằng chứng

- **`de-tho.md` theo lời gốc kèm hồ sơ.** Minh đặt luật bếp trưởng trước hệ thống tài khoản tác vụ. Hướng đầu tiên là vận hành, ERP là khả năng. Minh yêu cầu soi riêng logic, giao diện và văn phong, sửa rồi kiểm lại ít nhất ba lần, và mời Mun soi thiết kế trước khi chốt.
- **`quy-trinh/ra-de.md`, phần A và năm câu phần B.** Phụ bếp có thể nói lại mục tiêu và phạm vi chính. Điểm còn phải đoán là bằng chứng nào đủ xác nhận ca chạy trọn, lớp nào phải đủ lượt, và phần nào trong lịch chấm của Mun là lựa chọn thiết kế. Thông báo `kiem` đạt có thể cùng tồn tại với lỗi nội dung bị lọt.
- **`mau/de-bai.md`, mục 4, 5, 7 và 8.** Đề đã nêu căn cứ và ba nguy cơ khiến đầu ra không được dùng. Điều kiện nghiệm thu chưa chỉ ra cách đo khả năng bắt lỗi, và chưa đưa ngoại lệ lớp Chuyên môn vào điều kiện chạy thử.
- **Tổng hợp xử lý và quy trình hiện tại.** Tổng hợp ghi bản làm đã có trước khi chấm bù lớp 0 và 1, đồng thời ghi lớp 3 không áp dụng. `quy-trinh/ra-de-va-cham-cheo.md` phần B cho phép miễn lớp 3 trong trường hợp này, còn `quy-trinh/ra-de.md` A.7 đặt đóng lớp 0 trước khi giao làm. Phiếu đối chiếu trên Markdown nguồn và hồ sơ được gửi, chưa kiểm bản hiển thị hay chạy lệnh.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 1 và tiêu chí chạy trọn ở mục 7 | Ca được chọn đã có bản làm trước khi đóng lớp 0. Chấm bù có thể hoàn tất hồ sơ và giúp `kiem` báo đạt, nhưng chưa chứng minh đề đã được kiểm trước khi giao. Mục 7 cũng thiếu phép đối chiếu lỗi đã biết với phiếu chấm, nên ca có thể đạt dù lớp phụ trách bỏ lọt lỗi. | Tổng hợp ghi lớp 0 và 1 được chấm bù. `quy-trinh/ra-de.md` A.7 yêu cầu đóng lớp 0 trước khi giao, còn B.3 và B.5 yêu cầu tiêu chí kiểm được mục tiêu thực. | Chốt cách nghiệm thu từ đầu theo đúng thứ tự, bằng một ca nhỏ có đầu ra rõ hoặc bằng một lượt chạy lại việc này. Lưu bằng chứng đóng lớp 0 trước khi giao làm, các lượt sửa và kiểm lại, cùng kết quả `kiem` cho đúng bản cuối. Dùng một bản sao có lỗi đã biết để đối chiếu lớp phụ trách, lỗi bắt được và lỗi lọt. Ghi nhận xét thực tế của Minh sau duyệt. |
| Chặn | Mục 4, 7 và 8 | Mục 7 buộc mỗi lớp có ba lượt và có hãng khác Claude chấm. Chính ca nghiệm thu được miễn lớp 3 vì thiếu căn cứ nghề. Phụ bếp làm đúng quy trình vẫn có thể trượt theo câu chữ của đề. | Mục 8 ghi chưa có tri thức nghề cho thiết kế quy trình. Tổng hợp ghi lớp 3 không áp dụng. `quy-trinh/ra-de-va-cham-cheo.md` phần B cho phép đúng ngoại lệ này. `quy-trinh/ra-de.md` A.6 yêu cầu mỗi tiêu chí kiểm được đúng hoặc sai. | Áp số lượt và yêu cầu về hãng chấm cho các lớp áp dụng. Ghi rõ lớp 3 của ca này được miễn khi có lý do trong `tong-hop.md`. Thêm ca thử cho một hồ sơ được miễn hợp lệ và một hồ sơ thiếu lượt ở lớp bắt buộc. |
| Nên sửa | Mục 4 và 5 | Lời Minh về Mun soi thiết kế ít nhất ba lần chưa xác định Mun phải chấm mọi lớp. Đề ghi cách bố trí này như lời đã chốt, trong khi chưa nói năm tầng giải quyết các bước bàn giao nào. | Lời gốc yêu cầu Mun soi thiết kế trước khi chốt và phản biện qua lại nhiều lần. `quy-trinh/ra-de.md` A.1, A.4 và B.4 yêu cầu ghi nguồn và lý do cho phần nâng đề. | Ghi yêu cầu Mun phản biện thiết kế qua lại trước khi chốt. Chỉ rõ ba lượt nào thực hiện yêu cầu đó. Nếu chọn Mun ở mọi lớp áp dụng, ghi đây là lựa chọn thiết kế và nêu lý do. Giải thích ngắn phần việc và điểm bàn giao của từng tầng. |
| Nên sửa | Mục 4, 5 và 7 | Đề dự kiến dùng lỗi cài và bảng điểm sau năm việc để kết luận nhiều hãng, nhiều lượt bắt lỗi tốt hơn. Nếu chỉ đo quy trình được chọn, kết quả cho biết quy trình đó bắt được gì, còn mức hơn phương án một hãng, một lượt vẫn chưa đo được. | Giả định ở mục 4 là một so sánh. `quy-trinh/ra-de.md` A.4, A.6 và B.3 yêu cầu lý do chọn phương án và phép kiểm phù hợp với kết luận. | Nếu giữ kết luận so sánh, dùng cùng mẫu và cùng lỗi đã biết cho hai phương án, rồi ghi số lỗi đúng được phát hiện và số lượt gọi. Nếu chỉ chạy phương án đã chọn, dùng bảng điểm để theo dõi lỗi lọt và chi phí qua năm việc. |
| Gợi ý | Mục 5, bảng “Khác với lời thô” | Dòng về chấm khác hãng đứng sau một dòng trống nên nằm ngoài bảng Markdown. | Cấu trúc bảng trong `mau/de-bai.md`. | Bỏ dòng trống trước hàng “Nhiều AI cùng check”. |

## Điểm đáng giữ

- Giữ vận hành là hướng đầu tiên và để Minh duyệt phạm vi ERP ở việc riêng.
- Giữ ranh giới tài khoản tác vụ, cách thay khi hết lượt và mốc dùng số liệu để xem lại nhu cầu mở thêm tài khoản.
- Giữ các lớp Logic, Giao diện và Văn phong riêng, có sửa và kiểm lại lỗi cũ. Giữ ba ca từ chối cùng ca được trình cho lệnh `kiem`.