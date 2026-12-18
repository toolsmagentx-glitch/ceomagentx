<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->

===== FILE: quy-trinh/ra-de-va-cham-cheo.md =====

# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 5.1 · Cập nhật gần nhất: 18/12/2026**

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
                 rồi soi tiếp                  └─ còn Chặn, hoặc sửa thêm ─► lượt 4, tối đa lượt 5
```

Bản đóng lớp luôn là bản vừa được chấm. Sau đó bếp trưởng xử lý các lớp trước bị ảnh hưởng (luật C2), rồi mới chuyển lớp sau. Lớp 6 và 7 chấm song song.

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

Mỗi lớp chỉ soi thứ của lớp đó. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. **Mọi lớp luôn chạy**, kể cả việc nhỏ, trừ một trường hợp: lớp 3 được bỏ khi việc không thuộc nghề nào có file tri thức. Khi đó bếp trưởng ghi dòng `- Lớp 3 · không áp dụng · <lý do>` vào `tong-hop.md`, và Minh thấy dòng này khi duyệt. Việc chỉ có một bản làm thì chép bản đó thành `ban-gop-1.md`, lớp 1 chấm bản này theo tiêu chí nghiệm thu.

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

**Phụ bếp chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp. Với hai phụ bếp làm và đúng 3 lượt mỗi lớp, một việc tốn khoảng 30 lượt gọi AI, chưa kể lượt thêm và chấm lại do luật C2. Lớp nào cũng có hãng khác Claude chấm, vì bếp trưởng là Claude và dễ bỏ qua lối nghĩ của chính mình. Đổi phân vai theo `quy-trinh/bang-diem-ai.md`.

**Bản thật.** Đầu ra là trang, màn hình hay slide thì bếp trưởng chụp bản hiển thị ở khổ máy tính và điện thoại vào `anh/` trước lớp 6. Không có ảnh thì lớp 6 không được kết luận "Dùng được". Đầu ra là văn bản Markdown thì chấm trên bản GitHub hiển thị.

**Phần mềm chạy được**, ví dụ một luồng ERP: đề phải ghi cách mở bản chạy, dữ liệu thử và các ca nghiệm thu theo vai. Lớp 3 chạy luồng đúng SOP, lớp 5 thử bằng vai đủ quyền và vai thiếu quyền rồi đối chiếu trạng thái và lịch sử, lớp 6 thao tác trên bản chạy. Đọc mã không thay cho chạy thử. Lệnh hiện chỉ thu và gửi văn bản, nên từ chối bước `lam` với loại việc này. Trước việc phần mềm đầu tiên, bếp trưởng phải làm xong bước bàn giao: nơi đặt mã, lệnh mở, tài khoản thử cho từng vai, dữ liệu thử.

## C. Sáu luật giữ cho bản cuối thật sự qua đủ các lớp

1. **Mỗi phiếu gắn đúng phiên bản.** Lệnh chạy ghi tên bản và mã của bản vào đầu phiếu. Phiếu chấm bản cũ không dùng cho bản mới.
2. **Bản đổi thì mọi lớp đã đóng phải có kết quả cho bản mới.** Với từng lớp, bếp trưởng làm một trong hai: chấm lại trên bản mới (`BAN=<tên bản>`, không còn Chặn mới đạt), hoặc ghi dòng `- Lớp <số> · giữ kết quả · mã <cũ> → <mới> · <phần nào đổi, vì sao không đụng tới lớp này>`. Bảng dưới là mức tối thiểu phải chấm lại. Sửa rơi vào nhiều dòng thì gộp các lớp lại.

   | Sửa gì | Chấm lại lớp |
   |---|---|
   | Số liệu, kết luận, phạm vi, luồng, bước duyệt | 1, 2, 3, 4, 5 |
   | Ai được làm gì, quyền của vai | 2, 3, 4, 5 |
   | Tên gọi, tên trạng thái, không đổi nghĩa | 4, 7 |
   | Bố cục, hoặc câu chữ làm đổi bố cục | 6, 7 |
   | Câu chữ không đổi nghĩa, không đổi bố cục | Không. Lớp 7 kiểm câu “không đổi nghĩa” ở lượt kế tiếp |

3. **Chỉ chuyển lớp khi các lớp trước còn giá trị trên bản đang chấm.** Lớp đóng khi đủ ba điều: ít nhất 3 lượt, lượt cuối đủ phiếu và không còn Chặn, dòng đóng trong `tong-hop.md` mang đúng mã của bản được chấm ở lượt cuối. Lệnh chạy tự so mã và đếm lỗi Chặn trong phiếu, không tin lời khai.
4. **Chấm trái nhau thì theo căn cứ, không theo số đông.** Bếp trưởng ghi lý do chọn vào `tong-hop.md`.
5. **Còn lỗi Chặn sau lượt 3** thì ghi vào `tong-hop.md` cách đổi (đổi người chấm, bổ sung căn cứ, hoặc thu hẹp phạm vi), sửa, rồi chạy lượt 4, tối đa lượt 5. Sau lượt 5 vẫn còn Chặn thì tách phần đó ra khỏi phạm vi thành việc sau. Chỉ hỏi Minh khi đó là quyết định kinh doanh, dữ kiện chỉ Minh biết, hoặc bước khó đảo ngược.
6. **Minh duyệt đúng bản mà mọi lớp còn giá trị trên đó.** Trước khi trình, chạy lệnh `kiem`: lệnh đối chiếu từng lớp với mã của `ban-cuoi.md` và in ra các lớp được bỏ hoặc giữ kết quả để Minh thấy. `ket-qua.md` ghi mã của bản được duyệt. Sửa sau khi duyệt thì chấm lại lớp bị ảnh hưởng theo luật 2 trước khi dùng.

## D. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Lớp 1 điền bảng tiêu chí nghiệm thu. Các lớp khác chỉ ghi căn cứ đã kiểm, bằng chứng và lỗi thuộc lớp mình.
- Lỗi cũ chưa đóng hoặc đóng sai thì ghi lại vào bảng “Lỗi của bản này”, xếp mức theo bản hiện tại. *Vì lệnh đọc bảng này để biết lớp còn Chặn không.*
- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài, trong file căn cứ của lớp, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** không sửa thì không dùng được, bếp trưởng phải sửa. **Nên sửa:** dùng được nhưng yếu, bếp trưởng sửa hoặc ghi lý do không sửa. **Gợi ý:** tuỳ bếp trưởng.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước sửa cần biết giữ gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## E. Kiểm chính người chấm

Một phụ bếp chấm "không có lỗi" có thể vì bản tốt, hoặc vì chấm hời hợt. Để phân biệt:

- Ở 5 việc đầu tiên, và sau đó cứ 3 việc một lần, bếp trưởng chọn một lớp, **cài sẵn 1 đến 2 lỗi đã biết** đúng loại của lớp vào một bản sao, và chạy thêm **một lượt chấm riêng** trên bản sao đó. Lượt chấm chính vẫn chấm bản sạch. *Vì chấm bản có lỗi cài thay bản sạch có thể kéo người chấm lệch trọng tâm.*
- Bản có lỗi cài lưu thành `ban-gop-<số>.cai-loi.md`, danh sách lỗi ghi trong `loi-cai.md`. Lệnh gửi bản này dưới tên thường, nên phụ bếp không biết có lỗi cài. Phiếu cất riêng, không tính cho việc đóng lớp. Bếp trưởng đếm số lỗi cài bị bắt, ghi vào bảng điểm.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp thì đổi phụ bếp cho lớp đó.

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
cong-cu/chay-viec.sh kiem viec/2026-12-18-pham-vi-erp        # trước khi trình Minh: ban-cuoi.md qua đủ các lớp chưa
```

