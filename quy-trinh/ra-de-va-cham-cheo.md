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
