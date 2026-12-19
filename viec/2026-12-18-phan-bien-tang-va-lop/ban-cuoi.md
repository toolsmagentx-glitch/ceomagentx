<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->

===== FILE: quy-trinh/ra-de-va-cham-cheo.md =====

# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 5.33 · Cập nhật gần nhất: 19/12/2026 · Trạng thái: bản thử, theo phần H**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua **5 tầng** theo thứ tự, và bị soi bởi **8 lớp chấm**, mỗi lớp một câu hỏi, một căn cứ, một phiếu chấm riêng. **Mỗi lớp được chấm thường có từ 3 đến 5 lượt**, và chỉ đóng trên đúng bản vừa được chấm; lớp 3 có thể được miễn (phần B). Bếp trưởng (Claude) ra đề và sửa, phụ bếp của nhiều hãng làm và chấm, Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một lần chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

**Đang là bản thử.** Lần trình này Minh quyết một trong hai: cho thử quy trình với đúng một tài liệu vận hành kế tiếp, hoặc trả lại. Một việc dự trù 40 đến 50 lượt gọi AI. Nếu lớp nào cũng dùng đủ 5 lượt và chấm lại hai lần thì ước tính 65 đến 75, chưa tính đối chiếu và thay người. Chạy thêm việc nào cũng hỏi Minh. Điều kiện hết bản thử ở phần H. Giới hạn đã biết:

- Chưa việc nào đi đúng thứ tự từ đầu bằng AI thật; chính quy trình này được chấm bù.
- Mã lệnh chạy chưa được soi riêng (phần F), và chưa dùng được cho việc viết phần mềm (phần B).
- Gemini mới được thử bằng AI giả.
- Mỗi lớp dừng ở 5 lượt, trừ hồ sơ chuyển tiếp (luật C5), nên có thể còn lỗi; lỗi đã biết được ghi rõ khi trình. Tình huống chưa có luật thì theo luật C8.

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`. Cách ra đề ở tầng 1: `quy-trinh/ra-de.md`.

```mermaid
flowchart TB
  T1["<b>Tầng 1 · Đề</b><br/>Đề thô của Minh<br/>Phạm vi gửi, cổng dữ liệu<br/>Bếp trưởng ra đề<br/>Lớp 0 · Đề"]
  T2["<b>Tầng 2 · Làm</b><br/>Các phụ bếp làm riêng<br/>Giấu tên người làm"]
  T3["<b>Tầng 3 · Nội dung</b><br/>Lớp 1 · Đúng đề<br/>Lớp 2 · Logic<br/>Lớp 3 · Chuyên môn<br/>Lớp 4 · Nhất quán<br/>Lớp 5 · An toàn"]
  T4["<b>Tầng 4 · Hình thức</b><br/>Chấm trên bản hiển thị thật<br/>Lớp 6 · Giao diện<br/>Lớp 7 · Văn phong"]
  T5["<b>Tầng 5 · Duyệt và học</b><br/>Minh duyệt<br/>Tìm nguyên nhân lỗi lọt"]
  T1 --> T2 --> T3 --> T4 --> T5
```

Trong mỗi lớp:

```mermaid
flowchart TB
  L1["<b>Lượt 1</b><br/>soi mới"] -->|sửa| L2["<b>Lượt 2</b><br/>kiểm lỗi cũ, soi tiếp"]
  L2 -->|sửa| L3["<b>Lượt 3</b><br/>như lượt 2"]
  L3 --> Q{"Đủ điều kiện<br/>của luật C3?"}
  Q -->|đủ| D["Ghi dòng đóng<br/>đúng mã, <b>đóng lớp</b>"]
  Q -->|chưa, còn lượt| L4["<b>Lượt 4, 5</b>"]
  L4 --> Q
  Q -->|chưa, hết lượt| G["Ghi điều còn mở<br/>cho Minh thấy"] --> D
```

Điều kiện của luật C3: đủ 3 lượt; lượt cuối hết Chặn và hãng từng nêu Chặn đã xác nhận trên đúng bản đó; ít nhất một hãng chấm “Dùng được”. Bản đóng lớp luôn là bản vừa được chấm. Trước khi mở lớp sau, bếp trưởng xử lý các lớp trước bị ảnh hưởng (luật C2). Lớp 6 và 7 chấm song song.

## A. Năm tầng

*Trên điện thoại, kéo ngang bảng để xem đủ cột. Thư mục việc là `viec/<ngày>-<tên-việc>/`.*

| Tầng | Làm gì | Ai | Đầu ra trong thư mục việc |
|---|---|---|---|
| **1 · Đề** | Qua cổng dữ liệu, ra đề theo tám bước của `quy-trinh/ra-de.md`, cho một hãng khác phản biện đề (lớp 0), sửa đề | Bếp trưởng, phụ bếp | `de-tho.md` lời gốc của Minh, `de-bai.md`, `ke-hoach.md` khi việc lớn |
| **2 · Làm** | Phụ bếp được chọn theo `quy-trinh/bep-truong.md` phần B làm cùng một đề, không thấy bản của nhau | Phụ bếp | `ban-lam/ban-a.md`, `ban-b.md`… ; `danh-tinh.txt` |
| **3 · Nội dung** | Lớp 1 đến 5, mỗi lớp ít nhất 3 lượt. Nhiều bản làm thì lượt 1 của lớp 1 chấm chéo rồi bếp trưởng gộp thành một; một bản làm thì chép thành bản gộp trước lượt 1 (phần B) | Phụ bếp chấm, bếp trưởng sửa | `cham/lop-<số>/luot-<số>-…`, `ban-gop-1.md` … `ban-gop-5.md`, `tong-hop.md` theo `mau/tong-hop.md` |
| **4 · Hình thức** | Lớp 6 và 7 chấm song song, mỗi lớp ít nhất 3 lượt, trên bản hiển thị thật | Phụ bếp chấm, bếp trưởng sửa | `ban-cuoi.md`, chép từ bản Nội dung đã đóng bằng lệnh `lap-cuoi`; rồi `anh/` ảnh chụp từ bản này |
| **5 · Duyệt và học** | Chạy `kiem` để biết bản cuối đủ điều kiện trình chưa và lấy danh sách điều còn mở, rồi trình Minh quyết. Lỗi Minh thấy được tìm nguyên nhân trước, rồi sửa đúng chỗ gây ra | Minh, bếp trưởng | `ket-qua.md` theo `mau/ket-qua.md`, bảng điểm |

**Phạm vi gửi.** Gửi tài liệu cho một hãng AI là gửi ra ngoài, không thu hồi được. Thứ Minh tự đưa cho bếp trưởng (Claude) thì Claude đã nhận, nên Minh che phần nhạy cảm trước khi đưa; các hãng khác thì chưa. Trước lần gọi đầu tiên, Minh cho phép theo từng cặp: hãng nào được nhận nhóm tài liệu nào, gồm cả hãng dự phòng. Bếp trưởng ghi mỗi hãng một dòng vào `tong-hop.md`: `- Phạm vi gửi · hãng: <claude, codex hay gemini> · <nhóm tài liệu> · <lời Minh cho đúng cặp này>`. Lời Minh chỉ nói về vai trò hay số lượt thì chưa phải lời cho phép gửi; chưa rõ thì dừng và hỏi.
- Nội dung **đã công khai đúng từng chữ** (trùng với bản đã đẩy lên repo công khai) thì hãng nào cũng được nhận, ghi “đã công khai, commit <mã>” thay cho lời Minh. File đã công khai mà đang sửa thêm thì phần mới chưa công khai, phải xét như nội dung nội bộ.
- Trước mỗi lần gửi, kể cả khi bù phiếu, bếp trưởng so bộ file của lượt với các dòng này. Lệnh từ chối hãng không có dòng, và ghi vào sổ chạy commit của repo lúc gửi, kèm chữ “đang sửa” hay “chưa đẩy” nếu có; việc so nội dung là của bếp trưởng.

**Đưa lên repo công khai** cũng là gửi ra ngoài, ai cũng chép được trước khi kịp gỡ. Áp cho SOP, tài liệu gốc, đề, đề mẫu và cả hồ sơ trong `viec/`. Xét theo nội dung, không theo file: thêm một đoạn nội bộ vào file đã công khai thì đoạn đó vẫn phải duyệt. Có nội dung nội bộ chưa từng công khai thì Minh duyệt đúng bản sẽ đăng rồi mới commit và push; ghi `- Minh cho công khai · <file> · mã <8 ký tự> · <lời Minh>` vào `tong-hop.md`. Chưa được duyệt thì để ngoài repo và chỉ dùng bản trích đã duyệt. *Che tên khách chưa đủ, vì bản thân quy trình nội bộ cũng là thông tin.*

**Cổng dữ liệu**, trước lần gọi AI đầu tiên: bếp trưởng kiểm đề thô, dữ liệu và tệp đính kèm theo `tieu-chuan/an-toan.md` phần A. Dữ liệu thật nhạy cảm thay bằng dữ liệu giả hoặc đã che. Trong `de-tho.md`, chỗ che ghi `[đã che: loại dữ liệu]`, phần còn lại giữ nguyên văn; bản chưa che không nằm trong repo. Thứ phát sinh sau đó và cũng được gửi cho AI (`tong-hop.md`, phiếu chấm, ảnh trong `anh/`) qua cùng cổng này trước mỗi lượt. *Vì lớp 5 kiểm sản phẩm, còn dữ liệu đã gửi cho AI thì không lấy lại được.*

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau lớp 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Tám lớp chấm

Mỗi lớp chỉ soi thứ của lớp đó. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. **Mọi lớp luôn chạy**, kể cả việc nhỏ, trừ một trường hợp: lớp 3 được bỏ khi việc không thuộc nghề nào có file tri thức. Khi đó bếp trưởng ghi dòng `- Lớp 3 · không áp dụng · <lý do>` vào `tong-hop.md`, và Minh thấy dòng này khi duyệt. Việc chỉ có một bản làm thì chép bản đó thành `ban-gop-1.md`, lớp 1 chấm bản này theo tiêu chí nghiệm thu. Bản có sẵn từ trước, không qua bước `lam`, thì ghi dòng `- Lớp 1 · chấm bù · <nguồn>` vào `tong-hop.md`; việc đó không được tính là chạy đúng thứ tự (phần H), và sổ chạy ghi “chấm bù”. Dòng này thay cho dòng “gộp từ” nêu dưới; mã bản gộp đầu tiên vẫn ghi. Lập `ban-gop-1.md` từ một hay nhiều bản làm đều ghi nguồn vào `tong-hop.md` theo `mau/tong-hop.md`: mỗi bản làm được dùng một dòng `- Lớp 1 · gộp từ · <ban-a> · mã <mã bản làm trong sổ của lần làm hiện tại> · <lấy phần nào>`, một dòng cho phần bếp trưởng tự thêm khi gộp nếu có, và một dòng mã của bản gộp đầu tiên. Chép nguyên một bản thì hai mã phải trùng nhau. Lệnh từ chối lớp 1 khi bản gộp không rõ nguồn. Tiêu chí nào cần phiếu hay hồ sơ nằm trong thư mục việc để kiểm thì liệt kê các file đó ở `bang-chung.txt`, file trong repo ghi `repo:<đường dẫn>`, lệnh gửi kèm cho lớp 1.

*Trên điện thoại, kéo ngang bảng để xem đủ cột.*

| Lớp | Ai chấm mặc định | Câu hỏi | Căn cứ chấm | Lỗi Chặn điển hình |
|---|---|---|---|---|
| **0 · Đề** | ChatGPT | Đề có đúng việc Minh cần, đủ để làm mà không phải đoán không? | `de-tho.md` (lời gốc của Minh), `quy-trinh/ra-de.md`, nhất là năm câu ở phần B, `mau/de-bai.md` | Đề hỏi sai việc, thiếu dữ kiện quyết định, tiêu chí nghiệm thu không kiểm được |
| **1 · Đúng đề** | Nhiều bản làm: lượt 1 Claude và ChatGPT chấm chéo, từ lượt 2 ChatGPT chấm `ban-gop-1.md`. Một bản làm: Claude và ChatGPT chấm `ban-gop-1.md` từ lượt 1 | Bản làm có đúng đề và đủ đầu ra không? | Mục 7 của `de-bai.md` | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định |
| **2 · Logic** | Claude và ChatGPT. Luôn ít nhất hai hãng | Lập luận có đứng vững trước người phản biện giỏi nhất không? | `tieu-chuan/logic.md` | Kết luận không căn cứ, tự mâu thuẫn, thứ tự sai phụ thuộc |
| **3 · Chuyên môn** | ChatGPT | Chuyên gia của nghề này có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` | Trái chuẩn nghề, bỏ sót phần nghề nào cũng cần |
| **4 · Nhất quán** | ChatGPT | Có khớp tên gọi, số liệu, quyết định đã chốt của cả hệ thống không? | `tieu-chuan/nhat-quan.md`, tài liệu gốc ghi ở mục 8 của đề | Đi ngược quyết định đã chốt mà không nói, một thứ hai tên |
| **5 · An toàn** | ChatGPT | Có lộ dữ liệu, sai quyền, hay bước không đảo ngược được không? | `tieu-chuan/an-toan.md` | Lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt |
| **6 · Giao diện** | Gemini. Khi Gemini hết lượt: Claude và ChatGPT | Nhìn bản thật, mắt có đi đúng chỗ quan trọng không? | `tieu-chuan/ui-ux.md`, ảnh trong `anh/` | Kết luận chìm, sai hình thức trình bày, lỗi hiển thị |
| **7 · Văn phong** | ChatGPT | Đọc có nắm ngay, đúng nghĩa, đúng giọng không? | `tieu-chuan/ngon-ngu.md` | Sai nghĩa, câu mơ hồ ở chỗ cần quyết định |