Mỗi AI đứng trong một bản sao tạm chỉ gồm các file đã đưa lên Git, trừ thư mục `viec/`. Bản sao không chứa bản của nhau, danh tính, lỗi cài, hay file trong `.gitignore`. **Giả định:** AI không tự tìm đọc ngoài bản sao. Bản sao không phải hàng rào, nên dữ liệu nhạy cảm thật không để trên máy chạy lệnh. Trước khi gửi, lệnh quét các dạng khoá bí mật hay gặp và dừng nếu thấy; bước này không thay cho cổng dữ liệu. Lúc chấm, AI nhận đề, bản cần chấm, dòng của lớp đó trong phần B; lớp 0 nhận thêm `de-tho.md`, lớp 6 nhận thêm ảnh trong `anh/`.

Lệnh tự đếm lượt. Từ lượt 2, lệnh gửi kèm phiếu lượt trước và `tong-hop.md`. Mỗi lượt có danh sách phiếu phải có (`luot-<số>.can`). Một AI lỗi thì lượt chưa xong, chạy lại đúng lệnh để bù phiếu thiếu.

Lệnh tự từ chối khi: có lớp trước chưa đóng hoặc chưa có kết quả cho bản đang chấm; bếp trưởng chưa ghi xử lý lượt trước; đã đủ lượt mà bản chưa đổi; quá 5 lượt; lớp 2 có ít hơn hai hãng; bản làm không có ai khác chấm; đề dẫn tới file chưa có trên Git hoặc không ghi rõ tài liệu gốc.

## G. Học từ góp ý của Minh

