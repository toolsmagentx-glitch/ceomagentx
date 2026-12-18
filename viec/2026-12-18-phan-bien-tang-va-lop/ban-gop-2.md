<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->

===== FILE: quy-trinh/ra-de-va-cham-cheo.md =====

# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 5.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua **5 tầng** theo thứ tự, và bị soi bởi **8 lớp chấm**, mỗi lớp một câu hỏi, một căn cứ, một phiếu chấm riêng. **Mỗi lớp qua 3 lượt chấm và sửa** trước khi đóng. Bếp trưởng (Claude) ra đề và sửa, phụ bếp của nhiều hãng làm và chấm, Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một lần chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`.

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
    M[Minh duyệt] --> H[Truy lớp để lọt, sửa căn cứ]
  end
  L0 --> C --> L1
  L5 --> L6 & L7
  L6 & L7 --> M
```

Trong mỗi lớp:

```
Lượt 1: phụ bếp chấm ─► bếp trưởng sửa ─► Lượt 2: chấm lại bản đã sửa ─► sửa ─► Lượt 3: chấm lại ─► sửa ─► đóng lớp
           (soi mới)                         (kiểm lỗi cũ đã đóng thật + soi tiếp)       (như lượt 2)
```

Đóng lớp xong, bếp trưởng chấm lại các lớp trước bị ảnh hưởng (luật C2), rồi mới chuyển lớp sau. Lớp 6 và 7 chấm song song.

## A. Năm tầng

| Tầng | Làm gì | Ai | Đầu ra trong `viec/<ngày>-<tên-việc>/` |
|---|---|---|---|
| **1 · Đề** | Qua cổng dữ liệu, ra đề theo `mau/de-bai.md`, cho một hãng khác phản biện đề (lớp 0), sửa đề | Bếp trưởng, phụ bếp | `de-tho.md` nguyên văn lời Minh, `de-bai.md` |
| **2 · Làm** | Mọi phụ bếp làm cùng một đề, không thấy bản của nhau | Phụ bếp | `ban-lam/ban-a.md`, `ban-b.md`… ; `danh-tinh.txt` |
| **3 · Nội dung** | Lớp 1 đến 5, mỗi lớp 3 lượt. Lượt 1 của lớp 1 chấm chéo các bản làm, rồi bếp trưởng gộp thành một | Phụ bếp chấm, bếp trưởng sửa | `cham/lop-<số>/luot-<số>-…`, `ban-gop-1.md` … `ban-gop-5.md`, `tong-hop.md` theo `mau/tong-hop.md` |
| **4 · Hình thức** | Lớp 6 và 7 chấm song song, mỗi lớp 3 lượt, trên bản hiển thị thật | Phụ bếp chấm, bếp trưởng sửa | `anh/` ảnh chụp, `ban-cuoi.md` |
| **5 · Duyệt và học** | Minh duyệt. Lỗi Minh thấy được truy về lớp đã để lọt, sửa căn cứ của lớp đó | Minh, bếp trưởng | `ket-qua.md` theo `mau/ket-qua.md`, bảng điểm |

**Cổng dữ liệu**, trước lần gọi AI đầu tiên: bếp trưởng kiểm đề thô, dữ liệu và tệp đính kèm theo `tieu-chuan/an-toan.md` phần A. Dữ liệu thật nhạy cảm thay bằng dữ liệu giả hoặc đã che. *Vì lớp 5 kiểm sản phẩm, còn dữ liệu đã gửi cho AI thì không lấy lại được.*

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau lớp 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Tám lớp chấm

Mỗi lớp chỉ soi thứ của lớp đó. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. **Lớp 2 Logic, 6 Giao diện, 7 Văn phong luôn chạy**, kể cả việc nhỏ. Lớp khác chỉ được bỏ khi thật sự không có gì để soi, ví dụ lớp 3 khi việc không thuộc nghề nào có file tri thức: bếp trưởng ghi dòng `- Lớp <số> · không áp dụng · <lý do>` vào `tong-hop.md`, và Minh thấy dòng này khi duyệt.

| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |
|---|---|---|---|---|
| **0 · Đề** | Đề có đúng việc Minh cần, đủ để làm mà không phải đoán không? | `de-tho.md` (lời gốc của Minh), `quy-trinh/bep-truong.md` phần A, `mau/de-bai.md` | ChatGPT | Đề hỏi sai việc, thiếu dữ kiện quyết định, tiêu chí nghiệm thu không kiểm được |
| **1 · Đúng đề** | Bản làm có đúng đề và đủ đầu ra không? | Mục 7 của `de-bai.md` | Lượt 1: mọi phụ bếp chấm chéo các bản làm. Lượt 2, 3: ChatGPT chấm `ban-gop-1.md` | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định |
| **2 · Logic** | Lập luận có đứng vững trước người phản biện giỏi nhất không? | `tieu-chuan/logic.md` | Claude và ChatGPT. Luôn ít nhất hai hãng | Kết luận không căn cứ, tự mâu thuẫn, thứ tự sai phụ thuộc |
| **3 · Chuyên môn** | Chuyên gia của nghề này có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` | ChatGPT | Trái chuẩn nghề, bỏ sót phần nghề nào cũng cần |
| **4 · Nhất quán** | Có khớp tên gọi, số liệu, quyết định đã chốt của cả hệ thống không? | `tieu-chuan/nhat-quan.md`, tài liệu gốc đã duyệt trong `tai-lieu-goc/` | Claude | Đi ngược quyết định đã chốt mà không nói, một thứ hai tên |
| **5 · An toàn** | Có lộ dữ liệu, sai quyền, hay bước không đảo ngược được không? | `tieu-chuan/an-toan.md` | ChatGPT | Lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt |
| **6 · Giao diện** | Nhìn bản thật, mắt có đi đúng chỗ quan trọng không? | `tieu-chuan/ui-ux.md`, ảnh trong `anh/` | Gemini. Khi Gemini hết lượt: Claude | Kết luận chìm, sai hình thức trình bày, lỗi hiển thị |
| **7 · Văn phong** | Đọc có nắm ngay, đúng nghĩa, đúng giọng không? | `tieu-chuan/ngon-ngu.md` | ChatGPT | Sai nghĩa, câu mơ hồ ở chỗ cần quyết định |

