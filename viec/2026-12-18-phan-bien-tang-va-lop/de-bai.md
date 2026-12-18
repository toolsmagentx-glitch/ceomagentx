# Đề bài: Thiết kế tầng và lớp của quy trình ra đề và chấm chéo

**Ra đề:** bếp trưởng · **Ngày:** 18/12/2026 · **Loại việc:** tài liệu

## 1. Mục tiêu thật
- **Mục tiêu thật:** MagentX có một cách giao việc cho nhiều AI mà kết quả đủ tốt để dùng thật, trước hết là để làm ra ERP vận hành chất lượng, với Minh chỉ phải duyệt bản cuối.
- **Thành công trông thế nào:** việc thật đầu tiên (phạm vi ERP) đi trọn quy trình bằng lệnh trên máy Minh, và lỗi Minh còn phải chỉ ra không phải lỗi mà một lớp đáng lẽ bắt được.
- **Dùng để:** Minh chốt quy trình. Sau đó bếp trưởng và phụ bếp làm theo cho mọi việc.

## 2. Đầu ra
Các file trong repo, gộp thành một bản để chấm: quy trình, luật ra đề, luật bếp trưởng, ba tiêu chuẩn logic, nhất quán, an toàn, tri thức vận hành, các mẫu, lệnh chạy, `AGENTS.md`.

## 3. Người dùng đầu ra
Bếp trưởng và phụ bếp đọc để làm đúng. Minh (CEO, không chuyên kỹ thuật, nghĩ bằng hình) đọc phần đầu của quy trình để hiểu và duyệt.

## 4. Điều đã biết và chưa biết

| Loại | Nội dung | Nguồn hoặc cách xử lý |
|---|---|---|
| Thực tế | Máy Minh có Claude Code và Codex CLI. Gemini hết lượt tới 21/12/2026 | Trạng thái phụ bếp ngày 18/12/2026 |
| Quyết định đã chốt | Ít nhất 3 lượt chấm và sửa qua lại. Giao diện và văn phong luôn soi, soi kỹ. Mỗi thứ cần soi là một lớp riêng | Minh, 18/12/2026, `de-tho.md` |
| Quyết định đã chốt | Loại việc đầu tiên là vận hành | Minh, 18/12/2026. Minh nói ERP là việc “có thể” làm, nên phạm vi ERP còn chờ Minh duyệt ở việc riêng |
| Giả định | Nhiều hãng chấm chéo, nhiều lượt thì bắt được nhiều lỗi hơn một lượt một hãng | Kiểm bằng lỗi cài và bảng điểm sau 5 việc đầu. Sai thì bớt lớp, bớt lượt sau khi hỏi Minh |

Không có dữ liệu nhạy cảm.

## 5. Khác với lời thô

| Minh nói | Đề làm | Vì sao |
|---|---|---|
| Soi logic, giao diện, văn phong ngôn ngữ, chia nhiều lớp | Thêm các lớp Đề, Đúng đề, Chuyên môn, Nhất quán, An toàn | Ba lớp đầu không bắt được đề hỏi sai, thiếu đầu ra, sai nghiệp vụ, lệch phần đã chốt hay lộ dữ liệu |
| Ít nhất 3 vòng | 3 lượt cho **mỗi lớp**, không phải 3 vòng cho cả việc | Minh nói “3 lần check tầng với nhau” và “phải làm nhiều lớp” |

Cách đặt đề khác đã xét: một vòng chấm gộp mọi thứ, lặp 3 lần. Rẻ hơn khoảng 3 lần, nhưng trái lời Minh muốn mỗi thứ soi riêng.

## 6. Phần phải giữ và giới hạn
- Tên gọi đã dùng với Minh: bếp trưởng, phụ bếp, tầng, lớp, lượt. Hai tiêu chuẩn đã duyệt: `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`.
- Không đưa dữ liệu nhạy cảm vào repo, vì repo công khai.
- Không đụng hệ SuperThinking cũ trên máy Mac, vì dự án làm lại từ đầu.

## 7. Tiêu chí nghiệm thu
- [ ] Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học
- [ ] Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao
- [ ] Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm
- [ ] Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng
- [ ] Logic, giao diện, văn phong không bao giờ được bỏ
- [ ] Mỗi lớp qua ít nhất 3 lượt chấm, giữa các lượt có sửa và kiểm lại lỗi cũ
- [ ] Mỗi lớp có hãng khác Claude chấm; Minh chỉ duyệt bản cuối
- [ ] Không trình được bản cuối khi còn lớp chưa có kết quả cho đúng bản đó
- [ ] Lệnh chạy qua được bài thử `cong-cu/thu-chay-viec.sh`, và đã chạy thật với Claude Code và Codex CLI
- [ ] Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào
- [ ] Quy trình ghi chi phí ước tính cho một việc

**Tiền nghiệm thất bại:** (1) quy trình quá nặng nên không ai chạy: chặn bằng tiêu chí chạy bằng lệnh và tiêu chí chi phí; (2) phiếu báo đạt mà bản cuối vẫn sai: chặn bằng tiêu chí kết quả cho đúng bản đó; (3) đề sai ngay từ đầu: chặn bằng tiêu chí luật ra đề.

## 8. Tiêu chuẩn, tri thức và mẫu
- Tri thức nghề: không có file cho thiết kế quy trình
- Tài liệu gốc: `AGENTS.md`, `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`
- Tiêu chuẩn: `tieu-chuan/ngon-ngu.md` mục C6, `tieu-chuan/ui-ux.md` phần A, B
- Mẫu tốt, mẫu dở: chưa có
