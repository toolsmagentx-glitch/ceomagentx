# Việc sau: thiết kế tầng và lớp

Phần tách ra khỏi việc này theo luật C5, để Minh thấy khi duyệt. Không phần nào trong đây là tiêu chí nghiệm thu của đề.

| # | Phần tách | Vì sao tách | Rủi ro khi chưa làm | Làm khi nào |
|---|---|---|---|---|
| 1 | Độ bền của lệnh chạy trước sự cố hiếm: máy bị ngắt giữa chừng, hai lệnh chạy cùng lúc, file trong `.tam/` hỏng, AI trả lời tự mâu thuẫn | Lớp Logic còn lỗi loại này sau nhiều lượt liền, mỗi lượt lại nghĩ ra một tình huống hiếm hơn. Đường chạy chính đã có bài thử | Có thể phải chạy lại một lượt, hoặc một phiếu hỏng lọt qua. Bếp trưởng đọc mọi phiếu nên vẫn thấy | Sau việc thật đầu tiên, dựa trên sự cố gặp thật |
| 2 | Cho lệnh thu được mã phần mềm và cho người chấm mở được bản chạy | Chưa chốt nền tảng ERP | Chưa dùng được quy trình cho việc viết ERP. Lệnh đang từ chối loại việc này | Khi Minh chốt nền tảng ERP |
| 3 | Lượt gọi Gemini thật | Gemini hết lượt | Lớp Giao diện chưa có Gemini, đang dùng Claude và ChatGPT | Sau 21/12/2026 |
