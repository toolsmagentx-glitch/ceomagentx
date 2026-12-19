# Việc sau: thiết kế tầng và lớp

Phần tách ra khỏi việc này theo luật C5, để Minh thấy khi duyệt. Đề đã sửa theo phần tách này.

| # | Phần tách | Vì sao tách | Rủi ro khi chưa làm | Làm khi nào |
|---|---|---|---|---|
| 1 | Soi mã lệnh chạy `cong-cu/chay-viec.sh` như một việc riêng: mã nguồn, và độ bền trước sự cố hiếm (máy bị ngắt, hai lệnh cùng lúc, AI trả phiếu lạ khuôn) | Qua 9 lượt lớp Logic, lượt nào ChatGPT cũng tìm thêm được lỗi trong mã, càng về sau càng hiếm gặp. Các lỗi đã nêu đều đã sửa hoặc ghi lý do | Lệnh có thể từ chối nhầm hoặc nhận nhầm một phiếu lạ khuôn. Bếp trưởng vẫn phải tự đọc mọi phiếu, không dựa riêng vào lệnh | Sau việc thật đầu tiên, dựa trên lỗi gặp thật |
| 2 | Cho lệnh thu được mã phần mềm và cho người chấm mở được bản chạy | Chưa chốt nền tảng ERP | Chưa dùng được quy trình cho việc viết ERP. Lệnh đang từ chối loại việc này | Khi Minh chốt nền tảng ERP |
| 3 | Lượt gọi Gemini thật | Gemini hết lượt | Lớp Giao diện chưa có Gemini, đang dùng Claude và ChatGPT | Sau 21/12/2026 |
| 4 | Liệt kê hết các tình huống hồ sơ hỏng sau khi lớp đã đóng: nhiều lần mở lại chồng nhau, nhiều căn cứ đổi cùng lúc, bằng chứng của lớp này dùng cho lớp khác | Từ lượt 11 tới 15 lớp Logic, mỗi lượt ChatGPT tìm thêm một tình huống loại này. Từng cái đã sửa, còn danh sách thì không có điểm dừng | Bếp trưởng gặp ca lạ có thể xử lý khác nhau. Luật C8 đặt mặc định: không rõ thì coi như hết giá trị và chấm lại | Khi gặp ca thật, thêm luật cho đúng ca đó |
| 5 | **Đã bỏ:** sửa câu chữ sau khi Minh duyệt mà không cần trình lại | Nhánh này bị chỉ ra kẽ hở ở lượt 15 và 16 lớp Logic | Minh phải bấm duyệt lại cả khi chỉ sửa chính tả; bếp trưởng trình kèm phần đã đổi để xem nhanh | Chỉ làm lại nếu Minh thấy phiền |
| 6 | Giới hạn quyền đọc của tiến trình AI trong đúng thư mục được cấp | Cần chạy dưới tài khoản máy riêng hoặc trong hộp cách ly, là việc cài đặt máy | AI vẫn có thể đọc file khác trên máy nếu cố tìm. Vì vậy không để dữ liệu nhạy cảm thật trên máy chạy lệnh | Trước khi dùng quy trình với tài liệu có dữ liệu nhạy cảm |
| 7 | Chọn nơi để tài liệu và hồ sơ của việc ERP: chuyển repo này sang riêng tư, hoặc lập một repo riêng tư | Là quyết định của Minh | Repo đang công khai, nên mọi hồ sơ việc ERP đưa lên là ai cũng đọc được. Quy trình bắt Minh duyệt từng bản trước khi đăng, sẽ phiền khi có nhiều tài liệu | Trước việc ERP đầu tiên |
