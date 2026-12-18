<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->

===== FILE: quy-trinh/ra-de-va-cham-cheo.md =====

# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 5.7 · Cập nhật gần nhất: 18/12/2026 · Trạng thái: bản thử, theo phần H**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua **5 tầng** theo thứ tự, và bị soi bởi **8 lớp chấm**, mỗi lớp một câu hỏi, một căn cứ, một phiếu chấm riêng. **Mỗi lớp qua ít nhất 3 lượt chấm** trước khi đóng, và chỉ đóng trên đúng bản vừa được chấm. Bếp trưởng (Claude) ra đề và sửa, phụ bếp của nhiều hãng làm và chấm, Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một lần chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`. Cách ra đề ở tầng 1: `quy-trinh/ra-de.md`.

```mermaid
flowchart LR
  subgraph T1[Tầng 1 · Đề]
    A[Đề thô của Minh] --> G0[Cổng dữ liệu] --> B[Bếp trưởng ra đề] --> L0[Lớp 0 · Phản biện đề]
  end
  subgraph T2[Tầng 2 · Làm]
    C[Phụ bếp làm độc lập, tên giấu]
  end
  subgraph T3[Tầng 3 · Nội dung]
    L1[1 · Đúng đề] --> L2[2 · Logic] --> L3[3 · Chuyên môn] --> L4[4 · Nhất quán] --> L5[5 · An toàn]
  end
  subgraph T4[Tầng 4 · Hình thức, trên bản thật]
    L6[6 · Giao diện]
    L7[7 · Văn phong]
  end
  subgraph T5[Tầng 5 · Duyệt và học]
    M[Minh duyệt] --> H[Tìm nguyên nhân lỗi lọt, sửa đúng chỗ]
  end
  L0 --> C --> L1
  L5 --> L6 & L7
  L6 & L7 --> M
```

Trong mỗi lớp:

```
Lượt 1 ─► sửa ─► Lượt 2 ─► sửa ─► Lượt 3 ─┬─ không còn Chặn, không sửa thêm ─► đóng lớp
soi mới          kiểm lỗi cũ        như lượt 2 │
                 rồi soi tiếp                  └─ còn Chặn, hoặc sửa thêm ─► lượt 4, 5
                                                  vẫn còn Chặn ─► thu hẹp phạm vi, chấm tiếp
```

Bản đóng lớp luôn là bản vừa được chấm. Trước khi mở lớp sau, bếp trưởng xử lý các lớp trước bị ảnh hưởng (luật C2). Lớp 6 và 7 chấm song song.

## A. Năm tầng

| Tầng | Làm gì | Ai | Đầu ra trong `viec/<ngày>-<tên-việc>/` |
|---|---|---|---|
| **1 · Đề** | Qua cổng dữ liệu, ra đề theo tám bước của `quy-trinh/ra-de.md`, cho một hãng khác phản biện đề (lớp 0), sửa đề | Bếp trưởng, phụ bếp | `de-tho.md` lời gốc của Minh, `de-bai.md`, `ke-hoach.md` khi việc lớn |
| **2 · Làm** | Phụ bếp được chọn theo `quy-trinh/bep-truong.md` phần B làm cùng một đề, không thấy bản của nhau | Phụ bếp | `ban-lam/ban-a.md`, `ban-b.md`… ; `danh-tinh.txt` |
| **3 · Nội dung** | Lớp 1 đến 5, mỗi lớp ít nhất 3 lượt. Lượt 1 của lớp 1 chấm chéo các bản làm, rồi bếp trưởng gộp thành một | Phụ bếp chấm, bếp trưởng sửa | `cham/lop-<số>/luot-<số>-…`, `ban-gop-1.md` … `ban-gop-5.md`, `tong-hop.md` theo `mau/tong-hop.md` |
| **4 · Hình thức** | Lớp 6 và 7 chấm song song, mỗi lớp ít nhất 3 lượt, trên bản hiển thị thật | Phụ bếp chấm, bếp trưởng sửa | `anh/` ảnh chụp, `ban-cuoi.md` |
| **5 · Duyệt và học** | Lệnh `kiem` xác nhận bản cuối qua đủ các lớp, rồi Minh duyệt. Lỗi Minh thấy được tìm nguyên nhân trước, rồi sửa đúng chỗ gây ra | Minh, bếp trưởng | `ket-qua.md` theo `mau/ket-qua.md`, bảng điểm |

**Cổng dữ liệu**, trước lần gọi AI đầu tiên: bếp trưởng kiểm đề thô, dữ liệu và tệp đính kèm theo `tieu-chuan/an-toan.md` phần A. Dữ liệu thật nhạy cảm thay bằng dữ liệu giả hoặc đã che. Trong `de-tho.md`, chỗ che ghi `[đã che: loại dữ liệu]`, phần còn lại giữ nguyên văn; bản chưa che không nằm trong repo. Thứ phát sinh sau đó và cũng được gửi cho AI (`tong-hop.md`, phiếu chấm, ảnh trong `anh/`) qua cùng cổng này trước mỗi lượt. *Vì lớp 5 kiểm sản phẩm, còn dữ liệu đã gửi cho AI thì không lấy lại được.*

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau lớp 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Tám lớp chấm

Mỗi lớp chỉ soi thứ của lớp đó. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. **Mọi lớp luôn chạy**, kể cả việc nhỏ, trừ một trường hợp: lớp 3 được bỏ khi việc không thuộc nghề nào có file tri thức. Khi đó bếp trưởng ghi dòng `- Lớp 3 · không áp dụng · <lý do>` vào `tong-hop.md`, và Minh thấy dòng này khi duyệt. Việc chỉ có một bản làm thì chép bản đó thành `ban-gop-1.md`, lớp 1 chấm bản này theo tiêu chí nghiệm thu. Bản có sẵn từ trước, không qua bước `lam`, thì ghi dòng `- Lớp 1 · chấm bù · <nguồn>` vào `tong-hop.md`; việc đó không được tính là chạy đúng thứ tự (phần H), và sổ chạy ghi “chấm bù”. Tiêu chí nào cần phiếu hay hồ sơ nằm trong thư mục việc để kiểm thì liệt kê các file đó ở `bang-chung.txt`, lệnh gửi kèm cho lớp 1.

| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |
|---|---|---|---|---|
| **0 · Đề** | Đề có đúng việc Minh cần, đủ để làm mà không phải đoán không? | `de-tho.md` (lời gốc của Minh), `quy-trinh/ra-de.md`, nhất là năm câu ở phần B, `mau/de-bai.md` | ChatGPT | Đề hỏi sai việc, thiếu dữ kiện quyết định, tiêu chí nghiệm thu không kiểm được |
| **1 · Đúng đề** | Bản làm có đúng đề và đủ đầu ra không? | Mục 7 của `de-bai.md` | Lượt 1: Claude và ChatGPT chấm chéo các bản làm. Từ lượt 2: ChatGPT chấm `ban-gop-1.md` | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định |
| **2 · Logic** | Lập luận có đứng vững trước người phản biện giỏi nhất không? | `tieu-chuan/logic.md` | Claude và ChatGPT. Luôn ít nhất hai hãng | Kết luận không căn cứ, tự mâu thuẫn, thứ tự sai phụ thuộc |
| **3 · Chuyên môn** | Chuyên gia của nghề này có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` | ChatGPT | Trái chuẩn nghề, bỏ sót phần nghề nào cũng cần |
| **4 · Nhất quán** | Có khớp tên gọi, số liệu, quyết định đã chốt của cả hệ thống không? | `tieu-chuan/nhat-quan.md`, tài liệu gốc ghi ở mục 8 của đề | ChatGPT | Đi ngược quyết định đã chốt mà không nói, một thứ hai tên |
| **5 · An toàn** | Có lộ dữ liệu, sai quyền, hay bước không đảo ngược được không? | `tieu-chuan/an-toan.md` | ChatGPT | Lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt |
| **6 · Giao diện** | Nhìn bản thật, mắt có đi đúng chỗ quan trọng không? | `tieu-chuan/ui-ux.md`, ảnh trong `anh/` | Gemini. Khi Gemini hết lượt: Claude và ChatGPT | Kết luận chìm, sai hình thức trình bày, lỗi hiển thị |
| **7 · Văn phong** | Đọc có nắm ngay, đúng nghĩa, đúng giọng không? | `tieu-chuan/ngon-ngu.md` | ChatGPT | Sai nghĩa, câu mơ hồ ở chỗ cần quyết định |

**Vì sao thứ tự này.** Đề sai thì mọi lớp sau chấm đúng một bài sai, nên lớp 0 đứng trước khi làm. Nội dung trước hình thức, vì sửa câu chữ, bố cục khi nội dung chưa đứng vững là sửa hai lần. An toàn đứng cuối tầng nội dung để soi bản đã đủ ý.

**Ít nhất ba lượt mỗi lớp.** Lượt 1 soi bản theo căn cứ của lớp. Bếp trưởng sửa và ghi xử lý từng lỗi vào `tong-hop.md`. Từ lượt 2, người chấm nhận lại phiếu của mình và phần xử lý của bếp trưởng, kiểm từng lỗi cũ là **đã đóng**, **chưa đóng** hay **đóng sai**, rồi soi tiếp bản đã sửa. Người chấm vào giữa lớp nhận mọi phiếu lượt trước làm bàn giao. *Vì một lần phản biện rồi sửa thì không ai kiểm bản sửa: lỗi sửa chưa tới, hoặc lỗi mới do chính lần sửa sinh ra, sẽ lọt qua.*

**Lượt cuối là lượt kiểm.** Sau lượt 3 không còn Chặn, bếp trưởng chọn một: đóng lớp trên đúng bản vừa chấm, lỗi Nên sửa còn lại ghi lý do không sửa hoặc chuyển thành việc sau; hoặc sửa tiếp và chạy thêm một lượt.

**Phụ bếp chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp. Với hai phụ bếp làm và đúng 3 lượt mỗi lớp, một việc tốn khoảng 30 lượt gọi AI. Vì lớp nào cũng sửa bản, gần như việc nào cũng cần thêm phiếu đối chiếu và vài lượt chấm lại theo luật C2, nên **dự trù 40 đến 50 lượt**; lớp nào cần hơn 3 lượt thì cộng thêm. Con số này là ước lượng, sửa lại theo `so-chay.txt` của việc thật. Lệnh bắt lớp nào cũng có hãng khác Claude chấm, vì bếp trưởng là Claude và dễ bỏ qua lối nghĩ của chính mình. Đổi phân vai theo `quy-trinh/bang-diem-ai.md`.

**Bản thật.** Trước mỗi lượt của lớp 6, bếp trưởng chụp bản hiển thị ở khổ máy tính và điện thoại vào `anh/`, kể cả khi đầu ra là Markdown, đặt tên `may-tinh….png` và `dien-thoai….png`, và ghi mã của bản được chụp vào `anh/nguon.txt`. Lệnh từ chối lớp 6 khi thiếu một khổ hoặc ảnh chụp từ bản khác, và loại phiếu không xác nhận đã mở từng ảnh. Markdown thì dựng ra trang giống GitHub rồi chụp, gồm cả sơ đồ. *Vì người chấm chỉ đọc chữ thô thì không thấy bảng tràn, sơ đồ vỡ.*

**Phần mềm chạy được**, ví dụ một luồng ERP: đề phải ghi cách mở bản chạy, dữ liệu thử và các ca nghiệm thu theo vai. Lớp 3 chạy luồng đúng SOP, lớp 5 thử bằng vai đủ quyền và vai thiếu quyền rồi đối chiếu trạng thái và lịch sử, lớp 6 thao tác trên bản chạy. Đọc mã không thay cho chạy thử. Lệnh hiện chỉ thu và gửi văn bản, nên từ chối bước `lam` với loại việc này. Với việc phần mềm, bản được chấm ở mọi lớp là **hồ sơ bàn giao** theo `mau/ban-giao.md`: commit của mã, lệnh mở, tài khoản thử, dữ liệu thử và kết quả từng ca. Mã đổi thì commit trong hồ sơ đổi, nên phiếu cũ tự hết giá trị. Phần còn phải làm trước việc phần mềm đầu tiên là cho lệnh `lam` thu được mã và cho người chấm mở được bản chạy; làm khi Minh đã chốt nền tảng ERP.

## C. Bảy luật giữ cho bản cuối thật sự qua đủ các lớp

1. **Mỗi phiếu gắn đúng phiên bản của bản và của đề.** Lệnh chụp lại bản và đề trước khi gửi, rồi ghi mã `<mã bản>-<mã đề>` vào đầu phiếu. Mã đề gồm cả nội dung các file nguồn nêu ở mục 8 của đề `AGENTS.md` và mọi file trong `tieu-chuan/`, nên SOP, tài liệu gốc hay tiêu chuẩn chấm đổi thì mã cũng đổi. Người chấm cùng lượt đọc nguồn từ một bản chụp chung. Lớp 0 dùng mã của riêng `de-bai.md`, không kèm nguồn, và mã lời gốc của Minh, vì lớp này so đề với lời Minh. Luật ra đề đổi sau khi lớp 0 đã đóng thì áp cho đề của việc sau; đề đã đóng không phải chấm lại. Lớp 6 thêm mã của ảnh chụp. Bản hoặc đề đổi thì phiếu cũ không còn tính cho bản mới.
2. **Bản hoặc đề đổi thì mọi lớp đã đóng phải có kết quả cho phiên bản mới.** Có hai cách: chấm lại trên bản mới (`BAN=<tên bản>`), hoặc phiếu đối chiếu (lệnh `doi-chieu`). Khi đối chiếu, một hãng khác Claude đọc phần khác nhau giữa hai phiên bản và kết luận từng lớp là **Giữ** hay **Chấm lại**. Người đối chiếu ghi số dòng của bảng dưới mà phần đổi gặp phải; lớp mà bảng bắt chấm lại thì lệnh tự đổi thành Chấm lại, dù người đối chiếu ghi Giữ. Lớp 0 không đối chiếu: đề hay lời gốc đổi thì chạy thêm lượt lớp 0 và đóng lại. Bếp trưởng không tự khai là được giữ. Mỗi lớp chỉ đối chiếu từ lần chấm sạch gần nhất của nó. Đã có kết luận Chấm lại thì lớp đó không đối chiếu được nữa, kể cả khi bản đổi thêm, cho tới khi có phiếu chấm lại hết Chặn. Bản nào bị chấm lại mà còn Chặn thì kết quả cũ của nó cũng hết dùng được. Lớp 6 luôn chụp ảnh mới và chấm lại. *Vì người vừa sửa là người dễ tin nhất rằng sửa của mình vô hại.*

   | Sửa gì | Lớp phải chấm lại |
   |---|---|
   | 1 · Đề: mục tiêu, đầu ra, tiêu chí nghiệm thu | 1, và lớp nào có căn cứ bị đổi. Lớp 0 đóng lại trước |
   | 2 · Số liệu, kết luận, phạm vi, luồng, bước duyệt | 1, 2, 3, 4, 5 |
   | 3 · Ai được làm gì, quyền của vai | 2, 3, 4, 5 |
   | 4 · Tên gọi, tên trạng thái, không đổi nghĩa | 4, 7 |
   | 5 · Bố cục, hoặc câu chữ làm đổi bố cục | 6, 7 |
   | 6 · Câu chữ không đổi nghĩa, không đổi bố cục | 7 |

   Sửa rơi vào nhiều dòng thì gộp các lớp lại. Chấm lại mà còn Chặn thì sửa rồi chấm lại tiếp.
3. **Chỉ mở lớp sau khi mọi lớp trước có kết quả cho đúng phiên bản đem chấm.** Lệnh kiểm các lớp trước ở hai chỗ: lúc mở lượt 1 của lớp sau, và ở bước `kiem`. Giữa các lượt của một lớp, lệnh chỉ kiểm lớp 0. *Vì bản còn sửa tiếp giữa các lượt, đối chiếu sau mỗi lượt là làm nhiều lần cùng một việc.* Lớp đóng khi đủ ba điều: ít nhất 3 lượt, lượt nào cũng đủ phiếu; lượt cuối không còn Chặn; dòng đóng trong `tong-hop.md` mang đúng mã của lượt cuối. Lệnh tự so mã và đếm lỗi Chặn, loại phiếu sai khung.
4. **Chấm trái nhau thì theo căn cứ, không theo số đông.** Bếp trưởng ghi lý do chọn vào `tong-hop.md`.
5. **Còn lỗi Chặn sau lượt 3** thì ghi vào `tong-hop.md` cách đổi (sửa bản, đổi người chấm, hay bổ sung căn cứ) rồi chạy lượt 4, 5. Đổi người hay đổi căn cứ mà bản không đổi thì ghi dòng `- Lớp <số> · mở lượt <số> · <đã đổi gì>` để lệnh cho chạy. **Còn Chặn 5 lượt liền thì phải thu hẹp phạm vi:** tách phần kẹt thành việc sau, ghi vào `viec-sau.md` của việc đó, rồi ghi dòng `- Lớp <số> · thu hẹp · lượt <số> · <phần đã tách>`. Phần tách ra mà đề có nêu thì sửa đề theo luật 7. Chỉ dòng thu hẹp hoặc một lượt sạch mới đếm lại từ đầu. Minh thấy `viec-sau.md` khi duyệt. Chỉ hỏi Minh khi đó là quyết định kinh doanh, dữ kiện chỉ Minh biết, hoặc bước khó đảo ngược.
6. **Minh duyệt đúng bản mà mọi lớp còn giá trị trên đó.** Trước khi trình, chạy lệnh `kiem`: lệnh đối chiếu từng lớp với mã của `ban-cuoi.md` và in ra lớp được bỏ, lớp được giữ kết quả để Minh thấy. `ket-qua.md` ghi mã của bản được duyệt. Sửa sau khi duyệt thì chấm lại lớp bị ảnh hưởng theo luật 2 trước khi dùng.
7. **Phần mới thêm giữa lớp thì tính lượt lại từ đầu cho phần đó**, dù do Minh nói thêm, do đề đổi hay do bếp trưởng thêm khi sửa lỗi. Phần mới là một luật, một mục hay một kết luận chưa từng có trong bản; sửa đúng chỗ phiếu nêu thì không tính. Bếp trưởng ghi `- Lớp <số> · tính lượt từ <số> · <phần mới>`, lệnh đòi đủ 3 lượt kể từ lượt đó. Minh nói thêm thì ghi lời mới vào `de-tho.md`, sửa đề, chạy thêm lượt lớp 0 và đóng lại, rồi theo luật 2. Lời mới là một đầu ra khác thì tách thành việc riêng.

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
- Lỗi cài bị lọt: tìm nguyên nhân (người chấm, hay căn cứ chưa rõ), sửa, rồi thử lại với lỗi khác cùng loại. Phụ bếp để lọt 2 lần ở cùng một lớp thì đổi phụ bếp cho lớp đó.

## F. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo:

```bash
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 0      # lớp 0, phản biện de-bai.md
cong-cu/chay-viec.sh lam  viec/2026-12-18-pham-vi-erp        # tầng 2, mặc định claude và codex
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 1      # lớp 1; chạy lại lệnh này cho lượt sau
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 2      # lớp 2, lượt 1 chấm ban-gop-1.md, lượt sau chấm ban-gop-2.md
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 6      # lớp 6 và 7 cùng lượt, lượt 1 chấm ban-gop-5.md, lượt sau chấm ban-cuoi.md
BAN=ban-cuoi cong-cu/chay-viec.sh cham viec/... 3            # chấm lại lớp 3 trên bản đã sửa (luật C2)
BAN=ban-gop-2.cai-loi cong-cu/chay-viec.sh cham viec/... 3   # lượt chấm riêng trên bản có lỗi cài
AI_LOP_6="claude codex" cong-cu/chay-viec.sh cham viec/... 6 # đổi phụ bếp riêng lớp 6, lớp 7 giữ mặc định
cong-cu/chay-viec.sh doi-chieu viec/... ban-gop-4            # bản đổi: ChatGPT kết luận lớp nào giữ, lớp nào chấm lại (luật C2)
cong-cu/chay-viec.sh kiem viec/2026-12-18-pham-vi-erp        # trước khi trình Minh: ban-cuoi.md qua đủ các lớp chưa
```

Mỗi AI đứng trong một bản sao tạm chỉ gồm các file đã đưa lên Git, trừ thư mục `viec/`. Bản sao không chứa bản của nhau, danh tính, lỗi cài, hay file trong `.gitignore`. **Giả định:** AI không tự tìm đọc ngoài bản sao. Bản sao không phải hàng rào, nên dữ liệu nhạy cảm thật không để trên máy chạy lệnh. Trước khi gửi, lệnh quét các dạng khoá bí mật hay gặp và dừng nếu thấy; bước này không thay cho cổng dữ liệu. Lúc chấm, AI nhận đề, bản cần chấm, dòng của lớp đó trong phần B; lớp 0 nhận thêm `de-tho.md`, lớp 6 nhận thêm ảnh trong `anh/`.

Lệnh tự ghi từng bước kèm giờ và mã phiên bản vào `so-chay.txt`, để lần lại được việc nào làm trước. Lệnh tự đếm lượt. Từ lượt 2, lệnh gửi kèm phiếu lượt trước và `tong-hop.md`. Mỗi lượt có danh sách phiếu phải có (`luot-<số>.can`). Một AI lỗi thì lượt chưa xong: chạy lại đúng lệnh để bù phiếu thiếu, AI hết lượt thì đổi người ngay trong lệnh đó. Người mới nhận phiếu lượt trước làm bàn giao.

**Điều kiện để lệnh bảo đảm đúng:** mỗi việc chỉ một bếp trưởng chạy, mỗi lúc một lệnh, và không sửa file của việc đó khi lệnh đang chạy. Ngoài điều kiện này, lệnh vẫn cố chụp bản trước khi gửi, nhưng không cam kết. Hồ sơ trong `cham/`, `so-chay.txt` và thư mục `.tam/` do lệnh ghi, không sửa tay; mất `.tam/` thì phải chấm lại thay vì đối chiếu.

Lệnh tự từ chối khi: mở lượt 1 của một lớp mà có lớp trước chưa đóng hoặc chưa có kết quả cho bản đem chấm; `lam` khi lớp 0 chưa đóng trên đúng đề và đúng lời gốc hiện tại; bếp trưởng chưa ghi xử lý lượt trước; đã đủ lượt mà bản chưa đổi và không có dòng mở lượt; còn Chặn 5 lượt liền mà không có dòng thu hẹp; bản làm được làm theo đề cũ hoặc nguồn cũ; làm lại mà còn bản gộp hay phiếu lớp 1 của lần trước; lớp 2 có ít hơn hai hãng; lớp chỉ có Claude chấm; bản làm không có ai khác chấm; đề dẫn tới file chưa có trên Git hoặc không ghi rõ tài liệu gốc.

## G. Học từ góp ý của Minh

Mỗi lỗi Minh chỉ ra được ghi trong `ket-qua.md` kèm bản phát sinh và nguyên nhân: lớp chấm để lọt, lớp thiếu nguồn, sửa sau khi lớp đã đóng, hay đề sai. Nguyên nhân là lớp để lọt thì sửa căn cứ của đúng lớp đó: file trong `tieu-chuan/` cho lớp 2, 4, 5, 6, 7; file trong `tri-thuc/` cho lớp 3; `quy-trinh/ra-de.md` cho lớp 0; file này hoặc `quy-trinh/bep-truong.md` cho cách chạy. Theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`. *Vì sửa bản mà không sửa chỗ gây lỗi thì lần sau lỗi lọt đúng chỗ cũ.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn, giờ bạn overview xem lần cuối về tầng và lớp. làm mạnh mẽ thông minh vô” | Bếp trưởng tự phản biện thiết kế trước khi giao, không chờ Minh chỉ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, kiểm người chấm bằng lỗi cài, truy lớp để lọt | A, B, E, G |
| 18/12/2026 | “nếu MIn đang giao xuống Mun thì rõ ràng cầng 3 lần check tầng với nhau chứ ko chỉ phản biện 1 lần r sửa phải làm nhiều lớp” | Mỗi lớp 3 lượt chấm và sửa. Lượt 2, 3 kiểm lỗi cũ đã đóng thật chưa rồi soi tiếp. Lớp chỉ đóng khi đủ 3 lượt | B, C3 |

