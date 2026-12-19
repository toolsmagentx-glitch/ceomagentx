# Đề bài: Thiết kế tầng và lớp của quy trình ra đề và chấm chéo

**Ra đề:** bếp trưởng · **Ngày:** 18/12/2026 · **Loại việc:** tài liệu

## 1. Mục tiêu thật
- **Mục tiêu thật:** MagentX có một cách giao việc cho nhiều AI mà kết quả đủ tốt để dùng thật, trước hết là để làm ra ERP vận hành chất lượng, với Minh chỉ phải duyệt bản cuối.
- **Thành công trông thế nào:** ở lần trình này, Minh có một bản thử đủ chắc để đem chạy một việc thật. Về sau, việc thật đó đi trọn từ lời thô tới bản trình, và lỗi Minh còn phải chỉ ra không phải lỗi mà một lớp đáng lẽ bắt được.
- **Minh quyết định ở lần trình này:** cho dùng **bản thử** cho đúng một việc kế tiếp, hay trả lại. Chưa phải duyệt để áp dụng cho mọi việc.
- **Việc kế tiếp phải là:** một tài liệu vận hành thật, ví dụ phạm vi ERP. `de-tho.md` của việc đó ghi Minh sẽ dùng tài liệu cho quyết định hay việc nào. Chưa phải phần mềm chạy được, vì lệnh `lam` chưa thu được mã.
- **Hết bản thử khi** đủ bốn điều ở phần H của `quy-trinh/ra-de-va-cham-cheo.md`. Thiếu điều nào thì vẫn là bản thử, và chạy thêm việc nào cũng hỏi Minh. Áp dụng rộng ở mốc đó chỉ gồm việc ra tài liệu vận hành. Phần mềm ERP có mốc thử riêng, ngoài phạm vi việc này.
- Lượt gọi Gemini thật không phải điều kiện: đã có người thay, kiểm khi Gemini có lại lượt.

## 2. Đầu ra
Các file trong repo, gộp thành một bản để chấm:
- Quy trình: `quy-trinh/ra-de-va-cham-cheo.md`, `quy-trinh/ra-de.md`, `quy-trinh/bep-truong.md`, `quy-trinh/bang-diem-ai.md`
- Tiêu chuẩn và tri thức: `tieu-chuan/logic.md`, `tieu-chuan/nhat-quan.md`, `tieu-chuan/an-toan.md`, `tri-thuc/van-hanh.md`
- Mẫu: `mau/ke-hoach.md`, `mau/de-bai.md`, `mau/ban-giao.md`, `mau/phieu-cham.md`, `mau/tong-hop.md`, `mau/ket-qua.md`
- Luật căn bản: `AGENTS.md`

Lệnh chạy (`cong-cu/chay-viec.sh`, `cong-cu/gop-file.sh`) giao kèm nhưng không nằm trong bản chấm. Lệnh nghiệm thu bằng bài thử `cong-cu/thu-chay-viec.sh` và bằng chính các lượt chấm thật của việc này. Soi mã lệnh là một việc riêng, ghi ở `viec-sau.md`, vì soi mã cùng lúc với soi thiết kế thì lỗi mã hiếm gặp lấn hết chỗ của lỗi thiết kế.

**Tài khoản tác vụ nằm trong việc này tới mức:** mỗi phụ bếp (Claude Code, Codex CLI, Gemini CLI) được gọi bằng lệnh, có phân vai theo lớp, có cách thay khi một AI hết lượt. Bằng chứng ở lần này: Claude Code và Codex CLI có lượt gọi thật; Gemini đang hết lượt nên chỉ kiểm cách gọi và cách thay người bằng AI giả, lượt gọi thật làm khi Gemini có lại (sau 21/12/2026). **Không gồm:** mở thêm tài khoản hay gói trả phí, vì cần Minh quyết chi và chưa có số liệu cho thấy thiếu năng lực nào. Việc sau: khi bảng điểm đủ 5 việc, bếp trưởng đề xuất thêm hay bớt tài khoản kèm số liệu.

## 3. Người dùng đầu ra
Bếp trưởng và phụ bếp đọc để làm đúng. Minh (CEO, không chuyên kỹ thuật, nghĩ bằng hình) đọc phần đầu của quy trình để hiểu và duyệt.