**Vì sao thứ tự này.** Đề sai thì mọi lớp sau chấm đúng một bài sai, nên lớp 0 đứng trước khi làm. Nội dung trước hình thức, vì sửa câu chữ, bố cục khi nội dung chưa đứng vững là sửa hai lần. An toàn đứng cuối tầng nội dung để soi bản đã đủ ý.

**Ít nhất ba lượt mỗi lớp.** Lượt 1 soi bản theo căn cứ của lớp. Bếp trưởng sửa và ghi xử lý từng lỗi vào `tong-hop.md`. Từ lượt 2, người chấm nhận lại phiếu của mình và phần xử lý của bếp trưởng, kiểm từng lỗi cũ là **đã đóng**, **chưa đóng** hay **đóng sai**, rồi soi tiếp bản đã sửa. Người chấm vào giữa lớp nhận mọi phiếu lượt trước làm bàn giao. *Vì một lần phản biện rồi sửa thì không ai kiểm bản sửa: lỗi sửa chưa tới, hoặc lỗi mới do chính lần sửa sinh ra, sẽ lọt qua.*

**Lượt cuối là lượt kiểm.** Sau lượt 3, đủ điều kiện đóng ở luật C3 thì bếp trưởng chọn một: đóng lớp trên đúng bản vừa chấm, lỗi Nên sửa còn lại ghi lý do không sửa hoặc chuyển thành việc sau; hoặc sửa tiếp và chạy thêm một lượt.

**Ai chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp. Lệnh bắt lớp nào cũng có hãng khác Claude chấm, vì bếp trưởng là Claude và dễ bỏ qua lối nghĩ của chính mình. Đổi phân vai theo `quy-trinh/bang-diem-ai.md`.

**Chi phí một việc**, tính theo lượt gọi AI. Đây là ước lượng, sửa lại theo `so-chay.txt` của việc kế tiếp.

| Mức | Số lượt | Cách tính |
|---|---|---|
| Đúng 3 lượt mỗi lớp | Khoảng 30 | Làm 2, lớp 1 là 4, lớp 2 là 6, sáu lớp còn lại mỗi lớp 3 |
| Dự trù | 40 đến 50 | Thêm khoảng 5 phiếu đối chiếu và 5 đến 15 lượt chấm lại |
| Lớp nào cũng hết 5 lượt và chấm lại hai lần | 65 đến 75 | Chưa kể đối chiếu và thay người |

Cộng thêm 3 khi Gemini hết lượt, vì lớp 6 có hai hãng. Bếp trưởng thêm phần mới khi gộp nhiều bản làm thì lớp 1 cần tới lượt 4. Lần chạy thật duy nhất là việc thiết kế quy trình này, tới 19/12/2026 đã tốn hơn 80 phiếu, phần lớn chạy trước khi có trần 5 lượt.

**Lớp 6 và 7** cùng nhận bản đã qua lớp 5 và không chờ nhau. Sửa theo lớp này thì lượt sau của cả hai lớp đều chấm bản đã sửa.

**Bản thật.** Bếp trưởng lập `ban-cuoi.md` bằng lệnh `lap-cuoi` trước, rồi trước mỗi lượt của lớp 6 chụp bản hiển thị ở khổ máy tính và điện thoại vào `anh/`, kể cả khi đầu ra là Markdown, đặt tên `may-tinh…` và `dien-thoai…`, đuôi `.png` hay `.jpg`, và ghi mã của bản được chụp vào `anh/nguon.txt`. Lệnh từ chối lớp 6 khi thiếu một khổ hoặc ảnh chụp từ bản khác, và loại phiếu không xác nhận đã mở từng ảnh. Markdown thì dựng ra trang giống GitHub rồi chụp, gồm cả sơ đồ. *Vì người chấm chỉ đọc chữ thô thì không thấy bảng tràn, sơ đồ vỡ.*

**Phần mềm chạy được**, ví dụ một luồng ERP: đề phải ghi cách mở bản chạy, dữ liệu thử và các ca nghiệm thu theo vai. Lớp 3 chạy luồng đúng SOP, lớp 5 thử bằng vai đủ quyền và vai thiếu quyền rồi đối chiếu trạng thái và lịch sử, lớp 6 thao tác trên bản chạy. Đọc mã không thay cho chạy thử. Lệnh hiện chỉ thu và gửi văn bản, nên từ chối bước `lam` với loại việc này. Với việc phần mềm, bản được chấm ở lớp 1 đến 7 là **hồ sơ bàn giao** theo `mau/ban-giao.md`: commit của mã, lệnh mở, tài khoản thử, dữ liệu thử và kết quả từng ca. Mã đổi thì commit trong hồ sơ đổi, nên phiếu cũ tự hết giá trị. Phần còn phải làm trước việc phần mềm đầu tiên là cho lệnh `lam` thu được mã và cho người chấm mở được bản chạy; làm khi Minh đã chốt nền tảng ERP.

## C. Tám luật giữ cho bản cuối thật sự qua đủ các lớp

1. **Mỗi phiếu gắn đúng phiên bản của bản và của đề.** Lệnh chụp lại bản và đề trước khi gửi, rồi ghi mã `<mã bản>-<mã đề>` vào đầu phiếu. Nguyên tắc chung: căn cứ đổi thì kết quả cũ phải được xét lại.

   | Mã của | Gồm nội dung của |
   |---|---|
   | Bản | File đem chấm |
   | Đề, cho lớp 1 đến 7 | `de-bai.md`; các nguồn ở mục 8 của đề; `AGENTS.md`; mọi file trong `tieu-chuan/`; quy trình này; mẫu phiếu |
   | Lớp 0 | `de-bai.md`, lời gốc của Minh, `quy-trinh/ra-de.md`, `mau/de-bai.md` |
   | Lớp 1, thêm | Bằng chứng cố định trong `bang-chung.txt`: kết quả bài thử và chính các file được thử |
   | Lớp 6, thêm | Ảnh chụp |

   - Người chấm cùng lượt, kể cả người bù phiếu, đọc nguồn và bằng chứng từ một bản chụp chung lúc mở lượt.
   - Bằng chứng của lớp 1 đổi thì lớp 1 phải chấm lại, không đối chiếu. Riêng `tong-hop.md`, `so-chay.txt` và phiếu trong `cham/` được gửi kèm nhưng không vào mã, vì chúng đổi sau mỗi lượt.
   - **Kết quả cũ sai mà mã không đổi**, ví dụ phát hiện phiếu hay bằng chứng dùng để kết luận Đạt là sai, hoặc dòng lớp 0 ở phần B hay luật D đổi sau khi lớp 0 đóng: bếp trưởng ghi ngay `- Lớp <số> · mở lại · <lý do>`. Từ đó việc mở lớp sau và bước `kiem` đều bị từ chối, và mọi phiếu Giữ, mọi phiếu chấm bằng `BAN=` dựa trên lần đóng cũ hết giá trị.
   - **Muốn dùng lại lớp đã mở lại:** còn lượt thì chạy thêm một lượt trên bản hiện có của lớp, không cần dòng mở lượt; hết lượt thì chấm lại bằng `BAN=` theo luật 5. Đủ bốn điều ở luật 3, hoặc chấm lại đạt, hoặc **lớp đã tới hạn** và đã ghi mọi điều còn mở, thì ghi lại dòng đóng; dòng này kết thúc lần mở lại. Rồi đối chiếu hoặc chấm lại cho bản mới hơn nếu có, theo luật 2.
2. **Bản hoặc đề đổi thì mọi lớp đã đóng phải có kết quả cho phiên bản mới.** *Vì người vừa sửa là người dễ tin nhất rằng sửa của mình vô hại, bếp trưởng không tự khai là được giữ.*
   - **Phần đổi là phần mới:** theo luật 7.
   - **Còn lại, chọn một trong hai:** chấm lại trên bản mới (`BAN=<tên bản>`), hoặc phiếu đối chiếu (lệnh `doi-chieu`). Khi đối chiếu, một hãng khác Claude đọc phần khác nhau giữa hai phiên bản, ghi số dòng của bảng dưới mà phần đổi gặp phải, và kết luận từng lớp là **Giữ** hay **Chấm lại**. Lớp mà bảng bắt chấm lại thì lệnh tự đổi thành Chấm lại, dù người đối chiếu ghi Giữ.
   - **Chỉ đối chiếu từ lần chấm sạch gần nhất của lớp.** Đã có kết luận Chấm lại thì lớp đó không đối chiếu được nữa, kể cả khi bản đổi thêm, cho tới khi có phiếu chấm lại hết Chặn. Lớp đóng khi còn Chặn, và bản bị chấm lại mà còn Chặn, cũng chỉ chấm lại.
   - **Lớp 0** không đối chiếu: thứ gì trong mã lớp 0 đổi thì chạy thêm lượt lớp 0 và đóng lại, theo luật 5 và 7. Hết lượt thì chấm lại bằng `BAN=de-bai`; phiếu này dùng thay cho dòng đóng trên đề mới.
   - **Lớp 6** không đối chiếu: ảnh gắn với đúng bản, nên bản đổi ở dòng nào của bảng cũng phải chụp lại và chấm lại lớp 6.

   | Sửa gì | Lớp phải chấm lại |
   |---|---|
   | 1 · Đề: mục tiêu, đầu ra, tiêu chí nghiệm thu | 1, và lớp nào có căn cứ bị đổi. Lớp 0 đóng lại trước |
   | 2 · Số liệu, kết luận, phạm vi, luồng, bước duyệt | 1, 2, 3, 4, 5, 7 |
   | 3 · Ai được làm gì, quyền của vai | 1, 2, 3, 4, 5 |
   | 4 · Tên gọi, tên trạng thái, không đổi nghĩa | 4, 7 |
   | 5 · Bố cục, hoặc câu chữ làm đổi bố cục | 6, 7 |
   | 6 · Câu chữ không đổi nghĩa, không đổi bố cục | 7 |
   | 7 · Căn cứ chấm đổi dù bản giữ nguyên: file trong `tieu-chuan/` hay `tri-thuc/` (lệnh tự nhận ra), dòng của lớp ở phần B, luật D, mẫu phiếu (người đối chiếu xét) | Lớp dùng căn cứ đó |

   Một sửa đổi thuộc nhiều dòng thì chấm lại mọi lớp nêu ở các dòng đó, mỗi lớp một phiếu riêng. Chấm lại bằng `BAN=` không tính là lượt, dù lớp còn lượt hay đã hết; cách xử lý khi còn Chặn và khi xác nhận cũ mất căn cứ ở luật 5.
3. **Chỉ mở lớp sau khi mọi lớp trước có kết quả cho đúng phiên bản đem chấm.** Lệnh kiểm các lớp trước ở hai chỗ: lúc mở lượt 1 của lớp sau, và ở bước `kiem`. Giữa các lượt của một lớp, lệnh chỉ kiểm lớp 0. *Vì bản còn sửa tiếp giữa các lượt, đối chiếu sau mỗi lượt là làm nhiều lần cùng một việc.* **Lớp đóng khi đủ bốn điều:**
   - ít nhất 3 lượt, tính từ lượt đầu chấm phần mới nhất (luật 7), lượt nào cũng đủ phiếu;
   - lượt cuối không phiếu nào còn Chặn, và hãng nào từng nêu Chặn ở lớp này thì có phiếu ở lượt cuối, ghi trạng thái của từng Chặn mình đã nêu trên đúng bản đem đóng. Lệnh tự gọi lại hãng đó từ lượt 3; phiếu bỏ sót lỗi nào thì bếp trưởng trả lại, tới hạn mà vẫn thiếu thì ghi còn mở lỗi đó. Hãng đó đang hết lượt thì chờ, hoặc chạy tiếp với người thay cho tới hạn ở luật 5;
   - ít nhất một hãng chấm “Dùng được” ở lượt cuối (Minh chốt). Tính cả kết luận của Claude là cách hiểu của bếp trưởng, chờ Minh xem;
   - dòng đóng trong `tong-hop.md` mang đúng mã của lượt cuối.

   Lệnh tự so mã, đếm lỗi Chặn, kiểm hãng xác nhận, loại phiếu sai khung. Đủ 5 lượt mà còn thiếu điều nào thì theo luật 5.