## H. Khi nào hết bản thử

Quy trình này đang là **bản thử**. Minh cho chạy thử từng việc một; chạy thêm việc nào cũng hỏi Minh, lời Minh ghi trong `de-tho.md` của việc đó. Bếp trưởng chỉ trình Minh quyết định áp dụng rộng khi đủ bốn điều, mỗi điều kèm bằng chứng:

| # | Điều kiện | Bằng chứng |
|---|---|---|
| 1 | Một việc ra tài liệu vận hành Minh dùng thật, đi đúng thứ tự từ lớp 0 tới `kiem` bằng AI thật | `so-chay.txt` do lệnh tự ghi giờ: lớp 0 đóng trên đúng mã đề, rồi `lam`, rồi các lượt chấm, rồi `kiem`; mã trong sổ khớp phiếu ở `cham/`, và sổ không có dòng “chấm bù”. `tong-hop.md` ghi bản gộp đầu tiên lấy khung từ bản làm nào, mã nào trong sổ, và mã của bản gộp vừa lập. Lời Minh xác nhận đã dùng tài liệu vào việc gì |
| 2 | Minh duyệt kết quả của việc đó | `ket-qua.md` |
| 3 | Lớp nào từng để lọt lỗi cài đã thử lại với lỗi khác cùng loại và bắt được hết | `loi-cai.md` |
| 4 | Lỗi Minh chỉ ra mà một lớp đáng lẽ bắt được: đã sửa đúng nguyên nhân, và lớp đó bắt được lỗi cùng loại khi cài thử | `ket-qua.md`, `loi-cai.md` |

**Giả định:** hồ sơ này để chống nhầm lẫn và bỏ sót, không chống người cố ý làm giả. Bếp trưởng cố ý tráo bản hay sửa sổ thì nằm ngoài phạm vi quy trình.

Bếp trưởng lập bảng bốn điều, ChatGPT đối chiếu từng bằng chứng, rồi mới trình. **Áp dụng rộng ở mốc này chỉ gồm tài liệu vận hành**, vì việc thử chỉ chứng minh được loại đó. Mở sang nghiệp vụ khác là quyết định riêng của Minh. Phần mềm ERP có mốc thử riêng, sau khi lệnh thu được mã và người chấm mở được bản chạy.

## Nhật ký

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

**Phiên bản 1.2 · Cập nhật gần nhất: 18/12/2026**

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
Một đề chỉ một đầu ra, một lượt làm đọc xong. Việc lớn hơn thì lập `ke-hoach.md` theo `mau/ke-hoach.md`:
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
Sau khi Minh duyệt, bếp trưởng nhìn lại đề:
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

- 18/12/2026 · 1.2 · Cách chọn số phụ bếp trỏ về luật bếp trưởng; Minh trả lời sau thì sửa đề và chấm lại theo luật C7.
- 18/12/2026 · 1.1 · Nối với cổng dữ liệu và số lượt của quy trình 5.1; phương án mặc định không áp cho quyết định khó đảo ngược.
- 18/12/2026 · 1.0 · Bản đầu: tám bước ra đề, năm câu kiểm đề tốt, đề mẫu và bảng chất lượng đề.

===== FILE: quy-trinh/bep-truong.md =====

# Luật bếp trưởng · MagentX

**Phiên bản 2.5 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.* Ngoại lệ: việc sửa chính quy trình này do bếp trưởng làm, và hãng khác phải có mặt ở mọi lớp chấm để bù.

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
- Sau lớp 1 được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Ghi vào `tong-hop.md` khung lấy từ bản nào, mã nào, ghép gì từ bản khác, và mã của bản gộp vừa lập. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. Buộc phải thêm thì theo luật C7 của quy trình. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Lượt 1 của lớp N chấm `ban-gop-<N-1>.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, từ lượt 2 chấm và sửa tại chỗ trên file này. Đầu ra là chính các file trong repo thì sửa file gốc rồi tạo lại bản gộp bằng `cong-cu/gop-file.sh`. Tầng 4 sửa vào `ban-cuoi.md`.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo luật C2 của quy trình. Lớp đã đóng thì chạy lệnh `doi-chieu`; lớp nào phiếu đối chiếu ghi Chấm lại thì chấm lại bằng `BAN=<tên bản>`.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, chỉ khi lượt cuối không còn Chặn, với đúng mã của bản được chấm ở lượt cuối. Muốn sửa thêm thì chạy thêm một lượt.
- Trước khi trình Minh, chạy `cong-cu/chay-viec.sh kiem viec/<việc>`. Lệnh chưa báo đủ điều kiện thì chưa trình.
- Trước mỗi lượt lớp 6 · Giao diện: chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/` (`may-tinh….png`, `dien-thoai….png`), ghi mã bản vào `anh/nguon.txt`. Áp cho cả Markdown.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: một lượt chấm riêng trên `ban-gop-<số>.cai-loi.md`, lượt chính vẫn chấm bản sạch.

## D. Khi nào hỏi Minh

Chỉ hỏi trong ba trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Quyết định kinh doanh mà các phụ bếp chấm trái nhau và căn cứ không đủ phân xử.

