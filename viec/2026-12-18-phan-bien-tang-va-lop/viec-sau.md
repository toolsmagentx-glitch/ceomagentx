# Việc sau: thiết kế tầng và lớp

Phần tách ra khỏi việc này theo luật C5, để Minh thấy khi duyệt. Đề đã sửa theo phần tách này.

| # | Phần tách | Vì sao tách | Rủi ro khi chưa làm | Làm khi nào |
|---|---|---|---|---|
| 1 | Soi mã lệnh chạy `cong-cu/chay-viec.sh` như một việc riêng: mã nguồn, và độ bền trước sự cố hiếm (máy bị ngắt, hai lệnh cùng lúc, AI trả phiếu lạ khuôn) | Qua 9 lượt lớp Logic, lượt nào ChatGPT cũng tìm thêm được lỗi trong mã, càng về sau càng hiếm gặp. Các lỗi đã nêu đều đã sửa hoặc ghi lý do | Lệnh có thể từ chối nhầm hoặc nhận nhầm một phiếu lạ khuôn. Bếp trưởng vẫn phải tự đọc mọi phiếu, không dựa riêng vào lệnh | Sau việc thật đầu tiên, dựa trên lỗi gặp thật |
| 2 | Cho lệnh thu được mã phần mềm và cho người chấm mở được bản chạy | Chưa chốt nền tảng ERP | Chưa dùng được quy trình cho việc viết ERP. Lệnh đang từ chối loại việc này | Khi Minh chốt nền tảng ERP |
| 3 | Lượt gọi Gemini thật | Gemini hết lượt | Lớp Giao diện chưa có Gemini, đang dùng Claude và ChatGPT | Sau 21/12/2026 |