**Vì sao thứ tự này.** Đề sai thì mọi lớp sau chấm đúng một bài sai, nên lớp 0 đứng trước khi làm. Nội dung trước hình thức, vì sửa câu chữ, bố cục khi nội dung chưa đứng vững là sửa hai lần. An toàn đứng cuối tầng nội dung để soi bản đã đủ ý.

**Ba lượt mỗi lớp.** Lượt 1 soi bản theo căn cứ của lớp. Bếp trưởng sửa và ghi xử lý từng lỗi vào `tong-hop.md`. Lượt 2 và 3, cùng người chấm nhận lại phiếu của mình và phần xử lý của bếp trưởng, kiểm từng lỗi cũ là **đã đóng**, **chưa đóng** hay **đóng sai**, rồi soi tiếp bản đã sửa. Lớp chỉ đóng khi đủ 3 lượt và lượt cuối không còn lỗi Chặn. *Vì một lần phản biện rồi sửa thì không ai kiểm bản sửa: lỗi sửa chưa tới, hoặc lỗi mới do chính lần sửa sinh ra, sẽ lọt qua.*

**Phụ bếp chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp. Với hai phụ bếp làm, một việc tốn khoảng 30 lượt gọi AI, chưa kể chấm lại do luật C2. 7 trên 8 lớp có hãng khác Claude chấm, vì bếp trưởng là Claude và dễ bỏ qua lối nghĩ của chính mình. Đổi phân vai theo `quy-trinh/bang-diem-ai.md`.

**Bản thật.** Đầu ra là trang, màn hình hay slide thì bếp trưởng chụp bản hiển thị ở khổ máy tính và điện thoại vào `anh/` trước lớp 6. Không có ảnh thì lớp 6 không được kết luận "Dùng được". Đầu ra là văn bản Markdown thì chấm trên bản GitHub hiển thị.

**Phần mềm chạy được**, ví dụ một luồng ERP: đề phải ghi cách mở bản chạy, dữ liệu thử và các ca nghiệm thu theo vai. Lớp 3 chạy luồng đúng SOP, lớp 5 thử bằng vai đủ quyền và vai thiếu quyền rồi đối chiếu trạng thái và lịch sử, lớp 6 thao tác trên bản chạy. Đọc mã không thay cho chạy thử.

## C. Sáu luật giữ cho bản cuối thật sự qua đủ tám lớp

1. **Mỗi phiếu gắn đúng phiên bản.** Lệnh chạy ghi tên bản và mã của bản vào đầu phiếu. Phiếu chấm bản cũ không dùng cho bản mới.
2. **Mỗi lần sửa ghi lớp bị ảnh hưởng, và chấm lại các lớp đó trên bản đã sửa.** Không chỉ lớp Logic.

   | Sửa gì | Chấm lại lớp |
   |---|---|
   | Số liệu, kết luận, phạm vi, luồng, bước duyệt | 1, 2, 3, 5 |
   | Tên gọi, trạng thái, vai | 4, 7 |
   | Câu chữ có làm đổi bố cục | 6, 7 |
   | Câu chữ không đổi nghĩa, không đổi bố cục | Không |

3. **Chỉ chuyển lớp khi lớp trước đã đóng.** Lớp đóng khi đủ 3 lượt và lượt 3 không còn lỗi Chặn trên bản sạch. Bếp trưởng ghi dòng đóng lớp vào `tong-hop.md`. Lệnh chạy từ chối chấm lớp sau khi chưa đủ 3 lượt hoặc chưa có dòng này.
4. **Chấm trái nhau thì theo căn cứ, không theo số đông.** Bếp trưởng ghi lý do chọn vào `tong-hop.md`.
5. **Còn lỗi Chặn sau lượt 3** thì đổi người chấm, bổ sung căn cứ, hoặc thu hẹp phạm vi. Chỉ hỏi Minh khi đó là quyết định kinh doanh, dữ kiện chỉ Minh biết, hoặc bước khó đảo ngược.
6. **Minh duyệt đúng bản mà cả tám lớp đã đóng trên đó.** `ket-qua.md` ghi mã của bản được duyệt. Sửa sau khi duyệt thì chấm lại lớp bị ảnh hưởng theo luật 2 trước khi dùng.

## D. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Lớp 1 điền bảng tiêu chí nghiệm thu. Các lớp khác chỉ ghi căn cứ đã kiểm, bằng chứng và lỗi thuộc lớp mình.
- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài, trong file căn cứ của lớp, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** không sửa thì không dùng được, bếp trưởng phải sửa. **Nên sửa:** dùng được nhưng yếu, bếp trưởng sửa hoặc ghi lý do không sửa. **Gợi ý:** tuỳ bếp trưởng.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước sửa cần biết giữ gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## E. Kiểm chính người chấm