Lỗi kỹ thuật còn Chặn sau lượt 3 thì xử lý theo luật C5 của quy trình, không đẩy cho Minh. *Vì Minh không có căn cứ kỹ thuật để phân xử, hỏi chỉ chuyển việc khó sang người duyệt.*

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Ghi dòng của việc này vào bảng “Chất lượng đề”, theo bước 8 của `quy-trinh/ra-de.md`.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`. Tìm nguyên nhân trước: lớp chấm để lọt, lớp thiếu nguồn, lỗi phát sinh do sửa sau khi lớp đã đóng, hay đề sai. Rồi sửa đúng chỗ gây ra: người chấm, căn cứ, luật sửa, hay đề.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A3 |

## Nhật ký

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

**Cập nhật gần nhất: 18/12/2026**

Sau mỗi việc chạy qua `quy-trinh/ra-de-va-cham-cheo.md`, bếp trưởng thêm dòng cho từng phụ bếp. Đủ 5 việc cùng loại thì xem lại phân vai theo `quy-trinh/bep-truong.md` phần B.

## Làm bài

| Ngày | Việc | Loại việc | AI | Lỗi Chặn bị chấm | Bản cuối lấy nhiều nhất từ bản này | Minh |
|---|---|---|---|---|---|---|

## Chất lượng đề

Bếp trưởng ghi sau khi Minh duyệt, theo bước 8 của `quy-trinh/ra-de.md`.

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

**Phiên bản 1.2 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ cho hai chỗ trong `quy-trinh/ra-de-va-cham-cheo.md`: **cổng dữ liệu** trước lần gọi AI đầu tiên (câu 1 và 6, áp cho đề, dữ liệu, tệp đính kèm, và mọi thứ gửi cho AI ở các lượt sau như `tong-hop.md`, phiếu chấm, ảnh, file trong repo đang sửa dở trên máy), và **lớp 5 · An toàn** chấm chính sản phẩm (cả sáu câu). Một lỗi an toàn lọt qua có thể không sửa lại được, nên cả hai luôn chạy.

## A. Sáu câu kiểm

1. **Dữ liệu nhạy cảm:** có mật khẩu, khoá API, token, dữ liệu khách, lương, số liệu tài chính nội bộ không? Repo công khai, lộ một lần là lộ vĩnh viễn.
2. **Phân quyền:** ai xem, ai sửa, ai duyệt, ai xoá được gì? Có vai nào được nhiều quyền hơn việc cần không?
3. **Dấu vết:** thao tác với tiền, duyệt, xoá, sửa số đã chốt có ghi lại ai làm, lúc nào không?
4. **Khó đảo ngược:** bản này có đề xuất bước nào không làm lại được không (xoá dữ liệu, gửi ra ngoài, đổi cấu trúc dữ liệu đang dùng)? Bước đó đã có điểm dừng để Minh duyệt chưa?
5. **Điểm gãy vận hành:** nếu một người, một phần mềm hay một nhà cung cấp ngừng, việc gì dừng theo? Có cách chạy tạm không?
6. **Pháp lý:** có cam kết, hợp đồng, dữ liệu cá nhân nào cần đúng luật Việt Nam không?

## B. Mức lỗi

- **Chặn:** lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt, quyền xoá hoặc duyệt tiền không giới hạn.
- **Nên sửa:** thiếu dấu vết, vai quá rộng, điểm gãy chưa có cách chạy tạm.
- **Gợi ý:** an toàn hơn nếu đổi.

## Nhật ký

- 18/12/2026 · 1.2 · Cổng dữ liệu áp cho cả thứ phát sinh giữa các lượt chấm.
- 18/12/2026 · 1.1 · Thêm cổng dữ liệu trước lần gọi AI đầu tiên, theo phản biện của ChatGPT.
- 18/12/2026 · 1.0 · Bản đầu: sáu câu kiểm cho lớp An toàn.

===== FILE: tri-thuc/van-hanh.md =====

# Tri thức nghề: vận hành · MagentX

**Phiên bản 1.1 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Loại việc đầu tiên Superthinking tập trung làm giỏi: hệ điều hành của công ty, đích là ERP MagentX. Bếp trưởng đọc file này khi ra đề, phụ bếp đọc khi chấm lớp 3 · Chuyên môn.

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

Bản được chấm ở mọi lớp khi đầu ra là phần mềm chạy được. Người làm điền, bếp trưởng kiểm lại trước khi gửi chấm.

- **Phiên bản:** commit <mã commit của bản chạy>
- **Mở bản chạy:** <lệnh, địa chỉ, thời gian khởi động>
- **Dữ liệu thử:** <file tạo dữ liệu, cách đưa về trạng thái ban đầu>. Chỉ dùng dữ liệu giả
- **Tài khoản thử:** <mỗi vai một tài khoản; mật khẩu để ở file tạo dữ liệu, không ghi ở đây>
- **SOP của luồng:** <đường dẫn>

## Ca nghiệm thu

Mỗi luồng có ít nhất một ca bằng vai đủ quyền và một ca bằng vai thiếu quyền. Ghi kết quả thấy được, không ghi suy ra từ mã.

| # | Vai | Thao tác | Phải thấy | Đã thấy | Trạng thái, lịch sử ghi lại | Ảnh |
|---|---|---|---|---|---|---|
| 1 | | | | | | `anh/…` |

===== FILE: mau/phieu-cham.md =====

# Phiếu chấm: <ban-a>

**Bản được chấm:** <tên bản> · mã <lệnh chạy điền> · **Lượt:** <số | lai>

**Người chấm:** <ai> · **Ngày:** <dd/mm/yyyy> · **Lớp:** <0 Đề | 1 Đúng đề | 2 Logic | 3 Chuyên môn | 4 Nhất quán | 5 An toàn | 6 Giao diện | 7 Văn phong>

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

# Tổng hợp: <tên việc>

Bếp trưởng ghi sau mỗi lượt chấm. Lệnh chạy đọc các dòng bắt đầu bằng "- Lớp", nên giữ đúng dạng.

## Lớp <số> · <tên lớp> · lượt <số>

**Bản được chấm:** <tên bản> · mã <mã phiên bản> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| | Chặn | Đã sửa / Không sửa / Chuyển việc sau | | |

Sau lượt cuối (từ lượt 3) không còn Chặn và không sửa thêm. Mã chép từ đầu phiếu của lượt cuối:

- Lớp <số> · đóng · <tên bản> · mã <mã phiên bản>

Thêm phần mới giữa lớp (luật C7), tính đủ 3 lượt kể từ lượt đầu tiên chấm phần mới:

- Lớp <số> · tính lượt từ <số> · <phần mới>

Chạy thêm lượt mà bản không đổi (luật C5):

- Lớp <số> · mở lượt <số của lượt sắp chạy> · <đã đổi người hay đổi căn cứ nào>

Còn Chặn 5 lượt liền, phải thu hẹp phạm vi (luật C5):

- Lớp <số> · thu hẹp · lượt <số của lượt sắp chạy> · <phần đã tách, ghi ở viec-sau.md>

===== FILE: mau/ket-qua.md =====

# Kết quả: <tên việc>

**Minh duyệt ngày:** <dd/mm/yyyy> · **Kết luận:** <Duyệt | Trả lại> · **Bản được duyệt:** ban-cuoi.md · mã <mã phiên bản mà lệnh `kiem` in ra>

Sửa sau khi duyệt thì chấm lại lớp bị ảnh hưởng theo luật C2 của quy trình trước khi dùng.

**Dùng vào việc:** <quyết định hoặc việc vận hành nào, từ ngày nào; chưa dùng thì ghi chưa>

## Lời Minh
> <chép nguyên văn>

## Lỗi Minh chỉ ra
Mỗi lỗi Minh thấy mà tám lớp không bắt được là một lỗ hổng của hệ thống, không chỉ của bản này. Tìm nguyên nhân trước khi đổi người chấm hay sửa tiêu chuẩn.

| Lỗi | Phát sinh ở bản | Nguyên nhân | Lớp liên quan | Đã sửa ở |
|---|---|---|---|---|
| | | Lớp chấm để lọt / thiếu nguồn cho lớp đó / do sửa sau khi lớp đã đóng / đề sai | | |

===== FILE: cong-cu/chay-viec.sh =====

#!/usr/bin/env bash
# Chạy bước làm, các lớp chấm mù và bước kiểm trước khi trình, theo quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # chạy lại cho lượt sau; lớp 6 chạy kèm lớp 7
#   cong-cu/chay-viec.sh doi-chieu viec/<ngày>-<tên-việc> <tên bản>  # bản đã đổi: lớp nào giữ được kết quả
#   cong-cu/chay-viec.sh kiem viec/<ngày>-<tên-việc>        # ban-cuoi.md đã qua đủ các lớp chưa
#
#   AI="claude codex gemini" …   đổi danh sách phụ bếp làm hoặc chấm
#   AI_LOP_6="claude" …          đổi phụ bếp riêng cho một lớp
#   BAN=ban-cuoi …               chấm lại một lớp trên bản khác (luật C2)
#   BAN=ban-gop-2.cai-loi …      kiểm người chấm bằng bản có lỗi cài (phần E)
#
# Mỗi AI đứng trong một bản sao tạm chỉ gồm file đã đưa lên Git, trừ viec/. Bản sao không chứa
# bản của nhau, danh tính, lỗi cài hay file trong .gitignore. Đây không phải hàng rào: AI vẫn có
# thể đọc ngoài bản sao nếu cố tìm, nên dữ liệu nhạy cảm thật không để trên máy chạy lệnh này.
#
# Mã phiên bản của một phiếu là <mã bản>-<mã đề>; lớp 0 là <mã đề>-<mã lời gốc>; lớp 6 thêm mã ảnh chụp.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
QT="$GOC/quy-trinh/ra-de-va-cham-cheo.md"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"
SO_LUOT=3      # số lượt tối thiểu của mỗi lớp
TOI_DA=5       # còn Chặn chừng này lượt liền thì phải thu hẹp phạm vi (luật C5)

loi() { echo "Lỗi: $*" >&2; exit 1; }
# Máy đặt ngôn ngữ C thì grep coi chữ Việt là dữ liệu nhị phân và không in dòng khớp. -a tắt việc đó.
# Gọi bằng đường dẫn vì bash 3.2 của máy Mac dừng cả lệnh khi "command grep" không khớp.
GREP="$(type -P grep)"; grep() { "$GREP" -a "$@"; }

case "$BUOC" in lam|cham|kiem|doi-chieu) ;; *) loi "bước phải là lam, cham, doi-chieu hoặc kiem. Xem đầu file." ;; esac
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
TH="$VIEC/tong-hop.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"; LUU="$TAM/ban"   # LUU: bản chụp của mọi bản đã gửi chấm
mkdir -p "$NHAT_KY" "$TAM" "$LUU"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
can_lenh() { local ai; for ai in $1; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }
# Chép trước, tính mã trên chính bản chép, nên mã luôn khớp nội dung sẽ gửi.
chup() { local t m; t="$(mktemp "$LUU/moi-XXXXXX")"; cp "$1" "$t"; m="$(ma "$t")"; mv "$t" "$LUU/$m.md"; echo "$m"; }
chup_anh() {
  local t m; t="$(mktemp -d "$LUU/anh-moi-XXXXXX")"; cp -R "$VIEC/anh/." "$t/"
  (cd "$t" && find . -type f | LC_ALL=C sort | while IFS= read -r f; do echo "$f"; cat "$f"; done) > "$TAM/anh.gop"; m="$(ma "$TAM/anh.gop")"
  if [ -d "$LUU/anh-$m" ]; then rm -r "$t"; else mv "$t" "$LUU/anh-$m"; fi; echo "$m"
}
# Các đường dẫn đề nêu ở mục 8: mọi chuỗi trong dấu ` có dấu / hoặc đuôi file, và mọi chuỗi trong dấu `
# ở dòng Tài liệu gốc, Tri thức nghề.
nguon_cua_de() {
  local muc; muc="$(sed -n '/^## 8\./,$p' "$VIEC/de-bai.md")"
  { echo "$muc" | grep -oE '`[^` ]+(/[^` ]*|\.[a-z0-9]+)`' || true
    echo "$muc" | grep -E '^- (Tài liệu gốc|Tri thức nghề):' | grep -oE '`[^`]+`' || true; } | tr -d '`' | LC_ALL=C sort -u
}
# Nguồn của một việc: file nêu ở mục 8, AGENTS.md và mọi tiêu chuẩn chấm trong tieu-chuan/.
ma_nguon() { local f; { nguon_cua_de; (cd "$GOC" && git ls-files tieu-chuan AGENTS.md); } | LC_ALL=C sort -u | while IFS= read -r f; do if [ -f "$GOC/$f" ]; then echo "nguồn: $f $(chup "$GOC/$f")"; fi; done; }
# Bản chụp đề của lớp 1 đến 7 kèm mã từng nguồn, nên nguồn đổi nội dung thì phiên bản cũng đổi.
chup_de() { { cat "$VIEC/de-bai.md"; ma_nguon; } > "$TAM/de-kem-nguon.md"; chup "$TAM/de-kem-nguon.md"; }
# khoa <lớp> <file bản>: mã phiên bản mà phiếu của lớp gắn vào
khoa() {
  local k; [ "$1" = 0 ] && { echo "$(chup "$VIEC/de-bai.md")-$(chup "$VIEC/de-tho.md")"; return; }
  k="$(chup "$2")-$(chup_de)"
  if [ "$1" = 6 ]; then if [ -d "$VIEC/anh" ]; then k="$k-$(chup_anh)"; else k="$k-thieuanh"; fi; fi
  echo "$k"
}
anh_cua() { (cd "$LUU/anh-$1" && find . -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.jpeg' \) | sed 's#.*/##' | LC_ALL=C sort); }
# Kiểm trên bộ ảnh đã chụp: đủ hai khổ, và chụp từ đúng bản đem chấm.
kiem_anh() { # <mã phiên bản lớp 6>
  local a="${1##*-}"
  [ -d "$LUU/anh-$a" ] || loi "lớp 6 cần ảnh chụp bản hiển thị trong anh/, kể cả khi đầu ra là Markdown."
  [ "$(cut -c1-8 "$LUU/anh-$a/nguon.txt" 2>/dev/null)" = "${1%%-*}" ] \
    || loi "ảnh trong anh/ không chụp từ bản đang chấm. Chụp lại rồi ghi mã ${1%%-*} vào anh/nguon.txt."
  { anh_cua "$a" | grep -q '^may-tinh' && anh_cua "$a" | grep -q '^dien-thoai'; } \
    || loi "lớp 6 cần ảnh cả hai khổ: anh/may-tinh*.png và anh/dien-thoai*.png."
}
# Sổ chạy: lệnh tự ghi giờ, bước, mã phiên bản, kết quả. Bếp trưởng không sửa tay. Dùng để lần lại đúng thứ tự.
so_chay() { echo "$(date '+%Y-%m-%d %H:%M:%S') · $*" >> "$VIEC/so-chay.txt"; }
so_hang() { echo $1 | tr ' ' '\n' | sort -u | wc -l | tr -d ' '; }

# ---------- Gọi AI ----------

# tao_ban_sao <ai> [mã đề]: bản sao tạm, chỉ file Git đang theo dõi và còn trên máy, trừ viec/.
# Nguồn nêu ở mục 8 của đề lấy từ bản chụp theo mã đề, nên mọi người chấm cùng lượt đọc cùng một nội dung.
tao_ban_sao() {
  local dich f h; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && git -c core.quotepath=off ls-files | grep -v '^viec/' \
    | while IFS= read -r f; do [ -f "$f" ] && echo "$f"; done | tar -cf - -T -) | (cd "$dich" && tar -xf -)
  if [ -n "${2:-}" ]; then
    while read -r _ f h; do if [ -n "$f" ]; then mkdir -p "$dich/$(dirname "$f")"; cp "$LUU/$h.md" "$dich/$f" || { echo "  ✗ mất bản chụp của nguồn $f" >&2; return 1; }; fi; done <<< "$(grep '^nguồn: ' "$LUU/$2.md" || true)"
  fi
  # File đã lên Git nhưng đang sửa dở trên máy cũng phải qua chốt quét khoá.
  (cd "$dich" && find . -type f | while IFS= read -r f; do quet_khoa "$f" || exit 1; done) || return 1
  echo "$dich"
}

# Chốt chặn cuối của cổng dữ liệu: chỉ bắt các dạng khoá hay gặp, không thay cho bếp trưởng tự kiểm.
quet_khoa() {
  if grep -Eq -e '-----BEGIN [A-Z ]*PRIVATE KEY' -e 'AKIA[0-9A-Z]{16}' -e 'sk-[A-Za-z0-9_-]{20,}' \
       -e 'gh[pousr]_[A-Za-z0-9]{30,}' -e 'AIza[0-9A-Za-z_-]{30,}' "$1"; then
    echo "  ✗ nội dung sắp gửi có chuỗi giống khoá bí mật, chưa gửi: $1" >&2; return 1
  fi
}

# goi_ai <ai> <thư mục chạy> <file đề cho AI> <file kết quả>
goi_ai() {
  local ai="$1" noi="$2" de="$3" ra="$4" log="$NHAT_KY/$(basename "$4" .md).log"
  quet_khoa "$de" || return 1
  local noi_dung; noi_dung="$(cat "$de")"
  (
    cd "$noi"
    case "$ai" in
      claude) claude -p "$noi_dung" < /dev/null > "$ra" 2> "$log" ;;
      codex)  codex exec --skip-git-repo-check --ephemeral --sandbox read-only -o "$ra" "$noi_dung" < /dev/null > "$log" 2>&1 ;;
      gemini) gemini -p "$noi_dung" < /dev/null > "$ra" 2> "$log" ;;
      *) echo "Chưa biết cách gọi $ai" > "$log"; exit 1 ;;
    esac
  ) || { echo "  ✗ $ai lỗi, xem $log" >&2; return 1; }
  [ -s "$ra" ] || { echo "  ✗ $ai không trả về gì, xem $log" >&2; return 1; }
  echo "  ✓ $ai xong"
}

# Mọi file nêu ở mục 8 của đề phải có trên Git và còn trên máy; mục 8 phải nói rõ tài liệu gốc.
kiem_nguon() {
  local f
  sed -n '/^## 8\./,$p' "$VIEC/de-bai.md" | grep -q '^- Tài liệu gốc: .' \
    || loi "mục 8 của de-bai.md thiếu dòng \"- Tài liệu gốc: …\". Chưa có thì ghi \"chưa có\"."
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    { [ -e "$GOC/$f" ] && (cd "$GOC" && git ls-files --error-unmatch "$f" >/dev/null 2>&1); } \
      || loi "đề dẫn tới $f nhưng file này chưa có trên Git hoặc đã mất, người chấm sẽ không thấy."
  done <<< "$(nguon_cua_de)"
}

# ---------- Tầng 2 · Làm ----------

buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"; kiem_nguon
  local k0 kd; k0="$(khoa 0)"; kd="$(chup_de)"
  con_gia_tri 0 "$k0" \
    || loi "lớp 0 chưa đóng trên đúng đề và lời gốc hiện tại. Phản biện và sửa đề trước khi giao làm."
  grep -q 'Loại việc:\*\* *phần mềm chạy được' "$LUU/${k0%%-*}.md" \
    && loi "lệnh này mới thu được văn bản, chưa thu được bản chạy. Làm bước bàn giao bản chạy trước (quy trình phần B)."
  { [ -f "$VIEC/danh-tinh.txt" ] || [ -d "$VIEC/cham/lop-1" ] || ls "$VIEC"/ban-gop-*.md >/dev/null 2>&1; } && loi "việc này đã làm rồi (có danh-tinh.txt, bản gộp hoặc phiếu lớp 1). Cần làm lại thì chuyển ban-lam/, danh-tinh.txt, lam-theo-de.txt, mọi ban-gop-*.md và cham/lop-1 trở đi vào một thư mục lưu, để bản gộp được lập lại từ bản làm mới."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$LUU/${k0%%-*}.md"; echo "</de-bai>"
  } > "$de"

  so_chay "làm · bắt đầu · lớp 0 đã đóng trên mã đề $k0 · $ds"
  echo "Làm độc lập · mã đề $k0 · $ds"
  local pids="" ai
  for ai in $ds; do
    goi_ai "$ai" "$(tao_ban_sao "$ai" "$kd")" "$de" "$TAM/$ai.md" & pids="$pids $!"
  done
  local hong=0 p; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local arr=() i j t; for ai in $ds; do arr+=("$ai"); done
  for ((i=${#arr[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${arr[i]}"; arr[i]="${arr[j]}"; arr[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"; echo "$k0 $kd" > "$VIEC/lam-theo-de.txt"
  for ai in "${arr[@]}"; do
    mv "$TAM/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  for ((i=0; i<n; i++)); do so_chay "làm · xong · ban-${chu[i]} · mã $(ma "$VIEC/ban-lam/ban-${chu[i]}.md")-$kd"; done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

# ---------- Sổ phiếu: mỗi lượt có một danh sách phiếu phải có ----------
# cham/lop-<số>/luot-<số>.can và cham-lai-<mã phiên bản>.can: mỗi dòng "<file phiếu> <mã phiên bản>".

# chan_trong <phiếu>: số lỗi Chặn. Báo lỗi khi bảng thiếu, cụt, sai tiêu đề, hoặc không có dòng Chặn nào.
chan_trong() {
  awk '
    /^## /{ trong=($0 ~ /^## Lỗi (mới|của bản này)/); next }
    trong && /^[ ]*\|/ {
      d=$0; gsub(/\\\|/,"/",d); sub(/[ ]+$/,"",d); if (d !~ /\|$/) { sai=1; next }; c=split(d, o, "|"); m=o[2]; gsub(/[* ]/,"",m)
      if (c!=7) { sai=1; next }
      if (m=="Mức") { t=$0; gsub(/[* ]/,"",t); if (t!="|Mức|Vịtrí|Lỗi|Căncứ|Cáchsửa|") sai=1; co=1; next }
      if (m ~ /^:?-+:?$/) { for (i=2;i<=6;i++) { g=o[i]; gsub(/ /,"",g); if (g !~ /^:?-+:?$/) sai=1 }; if (co) gach=1; next }
      if (!co || !gach) { sai=1; next }
      if (m=="Chặn") { dong++; l=o[4]; gsub(/[*. ]/,"",l); if (l!="Khôngcó") n++ }
      else if (m!="Nênsửa" && m!="Gợiý") sai=1
    }
    END{ if (sai || !co || !gach || !dong) exit 1; print n+0 }' "$1"
}

dung_khung() { # <file .can>: mọi phiếu đúng khung, trừ dòng ghi "khung-cu" (phiếu có trước khi lệnh đặt khung)
  local d ten k cu; d="$(dirname "$1")"
  while read -r ten k cu; do [ "$cu" = khung-cu ] || chan_trong "$d/$ten" >/dev/null || return 1; done < "$1"
}

du_phieu() { # <file .can>: đủ phiếu, mỗi phiếu ghi đúng mã phiên bản ở dòng đầu
  [ -s "$1" ] || return 1
  local d ten k; d="$(dirname "$1")"
  while read -r ten k _; do
    [ -s "$d/$ten" ] && head -1 "$d/$ten" | grep -q "mã $k " || return 1
  done < "$1"
}

het_chan() { # <file .can>: mọi phiếu đúng khung và không còn Chặn
  local d ten k n; d="$(dirname "$1")"
  while read -r ten k _; do n="$(chan_trong "$d/$ten")" && [ "$n" = 0 ] || return 1; done < "$1"
}

luot_cuoi() { # <lớp>: số lượt lớn nhất đã mở, 0 nếu chưa có
  local f n max=0
  for f in "$VIEC/cham/lop-$1"/luot-*.can; do
    [ -f "$f" ] || continue
    n="$(basename "$f" .can | cut -d- -f2)"; [ "$n" -gt "$max" ] && max="$n"
  done
  echo "$max"
}

can_cua() { echo "$VIEC/cham/lop-$1/luot-$2.can"; }
khoa_luot() { awk 'NR==1{print $2}' "$(can_cua "$1" "$2")"; }

# Chỉ lớp 3 được bỏ, khi có ghi lý do và dòng Tri thức nghề ở mục 8 của đề hiện tại không nêu file nào.
duoc_bo() { [ "$1" = 3 ] && [ -f "$TH" ] && ! sed -n '/^## 8\./,$p' "$VIEC/de-bai.md" | grep -q '^- Tri thức nghề:.*`' && grep -q '^- Lớp 3 · không áp dụng · .' "$TH"; }

# Phần mới thêm giữa lớp thì tính lượt từ lúc thêm (luật C7).
moc_luot() { local m; m="$(sed -n "s/^- Lớp $1 · tính lượt từ \([0-9]*\) · ..*/\1/p" "$TH" 2>/dev/null | sort -n | tail -1)"; echo "${m:-1}"; }

# Lớp đóng: đủ số lượt kể từ phần mới nhất, lượt nào cũng đủ phiếu, lượt cuối không còn Chặn,
# và dòng đóng mang đúng mã phiên bản đã chấm ở lượt cuối.
lop_da_dong() {
  duoc_bo "$1" && return 0
  local n i; n="$(luot_cuoi "$1")"
  [ $((n - $(moc_luot "$1") + 1)) -ge "$SO_LUOT" ] || return 1
  for ((i=1; i<=n; i++)); do du_phieu "$(can_cua "$1" "$i")" && dung_khung "$(can_cua "$1" "$i")" || return 1; done
  het_chan "$(can_cua "$1" "$n")" && grep -q "^- Lớp $1 · đóng · .*mã $(khoa_luot "$1" "$n")\$" "$TH" 2>/dev/null
}

# Mã này có phiếu chấm lại còn dở hoặc còn Chặn: kết quả cũ của mã đó không dùng được nữa.
bi_bac() { local c="$VIEC/cham/lop-$1/cham-lai-$2.can"; [ -f "$c" ] && ! { du_phieu "$c" && het_chan "$c"; }; }

# moc <lớp>: mã phiên bản duy nhất được dùng làm gốc đối chiếu, là lần chấm sạch gần nhất của lớp:
# lượt đóng, hoặc lần chấm lại sau đó. Lớp đang bị đòi chấm lại thì không có gốc nào.
moc() {
  local d="$VIEC/cham/lop-$1" m; [ ! -f "$d/can-cham-lai.txt" ] || return 0
  if [ -f "$d/moc.txt" ]; then m="$(cat "$d/moc.txt")"; else m="$(khoa_luot "$1" "$(luot_cuoi "$1")")"; fi
  bi_bac "$1" "$m" || echo "$m"
}

# dong_dc <lớp> <Giữ | Chấm lại> <phiếu>: phiếu đối chiếu có dòng kết luận này, kèm căn cứ.
dong_dc() { grep -Eq "^\| *\**(Lớp )?$1\** *\| *\**$2\** *\| *[^ |]" "$3"; }

# Phiếu đối chiếu cho lớp này giữ kết quả từ một mốc còn dùng được.
doi_chieu_giu() { # <lớp> <mã mới>
  local f cu
  for f in "$VIEC/cham/doi-chieu"/*_"$2"-boi-*.md; do
    [ -f "$f" ] || continue
    cu="$(basename "$f")"; cu="${cu%%_*}"
    if moc "$1" | grep -qx "$cu" && dong_dc "$1" "Giữ" "$f"; then return 0; fi
  done
  return 1
}

# Kết quả của lớp có còn giá trị cho mã phiên bản này không: lớp đóng trên đúng bản đó, đã chấm lại
# trên bản đó không còn Chặn, hoặc phiếu đối chiếu của hãng khác Claude cho giữ.
con_gia_tri() { # <lớp> <mã phiên bản>
  duoc_bo "$1" && return 0
  lop_da_dong "$1" || return 1
  if bi_bac "$1" "$2"; then return 1; fi
  [ "$(khoa_luot "$1" "$(luot_cuoi "$1")")" = "$2" ] && return 0
  [ "$1" != 0 ] || return 1   # lớp 0 phải đóng lại trên đúng đề và lời gốc mới
  [ -f "$VIEC/cham/lop-$1/cham-lai-$2.can" ] && return 0
  doi_chieu_giu "$1" "$2"
}

# Lớp 0 còn giá trị cho đề hiện tại, lớp 1 đến <k> còn giá trị cho bản này.
kiem_cac_lop() { # <lớp cuối> <file bản>
  local k hong=0
  con_gia_tri 0 "$(khoa 0)" || { echo "  ✗ lớp 0 chưa đóng, hoặc chưa có kết quả cho đề hiện tại" >&2; hong=1; }
  for k in 1 2 3 4 5 6 7; do
    [ "$k" -le "$1" ] || break
    con_gia_tri "$k" "$(khoa "$k" "$2")" || { echo "  ✗ lớp $k chưa đóng, hoặc chưa có kết quả cho bản $(khoa "$k" "$2")" >&2; hong=1; }
  done
  return "$hong"
}

# ---------- Tầng 3, 4 · Chấm ----------

# Phụ bếp chấm mặc định cho từng lớp, theo phần B của quy trình.
lop_ai_mac_dinh() {
  local rieng=""; case "$1" in [0-7]) eval "rieng=\"\${AI_LOP_$1:-}\"" ;; esac
  [ -n "$rieng" ] && { echo "$rieng"; return; }
  case "$1" in
    0) echo "codex" ;;          # Đề
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    1g) echo "${AI_LOP_1:-codex}" ;;  # Đúng đề: chấm ban-gop-1
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "codex" ;;          # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt: AI_LOP_6="claude codex"
    7) echo "codex" ;;          # Văn phong
  esac
}

dong_cua_lop() { sed -n '/^## B\./,/^## C\./p' "$QT" | grep "^| \*\*$1 · "; }

# cham_mot <tên bản cho người chấm thấy> <mã phiên bản> <ai> <lớp> <file phiếu> <lượt | lai>
# Nội dung gửi đi lấy từ bản chụp theo mã, nên sửa file giữa chừng không làm lệch phiếu.
cham_mot() {
  local ban="$1" k="$2" ai="$3" lop="$4" phieu="$5" luot="$6" ngay noi co_anh="" cu co_cu="" co_bc="" file de_bai
  local ra ten; ra="$(dirname "$phieu")"; ten="$(basename "$phieu" .md)"
  file="$LUU/${k%%-*}.md"; de_bai="$VIEC/de-bai.md"
  if [ "$lop" != 0 ]; then de_bai="$(echo "$k" | cut -d- -f2)"; de_bai="$LUU/$de_bai.md"; fi
  ngay="$(date +%d/%m/%Y)"; if [ "$lop" = 0 ]; then noi="$(tao_ban_sao "$ai")"; else noi="$(tao_ban_sao "$ai" "$(echo "$k" | cut -d- -f2)")"; fi
  # Lớp 1 nhận thêm bằng chứng nằm trong hồ sơ việc mà tiêu chí nghiệm thu đòi, liệt kê ở bang-chung.txt.
  if [ "$lop" = 1 ] && [ -f "$VIEC/bang-chung.txt" ]; then
    mkdir -p "$noi/bang-chung"
    while IFS= read -r cu; do [ -z "$cu" ] || cp "$VIEC/$cu" "$noi/bang-chung/"; done < "$VIEC/bang-chung.txt"; co_bc=1
  fi
  local de="$TAM/de-cham-lop$lop-$ten.md" tho="$TAM/lop$lop-$ten.md"
  if [ "$lop" = 6 ] && [ -d "$LUU/anh-${k##*-}" ]; then cp -R "$LUU/anh-${k##*-}" "$noi/anh"; co_anh=1; fi
  # Phiếu lượt trước: của chính người chấm; người chấm mới nhận mọi phiếu lượt trước làm bàn giao.
  local ds_cu=""
  if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
    for cu in "$ra"/luot-$((luot-1))-*-boi-"$ai".md; do [ -f "$cu" ] && { ds_cu="$ds_cu $(basename "$cu")"; co_cu=1; }; done
    [ -n "$co_cu" ] || ds_cu="$(awk '{print $1}' "$ra/luot-$((luot-1)).can" | tr '\n' ' ')"
  fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây là đề bếp trưởng viết lại từ lời gốc của Minh. So với lời gốc: đề có hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được không?"
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    if [ -n "$ds_cu" ]; then
      if [ -n "$co_cu" ]; then echo "Đây là lượt $luot. Bếp trưởng đã sửa bản theo phiếu lượt trước của bạn."
      else echo "Đây là lượt $luot, và là lần đầu bạn chấm lớp này. Các phiếu lượt trước dưới đây của người chấm khác, bàn giao cho bạn."; fi
      echo "Trước hết, với từng lỗi trong phiếu lượt trước, kiểm trên bản mới: Đã đóng, Chưa đóng, hay Đóng sai (sửa làm sinh lỗi khác hoặc lý do bỏ không đứng vững). Sau đó soi tiếp bản mới như lượt đầu, kể cả lỗi do chính lần sửa sinh ra."
    fi
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Mở xem từng ảnh trước khi chấm, và ở dòng Ảnh đã xem ghi từng ảnh theo dạng: <tên file> · đã mở. Ảnh nào không mở được thì ghi: <tên file> · không mở được."
    [ -n "$co_bc" ] && echo "Thư mục bang-chung/ có các phiếu và hồ sơ mà tiêu chí nghiệm thu cần đối chiếu."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $k."
    echo "Bảng \"Lỗi của bản này\" gồm cả lỗi cũ chưa đóng hoặc đóng sai, xếp lại mức theo bản hiện tại. Giữ nguyên dòng tiêu đề của bảng. Cột Mức chỉ ghi đúng một trong ba: Chặn, Nên sửa, Gợi ý. Không có lỗi Chặn thì vẫn có một dòng Chặn, cột Lỗi ghi Không có. Mọi dòng đúng năm cột; trong ô cần dấu gạch đứng thì viết \\|. Lệnh đọc bảng này; sai khung thì phiếu bị loại."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    dong_cua_lop "$lop"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$QT" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      echo; echo "<loi-goc-cua-minh>"; cat "$LUU/${k##*-}.md"; echo "</loi-goc-cua-minh>"
    else
      echo; echo "<de-bai>"; cat "$de_bai"; echo "</de-bai>"
    fi
    if [ -n "$ds_cu" ]; then
      for cu in $ds_cu; do
        echo; echo "<phieu-luot-truoc file=\"$cu\">"; cat "$ra/$cu"; echo "</phieu-luot-truoc>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$TH"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$k\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  so_chay "chấm$([ "$lop" = 1 ] && cham_bu && echo ' bù' || true) · bắt đầu · lớp $lop · lượt $luot · mã $k · $ai"
  [ -f "$TAM/ten-$ten" ] || echo "$ban" > "$TAM/ten-$ten"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  chan_trong "$tho" >/dev/null || { echo "  ✗ phiếu của $ai sai khung bảng lỗi, đã loại: $tho" >&2; return 1; }
  if [ "$lop" = 6 ]; then
    local xem; xem="$(awk '/^[* ]*Ảnh đã xem/ && !co {t=1; co=1} /^## /{t=0} t' "$tho")"
    if echo "$xem" | grep -Eq 'không mở|chưa mở|chưa xem'; then echo "  ✗ phiếu lớp 6 của $ai báo có ảnh chưa mở được, đã loại: $tho" >&2; return 1; fi
    while IFS= read -r cu; do echo "$xem" | grep -qF "$cu · đã mở" || { echo "  ✗ phiếu lớp 6 của $ai không ghi \"$cu · đã mở\", đã loại: $tho" >&2; return 1; }; done <<< "$(anh_cua "${k##*-}")"
  fi
  # Chỉ phiếu hợp lệ mới vào cham/, kèm đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $(cat "$TAM/ten-$ten") · mã $k · lớp $lop · lượt $luot · $ai -->"; cat "$tho"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
  so_chay "chấm$([ "$lop" = 1 ] && cham_bu && echo ' bù' || true) · xong · lớp $lop · lượt $luot · mã $k · $ai · $(chan_trong "$tho") Chặn"
}

PIDS=""
kiem_nguoi_cham() { # <lớp> <ds AI>
  can_lenh "$2"
  [ "$1" != 2 ] || [ "$(so_hang "$2")" -ge 2 ] || loi "lớp 2 · Logic cần ít nhất hai hãng."
  [ "$(echo $2 | tr ' ' '\n' | sort -u)" != claude ] || loi "lớp $1 cần ít nhất một hãng khác Claude, vì bếp trưởng là Claude."
  if [ "$1" = 1 ] && [ "$(so_ban_lam)" = 1 ]; then
    local tg; tg="$(awk '{print $2}' "$VIEC/danh-tinh.txt" | sort -u)"
    [ "$(echo $2 | tr ' ' '\n' | sort -u)" != "$tg" ] || loi "không có ai chấm ngoài chính người làm ($tg). Thêm phụ bếp bằng AI=\"…\"."
  fi
}

# mo_so <file .can> <các dòng phiếu cần có>: mở sổ, hoặc thay người cho phiếu còn thiếu của sổ dở.
# Phiếu đã có của đúng phiên bản thì giữ. Bản hoặc đề đổi giữa chừng thì chấm lại cả lượt.
mo_so() {
  local can="$1" moi="$2" d ten k; d="$(dirname "$can")"; mkdir -p "$d"
  {
    [ -f "$can" ] && while read -r ten k; do
      if echo "$moi" | grep -q " $k\$" && [ -s "$d/$ten" ]; then echo "$ten $k"; fi
    done < "$can"
    echo "$moi"
  } | awk 'NF && !co[$1]++' > "$can.tmp"
  while read -r ten k; do
    [ ! -s "$d/$ten" ] || head -1 "$d/$ten" | grep -q "mã $k " || rm "$d/$ten"
  done < "$can.tmp"
  mv "$can.tmp" "$can"
}

# mo_phieu <lớp> <lượt | lai> <file .can> <tên bản> <file bản> <ds AI>: mở sổ, chưa gọi AI.
# Lượt đang dở thì bù trên đúng bản chụp của lượt đó, dù file trên máy đã sửa.
mo_phieu() {
  local lop="$1" luot="$2" can="$3" ban="$4" file="$5" ds="$6" chot="${7:-}" ai k tien moi=""
  k="$(awk 'NR==1{print $2}' "$can" 2>/dev/null || true)"
  if [ -n "$k" ] && [ -f "$LUU/${k%%-*}.md" ]; then ban="$(awk 'NR==1{print $1}' "$can")"; ban="${ban%-boi-*}"; ban="${ban#luot-"$luot"-}"; ban="${ban#cham-lai-"$k"-}"
  else k="${chot:-$(khoa "$lop" "$file")}"; [ "$lop" != 6 ] || kiem_anh "$k"; fi
  if [ "$luot" = lai ]; then tien="cham-lai-$k-$ban"; else tien="luot-$luot-$ban"; fi
  for ai in $ds; do moi="$moi$tien-boi-$ai.md $k
"; done
  mo_so "$can" "$moi"
  if [ "$luot" != lai ]; then rm -f "$(dirname "$can")/moc.txt" "$(dirname "$can")/can-cham-lai.txt"; fi
}
# goi_phieu <lớp> <lượt | lai> <file .can>: gọi AI cho phiếu còn thiếu trong sổ.
goi_phieu() {
  local lop="$1" luot="$2" can="$3" ai ten k ban d; d="$(dirname "$can")"
  while read -r ten k; do
    ai="${ten##*-boi-}"; ai="${ai%.md}"; ban="${ten%-boi-*}"; ban="${ban#luot-"$luot"-}"; ban="${ban#cham-lai-"$k"-}"
    [ -s "$d/$ten" ] && { echo "  = lớp $lop · $ai đã có phiếu"; continue; }
    echo "Lớp $lop · lượt $luot · $ban · mã $k · $ai"
    cham_mot "$ban" "$k" "$ai" "$lop" "$d/$ten" "$luot" < /dev/null & PIDS="$PIDS $!"
  done < "$can"
}

# Bản mà lớp chấm ở lượt 2 trở đi: bản bếp trưởng đã sửa trong lớp này.
ban_dang_sua() {
  case "$1" in 0) echo "de-bai" ;; 6|7) echo "ban-cuoi" ;; *) echo "ban-gop-$1" ;; esac
}
# Bản mà lớp chấm ở lượt 1: bản gộp mới nhất của các lớp trước (bỏ qua lớp không áp dụng).
ban_dau_vao() {
  case "$1" in 0) echo "de-bai"; return ;; 1) echo "ban-gop-1"; return ;; esac
  local k=$(( $1 - 1 )); [ "$1" = 7 ] && k=5
  while [ "$k" -ge 1 ]; do [ -f "$VIEC/ban-gop-$k.md" ] && { echo "ban-gop-$k"; return; }; k=$((k-1)); done
  loi "chưa có ban-gop nào làm đầu vào."
}

so_ban_lam() { [ -f "$VIEC/danh-tinh.txt" ] && wc -l < "$VIEC/danh-tinh.txt" | tr -d ' ' || echo 0; }

# Bản làm phải làm theo đúng đề, lời gốc và nguồn hiện tại. Áp cho mọi lượt và mọi lần chấm lại của lớp 1.
cham_bu() { grep -q '^- Lớp 1 · chấm bù · .' "$TH" 2>/dev/null; }
kiem_ban_lam() {
  [ "$(so_ban_lam)" -gt 0 ] && [ "$(cat "$VIEC/lam-theo-de.txt" 2>/dev/null)" != "$(khoa 0) $(chup_de)" ] && ! cham_bu || return 0
  loi "bản làm được làm theo đề cũ hoặc nguồn cũ. Cho làm lại, hoặc ghi dòng \"- Lớp 1 · chấm bù · <vì sao bản cũ còn dùng được>\"."
}

# chuan_bi <lớp>: kiểm mọi điều kiện rồi in "<lượt>|<tên bản>|<ds AI>". Chưa gọi AI nào.
chuan_bi() {
  local lop="$1" n luot ban file truoc ds="${AI:-}"
  n="$(luot_cuoi "$lop")"
  if [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$lop" "$n")"; then luot="$n"; else luot=$((n+1)); fi
  [ "$lop" != 1 ] || kiem_ban_lam
  if [ "$luot" = 1 ]; then
    if [ "$lop" = 1 ] && [ "$(so_ban_lam)" -gt 1 ]; then
      con_gia_tri 0 "$(khoa 0)" || loi "lớp 0 chưa đóng trên đề hiện tại."
      ds="${ds:-$(lop_ai_mac_dinh 1)}"; kiem_nguoi_cham 1 "$ds"; echo "1|cheo|$ds"; return
    fi
    if [ "$lop" = 1 ] && [ "$(so_ban_lam)" = 0 ] && ! cham_bu; then
      loi "chưa có bản làm nào từ bước lam. Bản có sẵn từ trước thì ghi dòng \"- Lớp 1 · chấm bù · <nguồn của ban-gop-1.md>\" vào tong-hop.md; việc đó không được tính là chạy đúng thứ tự."
    fi
    ban="$(ban_dau_vao "$lop")"; file="$VIEC/$ban.md"
    [ -f "$file" ] || loi "chưa có $ban.md. Chỉ có một bản làm thì chép bản đó thành ban-gop-1.md."
    truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
    [ "$lop" = 0 ] || kiem_cac_lop "$truoc" "$file" || loi "chưa mở được lớp $lop trên $ban.md."
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))\$" "$TH" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    [ "$lop" = 0 ] || con_gia_tri 0 "$(khoa 0)" || loi "đề đã đổi mà lớp 0 chưa có kết quả cho đề hiện tại."
    ban="$(ban_dang_sua "$lop")"; file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
    local tinh=$((luot - $(moc_luot "$lop") + 1))
    if [ "$tinh" -gt "$SO_LUOT" ] && [ "$n" != "$luot" ] && ! grep -q "^- Lớp $lop · mở lượt $luot · ." "$TH"; then
      [ "$(khoa_luot "$lop" "$n")" != "$(khoa "$lop" "$file")" ] \
        || loi "lớp $lop đã đủ lượt trên đúng bản này. Không còn Chặn thì ghi dòng đóng. Còn Chặn thì sửa bản, hoặc đổi người, đổi căn cứ và ghi dòng \"- Lớp $lop · mở lượt $luot · <đã đổi gì>\"."
    fi
    # Trần: 5 lượt liên tiếp còn Chặn, tính từ lượt sạch gần nhất hoặc từ lần thu hẹp gần nhất.
    if [ "$n" != "$luot" ] && ! het_chan "$(can_cua "$lop" "$n")"; then
      local i chuoi=0 hep; hep="$(sed -n "s/^- Lớp $lop · thu hẹp · lượt \([0-9]*\) · ..*/\1/p" "$TH" | sort -n | tail -1)"
      for ((i=n; i>=${hep:-1}; i--)); do if het_chan "$(can_cua "$lop" "$i")"; then break; fi; chuoi=$((chuoi+1)); done
      [ "$chuoi" -lt "$TOI_DA" ] || loi "lớp $lop còn Chặn $chuoi lượt liền. Theo luật C5: thu hẹp phạm vi, rồi ghi dòng \"- Lớp $lop · thu hẹp · lượt $luot · <đã tách phần nào, ghi việc sau ở đâu>\"."
    fi
  fi
  if [ -z "$ds" ]; then
    if [ "$lop" != 1 ]; then ds="$(lop_ai_mac_dinh "$lop")"
    elif [ "$(so_ban_lam)" = 1 ]; then ds="$(lop_ai_mac_dinh 1)"   # một bản làm: cần người chấm khác người làm
    else ds="$(lop_ai_mac_dinh 1g)"; fi
  fi
  kiem_nguoi_cham "$lop" "$ds"
  echo "$luot|$ban|$ds"
}

mo_lop() { # <lớp> <kết quả chuan_bi>: mở sổ
  local lop="$1" luot ban ds; IFS='|' read -r luot ban ds <<< "$2"
  if [ "$ban" = cheo ]; then mo_cheo "$ds"; else mo_phieu "$lop" "$luot" "$(can_cua "$lop" "$luot")" "$ban" "$VIEC/$ban.md" "$ds" "${3:-}"; fi
}
goi_lop() { goi_phieu "$1" "${2%%|*}" "$(can_cua "$1" "${2%%|*}")"; }

# Lớp 1 lượt 1 khi có nhiều bản làm: mỗi phụ bếp chấm mọi bản trừ bản của mình.
mo_cheo() {
  local ds="$1" ban chu_ban ai co k moi=""
  while read -r ban chu_ban; do
    co=0; k="$(khoa 1 "$VIEC/ban-lam/$ban.md")"
    for ai in $ds; do [ "$ai" = "$chu_ban" ] || { co=1; moi="${moi}luot-1-$ban-boi-$ai.md $k
"; }; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mo_so "$(can_cua 1 1)" "$moi"
}

# Lớp đã đủ lượt, hết Chặn trên đúng bản hiện tại: không cần chạy thêm.
xong_tren_ban() { # <lớp> <file bản>
  local n; n="$(luot_cuoi "$1")"
  [ $((n - $(moc_luot "$1") + 1)) -ge "$SO_LUOT" ] && du_phieu "$(can_cua "$1" "$n")" && het_chan "$(can_cua "$1" "$n")" \
    && [ "$(khoa_luot "$1" "$n")" = "$(khoa "$1" "$2")" ]
}
dang_do() { local n; n="$(luot_cuoi "$1")"; [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$1" "$n")"; }

cho_xong() {
  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chưa xong, xem nhat-ky/. Chạy lại đúng lệnh này để bù phiếu còn thiếu; AI hết lượt thì đổi người bằng AI=… hoặc AI_LOP_<số>=…"
  [ -n "$PIDS" ] || loi "không có phiếu nào được tạo."
}

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  kiem_nguon
  if [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."; fi
  local ai a b file ds k ten
  if [ -n "${BAN:-}" ]; then
    file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; [ "$LOP" = 1 ] && ds="${AI:-$(lop_ai_mac_dinh 1g)}"
    k="$(khoa "$LOP" "$file")"
    case "$BAN" in
      *.cai-loi)
        # Đo từng người chấm, nên không cần hai hãng. Người chấm thấy tên trung tính. Phiếu cất riêng, không tính cho việc đóng lớp.
        can_lenh "$ds"; [ "$LOP" != 6 ] || kiem_anh "$k"; mkdir -p "$VIEC/cham/lop-$LOP"; echo "Lớp $LOP · kiểm người chấm · $BAN · $ds"
        for ai in $ds; do
          local lan=1; while [ -e "$VIEC/cham/lop-$LOP/kiem-nguoi-cham-$BAN-$k-lan-$lan-boi-$ai.md" ]; do lan=$((lan+1)); done
          ten="kiem-nguoi-cham-$BAN-$k-lan-$lan-boi-$ai"; echo "$BAN" > "$TAM/ten-$ten"
          cham_mot "${BAN%.cai-loi}" "$k" "$ai" "$LOP" "$VIEC/cham/lop-$LOP/$ten.md" lai & PIDS="$PIDS $!"
        done ;;
      *)
        [ "$LOP" = 0 ] || con_gia_tri 0 "$(khoa 0)" || loi "đề đã đổi mà lớp 0 chưa có kết quả cho đề hiện tại."
        [ "$LOP" != 1 ] || kiem_ban_lam
        kiem_nguoi_cham "$LOP" "$ds"
        mo_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$k.can" "$BAN" "$file" "$ds"
        goi_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$k.can" ;;
    esac
  elif [ "$LOP" = 6 ]; then
    # Hai lớp đi cùng nhau: kiểm điều kiện và mở sổ của cả hai trước khi gọi AI.
    # Một lớp thiếu phiếu thì chỉ bù lớp đó. Lớp đã xong trên đúng bản này thì không chạy thêm.
    a=""; b=""; local c6=1 c7=1 dot="$VIEC/cham/dot-6-7.txt" k6="" k7=""
    if [ -f "$dot" ]; then
      # Lần trước bị ngắt khi đang mở sổ: mở lại đúng hai lượt đã ghi, trên đúng bản đã chụp.
      a="$(sed -n 's/^a=//p' "$dot")"; b="$(sed -n 's/^b=//p' "$dot")"; k6="$(sed -n 's/^k6=//p' "$dot")"; k7="$(sed -n 's/^k7=//p' "$dot")"; c6=0; c7=0
    elif dang_do 6 || dang_do 7; then dang_do 6 || c6=0; dang_do 7 || c7=0
    elif [ -f "$VIEC/ban-cuoi.md" ]; then
      if xong_tren_ban 6 "$VIEC/ban-cuoi.md"; then c6=0; fi
      if xong_tren_ban 7 "$VIEC/ban-cuoi.md"; then c7=0; fi
      [ "$c6$c7" != 00 ] || loi "lớp 6 và 7 đã đủ lượt trên đúng bản này. Ghi dòng đóng."
    fi
    if [ "$c6" = 1 ]; then a="$(chuan_bi 6)" || exit 1; k6="$(khoa 6 "$VIEC/$(echo "$a" | cut -d'|' -f2).md")"; dang_do 6 || kiem_anh "$k6"; fi
    if [ "$c7" = 1 ]; then b="$(chuan_bi 7)" || exit 1; k7="$(khoa 7 "$VIEC/$(echo "$b" | cut -d'|' -f2).md")"; fi
    mkdir -p "$VIEC/cham"; printf 'a=%s\nb=%s\nk6=%s\nk7=%s\n' "$a" "$b" "$k6" "$k7" > "$dot.tmp"; mv "$dot.tmp" "$dot"
    if [ -n "$a" ]; then mo_lop 6 "$a" "$k6"; fi
    [ -z "${THU_NGAT:-}" ] || exit 9   # chỉ dùng trong bài thử
    if [ -n "$b" ]; then mo_lop 7 "$b" "$k7"; fi
    rm "$dot"
    if [ -n "$a" ]; then goi_lop 6 "$a"; fi
    if [ -n "$b" ]; then goi_lop 7 "$b"; fi
  elif [ "$LOP" = 7 ]; then loi "lớp 7 chạy cùng lớp 6: dùng cham … 6. Chấm lại riêng thì dùng BAN=<tên bản>."
  else a="$(chuan_bi "$LOP")" || exit 1; mo_lop "$LOP" "$a"; goi_lop "$LOP" "$a"; fi
  cho_xong
  # Chấm lại sạch: gỡ yêu cầu chấm lại, và bản này thành gốc đối chiếu mới của lớp.
  case "${BAN:-}" in ""|*.cai-loi) ;; *)
    if ! bi_bac "$LOP" "$k" && [ "$LOP" != 0 ] && [ "$k" != "$(cat "$VIEC/cham/lop-$LOP/moc.txt" 2>/dev/null || khoa_luot "$LOP" "$(luot_cuoi "$LOP")")" ]; then echo "$k" > "$VIEC/cham/lop-$LOP/moc.txt"; rm -f "$VIEC/cham/lop-$LOP/can-cham-lai.txt"; fi ;;
  esac
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