## 4. Điều đã biết và chưa biết

| Loại | Nội dung | Nguồn hoặc cách xử lý |
|---|---|---|
| Thực tế | Máy Minh có Claude Code và Codex CLI. Gemini hết lượt tới 21/12/2026 | Trạng thái phụ bếp ngày 18/12/2026 |
| Quyết định đã chốt | Ít nhất 3 lượt chấm và sửa qua lại. Giao diện và văn phong luôn soi, soi kỹ. Mỗi thứ cần soi là một lớp riêng | Minh, 18/12/2026, `de-tho.md` |
| Quyết định đã chốt | ChatGPT (Minh gọi là Mun) phản biện thiết kế này trước khi chốt, qua lại ít nhất 3 lần | Minh, 18/12/2026. Ba lượt thực hiện yêu cầu này là lớp 2 · Logic, vì lớp này phản biện cả thiết kế |
| Lựa chọn thiết kế, Minh chưa chốt | Năm tầng, tám lớp, hãng khác Claude ở mọi lớp được chấm, ba lượt cho mỗi lớp | Lý do ở mục 5. Minh chốt khi duyệt bản cuối |
| Quyết định đã chốt | Đóng lớp khi đủ 3 lượt, ít nhất một hãng chấm “Dùng được”, mọi Chặn đã sửa và hãng nêu lỗi xác nhận. Tối đa 5 lượt, lỗi còn lại ghi rõ để Minh thấy khi duyệt. Áp cho mỗi lớp, theo chữ trên thẻ | Minh chọn trên thẻ, 19/12/2026, nguyên văn ở `de-tho.md` |
| Lựa chọn thiết kế, Minh chưa chốt | Riêng lớp 0 còn lỗi Chặn thì hỏi Minh trước khi giao làm | Đề thiếu dữ kiện mà giao thì phụ bếp phải đoán |
| Quyết định đã chốt | Loại việc đầu tiên là vận hành | Minh, 18/12/2026. Minh nói ERP là việc “có thể” làm, nên phạm vi ERP còn chờ Minh duyệt ở việc riêng |
| Giả định | Nhiều hãng, nhiều lượt đáng với chi phí bỏ ra | Bảng điểm và lỗi cài qua 5 việc đầu cho biết quy trình này bắt và để lọt gì, tốn bao nhiêu lượt. Muốn nói hơn cách khác thì phải chạy hai cách trên cùng một bản có lỗi đã biết |

Không có dữ liệu nhạy cảm.

## 5. Khác với lời thô

| Minh nói | Đề làm | Vì sao |
|---|---|---|
| Soi logic, giao diện, văn phong ngôn ngữ, chia nhiều lớp | Thêm các lớp Đề, Đúng đề, Chuyên môn, Nhất quán, An toàn | Ba lớp đầu không bắt được đề hỏi sai, thiếu đầu ra, sai nghiệp vụ, lệch phần đã chốt hay lộ dữ liệu |
| Ít nhất 3 vòng | 3 lượt cho **mỗi lớp**, không phải 3 vòng cho cả việc | Lựa chọn của bếp trưởng từ lời “3 lần check tầng với nhau” và “phải làm nhiều lớp”. Lượt 1 soi lần đầu, lượt 2 kiểm bản sửa, lượt 3 kiểm lỗi do lần sửa thứ hai sinh ra trước khi đóng. Ba vòng cho cả việc thì lớp chỉ được soi một lần vẫn còn |
| Nhiều AI cùng check | Lớp nào được chấm cũng có hãng khác Claude | Bếp trưởng là Claude. Claude tự chấm bản của Claude dễ bỏ qua cùng một lối nghĩ |
| Chia nhiều lớp, nhiều phase | Năm tầng: Đề, Làm, Nội dung, Hình thức, Duyệt và học | Mỗi tầng bàn giao một thứ khác nhau cho tầng sau: đề đã đóng, các bản làm, bản đúng nội dung, bản đúng hình thức, bài học |

