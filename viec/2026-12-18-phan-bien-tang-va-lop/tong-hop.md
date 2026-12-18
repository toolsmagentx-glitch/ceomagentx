# Tổng hợp: phản biện thiết kế tầng và lớp

**Bản được chấm:** quy trình 4.0 (commit f98452d) · **Người chấm:** ChatGPT (Codex CLI) · **Kết luận của người chấm:** Sửa rồi dùng · **Bản sau khi sửa:** quy trình 4.1

| Lỗi Mun nêu | Mức | Xử lý | Lý do | Sửa ở |
|---|---|---|---|---|
| Bản cuối có thể chưa từng qua đủ tám lớp: sửa lớp sau chỉ gọi lại Logic, lệnh không kiểm lớp đã đóng, có "Duyệt kèm sửa" | Chặn | Nhận | Đúng, và là phản biện mạnh nhất. Kiểm lại trên file: luật C1 bản 4.0 chỉ gọi lại lớp 2 | Quy trình C (sáu luật, bảng chấm lại lớp bị ảnh hưởng), lớp 1 kiểm lại trên bản gộp, `mau/tong-hop.md`, `mau/ket-qua.md` bỏ "Duyệt kèm sửa", lệnh gắn mã phiên bản và từ chối khi lớp trước chưa đóng |
| Kiểm an toàn đến sau khi AI đã nhận dữ liệu; bản sao chép cả file trong `.gitignore` | Chặn | Nhận | Đúng. Đã thử: bản sao 4.0 lấy cả file bí mật; bản 4.1 không lấy | Cổng dữ liệu ở tầng 1, `tieu-chuan/an-toan.md` 1.1, bản sao chỉ gồm file đã đưa lên Git |
| Chưa có lớp nào chịu trách nhiệm chạy thử phần mềm ERP | Chặn | Nhận về quy tắc, hoãn phần lệnh | Quy tắc cần ngay. Phần lệnh mở bản chạy làm khi có việc code đầu tiên, vì chưa biết ERP chạy trên nền nào | Quy trình B "Phần mềm chạy được", `mau/de-bai.md` mục 2 |
| Lớp 0 không thấy lời gốc của Minh; người chấm thiếu file căn cứ và tài liệu gốc | Chặn | Nhận | Đúng. Lệnh 4.0 chỉ chép `tieu-chuan/`, `mau/`, `tri-thuc/` | Lớp 0 nhận `de-tho.md` và từ chối khi thiếu; bản sao có đủ file đã đưa lên Git, kể cả `quy-trinh/` và `tai-lieu-goc/` |
| Lớp 1 có thể không có phiếu; lớp 2 có thể còn một hãng; lỗi kỹ thuật bị đẩy cho Minh | Nên sửa | Nhận | Đúng, đã tái hiện bằng AI giả | Lệnh từ chối ba trường hợp; `quy-trinh/bep-truong.md` D: lỗi kỹ thuật không đẩy cho Minh |
| Lỗi cài thay bản sạch làm lệch trọng tâm; truy lỗi lọt quy ngay về lớp | Nên sửa | Nhận | Đúng | Lỗi cài thành lượt chấm riêng; `mau/ket-qua.md` ghi bản phát sinh và nguyên nhân trước |
| Thử hai cách tổ chức chấm trên cùng một luồng để so | Nên sửa | Chưa nhận | Chưa có việc thật nào để so. Bảng điểm sẽ cho số liệu sau 5 việc, lúc đó mới so | — |
| Chỉ lớp 1 điền bảng tiêu chí | Gợi ý | Nhận | Bớt chữ thừa ở 7 phiếu | `mau/phieu-cham.md` |
| Lớp 6 và 7 chấm song song | Gợi ý | Nhận | Cùng chấm một bản ổn định, không cần chờ nhau | Quy trình A, B; lệnh `cham 6` chạy cả hai |
| Chỉ cho nhiều hãng cùng làm khi cần so phương án | Gợi ý | Nhận một phần | Giai đoạn đầu vẫn cần nhiều bản làm để có bảng điểm. Sau 5 việc mới giao một người làm, trừ quyết định lớn | `quy-trinh/bep-truong.md` B |
| Con số "khoảng 12 lượt" | Gợi ý | Nhận | Tính lại sau khi thêm kiểm bản gộp: khoảng 13 lượt | Quy trình B |

- Lớp 2 · đóng · quy trình 4.1