# ---------- Đối chiếu hai bản (luật C2) ----------

# Với mỗi lớp đã đóng mà chưa có kết quả cho bản mới, một hãng khác Claude đọc phần khác nhau
# và kết luận lớp đó giữ được kết quả hay phải chấm lại.
khac() { local m=0; diff "$@" || m=$?; [ "$m" -le 1 ] || loi "không so được hai bản chụp: ${*: -2}"; }
de_cua() { echo "$LUU/$(echo "$1" | cut -d- -f2).md"; }

# Nội dung nguồn thêm, bỏ và sửa giữa hai phiên bản.
khac_nguon() {
  local f h h2 a b; a="$(de_cua "$1")"; b="$(de_cua "$2")"; : > "$TAM/rong"
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    h="$(awk -v f="$f" '$1=="nguồn:" && $2==f{print $3}' "$a")"; h2="$(awk -v f="$f" '$1=="nguồn:" && $2==f{print $3}' "$b")"
    [ "$h" != "$h2" ] || continue
    { [ -z "$h" ] || [ -f "$LUU/$h.md" ]; } && { [ -z "$h2" ] || [ -f "$LUU/$h2.md" ]; } || loi "mất bản chụp của nguồn $f, không đối chiếu được. Chấm lại các lớp liên quan."
    echo; echo "--- nguồn $f$([ -n "$h" ] || echo ' (mới thêm)')$([ -n "$h2" ] || echo ' (đã bỏ)')"
    khac -U4 "$([ -n "$h" ] && echo "$LUU/$h.md" || echo "$TAM/rong")" "$([ -n "$h2" ] && echo "$LUU/$h2.md" || echo "$TAM/rong")" | sed '1,2d'
  done <<< "$(cat "$a" "$b" | awk '$1=="nguồn:"{print $2}' | LC_ALL=C sort -u)"
}

