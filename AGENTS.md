# Luật căn bản · MagentX

**Cập nhật gần nhất: 19/12/2026**

Mọi AI làm việc trong repo này đọc file này trước khi bắt đầu: Claude Code, Codex CLI (ChatGPT), Gemini CLI, hay bất kỳ công cụ nào khác. `CLAUDE.md` và `GEMINI.md` chỉ trỏ về đây. Sửa luật thì sửa ở file này.

## 1. Làm ra bất cứ thứ gì người khác sẽ nhìn
Màn app, trang web, landing, tài liệu, báo cáo, slide, bảng, biểu đồ, sơ đồ, email:
- **Trước khi làm:** đọc `tieu-chuan/ui-ux.md`. Đọc phần A, chọn đúng một mục ở phần C, xem bảng góp ý ở phần D.
- **Trước khi giao:** kiểm theo phần B trên bản thật. Chưa xem được hiển thị thì nói rõ, không tự nhận đã xem.
- **Khi Minh góp ý:** làm theo phần D. Sửa sản phẩm, ghi lời Minh vào bảng góp ý, sửa quy tắc liên quan, tăng phiên bản, đổi ngày "Cập nhật gần nhất", thêm dòng Nhật ký có ngày.

## 2. Viết bất cứ chữ nào
Câu trả lời, tài liệu, tin nhắn, chữ trên giao diện, đề bài giao cho AI khác: theo `tieu-chuan/ngon-ngu.md`. Luôn dùng phần A và B, chọn một mục ở C, xem bảng góp ý ở D. Khi Minh góp ý về câu chữ, làm theo phần D của file đó.

## 3. Đặt tên
- Tên nói đúng nội dung, đọc là hiểu: `tieu-chuan/ui-ux.md`, không `doc1.md`, `final-v2-moi.md`.
- Thư mục và file: tiếng Việt không dấu, chữ thường, nối bằng gạch ngang.
- Một thứ một tên ở mọi nơi. Không gắn "final", "moi", "v2" vào tên file; phiên bản và ngày ghi trong file.

## 4. Bảo mật
Repo này **công khai**. Không đưa vào: mật khẩu, khoá API, token, dữ liệu khách hàng, lương, số liệu tài chính nội bộ. Cần dùng thì đặt ở biến môi trường hoặc file nằm trong `.gitignore`. Nội dung nội bộ chưa từng công khai (SOP, quy trình, tài liệu), kể cả đoạn mới thêm vào file đã công khai, đề mẫu và hồ sơ trong `viec/`, thì Minh duyệt đúng bản sẽ đăng rồi mới commit (`quy-trinh/ra-de-va-cham-cheo.md` phần A). Thiết kế ERP nội bộ (đặc tả, phân quyền, bản bấm thử) để ở repo riêng tư `magentx-erp`, không chép vào đây.

## 5. Cách làm việc
- Viết bằng tiếng Việt. Giờ Việt Nam, tiền VND.
- Đưa bản chốt, không đưa danh sách câu hỏi. Chỉ hỏi điều chỉ Minh trả lời được.
- Chỉ làm trong repo này. Không đọc hay sửa thư mục bên ngoài trừ khi Minh yêu cầu đích danh.
- Việc giao qua nhiều AI (ra đề, làm, chấm chéo): theo `quy-trinh/ra-de-va-cham-cheo.md`.

## 6. Bản đồ repo
| Đường dẫn | Là gì |
|---|---|
| `AGENTS.md` | Luật căn bản (file này) |
| `CLAUDE.md`, `GEMINI.md` | Trỏ về `AGENTS.md` cho Claude Code và Gemini CLI |
| `tieu-chuan/ui-ux.md` | Tiêu chuẩn UI/UX: bố cục, màu, bảng, biểu đồ, sơ đồ |
| `tieu-chuan/logic.md` | Tiêu chuẩn logic: tám câu kiểm lập luận, căn cứ chấm lớp Logic |
| `tieu-chuan/nhat-quan.md` | Tiêu chuẩn nhất quán: tên gọi, quyết định đã chốt, căn cứ chấm lớp Nhất quán |
| `tieu-chuan/an-toan.md` | Tiêu chuẩn an toàn: dữ liệu, quyền, bước khó đảo ngược, căn cứ chấm lớp An toàn |
| `tieu-chuan/ngon-ngu.md` | Tiêu chuẩn ngôn ngữ: câu chữ, văn phong, chữ trên giao diện, đề bài cho AI |
| `quy-trinh/ra-de-va-cham-cheo.md` | Quy trình bếp trưởng ra đề, phụ bếp làm, 5 tầng, 8 lớp chấm, mỗi lớp 3 đến 5 lượt, Minh duyệt cuối |
| `quy-trinh/ra-de.md` | Luật ra đề: tám bước từ lời thô tới mục tiêu thật, nâng đề, hoạch định, tiêu chí đạt |
| `quy-trinh/bep-truong.md` | Luật bếp trưởng: tự phản biện, chọn phụ bếp, sửa sau mỗi lớp, khi nào hỏi Minh |
| `quy-trinh/bang-diem-ai.md` | Kết quả từng AI qua mỗi việc, căn cứ để đổi phân vai |
| `tri-thuc/van-hanh.md` | Tri thức nghề vận hành: bản đồ Hệ điều hành, chuẩn chấm lớp Chuyên môn cho ERP |
| `mau/` | Mẫu kế hoạch, đề bài, hồ sơ bàn giao phần mềm, phiếu chấm, tổng hợp sau mỗi lượt, kết quả duyệt. `mau/de-mau/` chứa đề mẫu theo loại việc, tạo khi có đề mẫu đầu tiên |
| `cong-cu/chay-viec.sh` | Lệnh chạy bước làm, từng lớp, từng lượt chấm, và kiểm bản cuối trước khi trình |
| `cong-cu/thu-chay-viec.sh` | Thử lệnh trên bằng AI giả, chạy lại mỗi khi sửa lệnh |
| `cong-cu/gop-file.sh` | Gộp nhiều file thành một bản để chấm, khi đầu ra là chính các file trong repo |
| `erp/` | **Không nằm trong repo này.** Bản sao của repo riêng tư `toolsmagentx-glitch/magentx-erp`, lấy về bằng `git clone https://github.com/toolsmagentx-glitch/magentx-erp.git erp`. `cong-cu/chay-viec.sh` tự đưa file trong đó cho người chấm |
| `erp/ban-bam-thu/index.html` | Bản bấm thử ERP 118 màn, mở `index.html#<mã màn>`, dữ liệu mẫu |
| `erp/dac-ta/` | Đặc tả nghiệp vụ ERP: quy trình 3 phòng, luồng xuyên phòng, chức năng, phân quyền, trang mở đầu, kế hoạch 10 đợt |
| `erp/bo-luat-erp.md` | Bộ luật riêng của ERP: luật gốc, luật chữ, từ cấm, luật bố cục, khuôn màn, luật quyền |
| `erp/do-man/` | Số đo máy của 118 màn ở khổ 1440 × 1000, chữ từng màn, ảnh thu nhỏ. Tạo bởi `cong-cu/erp-do-man.js` |
| `cong-cu/erp-do-man.js` | Đo lại toàn bộ màn ERP: `node cong-cu/erp-do-man.js erp/ban-bam-thu/index.html erp/do-man` |
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
