# Tổng hợp: thiết kế tầng và lớp

Việc này chấm chính quy trình. Lớp nào không có gì để soi thì ghi không áp dụng kèm lý do.

- Lớp 0 · không áp dụng · đề là lời gốc của Minh, không qua bếp trưởng viết lại
- Lớp 1 · không áp dụng · chỉ có một bản làm (bếp trưởng thiết kế); tiêu chí nghiệm thu trong de-bai.md được lớp 2 đối chiếu
- Lớp 3 · không áp dụng · chưa có file tri thức nghề cho thiết kế quy trình; chuẩn nghề vận hành không áp cho tài liệu này

Bản chấm tạo bằng: `cong-cu/gop-file.sh viec/2026-12-18-phan-bien-tang-va-lop/ban-gop-<số>.md quy-trinh/ra-de-va-cham-cheo.md quy-trinh/bep-truong.md tieu-chuan/logic.md tieu-chuan/nhat-quan.md tieu-chuan/an-toan.md tri-thuc/van-hanh.md mau/de-bai.md mau/phieu-cham.md mau/tong-hop.md mau/ket-qua.md cong-cu/chay-viec.sh AGENTS.md`

## Lớp 2 · Logic · lượt 1

**Bản được chấm:** ban-gop-1 (quy trình 4.0, commit f98452d) · **Phiếu:** `cham/lop-2/luot-1-ban-gop-1-boi-codex.md` · **Bản sau khi sửa:** ban-gop-2 (quy trình 5.0)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Bản cuối có thể chưa từng qua đủ tám lớp: sửa lớp sau chỉ gọi lại Logic, lệnh không kiểm lớp đã đóng, có "Duyệt kèm sửa" | Chặn | Đã sửa | Đúng, và là phản biện mạnh nhất. Luật C1 bản 4.0 chỉ gọi lại lớp 2 | Quy trình C (sáu luật, bảng chấm lại), `mau/tong-hop.md`, `mau/ket-qua.md` bỏ "Duyệt kèm sửa", lệnh gắn mã phiên bản và từ chối khi lớp trước chưa đóng |
| Kiểm an toàn đến sau khi AI đã nhận dữ liệu; bản sao chép cả file trong `.gitignore` | Chặn | Đã sửa | Đúng. Đã thử bằng một file bí mật giả: bản sao 4.0 lấy cả file đó, bản sửa không lấy | Cổng dữ liệu ở tầng 1, `tieu-chuan/an-toan.md` 1.1, bản sao chỉ gồm file đã đưa lên Git |
| Chưa có lớp nào chịu trách nhiệm chạy thử phần mềm ERP | Chặn | Đã sửa phần quy tắc, hoãn phần lệnh | Quy tắc cần ngay. Lệnh mở bản chạy làm khi có việc code đầu tiên, vì chưa biết ERP chạy trên nền nào | Quy trình B "Phần mềm chạy được", `mau/de-bai.md` mục 2 |
| Lớp 0 không thấy lời gốc của Minh; người chấm thiếu file căn cứ và tài liệu gốc | Chặn | Đã sửa | Đúng. Lệnh 4.0 chỉ chép `tieu-chuan/`, `mau/`, `tri-thuc/` | Lớp 0 nhận `de-tho.md`, từ chối khi thiếu; bản sao có đủ file đã đưa lên Git |
| Lớp 1 có thể không có phiếu; lớp 2 có thể còn một hãng; lỗi kỹ thuật bị đẩy cho Minh | Nên sửa | Đã sửa | Đúng, đã tái hiện bằng AI giả | Lệnh từ chối ba trường hợp; `quy-trinh/bep-truong.md` D |
| Lỗi cài thay bản sạch làm lệch trọng tâm; truy lỗi lọt quy ngay về lớp | Nên sửa | Đã sửa | Đúng | Lỗi cài thành lượt chấm riêng; `mau/ket-qua.md` ghi bản phát sinh và nguyên nhân |
| Thử hai cách tổ chức chấm trên cùng một luồng để so | Nên sửa | Không sửa | Chưa có việc thật nào để so. Bảng điểm cho số liệu sau 5 việc, lúc đó mới so | — |
| Chỉ lớp 1 điền bảng tiêu chí | Gợi ý | Đã sửa | Bớt chữ thừa ở các phiếu khác | `mau/phieu-cham.md` |
| Lớp 6 và 7 chấm song song | Gợi ý | Đã sửa | Cùng chấm một bản ổn định | Quy trình A, B; lệnh `cham 6` chạy cả hai |
| Chỉ cho nhiều hãng cùng làm khi cần so phương án | Gợi ý | Sửa một phần | Giai đoạn đầu vẫn cần nhiều bản làm để có bảng điểm | `quy-trinh/bep-truong.md` B |
| Con số "khoảng 12 lượt" | Gợi ý | Đã sửa | Tính lại theo 3 lượt mỗi lớp: khoảng 30 | Quy trình B |

Ngoài phiếu, theo góp ý mới của Minh: mỗi lớp 3 lượt (quy trình 5.0). Lượt 1 chỉ có ChatGPT chấm; lượt 2, 3 có thêm Claude để đủ hai hãng.

Lớp bị ảnh hưởng đã chấm lại: chưa, lớp 4 đến 7 chưa chạy.
