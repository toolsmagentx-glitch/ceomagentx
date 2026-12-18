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
