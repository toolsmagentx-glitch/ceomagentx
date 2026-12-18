# Đề bài: Thiết kế tầng và lớp của quy trình ra đề và chấm chéo

**Ra đề:** bếp trưởng · **Ngày:** 18/12/2026 · **Loại việc:** tài liệu quy trình

## 1. Mục tiêu và lý do
Một quy trình để bếp trưởng (Claude) điều phối phụ bếp của nhiều hãng (Claude, ChatGPT, Gemini) làm ra sản phẩm chất lượng cao nhất, trước hết là ERP cho mảng vận hành của MagentX. Minh chỉ duyệt bản cuối. Quy trình này là nền của mọi việc sau, nên một lỗ hổng ở đây lặp lại ở mọi việc.

## 2. Đầu ra
Các file trong repo, gộp trong bản chấm: quy trình, luật bếp trưởng, ba tiêu chuẩn logic, nhất quán, an toàn, tri thức vận hành, các mẫu, lệnh chạy, `AGENTS.md`.

## 3. Người dùng đầu ra
Bếp trưởng và phụ bếp đọc để làm đúng. Minh (CEO, không chuyên kỹ thuật, nghĩ bằng hình) đọc để hiểu và duyệt.

## 4. Dữ liệu được dùng
Lời gốc của Minh ở `de-tho.md`. Không có dữ liệu nhạy cảm.

## 5. Phần phải giữ
Tên gọi Minh đã dùng: bếp trưởng, phụ bếp, tầng, lớp, lượt. Hai tiêu chuẩn đã duyệt: `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`.

## 6. Giới hạn
- Không đưa dữ liệu nhạy cảm vào repo, vì repo công khai.
- Không đụng hệ SuperThinking cũ trên máy Mac, vì dự án làm lại từ đầu.

## 7. Tiêu chí nghiệm thu
- [ ] Bếp trưởng có luật riêng: ra đề, chọn phụ bếp, sửa, khi nào hỏi Minh, cách học
- [ ] Tập trung một loại việc trước: vận hành, đích là ERP
- [ ] Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng
- [ ] Logic, giao diện, văn phong luôn được soi và soi kỹ
- [ ] Mỗi lớp qua ít nhất 3 lượt chấm và sửa qua lại, không chỉ một lần phản biện
- [ ] Nhiều hãng kiểm chéo; Minh chỉ duyệt bản cuối
- [ ] Bản Minh duyệt chắc chắn đã qua đủ các lớp trên đúng bản đó
- [ ] Chạy được thật bằng lệnh trên máy Minh
- [ ] Minh đọc phần đầu quy trình là hình dung được toàn bộ

## 8. Tiêu chuẩn và tri thức áp dụng
- Căn cứ từng lớp theo phần B của `quy-trinh/ra-de-va-cham-cheo.md`