Mỗi lỗi Minh chỉ ra được ghi trong `ket-qua.md` kèm bản phát sinh và nguyên nhân: lớp chấm để lọt, lớp thiếu nguồn, sửa sau khi lớp đã đóng, hay đề sai. Nguyên nhân là lớp để lọt thì sửa căn cứ của đúng lớp đó: file trong `tieu-chuan/` cho lớp 2, 4, 5, 6, 7; file trong `tri-thuc/` cho lớp 3; `quy-trinh/ra-de.md` cho lớp 0; file này hoặc `quy-trinh/bep-truong.md` cho cách chạy. Theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`. *Vì sửa bản mà không sửa chỗ gây lỗi thì lần sau lỗi lọt đúng chỗ cũ.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn, giờ bạn overview xem lần cuối về tầng và lớp. làm mạnh mẽ thông minh vô” | Bếp trưởng tự phản biện thiết kế trước khi giao, không chờ Minh chỉ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, kiểm người chấm bằng lỗi cài, truy lớp để lọt | A, B, E, G |
| 18/12/2026 | “nếu MIn đang giao xuống Mun thì rõ ràng cầng 3 lần check tầng với nhau chứ ko chỉ phản biện 1 lần r sửa phải làm nhiều lớp” | Mỗi lớp 3 lượt chấm và sửa. Lượt 2, 3 kiểm lỗi cũ đã đóng thật chưa rồi soi tiếp. Lớp chỉ đóng khi đủ 3 lượt | B, C3 |

## Nhật ký

- 18/12/2026 · 5.1 · Theo lượt 2 lớp Logic của Claude và ChatGPT: lớp chỉ đóng trên đúng bản vừa chấm; thêm lượt 4, 5 khi còn Chặn; mọi lớp phải có kết quả cho bản cuối, lệnh `kiem` đối chiếu trước khi trình; chỉ lớp 3 được bỏ; lớp 4 giao ChatGPT; lỗi cài gửi dưới tên thường; nối luật ra đề `quy-trinh/ra-de.md`.
- 18/12/2026 · 5.0 · Mỗi lớp 3 lượt chấm và sửa; lượt 2, 3 kiểm lỗi cũ và soi tiếp; lớp chỉ đóng khi đủ 3 lượt. Lệnh tự đếm lượt và gửi kèm phiếu lượt trước.
- 18/12/2026 · 4.1 · Sửa theo phản biện của ChatGPT (`viec/2026-12-18-phan-bien-tang-va-lop/`): cổng dữ liệu trước lần gọi AI đầu tiên; lớp 0 nhận lời gốc của Minh; lớp 1 kiểm lại trên bản gộp; luật C thành sáu luật (phiếu gắn phiên bản, bảng chấm lại lớp bị ảnh hưởng, đóng lớp mới chuyển, Minh duyệt đúng bản đã qua đủ tám lớp); phần mềm chạy được phải chấm trên bản chạy; lớp 6 và 7 song song; lỗi cài thành lượt chấm riêng; bản sao cho AI chỉ gồm file đã đưa lên Git.
- 18/12/2026 · 4.0 · Tách 5 tầng (Đề, Làm, Nội dung, Hình thức, Duyệt và học) và 8 lớp chấm, mỗi lớp một file căn cứ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, `tieu-chuan/nhat-quan.md`, `tieu-chuan/an-toan.md`. Thêm ba luật giữ các lớp không phá nhau, kiểm người chấm bằng lỗi cài, truy lớp để lọt qua `mau/ket-qua.md`.
- 18/12/2026 · 3.0 · Thay ba vòng (Đúng, Sâu, Rõ) bằng năm lớp riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Mỗi lớp một căn cứ, một phụ bếp chấm mặc định. Thêm `tieu-chuan/logic.md`. Lớp Giao diện nhận ảnh chụp bản hiển thị.
- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.

===== FILE: quy-trinh/ra-de.md =====

# Luật ra đề · MagentX

**Phiên bản 1.1 · Cập nhật gần nhất: 18/12/2026**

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
| Phải hỏi Minh | Đổi kết luận, chỉ Minh biết. Gom một lần, mỗi câu kèm phương án mặc định. Làm tiếp trên phương án mặc định trong lúc chờ, trừ quyết định khó đảo ngược thì dừng đúng phần đó |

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
- Chọn cách giao: việc **khám phá** (nhiều phương án đáng xét) cho nhiều phụ bếp cùng làm; việc **thực thi** (đã rõ cách) giao một phụ bếp hợp nhất.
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

- 18/12/2026 · 1.1 · Nối với cổng dữ liệu và số lượt của quy trình 5.1; phương án mặc định không áp cho quyết định khó đảo ngược.
- 18/12/2026 · 1.0 · Bản đầu: tám bước ra đề, năm câu kiểm đề tốt, đề mẫu và bảng chất lượng đề.

===== FILE: quy-trinh/bep-truong.md =====

# Luật bếp trưởng · MagentX

**Phiên bản 2.3 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.* Ngoại lệ: việc sửa chính quy trình này do bếp trưởng làm, và hãng khác phải có mặt ở mọi lớp chấm để bù.

## A. Ra đề và tự phản biện

1. **Ra đề theo `quy-trinh/ra-de.md`**, sau khi đề thô và dữ liệu đã qua cổng dữ liệu (`tieu-chuan/an-toan.md`).
2. **Đọc trước khi viết đề:** file tri thức của loại việc trong `tri-thuc/`, đề mẫu nếu đã có, bảng góp ý của Minh trong `tieu-chuan/` và `quy-trinh/`, `quy-trinh/bang-diem-ai.md`.
3. **Tự phản biện trước khi trình Minh.** Mọi thiết kế, kế hoạch phải qua tám câu của `tieu-chuan/logic.md` trước. Không chờ Minh chỉ ra chỗ hở.

## B. Chọn phụ bếp

- Loại việc chưa đủ 5 dòng trong bảng điểm: mọi phụ bếp đang còn lượt dùng cùng làm một đề, ít nhất hai hãng, rồi chấm mù. Lệnh mặc định gọi Claude và ChatGPT; Gemini còn lượt thì thêm bằng `AI="claude codex gemini"`. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Việc là quyết định lớn cần so phương án (chọn luồng ERP đầu tiên, tự xây hay dùng sẵn): luôn cho nhiều phụ bếp cùng làm, dù bảng điểm đã đủ.
- Đủ 5 dòng: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.
- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Mỗi lớp ít nhất 3 lượt. Sau mỗi lượt: đọc hết phiếu chấm, với từng lỗi sửa hoặc bỏ kèm một câu lý do, ghi vào `tong-hop.md` theo lớp và lượt. Lượt sau người chấm đọc chính phần ghi này, nên ghi đủ để họ kiểm được.
- Lỗi người chấm báo "đóng sai" ở lượt sau: không được bỏ lần nữa. Sửa, hoặc ghi căn cứ mới.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Sau lớp 1 được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Lượt 1 của lớp N chấm `ban-gop-<N-1>.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, từ lượt 2 chấm và sửa tại chỗ trên file này. Đầu ra là chính các file trong repo thì sửa file gốc rồi tạo lại bản gộp bằng `cong-cu/gop-file.sh`. Tầng 4 sửa vào `ban-cuoi.md`.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo luật C2 của quy trình. Lớp đã đóng thì chấm lại bằng `BAN=<tên bản>`, hoặc ghi dòng “giữ kết quả” kèm bằng chứng.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, chỉ khi lượt cuối không còn Chặn, với đúng mã của bản được chấm ở lượt cuối. Muốn sửa thêm thì chạy thêm một lượt.
- Trước khi trình Minh, chạy `cong-cu/chay-viec.sh kiem viec/<việc>`. Lệnh chưa báo đủ điều kiện thì chưa trình.
- Trước lớp 6 · Giao diện: đầu ra là trang, màn hình hay slide thì chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/`.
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

Căn cứ cho hai chỗ trong `quy-trinh/ra-de-va-cham-cheo.md`: **cổng dữ liệu** trước lần gọi AI đầu tiên (câu 1 và 6, áp cho đề, dữ liệu, tệp đính kèm, và mọi thứ gửi cho AI ở các lượt sau như `tong-hop.md`, phiếu chấm, ảnh), và **lớp 5 · An toàn** chấm chính sản phẩm (cả sáu câu). Một lỗi an toàn lọt qua có thể không sửa lại được, nên cả hai luôn chạy.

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
<số việc con> việc × khoảng 30 lượt gọi AI = <tổng> lượt.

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
*Hình thức, nơi lưu, độ dài ước chừng nếu đã biết. Phần mềm chạy được thì thêm: nơi đặt mã, lệnh mở, tài khoản thử cho từng vai, dữ liệu thử, các ca nghiệm thu theo vai.*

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

===== FILE: mau/phieu-cham.md =====

# Phiếu chấm: <ban-a>

**Bản được chấm:** <tên bản> · mã <8 ký tự, lệnh chạy điền> · **Lượt:** <số | lai>

**Người chấm:** <ai> · **Ngày:** <dd/mm/yyyy> · **Lớp:** <0 Đề | 1 Đúng đề | 2 Logic | 3 Chuyên môn | 4 Nhất quán | 5 An toàn | 6 Giao diện | 7 Văn phong>

## Kết luận
<Dùng được | Sửa rồi dùng | Làm lại>. <Một câu lý do.>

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
*Gồm lỗi mới, và lỗi cũ chưa đóng hoặc đóng sai. Giữ nguyên tên mục và tên ba mức, lệnh đọc bảng này.*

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

**Bản được chấm:** <tên bản> · mã <8 ký tự> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| | Chặn | Đã sửa / Không sửa / Chuyển việc sau | | |

Sau lượt cuối (từ lượt 3) không còn Chặn và không sửa thêm. Mã là mã của bản được chấm ở lượt cuối:

- Lớp <số> · đóng · <tên bản> · mã <8 ký tự>

Lớp đã đóng mà bản đổi, và phần đổi không đụng tới lớp đó:

- Lớp <số> · giữ kết quả · mã <8 ký tự cũ> → <8 ký tự mới> · <phần nào đổi, vì sao không đụng>

===== FILE: mau/ket-qua.md =====

# Kết quả: <tên việc>

**Minh duyệt ngày:** <dd/mm/yyyy> · **Kết luận:** <Duyệt | Trả lại> · **Bản được duyệt:** ban-cuoi.md · mã <8 ký tự>

Sửa sau khi duyệt thì chấm lại lớp bị ảnh hưởng theo luật C2 của quy trình trước khi dùng.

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
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
QT="$GOC/quy-trinh/ra-de-va-cham-cheo.md"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"
SO_LUOT=3      # số lượt tối thiểu của mỗi lớp
TOI_DA=5       # quá số này thì thu hẹp phạm vi (luật C5)

loi() { echo "Lỗi: $*" >&2; exit 1; }

case "$BUOC" in lam|cham|kiem) ;; *) loi "bước phải là lam, cham hoặc kiem. Xem đầu file." ;; esac
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
TH="$VIEC/tong-hop.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"
mkdir -p "$NHAT_KY" "$TAM"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
can_lenh() { local ai; for ai in $1; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }
so_hang() { echo $1 | tr ' ' '\n' | sort -u | wc -l | tr -d ' '; }

# ---------- Gọi AI ----------

# Bản sao tạm: chỉ file Git đang theo dõi và còn trên máy, trừ viec/.
tao_ban_sao() {
  local dich f; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && git -c core.quotepath=off ls-files | grep -v '^viec/' \
    | while IFS= read -r f; do [ -f "$f" ] && echo "$f"; done | tar -cf - -T -) | (cd "$dich" && tar -xf -)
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

# Mọi file nêu ở mục 8 của đề phải có trong bản sao; mục 8 phải nói rõ tài liệu gốc.
kiem_nguon() {
  local muc f; muc="$(sed -n '/^## 8\./,$p' "$VIEC/de-bai.md")"
  echo "$muc" | grep -q '^- Tài liệu gốc: .' \
    || loi "mục 8 của de-bai.md thiếu dòng \"- Tài liệu gốc: …\". Chưa có thì ghi \"chưa có\"."
  for f in $(echo "$muc" | grep -o '`[^` ]*/[^` ]*`' | tr -d '`' | sort -u); do
    (cd "$GOC" && git ls-files --error-unmatch "$f" >/dev/null 2>&1) \
      || loi "đề dẫn tới $f nhưng file này chưa có trên Git, người chấm sẽ không thấy."
  done
}