4. **Chấm trái nhau thì theo căn cứ, không theo số đông.** Bếp trưởng ghi lý do chọn vào `tong-hop.md`.
5. **Tối đa 5 lượt mỗi lớp.** *Minh chốt ngày 19/12/2026, để lớp nào cũng có điểm dừng.* Đếm từ lượt 1 của lớp, kể cả khi có phần mới hay bản đổi.
   - **Lượt 4, 5:** sửa bản, đổi người chấm hay bổ sung căn cứ rồi chấm tiếp. Bản không đổi thì ghi dòng `- Lớp <số> · mở lượt <số> · <đã đổi gì>` để lệnh cho chạy.
   - **Hết lượt 5 mà còn thiếu điều kiện ở luật 3:** ghi mỗi điều còn thiếu một dòng `- Lớp <số> · còn mở · lượt <số> · <điều còn thiếu, hậu quả, cách làm tạm>`, rồi đóng lớp trên bản vừa chấm. Điều còn thiếu gồm: lỗi Chặn, chưa hãng nào chấm “Dùng được”, hãng nêu lỗi chưa xác nhận, phần mới chưa đủ 3 lượt.
   - **Sau đó bản đổi, hoặc kết quả bị bác trên đúng bản cũ:** chấm lại bằng `BAN=`, không tính là lượt. Chấm lại đạt khi phiếu hết Chặn. Còn Chặn thì:
     - Lớp **còn lượt**: ghi dòng mở lại, sửa ngay trên bản vừa thấy lỗi, rồi lưu đúng tên file mà lớp đó chấm: lớp 0 là `de-bai.md`, lớp 1 đến 5 là `ban-gop-<số>.md`, lớp 6 và 7 là `ban-cuoi.md` (chụp lại ảnh). Sau đó chạy lượt chính tiếp theo trên file này.
     - Lớp **đã hết lượt**: sửa rồi chấm lại lần hai. Từ lần hai trở đi còn Chặn thì ghi còn mở trên đúng mã đó và được mở lớp sau; bản lại đổi thì chấm lại một lần nữa, không sửa vòng thêm. Dòng ghi lúc này: `- Lớp <số> · còn mở · chấm lại <mã bản>-<mã đề> · <lỗi…>`.
   - **Trước khi dùng mọi kết quả chấm lại**, kể cả khi lớp còn lượt, bếp trưởng xét từng điều ở luật 3 còn căn cứ trên bản này không. Phiếu “Dùng được” hay xác nhận của hãng nêu lỗi mất căn cứ khi chính nó bị bác, khi bằng chứng nó dựa vào bị bác, hoặc khi chỗ nó xác nhận đã bị sửa. Điều nào mất căn cứ thì phiếu mới phải có lại, không thì ghi còn mở.
   - **Đổi `còn mở` thành `đã hết`** chỉ khi có bằng chứng đúng loại, theo bảng trong `mau/tong-hop.md`. Với lỗi Chặn, kể cả lỗi nêu ở lần chấm lại, phải là phiếu của chính hãng đã nêu; hãng khác thấy đã hết thì vẫn giữ dòng và ghi thêm “chờ (tên hãng) xác nhận”.
   - **Giá trị của kết quả đóng khi tới hạn:** đúng trên mã đó. Bản đổi tiếp thì xét lại theo luật 2.
   - **Minh thấy hết:** lệnh `kiem` in số lượt của từng lớp và mọi dòng còn mở; bếp trưởng chép vào `ket-qua.md`. Phần nên làm thành việc riêng thì ghi vào `viec-sau.md`.
   - **Riêng lớp 0** (đề xuất của bếp trưởng, chờ Minh chốt): đề còn lỗi Chặn thì hỏi Minh trước khi giao làm, không để phụ bếp phải đoán; Minh cho thì ghi `- Lớp 0 · Minh cho giao làm · mã <mã lớp 0> · <lỗi Minh đã xem; lời Minh>`. Đề đổi thì hỏi lại. Lệnh `lam` từ chối khi thiếu dòng này.
   - **Việc bắt đầu trước ngày Minh chốt** mà lớp đã quá 5 lượt thì được thêm đúng một lượt, ghi `- Lớp <số> · lượt xác nhận <số> · chuyển tiếp`. Lượt này tính là tới hạn, điều còn mở ghi theo số của lượt này. Đây là ngoại lệ duy nhất.
6. **Minh duyệt đúng bản mà mọi lớp còn giá trị trên đó.** Trước khi trình, chạy lệnh `kiem`: lệnh đối chiếu từng lớp với mã của `ban-cuoi.md` và in ra lớp được bỏ, lớp được giữ kết quả để Minh thấy. `ket-qua.md` ghi mã bản Minh đã xem và quyết định Duyệt hay Trả lại. **Trình được không có nghĩa là dùng được:** bản còn lỗi Chặn ở lớp 5 · An toàn, kể cả lỗi đã sửa mà hãng nêu chưa xác nhận đã hết, hoặc lỗi nghiêm trọng ở lớp 6 theo phần B của `tieu-chuan/ui-ux.md` (vỡ hiển thị, hay trình bày khiến người đọc hiểu sai, làm sai việc), thì Minh xem để quyết hướng, nhưng phải sửa, chấm lại và trình lại rồi mới giao cho ai dùng. Lỗi Chặn ở lớp khác thì Minh quyết dùng hay chưa. **Sửa sau khi Minh duyệt thì thành bản khác, Minh chưa duyệt bản đó.** Chấm lại theo luật 2, chạy `kiem`, rồi trình Minh duyệt mã mới trước khi dùng. Không có ngoại lệ, kể cả sửa câu chữ; khi trình lại chỉ nêu phần đã đổi để Minh xem nhanh.
7. **Phần mới cần đủ 3 lượt ở lớp có câu hỏi chạm tới nó, trong trần 5 lượt của lớp.** Phần mới là một luật, một mục hay một kết luận chưa từng có trong bản, dù do Minh nói thêm, do đề đổi hay do bếp trưởng thêm khi sửa lỗi. Không chắc là mới hay chỉ sửa phần đã có thì coi là mới.
   - Ghi `- Lớp <số> · tính lượt từ <số> · <phần mới>`. Còn lượt thì chạy đủ 3 lượt. Không còn đủ lượt thì ghi phần mới đã qua mấy lượt vào dòng còn mở (luật 5), hoặc tách phần mới thành việc riêng.
   - Lớp đã đóng mà phần mới chạm tới: còn lượt thì ghi dòng mở lại rồi chạy tiếp; hết lượt thì chấm lại bằng `BAN=` và ghi còn mở.
   - Sửa đúng chỗ phiếu của lớp nêu thì lớp đó không tính là phần mới, vì người nêu kiểm chỗ đó ở lượt sau.
   - Minh nói thêm thì ghi lời mới vào `de-tho.md`, sửa đề, đóng lại lớp 0, rồi theo luật 2. Đề hay nguồn đổi sau bước `lam` thì chọn một: bản làm cũ vẫn đáp ứng thì ghi dòng `- Lớp 1 · dùng lại bản làm · <mã đề cũ> → <mã đề mới> · <vì sao vẫn đáp ứng>`, giữ các dòng nguồn đã ghi, và chấm tiếp sau khi lớp 0 có kết quả trên đề mới; sổ chạy ghi như chấm bù, nên việc đó không dùng để chứng minh điều 1 phần H; không dùng được thì chuyển `ban-lam/`, `danh-tinh.txt`, `lam-theo-de.txt`, các `ban-gop-*` và `cham/` từ lớp 1 vào `luu-<ngày>/`, rồi chạy `lam` lại từ đầu. Lời mới là một đầu ra khác thì tách thành việc riêng. Điều Minh đã chốt thì người chấm không chấm lại quyết định, chỉ kiểm chỗ ghi có đúng lời Minh không.
8. **Tình huống chưa có luật thì chọn cách chặt hơn.** Không rõ kết quả của một lớp còn dùng được không thì coi như hết: ghi dòng mở lại, chấm lại. Danh sách tình huống hồ sơ hỏng ở luật 1 và 2 chưa đủ và không cố liệt kê cho hết (`viec-sau.md` của việc thiết kế quy trình, mục 4); luật này là mặc định cho phần còn lại. *Vì chấm thừa một lượt rẻ hơn nhiều so với dùng nhầm một bản chưa ai kiểm.*

## D. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Lớp 1 điền bảng tiêu chí nghiệm thu. Các lớp khác chỉ ghi căn cứ đã kiểm, bằng chứng và lỗi thuộc lớp mình.
- Lỗi cũ chưa đóng hoặc đóng sai thì ghi lại vào bảng “Lỗi của bản này”, xếp mức theo bản hiện tại. *Vì lệnh đọc bảng này để biết lớp còn Chặn không.*
- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài, trong file căn cứ của lớp, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** không sửa thì không dùng được, bếp trưởng phải sửa. Lỗi Chặn phải nêu được một tình huống sẽ gặp khi dùng bình thường và hậu quả của nó; tình huống chỉ xảy ra khi có người cố ý làm sai thì xếp Gợi ý, trừ lớp An toàn. **Nên sửa:** dùng được nhưng yếu, bếp trưởng sửa hoặc ghi lý do không sửa. **Gợi ý:** tuỳ bếp trưởng.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước sửa cần biết giữ gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## E. Kiểm chính người chấm

Một phụ bếp chấm "không có lỗi" có thể vì bản tốt, hoặc vì chấm hời hợt. Để phân biệt:

- Ở 5 việc đầu tiên, và sau đó cứ 3 việc một lần, bếp trưởng chọn một lớp, **cài sẵn 1 đến 2 lỗi đã biết** đúng loại của lớp vào một bản sao, và chạy thêm **một lượt chấm riêng** trên bản sao đó. Lượt chấm chính vẫn chấm bản sạch. *Vì chấm bản có lỗi cài thay bản sạch có thể kéo người chấm lệch trọng tâm.*
- Đo lớp 6 thì chụp ảnh riêng từ bản có lỗi cài. Mỗi lần đo có một phiếu riêng theo mã bản, `loi-cai.md` ghi đúng tên phiếu của từng lần.
- Bản có lỗi cài lưu thành `ban-gop-<số>.cai-loi.md`, danh sách lỗi ghi trong `loi-cai.md`. Lệnh gửi bản này dưới tên thường, nên phụ bếp không biết có lỗi cài. Phiếu cất riêng, không tính cho việc đóng lớp. Đây là phép đo từng người chấm, nên không cần hai hãng kể cả ở lớp Logic. Bếp trưởng đếm số lỗi cài bị bắt, ghi vào bảng điểm.
- Lỗi cài bị lọt: tìm nguyên nhân (người chấm, hay căn cứ chưa rõ), sửa, rồi thử lại với lỗi khác kiểm đúng nguyên nhân đó. Ví dụ lọt vì không đọc đủ các nhánh thì cài lỗi ở một nhánh khác. Ghi nguyên nhân và cách thử lại vào `loi-cai.md`. Phụ bếp để lọt 2 lần ở cùng một lớp thì đổi phụ bếp cho lớp đó.

## F. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo. Chạy lại cùng một lệnh `cham` cho lượt sau; lớp trước xong mới mở được lớp sau. Sau `lap-cuoi` thì chụp ảnh `ban-cuoi.md` vào `anh/` rồi mới chấm lớp 6 và 7. `lam` mặc định gọi Claude và ChatGPT.

```bash
V=viec/2026-12-18-pham-vi-erp
R=cong-cu/chay-viec.sh

# Tầng 1 · lớp 0
$R cham $V 0

# Tầng 2 · làm
$R lam $V

# Tầng 3 · lớp 1, rồi 2, 3, 4, 5
$R cham $V 1

# Tầng 4 · chụp ảnh giữa hai lệnh
$R lap-cuoi $V
$R cham $V 6

# Bản đổi · đối chiếu, chấm lại
$R doi-chieu $V ban-gop-4
BAN=ban-gop-4 $R cham $V 2

# Đổi người chấm một lớp
AI_LOP_6="claude codex" $R cham $V 6

# Kiểm người chấm (phần E)
BAN=ban-gop-2.cai-loi $R cham $V 2

# Trước khi trình Minh
$R kiem $V
```

Trước lần gọi AI đầu tiên trên một máy, theo đúng thứ tự:

1. **Kiểm máy, chưa gọi AI:** Minh, hoặc người Minh giao quản lý máy, xác nhận tài khoản máy sẽ chạy lệnh có đọc được dữ liệu nhạy cảm hay bản nháp nội bộ nào không, và CLI có tự nạp file ghi nhớ nào. Bếp trưởng không tự đi xem thư mục ngoài repo (`AGENTS.md` mục 5); xin phép đích danh thì mới xem. Lời xác nhận ghi vào `tong-hop.md`.
2. **Ghi dòng Phạm vi gửi** cho từng hãng (phần A).
3. **Gọi thử từng hãng đã có dòng**, từ một thư mục rỗng: `cd "$(mktemp -d)"`, rồi `claude -p "ok"`, `codex exec --skip-git-repo-check "ok"`, `gemini -p "ok"`, để biết AI nào còn đăng nhập và còn lượt.

Bước 1 chưa xong thì chưa gọi AI nào. AI không trả lời thì giao cho hãng khác Claude còn lượt, ví dụ Gemini thay ChatGPT, bằng `AI_LOP_<số>`. Cả ChatGPT và Gemini đều hết lượt thì dừng ở lượt đang dở và chờ, không để Claude chấm một mình; lớp 2 chờ tới khi đủ hai hãng. Không ghi thông tin đăng nhập vào repo.

Mỗi AI đứng trong một bản sao tạm chỉ gồm luật, tiêu chuẩn, mẫu, lệnh, và các nguồn nêu ở mục 8 của đề. Tài liệu khác trong repo không được chép. Bản sao không chứa bản của nhau, danh tính, lỗi cài, hay file trong `.gitignore`. **Giả định:** AI không tự tìm đọc ngoài bản sao. Giả định này chưa được máy ép (`viec-sau.md` của việc thiết kế quy trình, mục 6), nên chừng nào chưa khoá được quyền đọc thì chỉ chạy, kể cả gọi thử, trên máy hay tài khoản máy mà **mọi thứ CLI đọc được**, gồm cả file ghi nhớ của nó, đều đã công khai đúng từng chữ hoặc đã được Minh cho phép gửi cho mọi hãng sẽ gọi. Chưa xác nhận được thì chưa gọi. Bản sao không phải hàng rào, nên dữ liệu nhạy cảm thật không để trên máy chạy lệnh. Trước khi gửi, lệnh quét các dạng khoá bí mật hay gặp và dừng nếu thấy; bước này không thay cho cổng dữ liệu. Lúc chấm, AI nhận đề, bản cần chấm, dòng của lớp đó trong phần B; lớp 0 nhận thêm `de-tho.md`, lớp 6 nhận thêm ảnh trong `anh/`.

