# Đề bài: Mục tiêu và phạm vi ERP MagentX

**Ra đề:** bếp trưởng · **Ngày:** 18/12/2026 · **Loại việc:** tài liệu

## 1. Mục tiêu và lý do
Viết phần 1 của tài liệu gốc ERP: ERP này giải quyết việc gì cho MagentX, gồm và không gồm những gì, chia làm mấy phase. Mọi phần sau (kiến trúc, dữ liệu, phân quyền, module, màn hình) đều đọc phần này trước, nên phạm vi sai ở đây sẽ kéo sai cả hệ thống.

## 2. Đầu ra
Một file Markdown, dự kiến đặt ở `tai-lieu-goc/erp/01-muc-tieu-va-pham-vi.md`. Gồm: mục tiêu đo được, người dùng chính, danh sách module chia theo phase, phần không làm, và danh sách giả định cần Minh xác nhận.

## 3. Người dùng đầu ra
Minh (CEO, không chuyên kỹ thuật, nghĩ bằng hình, đọc bảng và sơ đồ nhanh hơn văn xuôi) duyệt. Sau đó các AI viết những phần tiếp theo của tài liệu ERP dùng làm nguồn sự thật.

## 4. Dữ liệu được dùng
- Đã biết: MagentX có hai mảng là **Studio** (sản xuất sáng tạo bằng AI) và **Academy** (đào tạo), hướng tới một nền tảng sáng tạo bằng AI. ERP được làm qua quy trình nhiều AI, chuẩn hoá từ đầu ở mọi tầng: backend, cơ sở dữ liệu, phân quyền, module, giao diện từng màn hình. Lời gốc ở `de-tho.md`.
- Bản đồ tầng Hệ điều hành và chuẩn chuyên môn: `tri-thuc/van-hanh.md`. ERP là nơi ba nhóm việc (mục tiêu và đo lường, nhịp điều hành, quy trình và kiểm soát) chạy trên cùng một dữ liệu. Minh đã có tài liệu riêng cho KPI, họp định kỳ, SOP, app quản lý việc, CRM, phần mềm nhân sự và ERP, chưa đưa vào repo.
- Chưa biết, phải ghi là giả định: quy mô nhân sự, số học viên, số khách Studio, công cụ đang dùng, quy trình hiện tại, ưu tiên của Minh.

## 5. Phần phải giữ
Tên **Studio**, **Academy**, **MagentX**, **ERP** như trên. Thuật ngữ đặt một lần và dùng nhất quán trong cả file.

## 6. Giới hạn
- Không đưa con số tài chính, lương, dữ liệu khách thật, vì repo công khai.
- Không chọn công nghệ, cơ sở dữ liệu hay nhà cung cấp, vì đó là việc của phần kiến trúc.
- Không bịa con số hay quy trình nội bộ. Điều chưa biết ghi thành giả định có đánh số, để Minh trả lời từng dòng.

## 7. Tiêu chí nghiệm thu
- [ ] Mở đầu bằng 1 đến 3 câu nói ERP giải quyết việc gì, trước mọi bảng
- [ ] Mỗi mục tiêu có cách đo hoặc dấu hiệu quan sát được
- [ ] Module được nhóm theo Studio, Academy và phần dùng chung, mỗi module ghi phase
- [ ] Mỗi mục của bản đồ Hệ điều hành trong `tri-thuc/van-hanh.md` được ghi rõ: ERP lo, phần mềm khác lo, hay chưa làm
- [ ] Phase 1 đủ nhỏ để dùng được thật, ghi rõ lý do chọn
- [ ] Có mục "Không làm" với lý do
- [ ] Mọi giả định đánh số, mỗi giả định viết thành câu Minh trả lời được bằng đúng hoặc sai, hoặc một con số
- [ ] Không có dữ liệu nhạy cảm

## 8. Tiêu chuẩn và tri thức áp dụng
- `tri-thuc/van-hanh.md`: phần A và B
- `tieu-chuan/logic.md`
- `tieu-chuan/ngon-ngu.md`: phần A, B và mục C2
- `tieu-chuan/ui-ux.md`: phần A, B và mục C2, C5