Một phụ bếp chấm "không có lỗi" có thể vì bản tốt, hoặc vì chấm hời hợt. Để phân biệt:

- Ở 5 việc đầu tiên, và sau đó cứ 3 việc một lần, bếp trưởng chọn một lớp, **cài sẵn 1 đến 2 lỗi đã biết** đúng loại của lớp vào một bản sao, và chạy thêm **một lượt chấm riêng** trên bản sao đó. Lượt chấm chính vẫn chấm bản sạch. *Vì chấm bản có lỗi cài thay bản sạch có thể kéo người chấm lệch trọng tâm.*
- Bản có lỗi cài lưu thành `ban-gop-<số>.cai-loi.md`, danh sách lỗi ghi trong `loi-cai.md`. Phụ bếp không biết có lỗi cài. Bếp trưởng đếm số lỗi cài bị bắt, ghi vào bảng điểm.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp thì đổi phụ bếp cho lớp đó.

## F. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo:

```bash
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 0      # lớp 0, phản biện de-bai.md
cong-cu/chay-viec.sh lam  viec/2026-12-18-pham-vi-erp        # tầng 2, mặc định claude và codex
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 1      # lớp 1; chạy lại lệnh này cho lượt 2, 3
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 2      # lớp 2, lượt 1 chấm ban-gop-1.md, lượt 2, 3 chấm ban-gop-2.md
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 6      # lớp 6 và 7 cùng lượt, lượt 1 chấm ban-gop-5.md, lượt 2, 3 chấm ban-cuoi.md
BAN=ban-cuoi cong-cu/chay-viec.sh cham viec/... 3            # chấm lại lớp 3 trên bản đã sửa (luật C2)
BAN=ban-gop-2.cai-loi cong-cu/chay-viec.sh cham viec/... 3   # lượt chấm riêng trên bản có lỗi cài
AI_LOP_6="claude" cong-cu/chay-viec.sh cham viec/... 6      # đổi phụ bếp riêng lớp 6, lớp 7 giữ mặc định
```

Mỗi AI chạy trong một bản sao tạm chỉ gồm các file đã đưa lên Git, trừ thư mục `viec/`. Vì vậy AI không thấy bản của nhau, danh tính, lỗi cài, hay file bí mật nằm trong `.gitignore`. Lúc chấm, AI nhận đề, bản cần chấm, dòng của lớp đó trong phần B; lớp 0 nhận thêm `de-tho.md`, lớp 6 nhận thêm ảnh trong `anh/`.

Lệnh tự đếm lượt. Lượt 2, 3 tự gửi kèm phiếu lượt trước của chính người chấm và `tong-hop.md`.

Lệnh tự từ chối khi: lớp trước chưa đủ 3 lượt hoặc chưa đóng trong `tong-hop.md`; lớp đã đủ 3 lượt; lượt 2 trở đi mà bếp trưởng chưa có bản sửa; lớp 2 có ít hơn hai hãng; một lớp không tạo ra phiếu nào.

## G. Học từ góp ý của Minh