# ---------- Tầng 2 · Làm ----------

buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"; kiem_nguon
  lop_da_dong 0 || loi "lớp 0 chưa đóng. Phản biện và sửa đề trước khi giao làm."
  grep -q 'Loại việc:\*\* *phần mềm chạy được' "$VIEC/de-bai.md" \
    && loi "lệnh này mới thu được văn bản, chưa thu được bản chạy. Làm bước bàn giao bản chạy trước (quy trình phần B)."
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Chuyển ban-lam/ và danh-tinh.txt đi nếu muốn làm lại."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập · mã đề $(ma "$VIEC/de-bai.md") · $ds"
  local pids="" ai
  for ai in $ds; do
    goi_ai "$ai" "$(tao_ban_sao "$ai")" "$de" "$TAM/$ai.md" & pids="$pids $!"
  done
  local hong=0 p; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local arr=() i j t; for ai in $ds; do arr+=("$ai"); done
  for ((i=${#arr[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${arr[i]}"; arr[i]="${arr[j]}"; arr[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"
  for ai in "${arr[@]}"; do
    mv "$TAM/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

# ---------- Sổ phiếu: mỗi lượt có một danh sách phiếu phải có ----------
# cham/lop-<số>/luot-<số>.can và cham-lai-<mã>.can: mỗi dòng "<file phiếu> <mã bản>".

du_phieu() { # <file .can>: đủ phiếu chưa
  [ -f "$1" ] || return 1
  local d ten ma_ban; d="$(dirname "$1")"
  while read -r ten ma_ban; do [ -s "$d/$ten" ] || return 1; done < "$1"
}

so_chan() { # <file .can>: tổng lỗi Chặn trong các phiếu của danh sách
  local d ten ma_ban; d="$(dirname "$1")"
  while read -r ten ma_ban; do
    awk '/^## /{trong=($0 ~ /^## Lỗi (mới|của bản này)/)} trong && /^\|[ *]*Chặn[ *]*\|/ {
           s=$0; gsub(/[|* ]|Chặn|Không có\.?/,"",s); if (s!="") n++ } END{print n+0}' "$d/$ten"
  done < "$1" | awk '{t+=$1} END{print t+0}'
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
ma_luot() { awk 'NR==1{print $2}' "$(can_cua "$1" "$2")"; }

# Chỉ lớp 3 được bỏ, khi việc không thuộc nghề nào có file tri thức.
duoc_bo() { [ "$1" = 3 ] && [ -f "$TH" ] && grep -q '^- Lớp 3 · không áp dụng · .' "$TH"; }

# Lớp đóng: đủ số lượt, đủ phiếu ở lượt cuối, lượt cuối không còn Chặn,
# và dòng đóng mang đúng mã của bản đã chấm ở lượt cuối.
lop_da_dong() {
  duoc_bo "$1" && return 0
  local n; n="$(luot_cuoi "$1")"
  [ "$n" -ge "$SO_LUOT" ] && du_phieu "$(can_cua "$1" "$n")" && [ "$(so_chan "$(can_cua "$1" "$n")")" = 0 ] \
    && grep -q "^- Lớp $1 · đóng · .*mã $(ma_luot "$1" "$n")" "$TH" 2>/dev/null
}

# Kết quả của lớp có còn giá trị cho bản mang mã này không: lớp đóng trên chính bản đó,
# đã chấm lại trên bản đó không còn Chặn, hoặc có dòng "giữ kết quả" nối từ một bản hợp lệ.
con_gia_tri() { # <lớp> <mã> [độ sâu]
  local lop="$1" m="$2" sau="${3:-0}" cu
  duoc_bo "$lop" && return 0
  [ "$sau" -lt 20 ] || return 1
  lop_da_dong "$lop" || return 1
  [ "$(ma_luot "$lop" "$(luot_cuoi "$lop")")" = "$m" ] && return 0
  local can="$VIEC/cham/lop-$lop/cham-lai-$m.can"
  if [ -f "$can" ]; then du_phieu "$can" && [ "$(so_chan "$can")" = 0 ]; return; fi
  cu="$(sed -n "s/^- Lớp $lop · giữ kết quả · mã \([0-9a-f]\{8\}\) → $m · ..*/\1/p" "$TH" | head -1)"
  [ -n "$cu" ] && [ "$cu" != "$m" ] && con_gia_tri "$lop" "$cu" $((sau+1))
}

# Lớp 1 đến <k> đều còn giá trị cho bản này. Lớp 0 so với de-bai.md.
kiem_cac_lop() { # <lớp cuối> <mã bản>
  local k hong=0
  con_gia_tri 0 "$(ma "$VIEC/de-bai.md")" || { echo "  ✗ lớp 0 chưa đóng trên de-bai.md hiện tại" >&2; hong=1; }
  for k in 1 2 3 4 5 6 7; do
    [ "$k" -le "$1" ] || break
    con_gia_tri "$k" "$2" || { echo "  ✗ lớp $k chưa đóng, hoặc chưa chấm lại trên bản mã $2" >&2; hong=1; }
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

# cham_mot <tên bản cho người chấm thấy> <file bản> <ai> <lớp> <file phiếu> <lượt | lai>
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" phieu="$5" luot="$6" ngay ma_ban noi co_anh="" cu co_cu=""
  local ra ten; ra="$(dirname "$phieu")"; ten="$(basename "$phieu" .md)"
  ngay="$(date +%d/%m/%Y)"; ma_ban="$(ma "$file")"; noi="$(tao_ban_sao "$ai")"
  local de="$TAM/de-cham-lop$lop-$ten.md" tho="$TAM/lop$lop-$ten.md"
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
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
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $ma_ban."
    echo "Bảng \"Lỗi của bản này\" gồm cả lỗi cũ chưa đóng hoặc đóng sai, xếp lại mức theo bản hiện tại. Lệnh đọc bảng này để biết còn lỗi Chặn không."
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
      echo; echo "<loi-goc-cua-minh>"; cat "$VIEC/de-tho.md"; echo "</loi-goc-cua-minh>"
    else
      echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    fi
    if [ -n "$ds_cu" ]; then
      for cu in $ds_cu; do
        echo; echo "<phieu-luot-truoc file=\"$cu\">"; cat "$ra/$cu"; echo "</phieu-luot-truoc>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$TH"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$ma_ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$tho" || return 1
  grep -Eq '^## Lỗi (mới|của bản này)' "$tho" || { echo "  ✗ phiếu của $ai sai khung, thiếu bảng lỗi: $tho" >&2; return 1; }
  # Chỉ phiếu hợp lệ mới vào cham/, kèm đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $(basename "$file" .md) · mã $ma_ban · lớp $lop · lượt $luot · $ai -->"; cat "$tho"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
}

PIDS=""
# chay_phieu <lớp> <lượt | lai> <file .can> <tên bản> <file bản> <ds AI>: chỉ chạy phiếu còn thiếu
chay_phieu() {
  local lop="$1" luot="$2" can="$3" ban="$4" file="$5" ds="$6" ai ten m tien; m="$(ma "$file")"
  can_lenh "$ds"
  if [ "$lop" = 2 ] && [ "$(so_hang "$ds")" -lt 2 ]; then loi "lớp 2 · Logic cần ít nhất hai hãng."; fi
  mkdir -p "$(dirname "$can")"
  if [ "$luot" = lai ]; then tien="cham-lai-$m-$ban"; else tien="luot-$luot-$ban"; fi
  # Bản đổi giữa chừng thì chấm lại cả lượt.
  if [ -f "$can" ] && grep -qv " $m\$" "$can"; then rm "$can"; fi
  if [ ! -f "$can" ]; then
    for ai in $ds; do rm -f "$(dirname "$can")/$tien-boi-$ai.md"; echo "$tien-boi-$ai.md $m"; done > "$can.tmp"; mv "$can.tmp" "$can"
  fi
  echo "Lớp $lop · lượt $luot · $ban · mã $m · $ds"
  for ai in $ds; do
    ten="$(dirname "$can")/$tien-boi-$ai.md"
    grep -q "^$tien-boi-$ai.md " "$can" || loi "lượt này đã mở với danh sách người chấm khác: $(awk '{print $1}' "$can" | tr '\n' ' ')"
    [ -s "$ten" ] && { echo "  = $ai đã có phiếu"; continue; }
    cham_mot "$ban" "$file" "$ai" "$lop" "$ten" "$luot" & PIDS="$PIDS $!"
  done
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

mot_lop() {
  local lop="$1" n luot ban file truoc ds="${AI:-}"
  n="$(luot_cuoi "$lop")"
  if [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$lop" "$n")"; then luot="$n"; else luot=$((n+1)); fi
  if [ "$luot" = 1 ]; then
    if [ "$lop" = 1 ] && [ -f "$VIEC/danh-tinh.txt" ]; then cheo_ban_lam; return; fi
    ban="$(ban_dau_vao "$lop")"; file="$VIEC/$ban.md"
    [ -f "$file" ] || loi "chưa có $ban.md. Chỉ có một bản làm thì chép bản đó thành ban-gop-1.md."
    truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
    if [ "$lop" != 0 ]; then
      kiem_cac_lop "$truoc" "$(ma "$file")" || loi "chưa mở được lớp $lop trên $ban.md."
    fi
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))" "$TH" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    ban="$(ban_dang_sua "$lop")"; file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
    if [ "$luot" -gt "$SO_LUOT" ] && [ "$n" != "$luot" ] && [ "$(ma_luot "$lop" "$n")" = "$(ma "$file")" ]; then
      loi "lớp $lop đã đủ lượt trên đúng bản này. Không còn Chặn thì ghi dòng đóng; còn Chặn thì sửa bản trước."
    fi
    [ "$luot" -le "$TOI_DA" ] || loi "lớp $lop đã chạy $TOI_DA lượt. Theo luật C5: tách phần còn Chặn ra khỏi phạm vi."
  fi
  if [ -z "$ds" ]; then if [ "$lop" = 1 ]; then ds="$(lop_ai_mac_dinh 1g)"; else ds="$(lop_ai_mac_dinh "$lop")"; fi; fi
  chay_phieu "$lop" "$luot" "$(can_cua "$lop" "$luot")" "$ban" "$file" "$ds"
}

# Lớp 1 lượt 1 khi có nhiều bản làm: mỗi phụ bếp chấm mọi bản trừ bản của mình.
cheo_ban_lam() {
  local ds="${AI:-$(lop_ai_mac_dinh 1)}" ban chu_ban ai co ten can; can_lenh "$ds"; can="$(can_cua 1 1)"
  con_gia_tri 0 "$(ma "$VIEC/de-bai.md")" || loi "lớp 0 chưa đóng trên de-bai.md hiện tại."
  while read -r ban chu_ban; do
    co=0; for ai in $ds; do [ "$ai" = "$chu_ban" ] || co=1; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mkdir -p "$VIEC/cham/lop-1"
  if [ ! -f "$can" ]; then
    while read -r ban chu_ban; do
      for ai in $ds; do [ "$ai" = "$chu_ban" ] || echo "luot-1-$ban-boi-$ai.md $(ma "$VIEC/ban-lam/$ban.md")"; done
    done < "$VIEC/danh-tinh.txt" > "$can"
  fi
  echo "Lớp 1 · lượt 1 · chấm chéo các bản làm · $ds"
  while read -r ban chu_ban; do
    for ai in $ds; do
      ten="$VIEC/cham/lop-1/luot-1-$ban-boi-$ai.md"
      if [ "$ai" = "$chu_ban" ] || [ -s "$ten" ]; then continue; fi
      cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$ten" 1 & PIDS="$PIDS $!"
    done
  done < "$VIEC/danh-tinh.txt"
}

dang_do() { local n; n="$(luot_cuoi "$1")"; [ "$n" -gt 0 ] && ! du_phieu "$(can_cua "$1" "$n")"; }

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  kiem_nguon
  if [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."; fi
  local ai
  if [ -n "${BAN:-}" ]; then
    local file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    local ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; [ "$LOP" = 1 ] && ds="${AI:-$(lop_ai_mac_dinh 1g)}"
    case "$BAN" in
      *.cai-loi)
        # Người chấm thấy tên trung tính. Phiếu cất riêng, không tính cho việc đóng lớp.
        can_lenh "$ds"; mkdir -p "$VIEC/cham/lop-$LOP"; echo "Lớp $LOP · kiểm người chấm · $BAN · $ds"
        for ai in $ds; do cham_mot "${BAN%.cai-loi}" "$file" "$ai" "$LOP" "$VIEC/cham/lop-$LOP/kiem-nguoi-cham-$BAN-boi-$ai.md" lai & PIDS="$PIDS $!"; done ;;
      *) chay_phieu "$LOP" lai "$VIEC/cham/lop-$LOP/cham-lai-$(ma "$file").can" "$BAN" "$file" "$ds" ;;
    esac
  elif [ "$LOP" = 6 ]; then
    # Hai lớp đi cùng lượt. Một lớp thiếu phiếu thì chỉ bù lớp đó.
    if dang_do 6 || dang_do 7; then
      if dang_do 6; then mot_lop 6; fi
      if dang_do 7; then mot_lop 7; fi
    else mot_lop 6; mot_lop 7; fi
  elif [ "$LOP" = 7 ]; then loi "lớp 7 chạy cùng lớp 6: dùng cham … 6. Chấm lại riêng thì dùng BAN=<tên bản>."
  else mot_lop "$LOP"; fi

  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/. Chạy lại đúng lệnh này để bù phiếu còn thiếu."
  [ -n "$PIDS" ] || loi "không có phiếu chấm nào được tạo."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

# ---------- Trước khi trình Minh ----------

buoc_kiem() {
  local file="$VIEC/ban-cuoi.md"; [ -f "$file" ] || loi "chưa có ban-cuoi.md"
  local m; m="$(ma "$file")"
  kiem_cac_lop 7 "$m" || loi "ban-cuoi.md (mã $m) chưa đủ điều kiện trình Minh."
  if [ -f "$VIEC/ket-qua.md" ]; then
    grep -q "mã $m" "$VIEC/ket-qua.md" || loi "ket-qua.md ghi mã khác với ban-cuoi.md hiện tại ($m): bản đã đổi sau khi Minh duyệt."
  fi
  echo "Đủ điều kiện · ban-cuoi.md · mã $m"
  grep '^- Lớp [0-7] · \(không áp dụng\|giữ kết quả\)' "$TH" || true
}

"buoc_$BUOC"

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
R=cong-cu/chay-viec.sh; V=viec/thu; mkdir -p "$V"

# AI giả: trả phiếu theo biến CHAN, lỗi nếu tên nằm trong HONG, ghi lại đề đã nhận.
cat > "$T/bin/gia" <<'G'
#!/usr/bin/env bash
ten="$(basename "$0")"; ra=/dev/stdout; de=""
while [ $# -gt 0 ]; do case "$1" in -o) ra="$2"; shift ;; *) de="$1" ;; esac; shift; done
printf '%s' "$de" > "$GHI/$ten-$$.de"
case " ${HONG:-} " in *" $ten "*) exit 1 ;; esac
{ echo "## Lỗi của bản này"; echo "| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |"; echo "|---|---|---|---|---|"
  if [ -n "${CHAN:-}" ]; then echo "| **Chặn** | a | hỏng | b | c |"; else echo "| Chặn | | Không có | | |"; fi; } > "$ra"
G
chmod +x "$T/bin/gia"; for a in claude codex gemini; do cp "$T/bin/gia" "$T/bin/$a"; done
export PATH="$T/bin:$PATH" GHI="$T/ghi"; mkdir -p "$GHI"

dat=0; truot=0
duoc()   { local t="$1"; shift; if out="$("$@" 2>&1)"; then dat=$((dat+1)); else truot=$((truot+1)); echo "✗ $t"; echo "$out" | sed 's/^/    /'; fi; }
tu_choi(){ local t="$1" mau="$2"; shift 2; if out="$("$@" 2>&1)"; then truot=$((truot+1)); echo "✗ $t: đáng lẽ phải từ chối"
           elif echo "$out" | grep -q "$mau"; then dat=$((dat+1)); else truot=$((truot+1)); echo "✗ $t: từ chối sai lý do"; echo "$out" | sed 's/^/    /'; fi; }
ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }
ghi() { printf '\n## Lớp %s · x · lượt %s\n' "$1" "$2" >> "$V/tong-hop.md"; }
dong() { echo "- Lớp $1 · đóng · $2 · mã $(ma "$V/$2.md")" >> "$V/tong-hop.md"; }
cham() { "$R" cham "$V" "$1"; }
qua() { local i; for i in 1 2 3; do duoc "lớp $1 lượt $i" cham "$1"; ghi "$1" "$i"; done; dong "$1" "$2"; }

printf '**Loại việc:** tài liệu\n## 8. X\n' > "$V/de-bai.md"; echo "lời gốc" > "$V/de-tho.md"; : > "$V/tong-hop.md"
tu_choi "đề thiếu dòng tài liệu gốc" "Tài liệu gốc" cham 0
printf -- '- Tài liệu gốc: `tai-lieu-goc/khong-co.md`\n' >> "$V/de-bai.md"
tu_choi "đề dẫn tới file chưa có" "chưa có trên Git" cham 0
printf '**Loại việc:** tài liệu\n## 8. X\n- Tài liệu gốc: chưa có\n' > "$V/de-bai.md"
tu_choi "làm khi lớp 0 chưa đóng" "lớp 0 chưa đóng" "$R" lam "$V"
qua 0 de-bai
duoc "bước làm" "$R" lam "$V"
tu_choi "lớp 1 chỉ có người làm chấm" "không có ai chấm" env AI=codex "$R" cham "$V" 1
duoc "lớp 1 chấm chéo" cham 1
tu_choi "lượt 2 khi chưa ghi xử lý" "chưa ghi xử lý" cham 1
ghi 1 1; echo "bản gộp" > "$V/ban-gop-1.md"
duoc "lớp 1 lượt 2" cham 1; ghi 1 2; duoc "lớp 1 lượt 3" cham 1; ghi 1 3
tu_choi "lớp 2 khi lớp 1 chưa có dòng đóng" "lớp 1 chưa đóng" cham 2
echo "- Lớp 1 · đóng · ban-gop-1 · mã 00000000" >> "$V/tong-hop.md"
tu_choi "dòng đóng mang mã sai" "lớp 1 chưa đóng" cham 2
dong 1 ban-gop-1
tu_choi "lớp 2 một hãng" "hai hãng" env AI=codex "$R" cham "$V" 2
tu_choi "lớp 2 một hãng lặp tên" "hai hãng" env AI="codex codex" "$R" cham "$V" 2
tu_choi "một AI lỗi" "chưa xong" env HONG=claude "$R" cham "$V" 2
rm -f "$GHI"/*; duoc "bù phiếu thiếu" cham 2
[ "$(ls "$GHI" | wc -l | tr -d ' ')" = 1 ] && [ ! -f "$V/cham/lop-2/luot-2.can" ] && dat=$((dat+1)) || { truot=$((truot+1)); echo "✗ bù phiếu: phải gọi đúng 1 AI, không tăng lượt"; }
grep -q '2 · Làm' "$GHI"/* && { truot=$((truot+1)); echo "✗ đề chấm lẫn hàng của bảng tầng"; } || dat=$((dat+1))
ghi 2 1; echo "sửa 2" > "$V/ban-gop-2.md"
duoc "lớp 2 lượt 2" cham 2; ghi 2 2
duoc "lớp 2 lượt 3 còn Chặn" env CHAN=1 "$R" cham "$V" 2; ghi 2 3; dong 2 ban-gop-2
tu_choi "đóng khi còn Chặn" "lớp 2 chưa đóng" cham 4
tu_choi "lượt 4 khi bản chưa đổi" "đã đủ lượt trên đúng bản này" cham 2
echo "sửa 2b" > "$V/ban-gop-2.md"; duoc "lớp 2 lượt 4" cham 2; ghi 2 4; dong 2 ban-gop-2
echo "- Lớp 3 · không áp dụng · không có file tri thức" >> "$V/tong-hop.md"
tu_choi "lớp 4 khi bản đổi mà lớp 1 chưa chấm lại" "lớp 1 chưa đóng" cham 4
duoc "chấm lại lớp 1" env BAN=ban-gop-2 "$R" cham "$V" 1
duoc "lớp 4 lượt 1" cham 4; ghi 4 1; cp "$V/ban-gop-2.md" "$V/ban-gop-4.md"
duoc "lớp 4 lượt 2" cham 4; ghi 4 2; duoc "lớp 4 lượt 3" cham 4; ghi 4 3; dong 4 ban-gop-4
cp "$V/ban-gop-4.md" "$V/ban-gop-5.md"; qua 5 ban-gop-5
cp "$V/ban-gop-5.md" "$V/ban-cuoi.md"
export AI_LOP_6="claude"
tu_choi "lớp 7 chạy riêng" "cùng lớp 6" cham 7
for i in 1 2 3; do duoc "lớp 6, 7 lượt $i" cham 6; ghi 6 "$i"; ghi 7 "$i"; done
dong 6 ban-cuoi; tu_choi "kiểm khi lớp 7 chưa đóng" "lớp 7 chưa đóng" "$R" kiem "$V"
dong 7 ban-cuoi; duoc "kiểm bản cuối" "$R" kiem "$V"
cu="$(ma "$V/ban-cuoi.md")"; echo "đổi chữ" >> "$V/ban-cuoi.md"; moi="$(ma "$V/ban-cuoi.md")"
tu_choi "bản cuối đổi sau khi đóng" "chưa đủ điều kiện" "$R" kiem "$V"
for l in 1 2 4 5 6 7; do echo "- Lớp $l · giữ kết quả · mã $cu → $moi · chỉ đổi chính tả" >> "$V/tong-hop.md"; done
duoc "giữ kết quả có bằng chứng" "$R" kiem "$V"
env CHAN=1 BAN=ban-cuoi "$R" cham "$V" 5 >/dev/null 2>&1
tu_choi "chấm lại ra Chặn thắng dòng giữ kết quả" "lớp 5 chưa đóng" "$R" kiem "$V"
rm -f "$GHI"/*; echo "bản cài" > "$V/ban-gop-2.cai-loi.md"
duoc "kiểm người chấm" env BAN=ban-gop-2.cai-loi "$R" cham "$V" 5
grep -q 'ten="ban-gop-2"' "$GHI"/* && ! sed -n '1,/<lop-cham>/p' "$GHI"/* | grep -q 'cai-loi' && dat=$((dat+1)) || { truot=$((truot+1)); echo "✗ lộ tên bản có lỗi cài"; }
echo "AKIA""ABCDEFGHIJKLMNOP" > "$V/ban-bi-mat.md"
tu_choi "chuỗi giống khoá bí mật" "giống khoá bí mật" env BAN=ban-bi-mat "$R" cham "$V" 5
sed -i.bak 's/tài liệu$/phần mềm chạy được/' "$V/de-bai.md"; rm -rf "$V/cham/lop-0" "$V/danh-tinh.txt"; qua 0 de-bai
tu_choi "làm phần mềm khi chưa có bước bàn giao" "chưa thu được bản chạy" "$R" lam "$V"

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
| `mau/` | Mẫu kế hoạch, đề bài, phiếu chấm, tổng hợp sau mỗi lượt, kết quả duyệt. `mau/de-mau/` chứa đề mẫu theo loại việc, tạo khi có đề mẫu đầu tiên |
| `cong-cu/chay-viec.sh` | Lệnh chạy bước làm, từng lớp, từng lượt chấm mù, và kiểm bản cuối trước khi trình |
| `cong-cu/thu-chay-viec.sh` | Thử lệnh trên bằng AI giả, chạy lại mỗi khi sửa lệnh |
| `cong-cu/gop-file.sh` | Gộp nhiều file thành một bản để chấm, khi đầu ra là chính các file trong repo |
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