Lệnh tự ghi từng bước kèm giờ và mã phiên bản vào `so-chay.txt`, để lần lại được việc nào làm trước. Lệnh tự đếm lượt. Từ lượt 2, lệnh gửi kèm phiếu gần nhất của chính người chấm, kể cả khi người đó vừa vắng vài lượt, và `tong-hop.md`. Mỗi lượt có danh sách phiếu phải có (`luot-<số>.can`). Một AI lỗi thì lượt chưa xong: chạy lại đúng lệnh để bù phiếu thiếu, AI hết lượt thì đổi người ngay trong lệnh đó. Người mới nhận phiếu lượt trước làm bàn giao.

**Điều kiện để lệnh bảo đảm đúng:** mỗi việc chỉ một bếp trưởng chạy, mỗi lúc một lệnh, và không sửa file của việc đó khi lệnh đang chạy. Ngoài điều kiện này, lệnh vẫn cố chụp bản trước khi gửi, nhưng không cam kết. Hồ sơ trong `cham/`, `so-chay.txt` và thư mục `.tam/` do lệnh ghi, không sửa tay; mất `.tam/` thì phải chấm lại thay vì đối chiếu. Máy bị ngắt giữa chừng: lệnh đã xử lý các ca từng gặp, chưa cam kết cho mọi ca. Dấu hiệu cần chạy lại lượt: thư mục `cham/` thiếu phiếu so với `luot-<số>.can`, hoặc `so-chay.txt` có dòng “bắt đầu” mà không có dòng “xong”. **Mã lệnh chưa được soi riêng**, mới kiểm bằng bài thử `cong-cu/thu-chay-viec.sh`, nên trước khi trình, bếp trưởng tự đếm Chặn trong phiếu cuối của từng lớp và đối chiếu sổ chạy. Soi mã là việc sau, xem `viec-sau.md` của việc thiết kế quy trình.

Lệnh tự từ chối khi:

| Thao tác | Bị từ chối khi |
|---|---|
| `lam`, `cham`, `doi-chieu` | Hãng sẽ gọi chưa có dòng Phạm vi gửi |
| `lam`, `cham` | Đề dẫn tới file chưa có trên Git, hoặc không ghi rõ tài liệu gốc |
| `lam` | Lớp 0 chưa đóng, hoặc chưa chấm lại, trên đúng mã lớp 0 hiện tại. Đề còn lỗi Chặn mà chưa có lời Minh trên đúng mã đó (đề xuất chờ Minh chốt, luật C5). Còn bản gộp hay phiếu lớp 1 của lần làm trước |
| `cham`, mở lượt 1 | Lớp trước chưa đóng, đang mở lại, hoặc chưa có kết quả cho bản đem chấm. Lớp 6 và 7 mở cùng nhau, chỉ xét các lớp tới lớp 5 |
| `cham`, lượt sau | Chưa ghi xử lý lượt trước. Đã đủ lượt mà bản chưa đổi và không có dòng mở lượt hay mở lại. Quá 5 lượt, trừ lượt xác nhận chuyển tiếp |
| `cham` lớp 1 | Bản làm theo đề cũ hoặc nguồn cũ mà không có dòng dùng lại bản làm. Bản gộp không rõ nguồn. Không có ai chấm ngoài người làm |
| Chọn người chấm | Lớp 2 ít hơn hai hãng. Lớp chỉ có Claude chấm. Hai điều này không áp cho bản `.cai-loi` (phần E) |
| Đóng lớp, `kiem` | Thiếu điều kiện ở luật C3 mà chưa tới hạn, hoặc tới hạn mà chưa ghi còn mở |

## G. Học từ góp ý của Minh

Mỗi lỗi Minh chỉ ra được ghi trong `ket-qua.md` kèm bản phát sinh và nguyên nhân: lớp chấm để lọt, lớp thiếu nguồn, sửa sau khi lớp đã đóng, hay đề sai. Nguyên nhân là lớp để lọt thì sửa căn cứ của đúng lớp đó: file trong `tieu-chuan/` cho lớp 2, 4, 5, 6, 7; file trong `tri-thuc/` cho lớp 3; `quy-trinh/ra-de.md` cho lớp 0; file này hoặc `quy-trinh/bep-truong.md` cho cách chạy. Góp ý về câu chữ theo phần D của `tieu-chuan/ngon-ngu.md`, về hiển thị theo phần D của `tieu-chuan/ui-ux.md`, chạm cả hai thì làm cả hai. *Vì sửa bản mà không sửa chỗ gây lỗi thì lần sau lỗi lọt đúng chỗ cũ.*

*Trên điện thoại, kéo ngang bảng để xem đủ cột.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn, giờ bạn overview xem lần cuối về tầng và lớp. làm mạnh mẽ thông minh vô” | Bếp trưởng tự phản biện thiết kế trước khi giao, không chờ Minh chỉ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, kiểm người chấm bằng lỗi cài, truy lớp để lọt | A, B, E, G |
| 18/12/2026 | “nếu MIn đang giao xuống Mun thì rõ ràng cầng 3 lần check tầng với nhau chứ ko chỉ phản biện 1 lần r sửa phải làm nhiều lớp” | Mỗi lớp 3 lượt chấm và sửa. Lượt 2, 3 kiểm lỗi cũ đã đóng thật chưa rồi soi tiếp. Lớp chỉ đóng khi đủ 3 lượt | B, C3 |
| 19/12/2026 | Minh chọn “Đổi luật, tối đa 5 lượt” cho câu hỏi “Đổi điều kiện đóng lớp để lớp Logic dừng được không?” | Đóng lớp khi đủ 3 lượt, có hãng chấm “Dùng được”, mọi Chặn đã sửa và hãng nêu lỗi xác nhận. Tối đa 5 lượt, lỗi còn lại ghi rõ để Minh thấy khi duyệt | C3, C5 |

## H. Khi nào hết bản thử

Quy trình này đang là **bản thử**. Minh cho chạy thử từng việc một; chạy thêm việc nào cũng hỏi Minh, lời Minh ghi trong `de-tho.md` của việc đó. Bếp trưởng chỉ trình Minh quyết định áp dụng rộng khi đủ bốn điều, mỗi điều kèm bằng chứng:

| # | Điều kiện | Bằng chứng |
|---|---|---|
| 1 | Một việc ra tài liệu vận hành Minh dùng thật, đi đúng thứ tự từ lớp 0 tới `kiem` bằng AI thật | `so-chay.txt` do lệnh tự ghi giờ: lớp 0 đóng, hoặc có phiếu chấm lại thay dòng đóng (luật C2), trên đúng mã lớp 0, rồi `lam`, rồi các lượt chấm, rồi `kiem`; mã trong sổ khớp phiếu ở `cham/`, và sổ không có dòng “chấm bù”. `tong-hop.md` ghi bản gộp đầu tiên lấy phần nào từ bản làm nào, mã nào trong sổ, và mã của bản gộp vừa lập; người đối chiếu đi từ từng phần chính của bản gộp về nguồn đã ghi, phần nào không có nguồn thì hỏi lại; mã bản gộp khớp phiếu đầu tiên chấm nó, rồi lần được qua các bản sửa tới mã `kiem`. Lời Minh xác nhận đã dùng tài liệu vào việc gì |
| 2 | Minh duyệt kết quả của việc đó | `ket-qua.md` |
| 3 | Lớp nào từng để lọt lỗi cài đã thử lại với lỗi khác kiểm đúng nguyên nhân lọt, và bắt được hết | `loi-cai.md` |
| 4 | Mọi lỗi Minh chỉ ra đã sửa đúng nguyên nhân và thử lại, kể cả lỗi do đề hay do thiếu căn cứ. Lỗi do một lớp để lọt thì lớp đó còn phải bắt được lỗi cùng loại khi cài thử | `ket-qua.md` ghi nguyên nhân, chỗ sửa, kết quả thử lại; `loi-cai.md` |

**Giả định:** hồ sơ này để chống nhầm lẫn và bỏ sót, không chống người cố ý làm giả. Bếp trưởng cố ý tráo bản hay sửa sổ thì nằm ngoài phạm vi quy trình.

Bếp trưởng lập bảng bốn điều, ChatGPT đối chiếu từng bằng chứng, rồi mới trình. **Áp dụng rộng ở mốc này chỉ gồm tài liệu vận hành**, vì việc thử chỉ chứng minh được loại đó. Mở sang nghiệp vụ khác là quyết định riêng của Minh. Phần mềm ERP có mốc thử riêng, sau khi lệnh thu được mã và người chấm mở được bản chạy.

**Mốc này chưa chứng minh được hai điều:** những lớp chưa từng cài lỗi thì chưa biết người chấm có bắt được không, và chi phí có đáng không thì cần khoảng 5 việc mới đo được. Bảng trình Minh ghi lớp nào đã cài lỗi, lớp nào chưa.

## Nhật ký