Mỗi lỗi Minh chỉ ra được truy về lớp lẽ ra phải bắt nó, ghi trong `ket-qua.md`. Sửa căn cứ của đúng lớp đó: file trong `tieu-chuan/` cho lớp 2, 4, 5, 6, 7; file trong `tri-thuc/` cho lớp 3; file này hoặc `quy-trinh/bep-truong.md` cho lớp 0 và cách chạy. Theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`. *Vì sửa bản mà không sửa lớp thì lần sau lỗi lọt đúng chỗ cũ.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn, giờ bạn overview xem lần cuối về tầng và lớp. làm mạnh mẽ thông minh vô” | Bếp trưởng tự phản biện thiết kế trước khi giao, không chờ Minh chỉ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, kiểm người chấm bằng lỗi cài, truy lớp để lọt | A, B, E, G |
| 18/12/2026 | “nếu MIn đang giao xuống Mun thì rõ ràng cầng 3 lần check tầng với nhau chứ ko chỉ phản biện 1 lần r sửa phải làm nhiều lớp” | Mỗi lớp 3 lượt chấm và sửa. Lượt 2, 3 kiểm lỗi cũ đã đóng thật chưa rồi soi tiếp. Lớp chỉ đóng khi đủ 3 lượt | B, C3 |

## Nhật ký

- 18/12/2026 · 5.0 · Mỗi lớp 3 lượt chấm và sửa; lượt 2, 3 kiểm lỗi cũ và soi tiếp; lớp chỉ đóng khi đủ 3 lượt. Lệnh tự đếm lượt và gửi kèm phiếu lượt trước.
- 18/12/2026 · 4.1 · Sửa theo phản biện của ChatGPT (`viec/2026-12-18-phan-bien-tang-va-lop/`): cổng dữ liệu trước lần gọi AI đầu tiên; lớp 0 nhận lời gốc của Minh; lớp 1 kiểm lại trên bản gộp; luật C thành sáu luật (phiếu gắn phiên bản, bảng chấm lại lớp bị ảnh hưởng, đóng lớp mới chuyển, Minh duyệt đúng bản đã qua đủ tám lớp); phần mềm chạy được phải chấm trên bản chạy; lớp 6 và 7 song song; lỗi cài thành lượt chấm riêng; bản sao cho AI chỉ gồm file đã đưa lên Git.
- 18/12/2026 · 4.0 · Tách 5 tầng (Đề, Làm, Nội dung, Hình thức, Duyệt và học) và 8 lớp chấm, mỗi lớp một file căn cứ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, `tieu-chuan/nhat-quan.md`, `tieu-chuan/an-toan.md`. Thêm ba luật giữ các lớp không phá nhau, kiểm người chấm bằng lỗi cài, truy lớp để lọt qua `mau/ket-qua.md`.
- 18/12/2026 · 3.0 · Thay ba vòng (Đúng, Sâu, Rõ) bằng năm lớp riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Mỗi lớp một căn cứ, một phụ bếp chấm mặc định. Thêm `tieu-chuan/logic.md`. Lớp Giao diện nhận ảnh chụp bản hiển thị.
- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.

===== FILE: quy-trinh/bep-truong.md =====

# Luật bếp trưởng · MagentX

**Phiên bản 2.2 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.*

## A. Ra đề sắc

0. **Qua cổng dữ liệu** theo `tieu-chuan/an-toan.md` trước khi gửi bất cứ gì cho AI.
1. **Đọc trước khi viết đề:** đề thô nguyên văn, file tri thức của loại việc trong `tri-thuc/`, bảng góp ý của Minh trong `tieu-chuan/` và trong quy trình, `quy-trinh/bang-diem-ai.md`.
2. **Trả lời năm câu, ghi vào đầu `de-bai.md` nếu chưa hiển nhiên:**
   - Kết quả này để ai quyết định hoặc làm gì tiếp theo?
   - Bản tốt trông thế nào? Viết một đoạn mẫu hoặc chỉ một bản đã được Minh duyệt.
   - Bản dở thường dở ở đâu? Lấy từ bài học cũ, không đoán.
   - Điều gì chưa biết? Ghi là giả định, hay phải hỏi Minh trước?
   - Đề có quá to cho một lượt làm không? Một đề chỉ một đầu ra. To hơn thì tách thành nhiều việc.
3. **Tiêu chí nghiệm thu kiểm được bằng đúng hoặc sai.** Ít nhất một tiêu chí lấy từ file tri thức nghề, và một tiêu chí lấy từ lỗi đã gặp ở việc trước cùng loại, khi đã có.
4. **Tự thử đề trước khi giao:** một phụ bếp đọc đề lần đầu có làm được mà không cần hỏi lại không? Chỗ nào phải hỏi thì viết thêm vào đề.
5. **Cho hãng khác phản biện đề (lớp 0)** rồi sửa đề trước khi giao làm. *Vì đề là chỗ bếp trưởng dễ mù nhất: mình hiểu sai thì mình không thấy.*
6. **Tự phản biện trước khi trình Minh.** Mọi thiết kế, kế hoạch bếp trưởng trình Minh phải qua tám câu của `tieu-chuan/logic.md` trước. Không chờ Minh chỉ ra chỗ hở.

## B. Chọn phụ bếp

- Loại việc chưa đủ 5 dòng trong bảng điểm: mọi phụ bếp đang dùng được cùng làm một đề, rồi chấm mù. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Việc là quyết định lớn cần so phương án (chọn luồng ERP đầu tiên, tự xây hay dùng sẵn): luôn cho nhiều phụ bếp cùng làm, dù bảng điểm đã đủ.
- Đủ 5 dòng: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.
- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Mỗi lớp 3 lượt. Sau mỗi lượt: đọc hết phiếu chấm, với từng lỗi sửa hoặc bỏ kèm một câu lý do, ghi vào `tong-hop.md` theo lớp và lượt. Lượt sau người chấm đọc chính phần ghi này, nên ghi đủ để họ kiểm được.
- Lỗi người chấm báo "đóng sai" ở lượt sau: không được bỏ lần nữa. Sửa, hoặc ghi căn cứ mới.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Sau lớp 1 được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Lượt 1 của lớp N chấm `ban-gop-<N-1>.md`. Bếp trưởng sửa thành `ban-gop-<N>.md`, lượt 2 và 3 chấm và sửa tại chỗ trên file này. Tầng 4 sửa vào `ban-cuoi.md`.
- Mỗi lần sửa ghi lớp bị ảnh hưởng theo bảng ở luật C2 của quy trình, và chấm lại các lớp đó trên bản đã sửa, dùng `BAN=<tên bản>`.
- Đóng lớp bằng một dòng trong `tong-hop.md` theo `mau/tong-hop.md`, chỉ khi không còn lỗi Chặn trên bản sạch.
- Trước lớp 6 · Giao diện: đầu ra là trang, màn hình hay slide thì chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/`.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: một lượt chấm riêng trên `ban-gop-<số>.cai-loi.md`, lượt chính vẫn chấm bản sạch.

## D. Khi nào hỏi Minh

Chỉ hỏi trong ba trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Quyết định kinh doanh mà các phụ bếp chấm trái nhau và căn cứ không đủ phân xử.