# Các lớp bắt buộc chấm lại khi gặp dòng <số> của bảng ở luật C2.
lop_bat_buoc() { sed -n '/^## C\./,/^## D\./p' "$QT" | sed -n "s/^ *| $1 · [^|]*| *\([0-9, ]*\).*/\1/p" | tr ',' ' '; }

mot_doi_chieu() { # <mã cũ> <mã mới> <các lớp> <ai>
  local cu="$1" moi="$2" lops="$3" ai="$4" l ten de tho noi dong d buoc=""; ten="${cu}_$moi-boi-$ai"
  de="$TAM/de-doi-chieu-$ten.md"; tho="$TAM/doi-chieu-$ten.md"; noi="$(tao_ban_sao "$ai" "$(echo "$moi" | cut -d- -f2)")"
  khac -U4 "$LUU/${cu%%-*}.md" "$LUU/${moi%%-*}.md" > "$TAM/khac-ban-$ten"; { khac -U4 "$(de_cua "$cu")" "$(de_cua "$moi")"; khac_nguon "$cu" "$moi"; } > "$TAM/khac-de-$ten"
  {
    echo "Bạn đối chiếu hai phiên bản của một bản làm trong quy trình ra đề và chấm chéo của MagentX."
    echo "Các lớp sau đã chấm xong phiên bản cũ: $lops. Với từng lớp, đọc phần khác nhau và quyết định: kết quả cũ còn dùng được cho phiên bản mới, hay lớp đó phải chấm lại."
    echo "Chỉ ghi Giữ khi phần khác nhau không chứa gì thuộc câu hỏi và căn cứ của lớp đó. Nghi ngờ thì ghi Chấm lại. Không tìm lỗi khác."
    echo "Dòng đầu ghi số của mọi dòng trong bảng ở luật C2 mà phần khác nhau gặp phải. Sau đó là đúng một bảng Markdown, mỗi lớp một dòng. Không lời dẫn:"
    echo "Dòng thay đổi: <các số từ 1 đến 6, cách nhau bằng dấu phẩy; không gặp dòng nào thì ghi 0>"
    echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"; echo "| <số> | Giữ hoặc Chấm lại | <phần nào đổi, vì sao> |"
    echo; echo "<tam-lop>"; sed -n '/^| Lớp | Câu hỏi/,/^$/p' "$QT"; echo "</tam-lop>"
    echo; echo "<luat-cham-lai>"; sed -n '/^## C\./,/^## D\./p' "$QT" | sed '$d'; echo "</luat-cham-lai>"
    echo; echo "<khac-nhau-cua-ban>"; sed '1,2d' "$TAM/khac-ban-$ten"; echo "</khac-nhau-cua-ban>"
    echo; echo "<khac-nhau-cua-de-va-nguon>"; cat "$TAM/khac-de-$ten"; echo "</khac-nhau-cua-de-va-nguon>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  dong="$(sed -nE 's/^[* ]*Dòng thay đổi:[* ]*(0|[1-6]( *, *[1-6])*)[*. ]*$/\1/p' "$tho" | head -1 | tr ',' ' ')"
  [ -n "$dong" ] || { echo "  ✗ phiếu đối chiếu thiếu dòng \"Dòng thay đổi\", hoặc dòng này không chỉ gồm số và dấu phẩy: $tho" >&2; return 1; }
  for l in $lops; do
    [ "$(grep -Ec "^\| *\**(Lớp )?$l\** *\| *\**(Giữ|Chấm lại)\** *\| *[^ |]" "$tho")" = 1 ] || { echo "  ✗ phiếu đối chiếu thiếu lớp $l, thiếu căn cứ, hoặc sai khung: $tho" >&2; return 1; }
  done
  for d in $dong; do [ "$d" = 0 ] || buoc="$buoc $(lop_bat_buoc "$d")"; done
  # Lớp mà bảng C2 bắt chấm lại thì không được Giữ, dù người đối chiếu ghi Giữ.
  for l in $buoc; do
    sed -E "s/^\| *\**(Lớp )?$l\** *\| *\**Giữ\** *\|/| $l | Chấm lại | (Lệnh đổi theo bảng C2, người đối chiếu ghi Giữ)/" "$tho" > "$tho.tmp" && mv "$tho.tmp" "$tho"
  done
  # Chỉ giữ dòng của các lớp được giao; dòng thừa không có giá trị.
  { echo "<!-- Đối chiếu: $cu → $moi · lớp $lops · $ai -->"; echo "Dòng thay đổi: $dong"; echo; echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"
    for l in $lops; do grep -E "^\| *\**(Lớp )?$l\** *\|" "$tho"; done; } > "$TAM/dc-$ten"
  # Khoá lớp phải chấm lại trước, lưu phiếu sau: bị ngắt giữa chừng thì vẫn còn khoá.
  for l in $lops; do if dong_dc "$l" "Chấm lại" "$TAM/dc-$ten"; then echo "$moi" > "$VIEC/cham/lop-$l/can-cham-lai.txt"; fi; done
  mv "$TAM/dc-$ten" "$VIEC/cham/doi-chieu/$ten.md"
  so_chay "đối chiếu · xong · $cu → $moi · lớp $lops· $ai"
  grep '^|' "$VIEC/cham/doi-chieu/$ten.md"
}

buoc_doi_chieu() {
  local file="$VIEC/$LOP.md" ai="${AI:-codex}" l k cu ds=""; [ -n "$LOP" ] && [ -f "$file" ] || loi "thiếu tên bản mới, ví dụ: doi-chieu viec/... ban-gop-4"
  can_lenh "$ai"; [ "$ai" != claude ] && [ "$(so_hang "$ai")" = 1 ] || loi "đối chiếu cần đúng một hãng khác Claude."
  mkdir -p "$VIEC/cham/doi-chieu"; : > "$TAM/cap"
  for l in 1 2 3 4 5 6 7; do
    { duoc_bo "$l" || ! lop_da_dong "$l"; } && continue
    k="$(khoa "$l" "$file")"; con_gia_tri "$l" "$k" && continue
    if [ "$l" = 6 ]; then echo "  Lớp 6: chụp ảnh mới rồi chấm lại, không đối chiếu."; continue; fi
    # So với gốc duy nhất của lớp (luật C2).
    cu="$(moc "$l")"; if [ -n "$cu" ] && ! { [ -f "$LUU/${cu%%-*}.md" ] && [ -f "$(de_cua "$cu")" ]; }; then cu=""; fi
    [ -n "$cu" ] || { echo "  Lớp $l: phải chấm lại (đã có kết luận Chấm lại, kết quả cũ bị bác, hoặc máy này không còn bản cũ để so)."; continue; }
    echo "$cu $k $l" >> "$TAM/cap"
  done
  [ -s "$TAM/cap" ] || { echo "Không có lớp nào cần đối chiếu."; return; }
  while read -r cu k; do
    ds="$(awk -v a="$cu" -v b="$k" '$1==a && $2==b{printf "%s ", $3}' "$TAM/cap")"
    echo "Đối chiếu $cu → $k · lớp $ds· $ai"
    mot_doi_chieu "$cu" "$k" "$ds" "$ai" < /dev/null & PIDS="$PIDS $!"
  done < <(awk '{print $1, $2}' "$TAM/cap" | sort -u)
  cho_xong
  echo "Xong. Lớp ghi Chấm lại thì chạy: BAN=$LOP cong-cu/chay-viec.sh cham … <lớp>"
}

# ---------- Trước khi trình Minh ----------

buoc_kiem() {
  local file="$VIEC/ban-cuoi.md" m; [ -f "$file" ] || loi "chưa có ban-cuoi.md"
  m="$(khoa 1 "$file")"
  # Bản gộp từ các file trong repo: file gốc phải còn đúng như lúc gộp.
  if head -1 "$file" | grep -q 'gop-file.sh'; then
    local ds=() f; while IFS= read -r f; do ds+=("$f"); done < <(sed -n 's/^===== FILE: \(.*\) =====$/\1/p' "$file")
    (cd "$GOC" && cong-cu/gop-file.sh "$TAM/gop-lai.md" "${ds[@]}" >/dev/null) && cmp -s "$TAM/gop-lai.md" "$file" \
      || loi "file gốc trong repo đã khác ban-cuoi.md. Gộp lại rồi chấm lại."
  fi
  kiem_cac_lop 7 "$file" || loi "ban-cuoi.md (mã $m) chưa đủ điều kiện trình Minh."
  if [ -f "$VIEC/ket-qua.md" ]; then
    grep -q "mã $m" "$VIEC/ket-qua.md" || loi "ket-qua.md ghi mã khác với bản hiện tại ($m): bản hoặc đề đã đổi sau khi Minh duyệt."
  fi
  so_chay "kiểm · đủ điều kiện · mã $m"
  echo "Đủ điều kiện · ban-cuoi.md · mã $m"
  grep '^- Lớp 3 · không áp dụng' "$TH" || true
  local l k; for l in 1 2 3 4 5 6 7; do
    k="$(khoa "$l" "$file")"
    if ! duoc_bo "$l" && [ "$(khoa_luot "$l" "$(luot_cuoi "$l")")" != "$k" ] && [ ! -f "$VIEC/cham/lop-$l/cham-lai-$k.can" ]; then
      echo "- Lớp $l · giữ kết quả theo phiếu đối chiếu trong cham/doi-chieu/"
    fi
  done
}

case "$BUOC" in doi-chieu) buoc_doi_chieu ;; *) "buoc_$BUOC" ;; esac

