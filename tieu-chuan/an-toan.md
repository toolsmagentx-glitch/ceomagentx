# Tiêu chuẩn an toàn · MagentX

**Phiên bản 1.3 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ cho hai chỗ trong `quy-trinh/ra-de-va-cham-cheo.md`: **cổng dữ liệu** trước lần gọi AI đầu tiên (câu 1 và 6, áp cho đề, dữ liệu, tệp đính kèm, và mọi thứ gửi cho AI ở các lượt sau như `tong-hop.md`, phiếu chấm, ảnh, file trong repo đang sửa dở trên máy), và **lớp 5 · An toàn** chấm chính sản phẩm (cả sáu câu). Một lỗi an toàn lọt qua có thể không sửa lại được, nên cả hai luôn chạy.

## A. Sáu câu kiểm

1. **Dữ liệu nhạy cảm:** có mật khẩu, khoá API, token, dữ liệu khách, lương, số liệu tài chính nội bộ không? Repo công khai, lộ một lần là lộ vĩnh viễn.
2. **Phân quyền:** ai xem, ai sửa, ai duyệt, ai xoá được gì? Có vai nào được nhiều quyền hơn việc cần không?
3. **Dấu vết:** thao tác với tiền, duyệt, xoá, sửa số đã chốt có ghi lại ai làm, lúc nào không?
4. **Khó đảo ngược:** bản này có đề xuất bước nào không làm lại được không (xoá dữ liệu, gửi ra ngoài, kể cả gửi tài liệu cho một hãng AI hay đưa nội dung nội bộ lên repo công khai, đổi cấu trúc dữ liệu đang dùng)? Bước đó đã có điểm dừng để Minh duyệt chưa?
5. **Điểm gãy vận hành:** nếu một người, một phần mềm hay một nhà cung cấp ngừng, việc gì dừng theo? Có cách chạy tạm không?
6. **Pháp lý:** có cam kết, hợp đồng, dữ liệu cá nhân nào cần đúng luật Việt Nam không?

## B. Mức lỗi

- **Chặn:** lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt, quyền xoá hoặc duyệt tiền không giới hạn.
- **Nên sửa:** thiếu dấu vết, vai quá rộng, điểm gãy chưa có cách chạy tạm.
- **Gợi ý:** an toàn hơn nếu đổi.

## Nhật ký

- 19/12/2026 · 1.3 · Gửi tài liệu cho hãng AI được tính là bước khó đảo ngược, cần Minh cho phép trước; đưa nội dung nội bộ lên repo công khai cũng vậy.
- 18/12/2026 · 1.2 · Cổng dữ liệu áp cho cả thứ phát sinh giữa các lượt chấm.
- 18/12/2026 · 1.1 · Thêm cổng dữ liệu trước lần gọi AI đầu tiên, theo phản biện của ChatGPT.
- 18/12/2026 · 1.0 · Bản đầu: sáu câu kiểm cho lớp An toàn.
