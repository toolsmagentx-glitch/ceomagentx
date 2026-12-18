# Đề bài: Thiết kế tầng và lớp của quy trình ra đề và chấm chéo

**Ra đề:** bếp trưởng · **Ngày:** 18/12/2026 · **Loại việc:** tài liệu

## 1. Mục tiêu thật
- **Mục tiêu thật:** MagentX có một cách giao việc cho nhiều AI mà kết quả đủ tốt để dùng thật, trước hết là để làm ra ERP vận hành chất lượng, với Minh chỉ phải duyệt bản cuối.
- **Thành công trông thế nào:** một việc đi trọn từ lời thô của Minh tới bản đủ điều kiện trình, bằng lệnh trên máy Minh, và lỗi Minh còn phải chỉ ra không phải lỗi mà một lớp đáng lẽ bắt được.
- **Chưa chứng minh được trong việc này:** quy trình bắt lỗi tốt hơn cách đơn giản hơn. Đó là điều theo dõi qua 5 việc đầu, không phải điều kiện nghiệm thu ở đây.
- **Dùng để:** Minh chốt quy trình. Sau đó bếp trưởng và phụ bếp làm theo cho mọi việc.

## 2. Đầu ra
Các file trong repo, gộp thành một bản để chấm: quy trình, luật ra đề, luật bếp trưởng, ba tiêu chuẩn logic, nhất quán, an toàn, tri thức vận hành, các mẫu, lệnh chạy, `AGENTS.md`.

**Tài khoản tác vụ nằm trong việc này tới mức:** mỗi phụ bếp (Claude Code, Codex CLI, Gemini CLI) được gọi bằng lệnh, có phân vai theo lớp, có cách thay khi một AI hết lượt. **Không gồm:** mở thêm tài khoản hay gói trả phí, vì cần Minh quyết chi và chưa có số liệu cho thấy thiếu năng lực nào. Việc sau: khi bảng điểm đủ 5 việc, bếp trưởng đề xuất thêm hay bớt tài khoản kèm số liệu.

## 3. Người dùng đầu ra
Bếp trưởng và phụ bếp đọc để làm đúng. Minh (CEO, không chuyên kỹ thuật, nghĩ bằng hình) đọc phần đầu của quy trình để hiểu và duyệt.

## 4. Điều đã biết và chưa biết

| Loại | Nội dung | Nguồn hoặc cách xử lý |
|---|---|---|
| Thực tế | Máy Minh có Claude Code và Codex CLI. Gemini hết lượt tới 21/12/2026 | Trạng thái phụ bếp ngày 18/12/2026 |
| Quyết định đã chốt | Ít nhất 3 lượt chấm và sửa qua lại. Giao diện và văn phong luôn soi, soi kỹ. Mỗi thứ cần soi là một lớp riêng | Minh, 18/12/2026, `de-tho.md` |
| Quyết định đã chốt | ChatGPT (Minh gọi là Mun) phản biện thiết kế này trước khi chốt, qua lại ít nhất 3 lần | Minh, 18/12/2026. Ba lượt thực hiện yêu cầu này là lớp 2 · Logic, vì lớp này phản biện cả thiết kế |
| Lựa chọn thiết kế, Minh chưa chốt | Năm tầng, tám lớp, hãng khác Claude ở mọi lớp được chấm, ba lượt cho mỗi lớp | Lý do ở mục 5. Minh chốt khi duyệt bản cuối |
| Quyết định đã chốt | Loại việc đầu tiên là vận hành | Minh, 18/12/2026. Minh nói ERP là việc “có thể” làm, nên phạm vi ERP còn chờ Minh duyệt ở việc riêng |
| Giả định | Nhiều hãng, nhiều lượt đáng với chi phí bỏ ra | Bảng điểm và lỗi cài qua 5 việc đầu cho biết quy trình này bắt và để lọt gì, tốn bao nhiêu lượt. Muốn nói hơn cách khác thì phải chạy hai cách trên cùng một bản có lỗi đã biết |

Không có dữ liệu nhạy cảm.

## 5. Khác với lời thô

| Minh nói | Đề làm | Vì sao |
|---|---|---|
| Soi logic, giao diện, văn phong ngôn ngữ, chia nhiều lớp | Thêm các lớp Đề, Đúng đề, Chuyên môn, Nhất quán, An toàn | Ba lớp đầu không bắt được đề hỏi sai, thiếu đầu ra, sai nghiệp vụ, lệch phần đã chốt hay lộ dữ liệu |
| Ít nhất 3 vòng | 3 lượt cho **mỗi lớp**, không phải 3 vòng cho cả việc | Minh nói “3 lần check tầng với nhau” và “phải làm nhiều lớp” |
| Nhiều AI cùng check | Lớp nào được chấm cũng có hãng khác Claude | Bếp trưởng là Claude. Claude tự chấm bản của Claude dễ bỏ qua cùng một lối nghĩ |
| Chia nhiều lớp, nhiều phase | Năm tầng: Đề, Làm, Nội dung, Hình thức, Duyệt và học | Mỗi tầng bàn giao một thứ khác nhau cho tầng sau: đề đã đóng, các bản làm, bản đúng nội dung, bản đúng hình thức, bài học |

Cách đặt đề khác đã xét: mỗi lượt hai hãng chấm gộp mọi thứ, lặp 3 lần. Tốn khoảng 6 lượt gọi AI để chấm, so với khoảng 28 lượt của tám lớp. Không chọn vì trái lời Minh muốn mỗi thứ soi riêng.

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
- [ ] Mỗi lớp được chấm qua ít nhất 3 lượt, giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3
- [ ] Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối
- [ ] Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` có ca cho từng điều kiện và một ca được trình, và đều đạt
- [ ] Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử
- [ ] Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt
- [ ] Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào
- [ ] Quy trình ghi chi phí ước tính cho một việc

Hai tiêu chí bếp trưởng kiểm lúc trình, vì chỉ có kết quả khi việc xong:
- [ ] Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/`
- [ ] Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài: ghi số lỗi cài, số bắt được

Giới hạn của bằng chứng: bản thiết kế có trước khi lớp 0 chạy, nên việc này không chứng minh được một việc đi đúng thứ tự từ đầu bằng AI thật. Việc kế tiếp, sau khi Minh chốt, là ca đó. Tới lúc ấy quy trình ghi trạng thái **bản thử**.

**Tiền nghiệm thất bại:** (1) quy trình quá nặng nên không ai chạy: chặn bằng tiêu chí chạy bằng lệnh và tiêu chí chi phí; (2) phiếu báo đạt mà bản cuối vẫn sai: chặn bằng tiêu chí lệnh `kiem`; (3) đề sai ngay từ đầu: chặn bằng tiêu chí luật ra đề.

## 8. Tiêu chuẩn, tri thức và mẫu
- Tri thức nghề: không có file cho thiết kế quy trình
- Tài liệu gốc: `AGENTS.md`, `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`
- Tiêu chuẩn: `tieu-chuan/ngon-ngu.md` mục C6, `tieu-chuan/ui-ux.md` phần A, B
- Mẫu tốt, mẫu dở: chưa có