- 19/12/2026 · 5.33 · Theo lượt 3 lớp Giao diện và Văn phong: luật C5 nói đúng tên file cho từng lớp khi chạy lượt tiếp theo; sơ đồ lượt dẫn về đủ điều kiện của luật C3; kết quả ghi mã bản Minh xem, cả khi trả lại.
- 19/12/2026 · 5.32 · Theo lượt 2 lớp Giao diện và Văn phong: luật C5 tách thành từng nhánh, nói rõ lượt tiếp theo chấm bản nào; chi phí ở phần đầu ghi đúng mức; chú thích lệnh ngắn cho điện thoại.
- 19/12/2026 · 5.31 · Theo lượt 1 lớp Giao diện, Văn phong và lần chấm lại của lớp 1, 2, 4, 5: chi phí và giới hạn hiện ngay phần Minh đọc; sơ đồ lượt gọn cho điện thoại; điều kiện từ chối, chi phí thành bảng; cột người chấm đứng thứ hai; lớp còn lượt thì phải dùng lượt; nhánh dùng lại bản làm; duyệt công khai theo nội dung.
- 19/12/2026 · 5.30 · Theo lần chấm lại của lớp 1, 2, 4, 5 và bếp trưởng tự xem bản hiển thị: sơ đồ và khối lệnh đọc được trên điện thoại; luật C1 thành bảng; chưa khoá được quyền đọc thì chỉ chạy với nội dung được phép gửi cho mọi hãng; hai cách xử lý khi đề đổi sau bước làm.
- 19/12/2026 · 5.29 · Theo lượt 5 lớp An toàn: kiểm máy trước khi gọi AI; lỗi an toàn chưa được hãng nêu xác nhận cũng chặn giao dùng.
- 19/12/2026 · 5.28 · Theo lượt 4 lớp An toàn: gọi thử AI từ thư mục rỗng; kiểm quyền đọc, ghi bằng file giả; sổ chạy ghi commit lúc gửi.
- 19/12/2026 · 5.27 · Theo lượt 3 lớp An toàn: Minh cho phép theo từng cặp hãng và nhóm tài liệu; ngoại lệ công khai chỉ áp cho đúng nội dung đã đẩy lên; điều kiện máy chạy thử.
- 19/12/2026 · 5.26 · Theo lượt 2 lớp An toàn: Minh duyệt đúng bản trước khi đưa nội dung nội bộ lên repo công khai; lời Minh phải nói tới từng hãng nhận.
- 19/12/2026 · 5.25 · Theo lượt 1 lớp An toàn và lần chấm lại của lớp 1, 2, 4: Minh cho phép nhóm tài liệu và hãng nào trước khi gửi, lệnh chặn hãng ngoài danh sách; bản sao chỉ gồm file cần dùng; điều kiện phần mới nằm ngay trong luật đóng lớp.
- 19/12/2026 · 5.24 · Theo lần chấm lại của lớp 1, 2, 4: lời Minh cho giao làm gắn với đúng mã đề; hãng nêu Chặn được tự gọi lại từ lượt 3 và xác nhận từng lỗi; ghi chi phí thật của việc này.
- 19/12/2026 · 5.23 · Theo lượt 5 lớp Nhất quán: một nguyên tắc chung cho việc khi nào “Dùng được” và xác nhận cũ hết căn cứ; phép tính chi phí ghi theo lớp.
- 19/12/2026 · 5.22 · Theo lượt 4 lớp Nhất quán: hãng nêu lỗi xác nhận trên đúng bản đem đóng; kết luận “Dùng được” bị bác thì phải có lại; dòng còn mở ghi cả mã đề.
- 19/12/2026 · 5.21 · Theo lượt 3 lớp Nhất quán: chấm lại đạt khi hết Chặn; ghi rõ cách xử lý lớp 0 còn Chặn là đề xuất chờ Minh.
- 19/12/2026 · 5.20 · Theo lượt 2 lớp Nhất quán: dòng đóng ghi lại kết thúc lần mở lại; lỗi nghiêm trọng ở lớp 6 gồm cả trình bày khiến người đọc hiểu sai.
- 19/12/2026 · 5.19 · Theo lần chấm lại thứ hai của lớp 1, 2 và lượt 1 lớp Nhất quán: bản còn lỗi an toàn hay lỗi giao diện nghiêm trọng thì chưa được giao dùng dù đã trình; một cách xử lý thống nhất sau lượt 5; ghi nguồn mọi bản được ghép; tên lớp 0 thống nhất; giới hạn của mốc hết bản thử.
- 19/12/2026 · 5.18 · Theo lần chấm lại của lớp 1 và 2: trần 5 lượt là trần cứng, bỏ cách đếm lại ở bản 5.17; hãng nêu Chặn phải tự xác nhận, vắng thì chỉ đóng được khi tới hạn; lớp đóng khi còn Chặn thì bản đổi phải chấm lại; chi phí ghi cả mức trần.
- 19/12/2026 · 5.17 · Theo lượt 19 lớp Logic: trần 5 lượt đếm từ phần mới nhất; cách đóng khi lượt 5 hết Chặn mà chưa hãng nào chấm “Dùng được”; hãng nêu lỗi vắng mặt thì ai xác nhận.
- 19/12/2026 · 5.16 · Minh chốt điều kiện đóng lớp mới: đủ 3 lượt, ít nhất một hãng chấm “Dùng được”, mọi Chặn đã sửa và được xác nhận, tối đa 5 lượt, lỗi còn lại ghi rõ cho Minh. Bỏ luật thu hẹp phạm vi. Theo lượt 18 lớp Logic: luật 7 xét trước luật 2, và ngoại lệ “sửa theo phiếu” chỉ áp cho lớp có phiếu đó.
- 18/12/2026 · 5.15 · Theo lượt 17 lớp Logic: phần mới thuộc một lớp đã đóng thì mở lại lớp và chấm đủ 3 lượt; thế nào là thu hẹp; thử lại lỗi cài đúng nguyên nhân lọt. C8 và đoạn mở đầu ghi rõ danh sách tình huống chưa đủ.
- 18/12/2026 · 5.14 · Theo lượt 16 lớp Logic: mọi bản sửa sau khi Minh duyệt đều trình lại, bỏ ngoại lệ câu chữ; đổi quyền của vai thì lớp 1 cũng chấm lại; dòng 7 của bảng C2 gồm cả dòng lớp, luật D và mẫu phiếu.
- 18/12/2026 · 5.13 · Theo lượt 15 lớp Logic: bản sửa sau khi Minh duyệt phải trình duyệt lại; tiêu chuẩn chấm đổi thì lớp dùng tiêu chuẩn đó phải chấm lại dù bản giữ nguyên; luật 8 cho tình huống chưa có luật.
- 18/12/2026 · 5.12 · Theo lượt 14 lớp Logic: mở lại một lớp thì phiếu Giữ và phiếu chấm lại dựa trên lần đóng cũ hết giá trị.
- 18/12/2026 · 5.11 · Theo lượt 13 lớp Logic: lệnh `lap-cuoi` lập bản cuối trước khi chụp ảnh; dòng “mở lại” để ngưng dùng kết quả của một lớp khi căn cứ bị bác.
- 18/12/2026 · 5.10 · Theo lượt 7 lớp Đúng đề và lượt 11, 12 lớp Logic: bằng chứng cố định của lớp 1 nằm trong mã; `ban-cuoi.md` lập ngay khi mở lớp 6, 7; phân rõ nhánh một bản làm và nhiều bản làm; C7 nói rõ luật vá theo phiếu không tính lại lượt.
- 18/12/2026 · 5.9 · Theo lượt 6 lớp Đúng đề và lượt 10 lớp Logic: điều 4 phần H tính mọi lỗi Minh chỉ ra; luật chấm và mẫu phiếu nằm trong mã; bộ bằng chứng chụp theo lượt; cách xử lý khi thiếu hãng chấm; ghi rõ mã lệnh chưa được soi riêng.
- 18/12/2026 · 5.8 · Theo lượt 9 lớp Logic: luật ra đề và mẫu đề nằm trong mã lớp 0, bỏ ngoại lệ ở bản 5.7; bản gộp phải ghi nguồn; phần F nói rõ giới hạn khi máy bị ngắt.
- 18/12/2026 · 5.7 · Theo lượt 5 lớp Đúng đề và lượt 8 lớp Logic: bỏ câu định mức Chặn riêng cho lệnh chạy; miễn lớp 3 chỉ xét dòng Tri thức nghề; làm lại thì phải lập lại bản gộp; sổ chạy ghi rõ chấm bù; lệnh chạy được khi máy đặt ngôn ngữ C.
- 18/12/2026 · 5.6 · Theo lượt 4 lớp Đúng đề và lượt 7 lớp Logic: mã đề gồm cả tiêu chuẩn chấm; trần tính theo 5 lượt liền còn Chặn, tách dòng thu hẹp khỏi dòng mở lượt; việc tách ra ghi ở `viec-sau.md`; định mức Chặn cho lỗi của lệnh chạy.
- 18/12/2026 · 5.5 · Theo lượt 3 lớp Đúng đề và lượt 6 lớp Logic: mỗi lớp một gốc đối chiếu duy nhất; nguồn chụp chung cho cả lượt; bản làm theo đề cũ bị từ chối; trần 5 lượt chỉ áp khi còn Chặn; thu hẹp phạm vi bảo đảm của lệnh bằng điều kiện vận hành ghi ở phần F.
- 18/12/2026 · 5.4 · Theo lượt 2 lớp Đúng đề và lượt 5 lớp Logic: bảng C2 đánh số và do lệnh áp; kết quả đã bị bác thì không mang sang bản sau; đề đổi thì lớp 0 phải đóng lại; mã đề gồm cả nội dung nguồn; ảnh đủ hai khổ và phiếu phải ghi đã xem; chấm bù phải ghi nguồn.
- 18/12/2026 · 5.3 · Theo lượt 1 lớp Đúng đề và lượt 4 lớp Logic: phần mới thêm giữa lớp tính lượt lại từ đầu; lớp 6 luôn cần ảnh chụp từ đúng bản đem chấm; lời gốc của Minh nằm trong mã lớp 0; đã ghi Chấm lại thì không đối chiếu lại; miễn lớp 3 theo mục 8 của đề hiện tại; chi phí ghi thành khoảng.
- 18/12/2026 · 5.2 · Theo lượt 3 lớp Logic: bỏ lời khai “giữ kết quả” của bếp trưởng, thay bằng phiếu đối chiếu do hãng khác Claude chấm; phiếu gắn cả mã đề; đề đổi thì lớp sau phải có kết quả mới; loại phiếu sai khung; đổi được người giữa lượt; có lối ra sau lượt 5; luật cho lời Minh nói thêm giữa chừng; hồ sơ bàn giao phần mềm `mau/ban-giao.md`; lỗi Chặn phải nêu tình huống dùng bình thường; lệnh tự ghi sổ chạy; phần H ghi bốn điều kiện hết bản thử.
- 18/12/2026 · 5.1 · Theo lượt 2 lớp Logic của Claude và ChatGPT: lớp chỉ đóng trên đúng bản vừa chấm; thêm lượt 4, 5 khi còn Chặn; mọi lớp phải có kết quả cho bản cuối, lệnh `kiem` đối chiếu trước khi trình; chỉ lớp 3 được bỏ; lớp 4 giao ChatGPT; lỗi cài gửi dưới tên thường; nối luật ra đề `quy-trinh/ra-de.md`.
- 18/12/2026 · 5.0 · Mỗi lớp 3 lượt chấm và sửa; lượt 2, 3 kiểm lỗi cũ và soi tiếp; lớp chỉ đóng khi đủ 3 lượt. Lệnh tự đếm lượt và gửi kèm phiếu lượt trước.
- 18/12/2026 · 4.1 · Sửa theo phản biện của ChatGPT (`viec/2026-12-18-phan-bien-tang-va-lop/`): cổng dữ liệu trước lần gọi AI đầu tiên; lớp 0 nhận lời gốc của Minh; lớp 1 kiểm lại trên bản gộp; luật C thành sáu luật (phiếu gắn phiên bản, bảng chấm lại lớp bị ảnh hưởng, đóng lớp mới chuyển, Minh duyệt đúng bản đã qua đủ tám lớp); phần mềm chạy được phải chấm trên bản chạy; lớp 6 và 7 song song; lỗi cài thành lượt chấm riêng; bản sao cho AI chỉ gồm file đã đưa lên Git.
- 18/12/2026 · 4.0 · Tách 5 tầng (Đề, Làm, Nội dung, Hình thức, Duyệt và học) và 8 lớp chấm, mỗi lớp một file căn cứ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, `tieu-chuan/nhat-quan.md`, `tieu-chuan/an-toan.md`. Thêm ba luật giữ các lớp không phá nhau, kiểm người chấm bằng lỗi cài, truy lớp để lọt qua `mau/ket-qua.md`.
- 18/12/2026 · 3.0 · Thay ba vòng (Đúng, Sâu, Rõ) bằng năm lớp riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Mỗi lớp một căn cứ, một phụ bếp chấm mặc định. Thêm `tieu-chuan/logic.md`. Lớp Giao diện nhận ảnh chụp bản hiển thị.
- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.

===== FILE: quy-trinh/ra-de.md =====

# Luật ra đề · MagentX

**Phiên bản 1.3 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Tầng 1 của `quy-trinh/ra-de-va-cham-cheo.md`, viết chi tiết. Ra đề không phải điền mẫu. Bếp trưởng đi từ lời thô của Minh tới **mục tiêu thật**, tự nâng đề cho đúng mục tiêu đó, hoạch định, rồi mới giao. *Vì phụ bếp giỏi đến đâu cũng chỉ làm tốt đúng cái đề hỏi: đề hỏi sai thì tám lớp chấm chỉ làm bài sai thêm bóng.*

```
Ý gốc ─► Mục tiêu thật ─► Làm rõ ─► Nâng đề ─► Hoạch định ─► Tiêu chí đạt ─► Thử đề (lớp 0) ─► Giao
  1           2             3          4           5              6              7
                                                                                     ▲
                                  8 · Học sau mỗi việc: đề mẫu và bảng điểm đề ──────┘
```

## A. Tám bước

### 1. Giữ ý gốc
Chép nguyên văn lời Minh vào `de-tho.md`, kể cả lỗi gõ; chỗ nhạy cảm che theo cổng dữ liệu của quy trình. Rồi tách ba loại: **Minh nói rõ**, **Minh ngụ ý** (suy ra được, ghi căn cứ), **Minh chưa nói**. *Vì bếp trưởng hay lẫn điều mình suy ra với điều Minh nói, và lớp 0 cần đối chiếu đúng lời gốc.*

### 2. Tìm mục tiêu thật
- Hỏi "để làm gì" liên tiếp cho tới khi chạm một kết quả kinh doanh, thường 2 đến 3 lần. Ví dụ: "viết phạm vi ERP" → để các phần sau không lệch → để ERP phase 1 dùng được thật hằng ngày → để vận hành MagentX đo được.
- Đặt việc lên bản đồ: thuộc tầng, nhóm nào trong `tri-thuc/`; phục vụ dự án lớn nào; việc nào trong `viec/` đã làm gần giống.
- Viết hai câu: **Mục tiêu thật** (một câu) và **Thành công trông thế nào** (dấu hiệu quan sát được sau khi dùng đầu ra).

### 3. Làm rõ điều chưa biết
Liệt kê mọi điều chưa biết có thể đổi kết quả, rồi xếp vào một trong ba:

| Loại | Xử lý |
|---|---|
| Tra được | Bếp trưởng tự tra: repo, tri thức, việc cũ, nguồn ngoài. Không hỏi Minh |
| Giả định an toàn | Sai cũng không hỏng việc, sửa sau được. Ghi rõ là giả định trong đề |
| Phải hỏi Minh | Đổi kết luận, chỉ Minh biết. Gom một lần, mỗi câu kèm phương án mặc định. Làm tiếp trên phương án mặc định trong lúc chờ, trừ quyết định khó đảo ngược thì dừng đúng phần đó. Minh trả lời khác phương án mặc định thì sửa đề và theo luật C7 của quy trình |

Tách bốn thứ khi ghi vào đề: **thực tế** (có nguồn), **mục tiêu**, **giả định**, **quyết định đã chốt**.

### 4. Nâng đề
So lời thô với mục tiêu thật. Lời thô thường đúng hướng nhưng chưa đúng tầm. Bếp trưởng được:
- **Mở rộng:** thêm phần mục tiêu cần mà lời thô chưa nhắc.
- **Thu hẹp:** cắt phần không phục vụ mục tiêu, hoặc tách thành việc sau.
- **Đổi hướng:** khi lời thô hỏi một cách làm, còn mục tiêu cần cách khác.

Trước khi chốt, viết **ít nhất hai cách đặt đề khác nhau** rồi chọn một, ghi lý do. *Vì cách hiểu đầu tiên thường là cách hiểu dễ nhất, chưa chắc là cách đúng nhất.*

Mọi chỗ đề khác lời thô ghi vào mục "Khác với lời thô": Minh nói gì, đề làm gì, vì sao. Đổi hướng lớn thì hỏi Minh theo `quy-trinh/bep-truong.md` phần D.

### 5. Hoạch định
Mỗi đề giao một đầu ra, làm xong được trong một lượt. Cần nhiều đầu ra phụ thuộc nhau thì lập `ke-hoach.md` theo `mau/ke-hoach.md` và tách thành các đề riêng:
- Chia phase và việc con. Mỗi việc con là một đề riêng, đi riêng qua tám lớp.
- Thứ tự theo phụ thuộc: việc sau không cần đầu ra của việc chưa làm.
- Đánh dấu **điểm Minh duyệt**: chỗ quyết định khó đảo ngược, trước khi việc sau xây lên.
- Ghi việc là **khám phá** (nhiều phương án đáng xét) hay **thực thi** (đã rõ cách). Số phụ bếp làm theo `quy-trinh/bep-truong.md` phần B.
- Ước lượng số lượt gọi AI để Minh thấy chi phí trước.