Cách đặt đề khác đã xét: mỗi lượt hai hãng chấm gộp mọi thứ, lặp 3 lần. Tốn khoảng 6 lượt gọi AI để chấm, so với khoảng 28 lượt của tám lớp. Không chọn vì trái lời Minh muốn mỗi thứ soi riêng.

Thứ tự làm: luật ra đề và luật bếp trưởng trước, vì mọi lớp chấm dựa vào đề đúng; rồi các lớp chấm và căn cứ từng lớp; rồi lệnh chạy; cuối cùng là điều kiện hết bản thử. Việc một đầu ra nên không cần `ke-hoach.md`.

## 6. Phần phải giữ và giới hạn
- Tên gọi đã dùng với Minh: bếp trưởng, phụ bếp, tầng, lớp, lượt. Hai tiêu chuẩn đã duyệt: `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`.
- Không đưa dữ liệu nhạy cảm vào repo, vì repo công khai.
- Không đụng hệ SuperThinking cũ trên máy Mac, vì dự án làm lại từ đầu.

## 7. Tiêu chí nghiệm thu
- [ ] Bản gộp có đủ 15 file liệt kê ở mục 2
- [ ] Bếp trưởng có luật riêng: chọn phụ bếp, sửa, khi nào hỏi Minh, cách học
- [ ] Có luật ra đề đi từ lời thô tới mục tiêu thật, nâng đề, hoạch định, và thử đề trước khi giao. Luật dùng được: lấy hồ sơ của chính việc này (`de-tho.md`, đề này) lần được từ lời thô tới mục tiêu thật, các cách đặt đề đã xét, lý do chọn, thứ tự làm, và ít nhất một tiêu chí phân biệt bản dùng được với bản chỉ đủ hình thức
- [ ] Tập trung một loại việc trước: vận hành, có file tri thức nghề làm căn cứ chấm
- [ ] Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng
- [ ] Logic, giao diện, văn phong không bao giờ được bỏ
- [ ] Mỗi lớp được chấm qua ít nhất 3 lượt, tối đa 5 lượt rồi ghi rõ lỗi còn lại (Minh chốt 19/12/2026), giữa các lượt có sửa và kiểm lại lỗi cũ. Chỉ lớp 3 được miễn, khi việc không có file tri thức nghề, và có ghi lý do. Việc này được miễn lớp 3
- [ ] Mỗi lớp được chấm có hãng khác Claude; Minh chỉ duyệt bản cuối
- [ ] Lớp 2 có ít nhất ba phiếu của ChatGPT trên ba bản khác nhau, và `tong-hop.md` ghi xử lý giữa các lượt
- [ ] Lệnh `kiem` từ chối trình khi có một trong ba: lớp chưa đủ 3 lượt, kết quả không thuộc đúng bản cuối, phiếu cuối còn Chặn mà chưa tới hạn hoặc chưa ghi là còn mở; và cho qua khi lớp 3 được miễn đúng cách. Bài thử `cong-cu/thu-chay-viec.sh` gọi thẳng `kiem` cho từng điều kiện, mỗi ca chỉ hỏng đúng một điều, kèm một ca được trình, và một cặp ca khi lớp chạm 5 lượt: thiếu dòng ghi lỗi còn mở thì từ chối, ghi đủ thì cho qua và in lỗi ra. Hai ca đóng trước hạn, mỗi ca thiếu đúng một điều, đều bị từ chối: chưa hãng nào chấm “Dùng được”; hãng từng nêu Chặn chưa xác nhận trên bản đóng. Kết quả chạy bài thử in ra “trượt 0”, lưu ở `ket-qua-bai-thu.txt`, chạy sau lần sửa lệnh cuối: mã ba file lệnh ghi đầu kết quả khớp mã các file đang giao. Tiêu chí này chấm theo các ca thử và kết quả chạy, không soi thêm mã lệnh
- [ ] Thứ tự được lệnh ép: chưa đóng lớp 0 trên đúng đề hiện tại thì không giao làm được, có ca thử. Lớp 0 đã đóng khi còn Chặn thì có hai ca: thiếu lời Minh trên đúng mã đề thì từ chối, có thì cho chạy (ngoại lệ này Minh được đề nghị duyệt cùng bản thử)
- [ ] Bài thử có một ca liền mạch bằng AI giả trên hồ sơ mới: lớp 0, `lam`, các lớp chấm, `lap-cuoi`, tới `kiem` báo đủ điều kiện
- [ ] Mỗi phụ bếp có vai mặc định theo lớp và cách thay khi hết lượt. Bài thử có ca gọi Gemini giả đúng cú pháp `gemini -p`, và ca Gemini hết lượt ở lớp 6, vai mặc định của nó: AI khác bù đúng phiếu thiếu trong cùng lượt, lớp 7 chạy kèm giữ phiếu cũ
- [ ] Phần trước mục A của quy trình cho thấy đủ: ai làm gì, 5 tầng, 8 lớp, lặp mấy lượt, Minh duyệt lúc nào; Minh đang được đề nghị quyết gì; và các giới hạn đã biết: việc này là chấm bù, mã lệnh chưa soi riêng, Gemini mới thử bằng AI giả
- [ ] Quy trình ghi chi phí ước tính cho một việc
- [ ] Quy trình ghi đủ điều kiện hết bản thử: việc thật đi đúng thứ tự, Minh duyệt kết quả, lỗi cài bị lọt đã thử lại và bắt được hết, lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại. Mỗi điều có bằng chứng; riêng thứ tự chứng minh bằng sổ do lệnh tự ghi giờ, để việc chấm bù không qua được như việc chạy đúng từ đầu, và có ghi nguồn của bản gộp đầu tiên. Hồ sơ chống nhầm lẫn, không chống người cố ý làm giả. Có người đối chiếu, và Minh là người quyết định áp dụng rộng, trong phạm vi tài liệu vận hành theo phần H