Lỗi kỹ thuật còn Chặn sau một lần chấm lại thì không đẩy cho Minh: đổi người chấm, bổ sung căn cứ, hoặc thu hẹp phạm vi. *Vì Minh không có căn cứ kỹ thuật để phân xử, hỏi chỉ chuyển việc khó sang người duyệt.*

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`. Tìm nguyên nhân trước: lớp chấm để lọt, lớp thiếu nguồn, lỗi phát sinh do sửa sau khi lớp đã đóng, hay đề sai. Rồi sửa đúng chỗ gây ra: người chấm, căn cứ, luật sửa, hay đề.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A6 |

## Nhật ký

- 18/12/2026 · 2.2 · Gộp và sửa theo 3 lượt mỗi lớp; lỗi bị báo "đóng sai" không được bỏ lần nữa.
- 18/12/2026 · 2.1 · Theo phản biện của ChatGPT: cổng dữ liệu, ghi lớp bị ảnh hưởng và đóng lớp, lỗi kỹ thuật không đẩy cho Minh, tìm nguyên nhân lỗi lọt trước khi sửa.
- 18/12/2026 · 2.0 · Theo quy trình 4.0: lớp 0 phản biện đề, tự phản biện trước khi trình Minh, đổi phụ bếp khi để lọt, tầng 4 chỉ sửa hình thức, cài lỗi kiểm người chấm, truy lớp để lọt.
- 18/12/2026 · 1.1 · Đổi từ ba vòng sang năm lớp chấm theo quy trình 3.0: chọn phụ bếp theo lớp, chụp bản hiển thị trước lớp Giao diện.
- 18/12/2026 · 1.0 · Bản đầu, tách từ quy trình ra đề và chấm chéo 1.0 theo góp ý của Minh.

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

**Phiên bản 1.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ chấm lớp 4 · Nhất quán trong `quy-trinh/ra-de-va-cham-cheo.md`. ERP gồm nhiều phần viết ở nhiều thời điểm, bởi nhiều AI. Một phần đúng nhưng trái phần đã duyệt thì cả hệ thống sai.

## A. Năm câu kiểm

1. **Tên gọi:** mỗi khái niệm (module, vai, trạng thái, chỉ số) có dùng đúng tên đã chốt trong tài liệu gốc không? Một thứ một tên.
2. **Quyết định đã chốt:** có đi ngược quyết định nào trong nhật ký quyết định hay tài liệu đã duyệt không? Muốn đổi thì phải nói rõ là đề xuất đổi, kèm lý do.
3. **Số liệu và phạm vi:** con số, phase, danh sách module có khớp với phần khác không?
4. **Phụ thuộc:** bản này cần gì từ phần khác, và phần khác có đang cung cấp đúng thứ đó không?
5. **Ảnh hưởng ngược:** bản này làm phần nào đã duyệt phải sửa theo? Liệt kê để bếp trưởng mở việc sửa.

## B. Khi chưa có tài liệu gốc liên quan

Lớp này vẫn chạy, chỉ kiểm câu 1 với `AGENTS.md` và các tiêu chuẩn, và ghi danh sách tên gọi mới mà bản này đặt ra để làm gốc cho các phần sau.

## Nhật ký

- 18/12/2026 · 1.0 · Bản đầu: năm câu kiểm cho lớp Nhất quán.

===== FILE: tieu-chuan/an-toan.md =====

# Tiêu chuẩn an toàn · MagentX

**Phiên bản 1.1 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ cho hai chỗ trong `quy-trinh/ra-de-va-cham-cheo.md`: **cổng dữ liệu** trước lần gọi AI đầu tiên (câu 1 và 6, áp cho đề, dữ liệu, tệp đính kèm), và **lớp 5 · An toàn** chấm chính sản phẩm (cả sáu câu). Một lỗi an toàn lọt qua có thể không sửa lại được, nên cả hai luôn chạy.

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

===== FILE: mau/de-bai.md =====

# Đề bài: <tên việc>

**Ra đề:** bếp trưởng · **Ngày:** <dd/mm/yyyy> · **Loại việc:** <tài liệu | giao diện | dữ liệu | code | câu chữ>

Viết theo `quy-trinh/bep-truong.md` phần A và mục C6 của `tieu-chuan/ngon-ngu.md`. Xoá dòng hướng dẫn in nghiêng khi điền.

## 1. Mục tiêu và lý do
*Làm ra cái gì, để ai quyết định hoặc làm gì tiếp theo. Một đến ba câu.*

## 2. Đầu ra
*Hình thức, nơi lưu, độ dài ước chừng nếu đã biết. Đầu ra là phần mềm chạy được thì ghi thêm: cách mở bản chạy, dữ liệu thử, các ca nghiệm thu theo từng vai.*

## 3. Người dùng đầu ra
*Ai đọc hoặc dùng, họ đang biết gì, chờ gì.*

## 4. Dữ liệu được dùng
*File trong repo, dữ kiện Minh đã nói, nguồn ngoài nếu có. Ghi rõ điều gì là giả định. Chỉ dùng dữ liệu đã qua cổng dữ liệu: dữ liệu nhạy cảm thay bằng dữ liệu giả hoặc đã che.*

## 5. Phần phải giữ
*Tên gọi, nội dung đã duyệt, cấu trúc đã chốt.*

## 6. Giới hạn
*Mỗi giới hạn kèm lý do một vế.*

## 7. Tiêu chí nghiệm thu
*Câu kiểm được, đúng hoặc sai. Người chấm lớp 1 dùng đúng danh sách này. Ít nhất một tiêu chí lấy từ file tri thức nghề.*

- [ ] 
- [ ] 

## 8. Tiêu chuẩn và tri thức áp dụng
*Tám lớp chấm luôn dùng căn cứ ở phần B của `quy-trinh/ra-de-va-cham-cheo.md`. Ở đây chỉ ghi file tri thức của loại việc, tài liệu gốc liên quan, và mục cụ thể trong tiêu chuẩn nếu cần.*
- `tri-thuc/<loại việc>.md`
- `tieu-chuan/ngon-ngu.md`: phần A, B và mục <C?>
- `tieu-chuan/ui-ux.md`: phần A, B và mục <C?> (nếu có hình thức trình bày)

===== FILE: mau/phieu-cham.md =====

# Phiếu chấm: <ban-a>

**Bản được chấm:** <tên bản> · mã <8 ký tự, lệnh chạy điền> · **Lượt:** <1 | 2 | 3>

**Người chấm:** <ai> · **Ngày:** <dd/mm/yyyy> · **Lớp:** <0 Đề | 1 Đúng đề | 2 Logic | 3 Chuyên môn | 4 Nhất quán | 5 An toàn | 6 Giao diện | 7 Văn phong>

## Kết luận
<Dùng được | Sửa rồi dùng | Làm lại>. <Một câu lý do.>

## Lỗi lượt trước
*Chỉ lượt 2, 3. Mỗi lỗi trong phiếu lượt trước của chính mình.*

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| | | Đã đóng / Chưa đóng / Đóng sai | |

## Tiêu chí nghiệm thu
*Chỉ lớp 1 điền phần này. Lớp khác thay bằng: căn cứ đã kiểm và bằng chứng.*

| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|

## Lỗi mới
| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | | | |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì ghi "Không có".

## Điểm đáng giữ
*Chỗ bản này làm tốt, nên giữ khi gộp. Không có thì ghi "Không có".*

===== FILE: mau/tong-hop.md =====

# Tổng hợp: <tên việc>

Bếp trưởng ghi sau mỗi lần chấm. Lệnh chạy đọc dòng "Lớp <số> · đóng" để biết lớp đã đóng.

## Lớp <số> · <tên lớp> · lượt <1 | 2 | 3>

**Bản được chấm:** <tên bản> · mã <8 ký tự> · **Phiếu:** <danh sách file>

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| | Chặn | Đã sửa / Không sửa | | |

Lớp bị ảnh hưởng đã chấm lại: <lớp, phiếu> hoặc "Không có".

Chỉ sau lượt 3, khi không còn lỗi Chặn:

- Lớp <số> · đóng · <tên bản sạch sau khi sửa> · mã <8 ký tự>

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
# Chạy bước làm và các lớp chấm mù của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> 0      # lớp 0, phản biện đề
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>        # các phụ bếp làm
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <1-7>  # chạy lại cho lượt 2, 3; lớp 6 chạy kèm lớp 7
#
#   AI="claude codex gemini" …   đổi danh sách phụ bếp làm hoặc chấm
#   AI_LOP_6="claude" …          đổi phụ bếp riêng cho một lớp
#   BAN=ban-cuoi …               chấm lại một lớp trên bản khác (luật C2), bỏ qua kiểm đóng lớp
#
# Mỗi AI chạy trong một bản sao tạm chỉ gồm file đã đưa lên Git, trừ viec/:
# không thấy bản của nhau, danh tính, lỗi cài, hay file bí mật trong .gitignore.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
BUOC="${1:-}"
VIEC="${2:-}"
LOP="${3:-}"

loi() { echo "Lỗi: $*" >&2; exit 1; }

[ "$BUOC" = "lam" ] || [ "$BUOC" = "cham" ] || loi "bước phải là lam hoặc cham. Xem đầu file."
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"
NHAT_KY="$VIEC/nhat-ky"; TAM="$VIEC/.tam"
mkdir -p "$NHAT_KY" "$TAM"

ma() { { sha256sum "$1" 2>/dev/null || shasum -a 256 "$1"; } | cut -c1-8; }

# Bản sao tạm: chỉ file Git đang theo dõi, trừ viec/.
tao_ban_sao() {
  local dich; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  (cd "$GOC" && git ls-files | grep -v '^viec/' | tar -cf - -T -) | (cd "$dich" && tar -xf -)
  echo "$dich"
}

# goi_ai <ai> <thư mục chạy> <file đề cho AI> <file kết quả>
goi_ai() {
  local ai="$1" noi="$2" de="$3" ra="$4" log="$NHAT_KY/$(basename "$4" .md).log"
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

can_lenh() { local ai; for ai in $1; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done; }


buoc_lam() {
  local ds="${AI:-claude codex}"; can_lenh "$ds"
  lop_da_dong 0 || loi "lớp 0 chưa đóng trong tong-hop.md. Phản biện và sửa đề trước khi giao làm."
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Xoá ban-lam/ và danh-tinh.txt nếu muốn làm lại."
  mkdir -p "$VIEC/ban-lam"
  local de="$TAM/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập · $(ma "$VIEC/de-bai.md") · $ds"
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

# Phụ bếp chấm mặc định cho từng lớp, theo phần B của quy trình.
lop_ai_mac_dinh() {
  # Đổi riêng một lớp: AI_LOP_6="claude" (ví dụ khi Gemini hết lượt).
  local rieng=""; case "$1" in [0-7]) eval "rieng=\"\${AI_LOP_$1:-}\"" ;; esac
  [ -n "$rieng" ] && { echo "$rieng"; return; }
  case "$1" in
    0) echo "codex" ;;          # Đề
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    1g) echo "codex" ;;         # Đúng đề lượt 2, 3: chấm ban-gop-1
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "claude" ;;         # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt thì chạy AI_LOP_6="claude"
    7) echo "codex" ;;          # Văn phong
  esac
}

# cham_mot <tên bản> <file bản> <ai> <lớp> <thư mục phiếu> <lượt hoặc "lai">
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" ra="$5" luot="$6" ngay ma_ban noi
  ngay="$(date +%d/%m/%Y)"; ma_ban="$(ma "$file")"; noi="$(tao_ban_sao "$ai")"
  local ten; if [ "$luot" = lai ]; then ten="cham-lai-$ban-boi-$ai"; else ten="luot-$luot-$ban-boi-$ai"; fi
  local de="$TAM/de-cham-lop$lop-$ten.md" phieu="$ra/$ten.md" co_anh=""
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây là đề bếp trưởng viết lại từ lời gốc của Minh. So với lời gốc: đề có hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được không?"
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
      echo "Đây là lượt $luot trên 3. Bếp trưởng đã sửa bản theo phiếu lượt trước của bạn. Trước hết, với từng lỗi trong phiếu lượt trước, kiểm trên bản mới: Đã đóng, Chưa đóng, hay Đóng sai (sửa làm sinh lỗi khác hoặc lý do bỏ không đứng vững). Sau đó soi tiếp bản mới như lượt đầu, kể cả lỗi do chính lần sửa sinh ra."
    fi
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, Lượt: $luot, tên bản: $ban, mã: $ma_ban."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    grep "^| \*\*$lop · " "$GOC/quy-trinh/ra-de-va-cham-cheo.md"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" = 0 ]; then
      if [ -f "$VIEC/de-tho.md" ]; then echo; echo "<loi-goc-cua-minh>"; cat "$VIEC/de-tho.md"; echo "</loi-goc-cua-minh>"; fi
    else
      echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
    fi
    if [ "$luot" != lai ] && [ "$luot" -ge 2 ]; then
      local cu
      for cu in "$ra"/luot-$((luot-1))-*-boi-"$ai".md; do
        [ -f "$cu" ] || continue
        echo; echo "<phieu-luot-truoc-cua-ban file=\"$(basename "$cu")\">"; cat "$cu"; echo "</phieu-luot-truoc-cua-ban>"
      done
      echo; echo "<xu-ly-cua-bep-truong>"; cat "$VIEC/tong-hop.md"; echo "</xu-ly-cua-bep-truong>"
    fi
    echo; echo "<ban-can-cham ten=\"$ban\" ma=\"$ma_ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$phieu" || return 1
  # Gắn phiếu với đúng phiên bản và lượt (luật C1).
  { echo "<!-- Bản được chấm: $ban · mã $ma_ban · lớp $lop · lượt $luot · $ai -->"; cat "$phieu"; } > "$phieu.tmp" && mv "$phieu.tmp" "$phieu"
}

# luot_ke_tiep <lớp>: số lượt tiếp theo của lớp, theo các phiếu đã có.
luot_ke_tiep() {
  local d="$VIEC/cham/lop-$1" max=0 f n
  for f in "$d"/luot-*-*.md; do
    [ -f "$f" ] || continue
    n="$(basename "$f" | cut -d- -f2)"; [ "$n" -gt "$max" ] && max="$n"
  done
  echo $((max+1))
}

# Lớp đóng: đủ 3 lượt và có dòng đóng. Lớp 0, 1, 3, 4, 5 được ghi "không áp dụng" kèm lý do; lớp 2, 6, 7 luôn chạy.
lop_da_dong() {
  [ -f "$VIEC/tong-hop.md" ] || return 1
  case "$1" in 2|6|7) ;; *) grep -q "^- Lớp $1 · không áp dụng · ." "$VIEC/tong-hop.md" && return 0 ;; esac
  grep -q "^- Lớp $1 · đóng" "$VIEC/tong-hop.md" && ls "$VIEC/cham/lop-$1"/luot-3-*.md >/dev/null 2>&1
}

PIDS=""
# chay_lop <lớp> <tên bản> <file bản> <lượt> [danh sách AI]
chay_lop() {
  local lop="$1" ban="$2" file="$3" luot="$4" ds="${5:-}" ai
  [ -n "$ds" ] || ds="${AI:-$(lop_ai_mac_dinh "$lop")}"
  can_lenh "$ds"
  if [ "$lop" = 2 ] && [ "$(echo $ds | tr ' ' '\n' | sort -u | wc -l)" -lt 2 ]; then
    loi "lớp 2 · Logic cần ít nhất hai hãng."
  fi
  local ra="$VIEC/cham/lop-$lop"; mkdir -p "$ra"
  echo "Lớp $lop · lượt $luot · $ban · mã $(ma "$file") · $ds"
  for ai in $ds; do cham_mot "$ban" "$file" "$ai" "$lop" "$ra" "$luot" & PIDS="$PIDS $!"; done
}

# Bản mà lớp chấm ở lượt 2, 3: bản bếp trưởng đã sửa trong lớp này.
ban_dang_sua() {
  case "$1" in 0) echo "de-bai" ;; 6|7) echo "ban-cuoi" ;; *) echo "ban-gop-$1" ;; esac
}
# Bản mà lớp chấm ở lượt 1: bản gộp mới nhất của các lớp trước (bỏ qua lớp không áp dụng).
ban_dau_vao() {
  [ "$1" = 0 ] && { echo "de-bai"; return; }
  local k=$(( $1 - 1 )); [ "$1" = 7 ] && k=5
  while [ "$k" -ge 1 ]; do [ -f "$VIEC/ban-gop-$k.md" ] && { echo "ban-gop-$k"; return; }; k=$((k-1)); done
  echo "ban-gop-$(( $1 - 1 ))"
}

mot_lop() {
  local lop="$1" luot ban file
  luot="$(luot_ke_tiep "$lop")"
  [ "$luot" -le 3 ] || loi "lớp $lop đã đủ 3 lượt. Muốn chấm lại theo luật C2 thì dùng BAN=<tên bản>."
  if [ "$luot" = 1 ]; then
    if [ "$lop" != 0 ]; then
      local truoc=$((lop-1)); [ "$lop" = 7 ] && truoc=5
      lop_da_dong "$truoc" || loi "lớp $truoc chưa đóng: cần đủ 3 lượt và dòng \"- Lớp $truoc · đóng\" trong tong-hop.md."
    fi
    if [ "$lop" = 1 ]; then cheo_ban_lam; return; fi
    ban="$(ban_dau_vao "$lop")"
  else
    grep -q "^## Lớp $lop .*lượt $((luot-1))" "$VIEC/tong-hop.md" 2>/dev/null \
      || loi "tong-hop.md chưa ghi xử lý lớp $lop lượt $((luot-1)). Bếp trưởng sửa và ghi theo mau/tong-hop.md trước."
    ban="$(ban_dang_sua "$lop")"
  fi
  file="$VIEC/$ban.md"; [ -f "$file" ] || loi "chưa có $ban.md."
  if [ "$lop" = 1 ]; then chay_lop 1 "$ban" "$file" "$luot" "${AI:-$(lop_ai_mac_dinh 1g)}"
  else chay_lop "$lop" "$ban" "$file" "$luot"; fi
}

# Lớp 1 lượt 1: mỗi phụ bếp chấm mọi bản làm trừ bản của mình.
cheo_ban_lam() {
  [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
  local ds="${AI:-$(lop_ai_mac_dinh 1)}" ban chu_ban ai co; can_lenh "$ds"
  while read -r ban chu_ban; do
    co=0; for ai in $ds; do [ "$ai" = "$chu_ban" ] || co=1; done
    [ "$co" = 1 ] || loi "$ban không có ai chấm: người chấm duy nhất chính là người làm. Thêm phụ bếp bằng AI=\"…\"."
  done < "$VIEC/danh-tinh.txt"
  mkdir -p "$VIEC/cham/lop-1"
  echo "Lớp 1 · lượt 1 · chấm chéo các bản làm · $ds"
  while read -r ban chu_ban; do
    for ai in $ds; do
      [ "$ai" = "$chu_ban" ] && continue
      cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$VIEC/cham/lop-1" 1 & PIDS="$PIDS $!"
    done
  done < "$VIEC/danh-tinh.txt"
}

buoc_cham() {
  case "$LOP" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  if [ -n "${BAN:-}" ]; then
    # Chấm lại một lớp trên bản chỉ định (luật C2, hoặc lượt riêng trên bản có lỗi cài). Không tính là lượt.
    local file="$VIEC/$BAN.md"; [ -f "$file" ] || loi "không có $BAN.md"
    local ds="${AI:-$(lop_ai_mac_dinh "$LOP")}"; can_lenh "$ds"; mkdir -p "$VIEC/cham/lop-$LOP"
    echo "Lớp $LOP · chấm lại · $BAN · mã $(ma "$file") · $ds"
    local ai; for ai in $ds; do cham_mot "$BAN" "$file" "$ai" "$LOP" "$VIEC/cham/lop-$LOP" lai & PIDS="$PIDS $!"; done
  elif [ "$LOP" = 0 ] && [ ! -f "$VIEC/de-tho.md" ]; then
    loi "chưa có de-tho.md. Lớp 0 cần lời gốc của Minh để so với đề."
  else
    mot_lop "$LOP"
    [ "$LOP" = 6 ] && mot_lop 7
  fi

  local hong=0 p; for p in $PIDS; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  [ -n "$PIDS" ] || loi "không có phiếu chấm nào được tạo."
  echo "Xong. Phiếu chấm ở cham/. Bước tiếp: bếp trưởng sửa và ghi tong-hop.md theo mau/tong-hop.md."
}

"buoc_$BUOC"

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
| `quy-trinh/ra-de-va-cham-cheo.md` | Quy trình bếp trưởng ra đề, phụ bếp làm, 5 tầng, 8 lớp chấm mù, mỗi lớp 3 lượt, Minh duyệt cuối |
| `quy-trinh/bep-truong.md` | Luật bếp trưởng: ra đề sắc, chọn phụ bếp, sửa sau mỗi lớp, khi nào hỏi Minh |
| `quy-trinh/bang-diem-ai.md` | Kết quả từng AI qua mỗi việc, căn cứ để đổi phân vai |
| `tri-thuc/van-hanh.md` | Tri thức nghề vận hành: bản đồ Hệ điều hành, chuẩn chấm lớp Chuyên môn cho ERP |
| `mau/` | Mẫu đề bài, phiếu chấm, tổng hợp sau mỗi lớp, kết quả duyệt |
| `cong-cu/chay-viec.sh` | Lệnh chạy bước làm và từng lớp, từng lượt chấm mù |
| `cong-cu/gop-file.sh` | Gộp nhiều file thành một bản để chấm, khi đầu ra là chính các file trong repo |
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