### 6. Đặt tiêu chí đạt
- Mỗi tiêu chí kiểm được bằng đúng hoặc sai, và nối về mục tiêu thật: đạt tiêu chí này thì mục tiêu gần hơn ở đâu.
- Lấy từ bốn nguồn: mục tiêu thật, file tri thức nghề, lỗi đã gặp ở việc cùng loại, tiêu chuẩn trong `tieu-chuan/`.
- **Tiền nghiệm thất bại:** giả sử một tháng sau đầu ra này bị bỏ không dùng, viết ba lý do khả dĩ nhất. Mỗi lý do thành một tiêu chí hoặc một giới hạn trong đề.
- Kèm **mẫu tốt** và **mẫu dở** ngắn khi đã có. Ghi rõ mẫu để học cách nghĩ, không để chép.

### 7. Thử đề
- Tự đọc lại như một phụ bếp không biết gì về cuộc trò chuyện với Minh: làm được mà không phải đoán không?
- Rồi qua lớp 0 · Đề, ít nhất 3 lượt, do hãng khác Claude chấm, có kèm lời gốc. Lớp 0 đóng mới được giao làm.

### 8. Học sau mỗi việc
Sau khi Minh quyết định, dù duyệt hay trả lại, bếp trưởng nhìn lại đề:
- Bản cuối khác đề ở đâu? Lỗi nào ở lớp 1 đến 7 bắt nguồn từ đề? Minh trả lại vì hiểu sai mục tiêu không?
- Ghi vào bảng **Chất lượng đề** trong `quy-trinh/bang-diem-ai.md`.
- Đề của việc được duyệt mà ít lỗi do đề thì lưu làm **đề mẫu** cho loại việc đó trong `mau/de-mau/<loại-việc>.md`. Đề sau cùng loại bắt đầu từ đề mẫu, không từ mẫu trống.

## B. Đề tốt trông thế nào

Đề tốt qua được năm câu:
1. Một phụ bếp lạ đọc xong có nói lại được mục tiêu thật bằng một câu không?
2. Có điều gì phụ bếp phải đoán mà bếp trưởng đã biết không?
3. Mỗi tiêu chí có nối về mục tiêu thật không?
4. Chỗ nào đề khác lời Minh, đã ghi và có lý do chưa?
5. Đầu ra có thể đạt mọi tiêu chí mà vẫn vô dụng không? Tìm ra một cách là tiêu chí còn thiếu: thêm tiêu chí chặn cách đó.

## C. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “việc ra đề đúng nó có rất nhiều yếu tố bao gồm từ đề đến hoạch định tốt đến tự nâng cấp đề thật sự phù hợp khi hiểu mục tiêu những gì bản thô từ brief nhận, n thứ khác, nâng cấp 1 lần nữa không” | Ra đề thành tám bước riêng: giữ ý gốc, mục tiêu thật, làm rõ, nâng đề, hoạch định, tiêu chí đạt, thử đề, học. Có đề mẫu và bảng chất lượng đề | Cả file |

## Nhật ký

- 19/12/2026 · 1.3 · Nói rõ khi nào tách đề.
- 18/12/2026 · 1.2 · Cách chọn số phụ bếp trỏ về luật bếp trưởng; Minh trả lời sau thì sửa đề và chấm lại theo luật C7.
- 18/12/2026 · 1.1 · Nối với cổng dữ liệu và số lượt của quy trình 5.1; phương án mặc định không áp cho quyết định khó đảo ngược.
- 18/12/2026 · 1.0 · Bản đầu: tám bước ra đề, năm câu kiểm đề tốt, đề mẫu và bảng chất lượng đề.

===== FILE: quy-trinh/bep-truong.md =====

# Luật bếp trưởng · MagentX

**Phiên bản 2.11 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.* Ngoại lệ: việc sửa chính quy trình này do bếp trưởng làm, và hãng khác phải có mặt ở mọi lớp chấm. Với loại việc này, file căn cứ cũng là file đang sửa, nên sửa một tiêu chuẩn thì lớp dùng tiêu chuẩn đó luôn phải chấm lại (dòng 7 của bảng C2).

## A. Ra đề và tự phản biện

1. **Ra đề theo `quy-trinh/ra-de.md`**, sau khi đề thô và dữ liệu đã qua cổng dữ liệu (`tieu-chuan/an-toan.md`).
2. **Đọc trước khi viết đề:** file tri thức của loại việc trong `tri-thuc/`, đề mẫu nếu đã có, bảng góp ý của Minh trong `tieu-chuan/` và `quy-trinh/`, `quy-trinh/bang-diem-ai.md`.
3. **Tự phản biện trước khi trình Minh.** Mọi thiết kế, kế hoạch phải qua tám câu của `tieu-chuan/logic.md` trước. Không chờ Minh chỉ ra chỗ hở.

## B. Chọn phụ bếp

Xét theo thứ tự, gặp dòng nào đúng thì dùng dòng đó:

- Loại việc chưa đủ 5 việc trong bảng điểm: mọi phụ bếp đang còn lượt dùng cùng làm một đề, ít nhất hai hãng, rồi chấm mù. Lệnh mặc định gọi Claude và ChatGPT; Gemini còn lượt thì thêm bằng `AI="claude codex gemini"`. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Việc khám phá, có nhiều phương án đáng xét, hoặc là quyết định lớn (chọn luồng ERP đầu tiên, tự xây hay dùng sẵn): cho ít nhất hai hãng cùng làm, dù bảng điểm đã đủ.
- Việc thực thi đã rõ cách, loại việc đã đủ 5 việc: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.

Chọn người chấm:

- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng, và lớp nào cũng có ít nhất một hãng khác Claude, kể cả khi bảng điểm nghiêng về Claude.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Mỗi lớp ít nhất 3 lượt. Sau mỗi lượt: đọc hết phiếu chấm, với từng lỗi sửa hoặc bỏ kèm một câu lý do, ghi vào `tong-hop.md` theo lớp và lượt. Lượt sau người chấm đọc chính phần ghi này, nên ghi đủ để họ kiểm được.
- Lỗi người chấm báo "đóng sai" ở lượt sau: không được bỏ lần nữa. Sửa, hoặc ghi căn cứ mới.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Lớp 1 đi theo thứ tự riêng. **Một bản làm:** chép thành `ban-gop-1.md`, ghi nguồn, rồi lượt 1 chấm bản này. **Nhiều bản làm:** lượt 1 chấm chéo, gộp ngay sau đó thành `ban-gop-1.md`, từ lượt 2 chấm bản gộp; trước lượt 2, mở từng bản làm theo mã trong sổ và so khung cùng các phần đã ghép, để không gộp nhầm bản lưu cũ. Khi gộp được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Ghi nguồn từng bản được dùng và mã của bản gộp vừa lập vào `tong-hop.md` theo phần B của quy trình. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. Buộc phải thêm thì theo luật C7 của quy trình. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Từ lớp 2, lượt 1 của mỗi lớp chấm bản gộp mới nhất của các lớp trước, thường là `ban-gop-<N-1>.md`. Lớp 3 được miễn thì không tạo bản nào, nên lớp 4 nhận `ban-gop-2.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, từ lượt 2 chấm và sửa tại chỗ trên file này. Đầu ra là chính các file trong repo thì sửa file gốc rồi tạo lại bản gộp bằng `cong-cu/gop-file.sh`. Tầng 4 theo đúng thứ tự: chạy `lap-cuoi` để có `ban-cuoi.md`, chụp ảnh từ bản này, rồi chấm lượt 1 lớp 6 và 7; sửa, chụp lại, chấm lượt sau. Đầu ra là file trong repo thì sửa file gốc rồi gộp lại vào `ban-cuoi.md`, không sửa thẳng bản gộp; `kiem` so bản này với file gốc. Không phải sửa gì thì chính bản này đem trình.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo luật C2 của quy trình. Phần đổi là phần mới với một lớp đã đóng thì theo luật C7. Còn lại thì chạy lệnh `doi-chieu`; lớp nào phiếu đối chiếu ghi Chấm lại thì chấm lại bằng `BAN=<tên bản>`.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, theo điều kiện ở luật C3 của quy trình, với đúng mã của bản được chấm ở lượt cuối. Còn trong hạn 5 lượt mà muốn sửa thêm thì chạy thêm một lượt. Hết 5 lượt mà còn thiếu điều kiện thì ghi từng điều còn mở rồi đóng (luật C5); sửa bản sau đó thì chấm lại bằng `BAN=`.
- Trước khi trình Minh, chạy `cong-cu/chay-viec.sh kiem viec/<việc>`. Lệnh chưa báo đủ điều kiện thì chưa trình.
- Trước mỗi lượt lớp 6 · Giao diện: chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/` (`may-tinh…`, `dien-thoai…`, đuôi `.png` hay `.jpg`), ghi mã bản vào `anh/nguon.txt`. Áp cho cả Markdown.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: một lượt chấm riêng trên `ban-gop-<số>.cai-loi.md`, lượt chính vẫn chấm bản sạch.

## D. Khi nào hỏi Minh

Trước mỗi việc trong thời gian thử, Minh cho chạy việc đó (phần H của quy trình) và cho biết phạm vi được gửi cho AI (phần A); lời Minh ghi ở `de-tho.md` và `tong-hop.md` của việc.

Ngoài ra chỉ hỏi trong bốn trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Đề còn lỗi Chặn khi lớp 0 đã hết lượt: hỏi trước khi giao làm (luật C5; đề xuất chờ Minh chốt).
4. Quyết định kinh doanh mà các phụ bếp chấm trái nhau và căn cứ không đủ phân xử.