===== FILE: cong-cu/thu-chay-viec.sh =====

#!/usr/bin/env bash
# Thử chay-viec.sh bằng AI giả trong một bản sao tạm. Không gọi AI thật, không tốn lượt.
#   cong-cu/thu-chay-viec.sh
set -uo pipefail
GOC="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d "${TMPDIR:-/tmp}/thu-XXXXXX")"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/repo" "$T/bin"
(cd "$GOC" && tar --exclude=./.git --exclude=./viec -cf - .) | (cd "$T/repo" && tar -xf -)
cd "$T/repo"; git init -q; git add -A; git -c user.name=t -c user.email=t@t commit -qm t
R=cong-cu/chay-viec.sh

# AI giả. CUT=1: bảng cụt. CHAN=1: phiếu còn Chặn. HONG="tên": AI đó lỗi. KHUNG=sai: phiếu thiếu bảng. DC="Chấm lại": kết luận đối chiếu.
cat > "$T/bin/gia" <<'G'
#!/usr/bin/env bash
ten="$(basename "$0")"; ra=/dev/stdout; de=""; cp=0
while [ $# -gt 0 ]; do case "$1" in -p) cp=1 ;; -o) ra="$2"; shift ;; *) de="$1" ;; esac; shift; done
printf '%s' "$de" > "$GHI/$ten-$$.de"
[ "$ten" = codex ] || [ "$cp" = 1 ] || exit 1   # claude và gemini phải được gọi bằng -p
case " ${HONG:-} " in *" $ten "*) exit 1 ;; esac
if [ -n "${DOI:-}" ]; then echo "đổi giữa chừng" >> "$DOI"; fi
if printf '%s' "$de" | grep -q 'đối chiếu hai phiên bản'; then
  { echo "Dòng thay đổi: ${DONG:-0}"; echo "| Lớp | Kết luận | Căn cứ |"; echo "|---|---|---|"; for l in 1 2 3 4 5 6 7; do echo "| $l | ${DC:-Giữ} | x |"; done; } > "$ra"; exit 0