Hai tiêu chí bếp trưởng kiểm lúc trình, vì chỉ có kết quả khi việc xong:
- [ ] Việc này qua được lệnh `kiem` bằng lượt gọi thật tới Claude Code và Codex CLI, phiếu lưu ở `cham/`
- [ ] Có ít nhất một lượt kiểm người chấm bằng bản có lỗi cài. `loi-cai.md` ghi từng lỗi cài, lớp phụ trách, phiếu, bắt được hay lọt. Để trình bản thử: có lỗi cài bị lọt thì sửa (đổi người, rõ thêm căn cứ) và thử lại; sau lần thử lại mà lớp đó vẫn để lọt lỗi cài mức Chặn thì chưa được trình

Chuyển tiếp sang luật 5 lượt: việc này bắt đầu trước khi Minh đổi luật, nên lớp 0, 1, 2 đã quá 5 lượt. Phiếu cũ giữ nguyên làm bằng chứng. Từ nay mỗi lớp trong ba lớp này chỉ chạy thêm **một lượt xác nhận** sau lần sửa cuối, nghiệm thu bằng phiếu của lượt đó; còn Chặn thì ghi là còn mở. Lớp 4 tới 7 theo luật mới từ lượt 1.

Giới hạn của bằng chứng: bản thiết kế có trước khi lớp 0 chạy, nên việc này không chứng minh được một việc đi đúng thứ tự từ đầu bằng AI thật. Vì vậy Minh chỉ duyệt bản thử, theo mục 1.

**Tiền nghiệm thất bại:** (1) quy trình quá nặng nên không ai chạy: chặn bằng tiêu chí chạy bằng lệnh và tiêu chí chi phí; (2) phiếu báo đạt mà bản cuối vẫn sai: lệnh `kiem` chỉ chặn bản chưa được chấm đủ, còn người chấm bỏ lọt thì đo bằng lỗi cài và bằng lỗi Minh chỉ ra, ghi nguyên nhân trong `ket-qua.md`; (3) đề sai ngay từ đầu: chặn bằng tiêu chí luật ra đề.

## 8. Tiêu chuẩn, tri thức và mẫu
- Tri thức nghề: không có file cho thiết kế quy trình
- Tài liệu gốc: `AGENTS.md`, `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`
- Tiêu chuẩn: `tieu-chuan/ngon-ngu.md` mục C6, `tieu-chuan/ui-ux.md` phần A, B
- Mẫu tốt, mẫu dở: chưa có