Lỗi kỹ thuật còn Chặn sau lượt 3 thì xử lý theo luật C5 của quy trình, không đẩy cho Minh. *Vì Minh không có căn cứ kỹ thuật để phân xử, hỏi chỉ chuyển việc khó sang người duyệt.*

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Ghi dòng của việc này vào bảng “Chất lượng đề”, theo bước 8 của `quy-trinh/ra-de.md`.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`. Tìm nguyên nhân trước: lớp chấm để lọt, lớp thiếu nguồn, lỗi phát sinh do sửa sau khi lớp đã đóng, hay đề sai. Rồi sửa đúng chỗ gây ra: người chấm, căn cứ, luật sửa, hay đề.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

*Trên điện thoại, kéo ngang bảng để xem đủ cột.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A3 |

## Nhật ký

- 19/12/2026 · 2.11 · Tầng 4 sửa file gốc rồi gộp lại khi đầu ra là file trong repo.
- 19/12/2026 · 2.10 · Trước mỗi việc hỏi Minh phạm vi được gửi cho AI.
- 19/12/2026 · 2.9 · Sau 5 lượt thì ghi còn mở và chấm lại bằng `BAN=`, không mở lượt 6.
- 19/12/2026 · 2.8 · Điều kiện đóng lớp mới do Minh chốt; xét luật C7 trước khi chấm lại.
- 18/12/2026 · 2.7 · Thứ tự tầng 4: lập bản cuối, chụp ảnh, rồi chấm.
- 18/12/2026 · 2.6 · Thứ tự riêng của lớp 1 cho một bản làm và nhiều bản làm; bản lớp 4 nhận khi lớp 3 được miễn.
- 18/12/2026 · 2.5 · Luật chọn phụ bếp xếp theo thứ tự xét, gồm cả việc khám phá; ảnh lớp 6 gắn mã bản.
- 18/12/2026 · 2.4 · Mốc đổi phân vai thống nhất là 5 việc cùng loại. Bản đổi thì dùng phiếu đối chiếu, không tự khai giữ kết quả.
- 18/12/2026 · 2.3 · Phần ra đề chuyển sang `quy-trinh/ra-de.md`. Đóng lớp trên đúng bản vừa chấm, chạy lệnh `kiem` trước khi trình, lỗi Chặn kéo dài theo luật C5.
- 18/12/2026 · 2.2 · Gộp và sửa theo 3 lượt mỗi lớp; lỗi bị báo "đóng sai" không được bỏ lần nữa.
- 18/12/2026 · 2.1 · Theo phản biện của ChatGPT: cổng dữ liệu, ghi lớp bị ảnh hưởng và đóng lớp, lỗi kỹ thuật không đẩy cho Minh, tìm nguyên nhân lỗi lọt trước khi sửa.
- 18/12/2026 · 2.0 · Theo quy trình 4.0: lớp 0 phản biện đề, tự phản biện trước khi trình Minh, đổi phụ bếp khi để lọt, tầng 4 chỉ sửa hình thức, cài lỗi kiểm người chấm, truy lớp để lọt.
- 18/12/2026 · 1.1 · Đổi từ ba vòng sang năm lớp chấm theo quy trình 3.0: chọn phụ bếp theo lớp, chụp bản hiển thị trước lớp Giao diện.
- 18/12/2026 · 1.0 · Bản đầu, tách từ quy trình ra đề và chấm chéo 1.0 theo góp ý của Minh.

===== FILE: quy-trinh/bang-diem-ai.md =====

# Bảng điểm AI · MagentX

**Cập nhật gần nhất: 19/12/2026**

Sau mỗi việc chạy qua `quy-trinh/ra-de-va-cham-cheo.md`, bếp trưởng thêm dòng cho từng phụ bếp. Đủ 5 việc cùng loại thì xem lại phân vai theo `quy-trinh/bep-truong.md` phần B.

## Làm bài

| Ngày | Việc | Loại việc | AI | Lỗi Chặn bị chấm | Bản cuối lấy nhiều nhất từ bản này | Minh duyệt hay trả lại |
|---|---|---|---|---|---|---|

## Chất lượng đề

Bếp trưởng ghi sau khi Minh quyết định, dù duyệt hay trả lại, theo bước 8 của `quy-trinh/ra-de.md`.

| Ngày | Việc | Loại việc | Lỗi do đề ở lớp 1 đến 7 | Chỗ phụ bếp phải đoán | Minh trả lại vì hiểu sai mục tiêu | Lưu làm đề mẫu |
|---|---|---|---|---|---|---|

## Chấm bài

Cột "Lỗi cài" đếm lỗi bếp trưởng cài sẵn mà phụ bếp bắt được. Cột "Để lọt" đếm lỗi Minh chỉ ra ở lớp phụ bếp này chấm.

| Ngày | Việc | Lớp | AI | Lỗi Chặn tìm ra | Lỗi cài bắt được / đã cài | Để lọt |
|---|---|---|---|---|---|---|

===== FILE: tieu-chuan/logic.md =====

# Tiêu chuẩn logic · MagentX

**Phiên bản 1.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một bản làm thông minh khi lập luận của nó đứng vững trước người phản biện giỏi nhất. File này là căn cứ chấm lớp 2 · Logic trong `quy-trinh/ra-de-va-cham-cheo.md`, và là thứ bếp trưởng tự kiểm trước khi ra đề.

## A. Tám câu kiểm

1. **Kết luận có đi ra từ căn cứ không?** Lần ngược từ mỗi kết luận về dữ kiện. Chỗ nào nhảy bước thì chỉ ra bước bị thiếu.
2. **Có tự mâu thuẫn không?** Hai phần nói khác nhau về cùng một thứ: số liệu, tên gọi, thứ tự, phạm vi.
3. **Giả định ẩn đã lộ ra chưa?** Điều bản làm coi là đúng mà không nói ra. Mỗi giả định ẩn quan trọng phải được ghi thành giả định.
4. **Đã xét phương án khác chưa?** Với mỗi quyết định lớn: có ít nhất một phương án thay thế đáng xét, và lý do không chọn.
5. **Phản biện mạnh nhất là gì?** Người chấm viết ra lập luận mạnh nhất chống lại bản này, rồi xem bản làm có trả lời được không.
6. **Nhân quả hay chỉ đi cùng nhau?** "Làm A nên được B" cần cơ chế, không chỉ là A và B hay xảy ra cùng lúc.
7. **Đủ và không chồng chéo không?** Khi chia nhóm, chia phase, chia module: các phần phủ hết phạm vi và không phần nào trùng phần nào.
8. **Thứ tự có đúng phụ thuộc không?** Việc sau không cần đầu ra của việc chưa làm. Phase sau không là điều kiện của phase trước.

## B. Mức lỗi ở lớp Logic

- **Chặn:** kết luận chính không có căn cứ, tự mâu thuẫn ở phần cốt lõi, thứ tự sai phụ thuộc, phản biện mạnh nhất đánh đổ được kết luận chính.
- **Nên sửa:** giả định ẩn quan trọng chưa ghi, thiếu phương án thay thế cho một quyết định lớn, chia nhóm chồng chéo.
- **Gợi ý:** lập luận đúng nhưng có thể chặt hơn.

## C. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “tôi luôn luôn muốn về logic thông minh ( nghĩa là mọi thứ cần thông minh )” | Logic là một lớp chấm riêng, luôn có, có tiêu chuẩn riêng, ít nhất hai hãng chấm | Cả file |

## Nhật ký

- 18/12/2026 · 1.0 · Bản đầu: tám câu kiểm và mức lỗi cho lớp Logic.

===== FILE: tieu-chuan/nhat-quan.md =====

# Tiêu chuẩn nhất quán · MagentX

**Phiên bản 1.1 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ chấm lớp 4 · Nhất quán trong `quy-trinh/ra-de-va-cham-cheo.md`. ERP gồm nhiều phần viết ở nhiều thời điểm, bởi nhiều AI. Một phần đúng nhưng trái phần đã duyệt thì cả hệ thống sai.

## A. Năm câu kiểm

1. **Tên gọi:** mỗi khái niệm (module, vai, trạng thái, chỉ số) có dùng đúng tên đã chốt trong tài liệu gốc không? Một thứ một tên.
2. **Quyết định đã chốt:** có đi ngược quyết định nào trong nhật ký quyết định hay tài liệu đã duyệt không? Muốn đổi thì phải nói rõ là đề xuất đổi, kèm lý do.
3. **Số liệu và phạm vi:** con số, phase, danh sách module có khớp với phần khác không?
4. **Phụ thuộc:** bản này cần gì từ phần khác, và phần khác có đang cung cấp đúng thứ đó không?
5. **Ảnh hưởng ngược:** bản này làm phần nào đã duyệt phải sửa theo? Liệt kê để bếp trưởng mở việc sửa.

## B. Có tài liệu gốc hay chưa

Mục 8 của đề ghi rõ dòng “Tài liệu gốc”: đường dẫn, hoặc “chưa có”. Đề ghi đường dẫn mà người chấm không mở được file thì đó là lỗi Chặn về nguồn, không được chấm như khi chưa có.

Chưa có tài liệu gốc thì lớp này vẫn chạy, chỉ kiểm câu 1 với `AGENTS.md` và các tiêu chuẩn, và ghi danh sách tên gọi mới mà bản này đặt ra để làm gốc cho các phần sau.

## Nhật ký

- 18/12/2026 · 1.1 · Phân biệt “chưa có tài liệu gốc” với “có mà người chấm không mở được”.
- 18/12/2026 · 1.0 · Bản đầu: năm câu kiểm cho lớp Nhất quán.

===== FILE: tieu-chuan/an-toan.md =====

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

===== FILE: tri-thuc/van-hanh.md =====

# Tri thức nghề: vận hành · MagentX

**Phiên bản 1.2 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Loại việc đầu tiên hệ thống nhiều AI của MagentX tập trung làm giỏi: hệ điều hành của công ty, đích là ERP MagentX. Bếp trưởng đọc file này khi ra đề, phụ bếp đọc khi chấm lớp 3 · Chuyên môn.

## A. Bản đồ tầng Hệ điều hành

Câu hỏi của tầng: **làm sao để phối hợp đều đặn và đo được?** Chép từ bản đồ Minh gửi ngày 18/12/2026. Cột "Tài liệu của Minh" ghi mục nào Minh đã có tài liệu riêng, chưa đưa vào repo.

| Nhóm | Mục | Là gì | Tài liệu của Minh |
|---|---|---|---|
| Mục tiêu, đo lường | OKR | Chia mục tiêu công ty thành mục tiêu từng nhóm theo quý | |
| | KPI | Vài con số cho biết việc đang chạy tốt hay không | Có |
| | Dashboard | Màn hình xem nhanh các chỉ số quan trọng | |
| | Đánh giá hiệu suất | Nhìn lại kết quả và cách làm của từng người | |
| Nhịp điều hành | Kế hoạch tháng | Mỗi người chốt đầu tháng: kết quả nào, hạn nào, cần gì | |
| | Giao việc, theo dõi | Mỗi việc có một người chịu trách nhiệm, hạn và tiêu chí xong | |
| | Họp định kỳ | Nhịp gặp nhau để gỡ vướng và ra quyết định | Có |
| | Báo cáo tháng | So kết quả với kế hoạch, nêu lý do lệch và việc tháng tới | |
| Quy trình, kiểm soát | Quy trình (SOP) | Cách làm chuẩn cho việc lặp lại | Có |
| | Văn bản, biểu mẫu | Các mẫu và quy định dùng chung | |
| | Pháp lý, hợp đồng | Giữ công ty đúng luật trong mọi cam kết | |
| | Quản lý rủi ro | Biết trước cú ngã nào có thể làm công ty dừng | |
| | Cải tiến liên tục | Biến lỗi và bài học thành cách làm tốt hơn | |
| Công cụ quản trị | App quản lý việc | Nơi thấy ai đang làm gì và việc nào trễ | Có |
| | CRM | Giữ lịch sử và trạng thái từng khách | Có |
| | Phần mềm nhân sự | Hồ sơ, chấm công, nghỉ phép, lương | Có |
| | ERP | Ghi và nối dữ liệu tiền, đơn hàng, kho, nhân sự vào một hệ thống | Có |

Bản đồ có 5 tầng: Hướng đi, Dòng tạo giá trị, Nguồn lực, Hệ điều hành, Nền móng số, với Lõi AI chạy xuyên suốt. File này mới phủ tầng Hệ điều hành.

**Cách đọc cho ERP:** ba nhóm đầu là *việc* công ty phải chạy, nhóm Công cụ quản trị là *nơi* việc đó chạy. ERP tốt là nơi ba nhóm đầu chạy được trên cùng một dữ liệu, không phải một phần mềm đứng riêng.

## B. Chuẩn chuyên môn khi chấm lớp 3

Bản khởi đầu do Claude soạn từ thực hành quản trị phổ biến. Chưa phải chuẩn riêng của MagentX: Minh duyệt và bổ sung từ tài liệu của mình.

1. **Một việc một người chịu trách nhiệm.** Mọi bản ghi có người phụ trách, hạn và trạng thái.
2. **Một dữ liệu một nguồn.** Khách, học viên, đơn, nhân sự nhập một lần, nơi khác đọc lại, không chép tay.
3. **Con số truy được về gốc.** Mọi chỉ số trên dashboard và báo cáo tháng bấm vào ra được danh sách bản ghi tạo nên nó.
4. **Trạng thái có vòng đời rõ.** Mỗi loại bản ghi có các trạng thái đặt tên, và ghi rõ ai được chuyển từ trạng thái nào sang trạng thái nào.
5. **Phân quyền theo vai, không theo người.** Mỗi vai có quyền nhỏ nhất đủ làm việc. Đổi người thì đổi vai, không sửa quyền.
6. **Thao tác quan trọng để lại dấu.** Tiền, duyệt, xoá, sửa số liệu đã chốt: ghi ai làm, lúc nào, giá trị trước và sau.
7. **SOP trước, phần mềm sau.** Luồng trên phần mềm phải khớp một SOP đã viết. Chưa có SOP thì viết SOP trước.
8. **KPI tự sinh từ dữ liệu vận hành.** Không có KPI nào phải nhập tay riêng để báo cáo.
9. **Nhịp điều hành dùng số của hệ thống.** Kế hoạch tháng, họp định kỳ và báo cáo tháng mở cùng một màn hình, không dựng slide riêng.
10. **Phase đầu nhỏ mà dùng thật.** Chọn luồng tạo ra tiền hoặc tốn công tay nhất, dùng hằng ngày được rồi mới mở rộng.
11. **Dùng sẵn trước, tự xây sau.** Phần không tạo khác biệt cho MagentX thì cân nhắc dùng phần mềm có sẵn. Chọn tự xây phải ghi lý do.

## C. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “phát triển cái luồng này thông minh, và tập trung làm 1 loại việc tốt nhất … phần vận hành … làm ra một ERP chất lượng nhất” | Loại việc đầu tiên là vận hành. Có file tri thức nghề riêng làm chuẩn cho ra đề và chấm lớp Chuyên môn | Cả file |

## Nhật ký

- 19/12/2026 · 1.2 · Bỏ tên hệ cũ ở câu mở đầu.
- 18/12/2026 · 1.1 · Đổi "vòng 2" thành lớp 3 · Chuyên môn theo quy trình 3.0.
- 18/12/2026 · 1.0 · Bản đầu: bản đồ tầng Hệ điều hành từ ảnh Minh gửi, 11 chuẩn chuyên môn khởi đầu cho vòng 2.

===== FILE: mau/ke-hoach.md =====

# Kế hoạch: <tên việc lớn>

**Bếp trưởng lập:** <dd/mm/yyyy> · **Mục tiêu thật:** <một câu> · **Thành công trông thế nào:** <dấu hiệu quan sát được>

Dùng khi việc quá lớn cho một đề, theo `quy-trinh/ra-de.md` bước 5.

## Các việc con

| # | Việc con | Đầu ra | Cần đầu ra của | Khám phá hay thực thi | Phụ bếp làm | Minh duyệt sau việc này |
|---|---|---|---|---|---|---|
| 1 | | | — | | | Có / Không |

## Chi phí ước lượng
<số việc con> việc × 40 đến 50 lượt gọi AI = <khoảng> lượt.

## Tiền nghiệm thất bại
Giả sử một tháng sau kế hoạch này bị bỏ dở, ba lý do khả dĩ nhất và cách kế hoạch đã chặn:

| Lý do | Đã chặn bằng |
|---|---|

===== FILE: mau/de-bai.md =====

# Đề bài: <tên việc>

**Ra đề:** bếp trưởng · **Ngày:** <dd/mm/yyyy> · **Loại việc:** <tài liệu | giao diện | dữ liệu | phần mềm chạy được | câu chữ>

Viết theo `quy-trinh/ra-de.md`. Việc con của việc lớn thì ghi đường dẫn `ke-hoach.md` ở đây. Xoá dòng hướng dẫn in nghiêng khi điền.

## 1. Mục tiêu thật
- **Mục tiêu thật:** *một câu, chạm tới kết quả kinh doanh*
- **Thành công trông thế nào:** *dấu hiệu quan sát được sau khi dùng đầu ra*
- **Dùng để:** *ai quyết định hoặc làm gì tiếp theo*

## 2. Đầu ra
*Hình thức, nơi lưu, độ dài ước chừng nếu đã biết. Phần mềm chạy được thì thêm các ca nghiệm thu theo vai, và đầu ra kèm hồ sơ theo `mau/ban-giao.md`.*

## 3. Người dùng đầu ra
*Ai đọc hoặc dùng, họ đang biết gì, chờ gì.*

## 4. Điều đã biết và chưa biết
*Chỉ dùng dữ liệu đã qua cổng dữ liệu.*

| Loại | Nội dung | Nguồn hoặc cách xử lý |
|---|---|---|
| Thực tế | | *nguồn* |
| Quyết định đã chốt | | *ai chốt, ngày* |
| Giả định | | *sai thì ảnh hưởng gì* |
| Đang hỏi Minh | | *phương án mặc định* |

## 5. Khác với lời thô
*Không khác thì ghi "Không có".*

| Minh nói | Đề làm | Vì sao |
|---|---|---|

Cách đặt đề khác đã xét: *một câu, và lý do không chọn.*

## 6. Phần phải giữ và giới hạn
*Tên gọi, nội dung đã duyệt, cấu trúc đã chốt. Mỗi giới hạn kèm lý do một vế.*

## 7. Tiêu chí nghiệm thu
*Câu kiểm được, đúng hoặc sai. Người chấm lớp 1 dùng đúng danh sách này. Ít nhất một tiêu chí lấy từ file tri thức nghề khi có, và một từ tiền nghiệm thất bại.*

- [ ] 
- [ ] 

**Tiền nghiệm thất bại:** *ba lý do khả dĩ nhất khiến đầu ra bị bỏ không dùng, mỗi lý do trỏ tới tiêu chí hoặc giới hạn đã chặn nó.*

## 8. Tiêu chuẩn, tri thức và mẫu
*Căn cứ của tám lớp chấm nằm ở phần B của `quy-trinh/ra-de-va-cham-cheo.md`, không chép lại. Mọi file ghi ở đây phải có trên Git, nếu không lệnh chạy từ chối.*
- Tri thức nghề: `tri-thuc/<loại việc>.md`
- Tài liệu gốc: *đường dẫn, hoặc "chưa có"*
- Tiêu chuẩn: *mục cụ thể, ví dụ `tieu-chuan/ngon-ngu.md` mục C2*
- Mẫu tốt, mẫu dở: *đoạn ngắn hoặc đường dẫn, khi đã có. Để học cách nghĩ, không để chép*

===== FILE: mau/ban-giao.md =====

# Hồ sơ bàn giao: <tên phần mềm hoặc luồng>

Bản được chấm ở lớp 1 đến 7 khi đầu ra là phần mềm chạy được; lớp 0 chấm đề. Người làm điền, bếp trưởng kiểm lại trước khi gửi chấm.

- **Phiên bản:** commit <mã commit của bản chạy>
- **Mở bản chạy:** <lệnh, địa chỉ, thời gian khởi động>
- **Dữ liệu thử:** <file tạo dữ liệu, cách đưa về trạng thái ban đầu>. Chỉ dùng dữ liệu giả
- **Tài khoản thử:** <mỗi vai một tài khoản; file tạo dữ liệu đọc mật khẩu từ biến môi trường hoặc file trong `.gitignore`; ghi ở đây cách xin tài khoản, không ghi mật khẩu>
- **SOP của luồng:** <đường dẫn>

## Ca nghiệm thu

Mỗi luồng có ít nhất một ca bằng vai đủ quyền và một ca bằng vai thiếu quyền. Ghi kết quả thấy được, không ghi suy ra từ mã.

| # | Vai | Thao tác | Phải thấy | Đã thấy | Trạng thái, lịch sử ghi lại | Ảnh |
|---|---|---|---|---|---|---|
| 1 | | | | | | `anh/…` |

===== FILE: mau/phieu-cham.md =====

# Phiếu chấm: [tên bản]

**Bản được chấm:** <tên bản> · mã <lệnh chạy điền> · **Lượt:** <số | lai>

**Người chấm:** [claude, codex hay gemini] · **Ngày:** <dd/mm/yyyy> · **Lớp:** <0 Đề | 1 Đúng đề | 2 Logic | 3 Chuyên môn | 4 Nhất quán | 5 An toàn | 6 Giao diện | 7 Văn phong>

## Kết luận
<Dùng được | Sửa rồi dùng | Làm lại>. <Một câu lý do.>

**Ảnh đã xem:** <chỉ lớp 6, ghi từng ảnh: may-tinh.png · đã mở>

## Lỗi lượt trước
*Từ lượt 2. Mỗi lỗi trong phiếu lượt trước được gửi kèm.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| | | Đã đóng / Chưa đóng / Đóng sai | |

## Tiêu chí nghiệm thu
*Chỉ lớp 1 điền phần này. Lớp khác thay bằng: căn cứ đã kiểm và bằng chứng.*

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|

## Lỗi của bản này
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Lệnh đọc bảng này và loại phiếu sai khung: giữ nguyên tên mục và dòng tiêu đề, cột Mức chỉ ghi đúng Chặn, Nên sửa hoặc Gợi ý, mọi dòng đủ năm cột, dấu gạch đứng trong ô viết là `\|`.*

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | | | |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì dòng Chặn ghi "Không có" ở cột Lỗi.

## Điểm đáng giữ
*Chỗ bản này làm tốt, nên giữ khi gộp. Không có thì ghi "Không có".*

===== FILE: mau/tong-hop.md =====

# Tổng hợp: [tên việc]

Bếp trưởng ghi sau mỗi lượt chấm. Lệnh chạy đọc các dòng bắt đầu bằng `- Lớp` và `- Phạm vi gửi`, nên chép nguyên dòng mẫu, gồm cả dấu gạch đầu dòng, và thay phần trong ngoặc nhọn. Một dòng mẫu là một dòng khi ghi, dù màn hình hẹp hiện thành nhiều dòng. Xoá phần hướng dẫn khi điền.

## Đầu việc

**Bắt buộc:** mỗi hãng sẽ gọi một dòng.

* `- Phạm vi gửi · hãng: <hãng> · <nhóm> · <căn cứ>`

`<hãng>`: claude, codex hay gemini. `<nhóm>`: nhóm tài liệu hãng này được nhận. `<căn cứ>`: lời Minh cho đúng cặp hãng và nhóm này, hoặc “đã công khai, commit …”.

**Khi có:**

* `- Minh cho công khai · <file> · mã <mã> · <lời>`
* `- Lớp 3 · không áp dụng · <lý do>`
* `- Lớp 1 · chấm bù · <nguồn>`

`<mã>`: 8 ký tự đầu của sha256 đúng bản sẽ đăng. `<lý do>`: việc không thuộc nghề nào có file tri thức. `<nguồn>`: bản có sẵn từ trước bước `lam` lấy ở đâu.

## Nguồn của ban-gop-1.md

Ghi lúc lập bản gộp, kể cả khi chỉ chép một bản làm. Mỗi bản được lấy ý một dòng. Bản chấm bù chỉ ghi dòng cuối.

* `- Lớp 1 · gộp từ · <bản> · mã <mã> · <phần>`
* `- Lớp 1 · bếp trưởng thêm khi gộp · <phần>`
* `- Lớp 1 · bản gộp đầu tiên · mã <mã>`

`<bản>`: ban-a, ban-b… `<mã>` ở dòng đầu: mã bản làm trong `so-chay.txt`, đúng lần làm hiện tại; ở dòng cuối: 8 ký tự đầu của sha256 lúc vừa lập. `<phần>`: lấy hoặc thêm phần nào, vì sao.

Đề hay nguồn đổi sau bước `lam` mà bản làm cũ vẫn dùng được (luật C7): giữ các dòng trên, ghi thêm:

* `- Lớp 1 · dùng lại bản làm · <cũ> → <mới> · <lý do>`

`<cũ>`, `<mới>`: mã đề trước và sau. `<lý do>`: vì sao bản vẫn đáp ứng đề mới.

## Mỗi lượt

Ba phần, theo thứ tự: tiêu đề, bản được chấm, bảng lỗi.

* `## Lớp <số> · <tên lớp> · lượt <số>`
* `**Bản được chấm:** <tên bản> · mã <mã phiên bản> · **Phiếu:** <danh sách file>`