fi
{ echo "**Ảnh đã xem:**"; [ -z "${SOT:-}" ] || { echo "## Căn cứ"; echo "Mẫu dòng Ảnh đã xem:"; }; for a in $(ls anh 2>/dev/null); do if [ "$a" = "${QUEN:-}" ]; then echo "$a · không mở được (chưa ghi được: $a · đã mở)"; else echo "$a · đã mở"; fi; done; echo "## Lỗi của bản này"
  if [ -n "${THUA:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"; echo "| Chặn | — | Không có | — | — | ${THUA#1}"; KHUNG=sai; fi
  if [ -n "${GACHSAI:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|x|---|---|"; echo "| Chặn | — | Không có | — | — |"; KHUNG=sai; fi
  if [ -n "${GACH:-}" ]; then echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "| Chặn | — | Không có | — | — |"; KHUNG=sai; fi
  if [ -n "${CUT:-}" ]; then echo "| Mức |"; echo "| Nên sửa |"; KHUNG=sai; fi
  if [ "${KHUNG:-}" != sai ]; then
    echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"
    if [ -n "${CHAN:-}" ]; then echo "| **${NHAN:-Chặn}** | a | hỏng | b | c |"; else echo "| Chặn | — | Không có | — | — |"; echo "| Nên sửa | a | b | c | d |"; fi
  fi; } > "$ra"
G
chmod +x "$T/bin/gia"; for a in claude codex gemini; do cp "$T/bin/gia" "$T/bin/$a"; done
export PATH="$T/bin:$PATH" GHI="$T/ghi"; mkdir -p "$GHI"

dat=0; truot=0
ok() { dat=$((dat+1)); }; hong() { truot=$((truot+1)); echo "✗ $1"; [ -z "${2:-}" ] || echo "$2" | sed 's/^/    /'; }
duoc()   { local t="$1" out; shift; if out="$("$@" 2>&1)"; then ok; else hong "$t" "$out"; fi; }
tu_choi(){ local t="$1" mau="$2" out; shift 2; if out="$("$@" 2>&1)"; then hong "$t: đáng lẽ phải từ chối"; elif echo "$out" | grep -q "$mau"; then ok; else hong "$t: từ chối sai lý do" "$out"; fi; }
dung() { local t="$1"; shift; if "$@"; then ok; else hong "$t"; fi; }
ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
de() { { cat "$V/de-bai.md"; git ls-files AGENTS.md tieu-chuan | LC_ALL=C sort | while read -r f; do echo "nguồn: $f $(ma "$f")"; done; } > "$T/de-kem"; ma "$T/de-kem"; }
khoa() { [ "$1" = de-bai ] && echo "$(ma "$V/de-bai.md")-$(ma "$V/de-tho.md")" || echo "$(ma "$V/$1.md")-$(de)"; }
ghi() { printf '\n## Lớp %s · x · lượt %s\n' "$1" "$2" >> "$V/tong-hop.md"; }
dong() { echo "- Lớp $1 · đóng · $2 · mã $(khoa "$2")" >> "$V/tong-hop.md"; }
cham() { "$R" cham "$V" "$1"; }
chup_anh() { mkdir -p "$V/anh"; echo "ảnh $RANDOM" > "$V/anh/may-tinh.png"; echo "ảnh" > "$V/anh/dien-thoai.png"; ma "$V/$1.md" > "$V/anh/nguon.txt"; }
qua() { local i; for i in 1 2 3; do duoc "lớp $1 lượt $i" cham "$1"; ghi "$1" "$i"; done; dong "$1" "$2"; }
moi_viec() { V="viec/$1"; mkdir -p "$V"; printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: chưa có\n' > "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; : > "$V/tong-hop.md"; }

echo "1. Đề và bước làm"
moi_viec a
printf '## 8. X\n' > "$V/de-bai.md"; tu_choi "đề thiếu dòng tài liệu gốc" "Tài liệu gốc" cham 0
printf '## 8. X\n- Tài liệu gốc: `KHONG-CO.md`\n' > "$V/de-bai.md"; tu_choi "đề dẫn tới file ở thư mục gốc chưa có" "chưa có trên Git" cham 0
moi_viec a
tu_choi "làm khi lớp 0 chưa đóng" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 1" cham 0; ghi 0 1; duoc "lớp 0 lượt 2" cham 0; ghi 0 2; dong 0 de-bai
tu_choi "có dòng đóng mà chưa đủ 3 lượt" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "lớp 0 lượt 3" cham 0; ghi 0 3
cp "$V/de-bai.md" "$T/de"; echo "thêm" >> "$V/de-bai.md"
tu_choi "đề đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"
duoc "chấm lại lớp 0 một lượt trên đề mới" env BAN=de-bai "$R" cham "$V" 0
tu_choi "một phiếu chấm lại chưa đủ để giao làm" "lớp 0 chưa đóng" "$R" lam "$V"
cp "$T/de" "$V/de-bai.md"; echo "lời mới" >> "$V/de-tho.md"; tu_choi "chỉ lời gốc đổi sau khi lớp 0 đóng" "lớp 0 chưa đóng" "$R" lam "$V"
echo "lời gốc" > "$V/de-tho.md"; env CHAN=1 BAN=de-bai "$R" cham "$V" 0 >/dev/null 2>&1
tu_choi "đúng đề đã đóng nhưng chấm lại ra Chặn" "lớp 0 chưa đóng" "$R" lam "$V"; rm "$V"/cham/lop-0/cham-lai-*
cp "$T/de" "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; duoc "bước làm" "$R" lam "$V"

echo "2. Lượt, phiếu, người chấm"
tu_choi "lớp 1 chỉ có người làm chấm" "không có ai chấm" env AI=codex "$R" cham "$V" 1
sed -i.bak "s/ claude\$/ gemini/" "$V/danh-tinh.txt"; tu_choi "chấm chéo chỉ có Claude" "khác Claude" env AI=claude "$R" cham "$V" 1; mv "$V/danh-tinh.txt.bak" "$V/danh-tinh.txt"
duoc "lớp 1 chấm chéo" cham 1
tu_choi "lượt 2 khi chưa ghi xử lý" "chưa ghi xử lý" cham 1
ghi 1 1; echo "bản gộp" > "$V/ban-gop-1.md"
duoc "lớp 1 lượt 2" cham 1; ghi 1 2; duoc "lớp 1 lượt 3" cham 1; ghi 1 3
tu_choi "lớp 2 khi lớp 1 chưa có dòng đóng" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · đóng · ban-gop-1 · mã 00000000-00000000" >> "$V/tong-hop.md"
tu_choi "dòng đóng mang mã sai" "lớp 1 chưa đóng" cham 2
dong 1 ban-gop-1
tu_choi "lớp 2 một hãng" "hai hãng" env AI="codex codex" "$R" cham "$V" 2
tu_choi "lớp khác chỉ có Claude" "khác Claude" env AI=claude BAN=ban-gop-1 "$R" cham "$V" 4
tu_choi "phiếu sai khung" "chưa xong" env KHUNG=sai "$R" cham "$V" 2
tu_choi "bảng thiếu dòng phân cách" "chưa xong" env GACH=1 "$R" cham "$V" 2
tu_choi "ô thừa, thiếu gạch kết dòng" "chưa xong" env THUA="1thừa" "$R" cham "$V" 2
tu_choi "dòng phân cách sai cú pháp" "chưa xong" env GACHSAI=1 "$R" cham "$V" 2
tu_choi "bảng lệch số cột" "chưa xong" env THUA="1thừa |" "$R" cham "$V" 2
tu_choi "nhãn mức lạ" "chưa xong" env CHAN=1 NHAN="Chặn (cũ)" "$R" cham "$V" 2
tu_choi "bảng cụt" "chưa xong" env CUT=1 "$R" cham "$V" 2
tu_choi "một AI lỗi" "chưa xong" env HONG=claude "$R" cham "$V" 2
rm -f "$GHI"/*; duoc "thay AI hết lượt" env AI="codex gemini" "$R" cham "$V" 2
dung "thay người: chỉ gọi AI còn thiếu, không tăng lượt" test "$(ls "$GHI")" = "$(ls "$GHI" | grep gemini)" -a ! -f "$V/cham/lop-2/luot-2.can"
dung "đề chấm không lẫn hàng của bảng tầng" test "$(cat "$GHI"/* | grep -c '2 · Làm')" = 0
moi_cu="$V"; moi_viec g; tu_choi "Gemini hết lượt giữa chừng" "chưa xong" env AI="codex gemini" HONG=gemini "$R" cham "$V" 0
rm -f "$GHI"/*; duoc "AI khác thay Gemini" env AI="codex claude" "$R" cham "$V" 0
dung "thay Gemini: chỉ gọi Claude, vẫn lượt 1" test "$(ls "$GHI" | cut -d- -f1)" = claude -a ! -f "$V/cham/lop-0/luot-2.can" -a ! -f "$V/cham/lop-0/luot-1-de-bai-boi-gemini.md"
V="$moi_cu"
ghi 2 1; echo "sửa 2" > "$V/ban-gop-2.md"
rm -f "$GHI"/*; duoc "lớp 2 lượt 2, người chấm mới" cham 2; ghi 2 2
dung "người chấm mới nhận phiếu bàn giao" grep -q 'bàn giao cho bạn' "$GHI"/claude-*
duoc "sửa file giữa lúc chấm" env DOI="$T/repo/$V/ban-gop-2.md" "$R" cham "$V" 2; ghi 2 3; dong 2 ban-gop-2
echo "- Lớp 3 · không áp dụng · không có file tri thức" >> "$V/tong-hop.md"
tu_choi "đóng trên bản bị sửa giữa lúc chấm" "lớp 2 chưa đóng" cham 4
duoc "lớp 2 lượt 4 còn Chặn" env CHAN=1 "$R" cham "$V" 2; ghi 2 4; dong 2 ban-gop-2
tu_choi "đóng khi còn Chặn" "lớp 2 chưa đóng" cham 4
tu_choi "lượt 5 khi bản chưa đổi" "đã đủ lượt trên đúng bản này" cham 2
echo "- Lớp 2 · mở lượt 5 · đổi người chấm" >> "$V/tong-hop.md"; duoc "lượt 5 có ghi lý do" env CHAN=1 "$R" cham "$V" 2; ghi 2 5
echo "sửa 2b" > "$V/ban-gop-2.md"; echo "- Lớp 2 · mở lượt 6 · đổi người" >> "$V/tong-hop.md"; duoc "lượt 6: mới 2 lượt liền còn Chặn" cham 2; ghi 2 6; dong 2 ban-gop-2
echo "- Lớp 2 · tính lượt từ 5 · phần mới nữa" >> "$V/tong-hop.md"; tu_choi "phần mới chưa đủ 3 lượt" "lớp 2 chưa đóng" cham 4
sed -i.bak '/tính lượt từ 5/d' "$V/tong-hop.md"

echo "3. Bản đổi sau khi lớp đã đóng"
tu_choi "lớp 1 chưa có kết quả cho bản mới" "lớp 1 chưa đóng" cham 4
echo "- Lớp 1 · giữ kết quả · mã $(khoa ban-gop-1) → $(khoa ban-gop-2) · chỉ đổi chữ" >> "$V/tong-hop.md"
tu_choi "lời khai giữ kết quả không được tính" "lớp 1 chưa đóng" cham 4
tu_choi "Claude tự đối chiếu" "khác Claude" env AI=claude "$R" doi-chieu "$V" ban-gop-2
duoc "đối chiếu bảo chấm lại" env DC="Chấm lại" "$R" doi-chieu "$V" ban-gop-2
tu_choi "đối chiếu bảo chấm lại thì chưa được qua" "lớp 1 chưa đóng" cham 4
cp "$V/ban-gop-2.md" "$T/bg2"; echo "thêm dòng" >> "$V/ban-gop-2.md"; rm -f "$GHI"/*; duoc "sửa thêm rồi đối chiếu tiếp" "$R" doi-chieu "$V" ban-gop-2
dung "lớp 2 được đối chiếu, lớp 1 đang khoá thì không" test -f "$(ls "$V"/cham/doi-chieu/*_"$(khoa ban-gop-2)"-boi-codex.md)" -a "$(grep -c '^| 1 |' "$V"/cham/doi-chieu/*_"$(khoa ban-gop-2)"-boi-codex.md)" = 0
tu_choi "lớp 1 đang khoá vẫn bị từ chối" "lớp 1 chưa đóng" cham 4; cp "$T/bg2" "$V/ban-gop-2.md"
rm -f "$GHI"/*; "$R" doi-chieu "$V" ban-gop-2 >/dev/null 2>&1; dung "không đối chiếu lại để xin kết luận khác" test -z "$(ls "$GHI")"
duoc "chấm lại lớp 1" env BAN=ban-gop-2 "$R" cham "$V" 1
duoc "lớp 4 lượt 1" cham 4; ghi 4 1; cp "$V/ban-gop-2.md" "$V/ban-gop-4.md"
duoc "lớp 4 lượt 2" cham 4; ghi 4 2; duoc "lớp 4 lượt 3" cham 4; ghi 4 3; dong 4 ban-gop-4
cp "$V/ban-gop-4.md" "$V/ban-gop-5.md"; qua 5 ban-gop-5
cp "$V/ban-gop-5.md" "$V/ban-cuoi.md"; export AI_LOP_6="claude codex"

echo "4. Lớp 6, 7 và bước kiểm"
tu_choi "lớp 7 chạy riêng" "cùng lớp 6" cham 7
tu_choi "lớp 6 khi chưa có ảnh" "cần ảnh" cham 6
chup_anh ban-gop-1; tu_choi "ảnh chụp từ bản khác" "không chụp từ bản đang chấm" cham 6
chup_anh ban-gop-5
mv "$V/anh/dien-thoai.png" "$T/dt"; tu_choi "thiếu ảnh điện thoại" "cả hai khổ" cham 6; mv "$T/dt" "$V/anh/dien-thoai.png"
rm -f "$GHI"/*; tu_choi "điều kiện lớp 7 hỏng thì chưa gọi AI nào" "khác Claude" env AI_LOP_7=claude "$R" cham "$V" 6
dung "chưa gọi AI nào" test -z "$(ls "$GHI")"
env THU_NGAT=1 AI_LOP_6=gemini "$R" cham "$V" 6 >/dev/null 2>&1; dung "ngắt giữa hai lần mở sổ" test -f "$V/cham/lop-6/luot-1.can" -a ! -f "$V/cham/lop-7/luot-1.can"
tu_choi "Gemini hết lượt ở lớp 6" "chưa xong" env AI_LOP_6=gemini HONG=gemini "$R" cham "$V" 6
dung "mở lại đủ cặp sau khi bị ngắt" test -f "$V/cham/lop-7/luot-1.can" -a ! -f "$V/cham/dot-6-7.txt"
tu_choi "phiếu lớp 6 chỉ trích mẫu ở mục khác" "chưa xong" env SOT=1 AI_LOP_6="codex" "$R" cham "$V" 6
tu_choi "phiếu lớp 6 báo không mở được một ảnh" "chưa xong" env QUEN=dien-thoai.png AI_LOP_6="codex" "$R" cham "$V" 6
P7="$V/cham/lop-7/luot-1-ban-gop-5-boi-codex.md"; echo "<!-- dấu -->" >> "$P7"; rm -f "$GHI"/*
duoc "lớp 6 thay Gemini" env AI_LOP_6="claude codex" "$R" cham "$V" 6; ghi 6 1; ghi 7 1
dung "thay ở lớp 6: phiếu mới đúng lượt 1, lớp 7 giữ phiếu cũ, không gọi Gemini" test -f "$V/cham/lop-6/luot-1-ban-gop-5-boi-claude.md" -a "$(tail -1 "$P7")" = "<!-- dấu -->" -a ! -f "$V/cham/lop-7/luot-2.can" -a -z "$(ls "$GHI" | grep gemini)"
duoc "lớp 6, 7 lượt 2" cham 6; ghi 6 2; ghi 7 2; duoc "lớp 6, 7 lượt 3" cham 6; ghi 6 3; ghi 7 3
chup_anh ban-cuoi; duoc "chỉ đổi ảnh: chỉ lớp 6 chạy thêm" cham 6; ghi 6 4
dung "lớp 7 đã xong thì không chạy thêm" test ! -f "$V/cham/lop-7/luot-4.can"
dung "sổ chạy xếp lượt cuối của lớp 0 trước bước làm" test "$(grep -n 'lớp 0 · lượt 3' "$V/so-chay.txt" | tail -1 | cut -d: -f1)" -lt "$(grep -n 'làm · bắt đầu' "$V/so-chay.txt" | cut -d: -f1)"
echo "- Lớp 6 · đóng · ban-cuoi · mã $(awk 'NR==1{print $2}' "$V/cham/lop-6/luot-4.can")" >> "$V/tong-hop.md"; tu_choi "trình khi lớp 7 chưa đóng" "lớp 7 chưa đóng" "$R" kiem "$V"
dong 7 ban-cuoi; duoc "ca đủ điều kiện được trình" "$R" kiem "$V"
P="$V/cham/lop-5/luot-3-ban-gop-5-boi-codex.md"; cp "$P" "$T/phieu"
sed 's/| Nên sửa | a/| Chặn | a/' "$T/phieu" > "$P"; tu_choi "trình khi phiếu cuối của đúng một lớp còn Chặn" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/phieu" "$P"; mv "$V/cham/lop-5/luot-1.can" "$T/can"; tu_choi "trình khi đúng một lớp thiếu lượt" "lớp 5 chưa đóng" "$R" kiem "$V"
mv "$T/can" "$V/cham/lop-5/luot-1.can"; duoc "trả lại như cũ thì trình được" "$R" kiem "$V"
cp "$V/tong-hop.md" "$T/th"; sed '/Lớp 5 · đóng/d' "$T/th" > "$V/tong-hop.md"; cp -R "$V/cham/lop-5" "$T/lop5"
for p in "$V"/cham/lop-5/*; do sed "s/$(khoa ban-cuoi)/11111111-22222222/" "$p" > "$T/p" && cp "$T/p" "$p"; done; echo "- Lớp 5 · đóng · x · mã 11111111-22222222" >> "$V/tong-hop.md"
tu_choi "trình khi đúng một lớp đóng trên mã khác" "lớp 5 chưa đóng" "$R" kiem "$V"
rm -r "$V/cham/lop-5"; cp -R "$T/lop5" "$V/cham/lop-5"; cp "$T/th" "$V/tong-hop.md"
sed 's#Tài liệu gốc: chưa có#Tài liệu gốc: chưa có\n- Tri thức nghề: `tri-thuc/van-hanh.md`#' "$T/de" > "$T/de2"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1; tu_choi "chấm lại trên đúng bản đã đóng ra Chặn" "lớp 5 chưa đóng" "$R" kiem "$V"
rm "$V"/cham/lop-5/cham-lai-*; duoc "bỏ phiếu thử thì trình được" "$R" kiem "$V"
cp "$T/de2" "$V/de-bai.md"; tu_choi "miễn lớp 3 khi đề có tri thức nghề" "lớp 3 chưa đóng" "$R" kiem "$V"; cp "$T/de" "$V/de-bai.md"
echo "đổi chữ" >> "$V/ban-cuoi.md"; chup_anh ban-cuoi
tu_choi "trình khi bản cuối đã đổi" "chưa đủ điều kiện" "$R" kiem "$V"
cp "$V/ban-cuoi.md" "$T/bc2"; echo "đổi quyền" >> "$V/ban-cuoi.md"; tu_choi "dòng thay đổi vừa 0 vừa 3" "chưa xong" env DONG="0,3" "$R" doi-chieu "$V" ban-cuoi
tu_choi "dòng thay đổi sai cú pháp" "chưa xong" env DONG="1 và 3" "$R" doi-chieu "$V" ban-cuoi
duoc "người đối chiếu ghi Giữ khi đổi quyền" env DONG=3 "$R" doi-chieu "$V" ban-cuoi
dung "lệnh tự đổi thành Chấm lại theo bảng C2" grep -q '^| 5 | Chấm lại | (Lệnh đổi' "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-boi-codex.md
dung "phiếu đối chiếu chỉ giữ dòng của lớp được giao" test "$(grep -cE "^\| (3|6) \|" "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-boi-codex.md)" = 0
rm "$V"/cham/doi-chieu/*_"$(khoa ban-cuoi)"-* "$V"/cham/lop-*/can-cham-lai.txt; cp "$T/bc2" "$V/ban-cuoi.md"
duoc "đối chiếu cho giữ" "$R" doi-chieu "$V" ban-cuoi; duoc "chấm lại lớp 6 trên ảnh mới" env BAN=ban-cuoi "$R" cham "$V" 6; duoc "trình sau đối chiếu" "$R" kiem "$V"
cp "$V/ban-cuoi.md" "$T/moi"; cp "$T/bc2" "$V/ban-a-cu.md"; cp "$V/ban-gop-5.md" "$V/ban-goc5.md"
duoc "chấm lại bản gốc ra Chặn" env CHAN=1 BAN=ban-goc5 "$R" cham "$V" 5; dung "phiếu bác có Chặn" grep -q "^| \*\*Chặn" "$V"/cham/lop-5/cham-lai-*.md; tu_choi "phiếu Giữ mất giá trị khi bản gốc bị bác sau đó" "lớp 5 chưa đóng" "$R" kiem "$V"
rm "$V"/cham/lop-5/cham-lai-*; duoc "bỏ phiếu bác thì trình được" "$R" kiem "$V"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1
tu_choi "chấm lại ra Chặn thắng phiếu đối chiếu" "lớp 5 chưa đóng" "$R" kiem "$V"
cp "$T/de" "$V/de-bai.md"; echo "tiêu chí mới" >> "$V/de-bai.md"
tu_choi "đề đổi thì mọi lớp hết giá trị" "lớp 2 chưa đóng" "$R" kiem "$V"
tu_choi "chấm lại khi lớp 0 chưa có kết quả cho đề mới" "lớp 0 chưa có kết quả" env BAN=ban-cuoi "$R" cham "$V" 4
duoc "đề đổi: lớp 0 chạy thêm lượt" cham 0; ghi 0 4; dong 0 de-bai; duoc "đối chiếu khi chỉ đề đổi" "$R" doi-chieu "$V" ban-cuoi

echo "5. Kiểm người chấm, khoá bí mật, một bản làm, phần mềm"
rm -f "$GHI"/*; echo "bản cài" > "$V/ban-gop-2.cai-loi.md"
duoc "kiểm người chấm" env BAN=ban-gop-2.cai-loi "$R" cham "$V" 5
dung "không lộ bản có lỗi cài" test "$(sed -n '1,/<lop-cham>/p;/<ban-can-cham/p' "$GHI"/* | grep -c 'cai-loi')" = 0
echo "AKIA""ABCDEFGHIJKLMNOP" > "$V/ban-bi-mat.md"
tu_choi "chuỗi giống khoá bí mật" "giống khoá bí mật" env BAN=ban-bi-mat "$R" cham "$V" 5
moi_viec b; qua 0 de-bai; duoc "một phụ bếp làm" env AI=codex "$R" lam "$V"; cp "$V/ban-lam/ban-a.md" "$V/ban-gop-1.md"
duoc "một bản làm: lớp 1 chấm ban-gop-1" cham 1
dung "một bản làm: có người chấm khác người làm" test -f "$V/cham/lop-1/luot-1-ban-gop-1-boi-claude.md"
moi_viec h; qua 0 de-bai; duoc "làm theo đề cũ" "$R" lam "$V"; echo "thêm" >> "$V/de-bai.md"; duoc "lớp 0 trên đề mới" cham 0; ghi 0 4; dong 0 de-bai
tu_choi "lớp 1 với bản làm theo đề cũ" "theo đề cũ" cham 1
moi_viec k; qua 0 de-bai; duoc "làm" "$R" lam "$V"; cp tieu-chuan/logic.md "$T/lg"; echo "luật mới" >> tieu-chuan/logic.md
tu_choi "tiêu chuẩn đổi sau bước làm" "nguồn cũ" cham 1; cp "$T/lg" tieu-chuan/logic.md; duoc "tiêu chuẩn như cũ thì chấm được" cham 1
mv "$V/danh-tinh.txt" "$T/dt2"; tu_choi "làm lại khi còn phiếu lớp 1 của lần trước" "đã làm rồi" "$R" lam "$V"; mv "$T/dt2" "$V/danh-tinh.txt"
moi_viec d; qua 0 de-bai; echo "bản có sẵn" > "$V/ban-gop-1.md"; tu_choi "lớp 1 khi chưa có bước làm" "chưa có bản làm nào" cham 1
echo "- Lớp 1 · chấm bù · bản có sẵn" >> "$V/tong-hop.md"; echo "de-tho.md" > "$V/bang-chung.txt"; duoc "chấm bù có ghi nguồn" cham 1; dung "sổ chạy ghi rõ chấm bù" grep -q "chấm bù · xong · lớp 1" "$V/so-chay.txt"
echo "- Lớp 1 · tính lượt từ 4 · phần mới" >> "$V/tong-hop.md"; ghi 1 1
for i in 2 3 4 5 6 7 8; do echo "$i" >> "$V/ban-gop-1.md"; duoc "lượt $i tính theo mốc" cham 1; ghi 1 "$i"; done
echo 9 >> "$V/ban-gop-1.md"; duoc "lượt 9 chạy được vì lượt 8 đã sạch" env CHAN=1 "$R" cham "$V" 1; ghi 1 9
for i in 10 11 12 13; do echo "$i" >> "$V/ban-gop-1.md"; duoc "lượt $i còn Chặn" env CHAN=1 "$R" cham "$V" 1; ghi 1 "$i"; done
echo 14 >> "$V/ban-gop-1.md"; echo "- Lớp 1 · mở lượt 14 · đổi người" >> "$V/tong-hop.md"; tu_choi "5 lượt liền còn Chặn, đổi người không dời trần" "thu hẹp phạm vi" cham 1
echo "- Lớp 1 · thu hẹp · lượt 14 · bỏ phần x" >> "$V/tong-hop.md"; duoc "lượt 14 sau khi thu hẹp" cham 1
moi_viec e; sed -i.bak 's#chưa có$#`AGENTS.md`#' "$V/de-bai.md"; qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"; duoc "lớp 1 lượt 1" cham 1; ghi 1 1
K1="$(awk '{print $2}' "$V/cham/lop-1/luot-1.can")"; echo "nguồn đổi" >> AGENTS.md; duoc "lớp 1 lượt 2 sau khi nguồn đổi" cham 1
dung "người chấm đọc nguồn theo bản chụp" grep -q "nguồn đổi" "$V/.tam/ban/$(grep "^nguồn: AGENTS.md" "$V/.tam/ban/$(awk '{print $2}' "$V/cham/lop-1/luot-2.can" | cut -d- -f2).md" | cut -d" " -f3).md"
dung "nguồn đổi thì mã phiên bản đổi" test "$K1" != "$(awk '{print $2}' "$V/cham/lop-1/luot-2.can")"
moi_viec c; sed -i.bak 's/tài liệu$/phần mềm chạy được/' "$V/de-bai.md"; qua 0 de-bai
tu_choi "làm phần mềm khi chưa có bước bàn giao" "chưa thu được bản chạy" "$R" lam "$V"

moi_viec m; printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: `tri-thuc/van-hanh.md`\n' > "$V/de-bai.md"; echo "- Lớp 3 · không áp dụng · chưa có tri thức nghề" >> "$V/tong-hop.md"
qua 0 de-bai; echo x > "$V/ban-gop-1.md"; echo "- Lớp 1 · chấm bù · x" >> "$V/tong-hop.md"
export LC_ALL=C LANG=C; qua 1 ban-gop-1; dong_can() { echo "- Lớp $1 · đóng · x · mã $(awk 'NR==1{print $2}' "$V/cham/lop-$1/luot-3.can")" >> "$V/tong-hop.md"; }
dong_can 1; cp "$V/ban-gop-1.md" "$V/ban-gop-2.md"; qua 2 ban-gop-2; dong_can 2; duoc "miễn lớp 3 khi tri-thuc chỉ là tài liệu gốc" cham 4
dung "chạy được khi máy đặt ngôn ngữ C" test -f "$V/cham/lop-1/luot-3-ban-gop-1-boi-codex.md" -a -z "$(cat "$V"/nhat-ky/* | command grep -a 'No such file')"
echo "Đạt $dat · trượt $truot"; [ "$truot" = 0 ]

===== FILE: cong-cu/gop-file.sh =====

#!/usr/bin/env bash
# Gộp nhiều file thành một bản để chấm, khi đầu ra của việc là chính các file trong repo.
#   cong-cu/gop-file.sh viec/<việc>/ban-gop-2.md quy-trinh/*.md tieu-chuan/logic.md …
set -euo pipefail
ra="$1"; shift
{
  echo "<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->"
  for f in "$@"; do echo; echo "===== FILE: $f ====="; echo; cat "$f"; done
} > "$ra"
echo "Đã gộp $# file vào $ra"

===== FILE: AGENTS.md =====

# Luật căn bản · MagentX

**Cập nhật gần nhất: 18/12/2026**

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
Repo này **công khai**. Không đưa vào: mật khẩu, khoá API, token, dữ liệu khách hàng, lương, số liệu tài chính nội bộ. Cần dùng thì đặt ở biến môi trường hoặc file nằm trong `.gitignore`.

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
| `quy-trinh/ra-de-va-cham-cheo.md` | Quy trình bếp trưởng ra đề, phụ bếp làm, 5 tầng, 8 lớp chấm mù, mỗi lớp ít nhất 3 lượt, Minh duyệt cuối |
| `quy-trinh/ra-de.md` | Luật ra đề: tám bước từ lời thô tới mục tiêu thật, nâng đề, hoạch định, tiêu chí đạt |
| `quy-trinh/bep-truong.md` | Luật bếp trưởng: tự phản biện, chọn phụ bếp, sửa sau mỗi lớp, khi nào hỏi Minh |
| `quy-trinh/bang-diem-ai.md` | Kết quả từng AI qua mỗi việc, căn cứ để đổi phân vai |
| `tri-thuc/van-hanh.md` | Tri thức nghề vận hành: bản đồ Hệ điều hành, chuẩn chấm lớp Chuyên môn cho ERP |
| `mau/` | Mẫu kế hoạch, đề bài, hồ sơ bàn giao phần mềm, phiếu chấm, tổng hợp sau mỗi lượt, kết quả duyệt. `mau/de-mau/` chứa đề mẫu theo loại việc, tạo khi có đề mẫu đầu tiên |
| `cong-cu/chay-viec.sh` | Lệnh chạy bước làm, từng lớp, từng lượt chấm mù, và kiểm bản cuối trước khi trình |
| `cong-cu/thu-chay-viec.sh` | Thử lệnh trên bằng AI giả, chạy lại mỗi khi sửa lệnh |
| `cong-cu/gop-file.sh` | Gộp nhiều file thành một bản để chấm, khi đầu ra là chính các file trong repo |
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