Bảng lỗi có năm cột. Trên điện thoại, kéo ngang khung để thấy cột cuối “Lớp bị ảnh hưởng”.

```
| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| … | Chặn | Đã sửa / Không sửa / Chuyển việc sau | … | … |
```

## Đóng lớp

Đủ bốn điều ở luật C3 và không sửa thêm. Mã chép từ đầu phiếu của lượt cuối.

* `- Lớp <số> · đóng · <tên bản> · mã <mã phiên bản>`

## Chạy thêm lượt

| Khi nào | Dòng cần ghi |
|---|---|
| Có phần mới, tính đủ 3 lượt từ lượt đầu chấm phần đó (luật C7) | `- Lớp <số> · tính lượt từ <số> · <phần mới>` |
| Bản không đổi, chỉ đổi người hay đổi căn cứ (luật C5) | `- Lớp <số> · mở lượt <số của lượt sắp chạy> · <đã đổi gì>` |
| Kết quả cũ bị bác mà bản không đổi (luật C1) | `- Lớp <số> · mở lại · <phiếu hay bằng chứng nào sai>` |
| Việc bắt đầu trước 19/12/2026, lớp đã quá 5 lượt | `- Lớp <số> · lượt xác nhận <số của lượt sắp chạy> · chuyển tiếp` |

Sau dòng mở lại: lớp còn lượt thì chạy thêm lượt, hết lượt thì chấm lại bằng `BAN=`. Đủ bốn điều ở luật C3, hoặc chấm lại đạt, hoặc lớp đã tới hạn và đã ghi mọi điều còn mở, thì ghi lại dòng đóng để kết thúc lần mở lại.

## Điều còn mở

Ghi khi lớp đã tới hạn mà còn thiếu điều kiện đóng (luật C5). Tới hạn là đủ 5 lượt hoặc hết lượt xác nhận; với lần chấm lại thì lớp phải hết lượt và đây là lần chấm lại thứ hai trở đi. Điều đã có nay mất căn cứ thì ghi ngay từ lần chấm lại đầu tiên. Mỗi điều một dòng.

* `- Lớp <số> · còn mở · lượt <số> · <điều>`
* `- Lớp <số> · còn mở · chấm lại <mã> · <điều>`

`<mã>`: mã bản, gạch nối, mã đề, chép từ đầu phiếu. `<điều>`: điều còn thiếu; hậu quả khi gặp; cách làm tạm.

| Điều còn thiếu | Đổi `còn mở` thành `đã hết` khi có |
|---|---|
| Lỗi Chặn, hoặc hãng nêu lỗi chưa xác nhận | Phiếu của chính hãng đó xác nhận trên đúng bản |
| Chưa hãng nào chấm “Dùng được” | Phiếu “Dùng được” trên đúng mã |
| Phần mới chưa đủ 3 lượt | Đủ lượt, hoặc phần đó đã tách khỏi bản |

Không xoá dòng. Hãng khác thấy lỗi đã hết thì giữ `còn mở` và thêm “chờ (tên hãng) xác nhận”.

===== FILE: mau/ket-qua.md =====

# Kết quả: <tên việc>

**Ngày Minh quyết định:** <dd/mm/yyyy> · **Kết luận:** <Duyệt | Trả lại> · **Bản Minh xem:** ban-cuoi.md · mã <mã phiên bản mà lệnh `kiem` in ra>

Sửa sau khi duyệt thì chấm lại theo luật C2, chạy `kiem`, và trình Minh duyệt mã mới trước khi dùng, kể cả khi chỉ sửa câu chữ (luật C6).

## Điều còn mở lúc trình
Chép từ lệnh `kiem`: lỗi Chặn, lớp chưa có hãng nào chấm “Dùng được”, hãng chưa xác nhận, phần mới chưa đủ lượt. Không có thì ghi "Không có". Còn lỗi Chặn ở lớp 5, kể cả lỗi đã sửa mà hãng nêu chưa xác nhận, hoặc lỗi nghiêm trọng ở lớp 6 (vỡ hiển thị, hay trình bày khiến người đọc hiểu sai), thì phải sửa, chấm lại trên bản thật và trình lại trước khi giao dùng (luật C6).

| Lớp | Điều còn mở | Hậu quả khi gặp | Cách làm tạm |
|---|---|---|---|

**Dùng vào việc:** mã bản đã dùng, rồi <quyết định hoặc việc vận hành nào, từ ngày nào; chưa dùng thì ghi chưa>

## Lời Minh
> <chép nguyên văn>

## Lỗi Minh chỉ ra
Ghi mọi lỗi Minh chỉ ra, kèm nguyên nhân và kết quả thử lại. Mỗi lỗi Minh thấy mà tám lớp không bắt được là một lỗ hổng của hệ thống, không chỉ của bản này. Tìm nguyên nhân trước khi đổi người chấm hay sửa tiêu chuẩn.

*Trên điện thoại, kéo ngang bảng để xem đủ cột.*

| Lỗi | Phát sinh ở bản | Nguyên nhân | Lớp liên quan | Đã sửa ở | Thử lại |
|---|---|---|---|---|---|
| | | Lớp chấm để lọt / thiếu nguồn cho lớp đó / do sửa sau khi lớp đã đóng / đề sai | | | |

===== FILE: AGENTS.md =====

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
Repo này **công khai**. Không đưa vào: mật khẩu, khoá API, token, dữ liệu khách hàng, lương, số liệu tài chính nội bộ. Cần dùng thì đặt ở biến môi trường hoặc file nằm trong `.gitignore`. Nội dung nội bộ chưa từng công khai (SOP, quy trình, tài liệu), kể cả đoạn mới thêm vào file đã công khai, đề mẫu và hồ sơ trong `viec/`, thì Minh duyệt đúng bản sẽ đăng rồi mới commit (`quy-trinh/ra-de-va-cham-cheo.md` phần A).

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
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
