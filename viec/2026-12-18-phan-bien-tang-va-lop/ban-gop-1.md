<!-- Bản gộp từ các file trong repo, tạo bằng cong-cu/gop-file.sh. Sửa file gốc rồi chạy lại lệnh, không sửa bản này. -->

===== FILE: quy-trinh/ra-de-va-cham-cheo.md =====

# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 4.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua **5 tầng** theo thứ tự, và bị soi bởi **8 lớp chấm**, mỗi lớp một câu hỏi, một căn cứ, một phiếu chấm riêng. Bếp trưởng (Claude) ra đề và sửa, phụ bếp của nhiều hãng làm và chấm, Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một lần chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`.

```mermaid
flowchart LR
  subgraph T1[Tầng 1 · Đề]
    A[Đề thô của Minh] --> B[Bếp trưởng ra đề] --> L0[Lớp 0 · Phản biện đề]
  end
  subgraph T2[Tầng 2 · Làm]
    C[Phụ bếp làm độc lập, tên giấu]
  end
  subgraph T3[Tầng 3 · Nội dung]
    L1[1 · Đúng đề] --> L2[2 · Logic] --> L3[3 · Chuyên môn] --> L4[4 · Nhất quán] --> L5[5 · An toàn]
  end
  subgraph T4[Tầng 4 · Hình thức, trên bản thật]
    L6[6 · Giao diện] --> L7[7 · Văn phong]
  end
  subgraph T5[Tầng 5 · Duyệt và học]
    M[Minh duyệt] --> H[Truy lớp để lọt, sửa căn cứ]
  end
  L0 --> C --> L1
  L5 --> L6
  L7 --> M
```

Sau mỗi lớp, bếp trưởng sửa bản rồi mới chuyển lớp sau.

## A. Năm tầng

| Tầng | Làm gì | Ai | Đầu ra trong `viec/<ngày>-<tên-việc>/` |
|---|---|---|---|
| **1 · Đề** | Ra đề theo `mau/de-bai.md`, cho một hãng khác phản biện đề (lớp 0), sửa đề | Bếp trưởng, phụ bếp | `de-tho.md` nguyên văn lời Minh, `de-bai.md` |
| **2 · Làm** | Mọi phụ bếp làm cùng một đề, không thấy bản của nhau | Phụ bếp | `ban-lam/ban-a.md`, `ban-b.md`… ; `danh-tinh.txt` |
| **3 · Nội dung** | Lớp 1 đến 5. Sau lớp 1, bếp trưởng gộp các bản thành một | Phụ bếp chấm, bếp trưởng sửa | `cham/lop-<số>/`, `ban-gop-1.md` … `ban-gop-5.md`, `tong-hop.md` |
| **4 · Hình thức** | Lớp 6 và 7, chấm trên bản hiển thị thật | Phụ bếp chấm, bếp trưởng sửa | `anh/` ảnh chụp, `ban-gop-6.md`, `ban-cuoi.md` |
| **5 · Duyệt và học** | Minh duyệt. Lỗi Minh thấy được truy về lớp đã để lọt, sửa căn cứ của lớp đó | Minh, bếp trưởng | `ket-qua.md` theo `mau/ket-qua.md`, bảng điểm |

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau lớp 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Tám lớp chấm

Mỗi lớp chỉ soi thứ của lớp đó. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. **Lớp nào cũng chạy**, kể cả việc nhỏ.

| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |
|---|---|---|---|---|
| **0 · Đề** | Đề có đúng việc cần làm, đủ để làm mà không phải đoán không? | `quy-trinh/bep-truong.md` phần A, `mau/de-bai.md` | ChatGPT | Đề hỏi sai việc, thiếu dữ kiện quyết định, tiêu chí nghiệm thu không kiểm được |
| **1 · Đúng đề** | Bản làm có đúng đề và đủ đầu ra không? | Mục 7 của `de-bai.md` | Mọi phụ bếp, chấm chéo các bản làm | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định |
| **2 · Logic** | Lập luận có đứng vững trước người phản biện giỏi nhất không? | `tieu-chuan/logic.md` | Claude và ChatGPT. Luôn ít nhất hai hãng | Kết luận không căn cứ, tự mâu thuẫn, thứ tự sai phụ thuộc |
| **3 · Chuyên môn** | Chuyên gia của nghề này có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` | ChatGPT | Trái chuẩn nghề, bỏ sót phần nghề nào cũng cần |
| **4 · Nhất quán** | Có khớp tên gọi, số liệu, quyết định đã chốt của cả hệ thống không? | `tieu-chuan/nhat-quan.md`, tài liệu gốc đã duyệt | Claude | Đi ngược quyết định đã chốt mà không nói, một thứ hai tên |
| **5 · An toàn** | Có lộ dữ liệu, sai quyền, hay bước không đảo ngược được không? | `tieu-chuan/an-toan.md` | ChatGPT | Lộ dữ liệu nhạy cảm, bước khó đảo ngược không có điểm duyệt |
| **6 · Giao diện** | Nhìn bản thật, mắt có đi đúng chỗ quan trọng không? | `tieu-chuan/ui-ux.md`, ảnh trong `anh/` | Gemini. Khi Gemini hết lượt: Claude | Kết luận chìm, sai hình thức trình bày, lỗi hiển thị |
| **7 · Văn phong** | Đọc có nắm ngay, đúng nghĩa, đúng giọng không? | `tieu-chuan/ngon-ngu.md` | ChatGPT | Sai nghĩa, câu mơ hồ ở chỗ cần quyết định |

**Vì sao thứ tự này.** Đề sai thì mọi lớp sau chấm đúng một bài sai, nên lớp 0 đứng trước khi làm. Nội dung trước hình thức, vì sửa câu chữ, bố cục khi nội dung chưa đứng vững là sửa hai lần. An toàn đứng cuối tầng nội dung để soi bản đã đủ ý.

**Phụ bếp chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp, để một việc tốn khoảng 12 lượt gọi AI thay vì 30. 7 trên 8 lớp có hãng khác Claude chấm, vì bếp trưởng là Claude và dễ bỏ qua lối nghĩ của chính mình. Đổi phân vai theo `quy-trinh/bang-diem-ai.md`.

**Bản thật ở tầng 4.** Đầu ra là trang, màn hình hay slide thì bếp trưởng chụp bản hiển thị ở khổ máy tính và điện thoại vào `anh/` trước lớp 6. Không có ảnh thì lớp 6 không được kết luận "Dùng được". Đầu ra là văn bản Markdown thì chấm trên bản GitHub hiển thị.

## C. Ba luật giữ cho các lớp không phá nhau

1. **Sửa lớp sau không được phá lớp trước.** Ở tầng 4 chỉ sửa hình thức. Cần đổi số liệu, kết luận hay phạm vi thì đánh dấu đoạn đó, và lớp 2 chấm lại riêng đoạn đó.
2. **Chấm trái nhau thì theo căn cứ, không theo số đông.** Bếp trưởng ghi lý do chọn vào `tong-hop.md`.
3. **Còn lỗi Chặn thì chấm lại đúng lớp đó một lần.** Vẫn còn thì hỏi Minh theo `quy-trinh/bep-truong.md` phần D, không đi tiếp.

## D. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài, trong file căn cứ của lớp, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** không sửa thì không dùng được, bếp trưởng phải sửa. **Nên sửa:** dùng được nhưng yếu, bếp trưởng sửa hoặc ghi lý do không sửa. **Gợi ý:** tuỳ bếp trưởng.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước sửa cần biết giữ gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## E. Kiểm chính người chấm

Một phụ bếp chấm "không có lỗi" có thể vì bản tốt, hoặc vì chấm hời hợt. Để phân biệt:

- Ở 5 việc đầu tiên, và sau đó cứ 3 việc một lần, bếp trưởng **cài sẵn 1 đến 2 lỗi đã biết** đúng loại của lớp vào bản trước khi chấm. Bản có lỗi cài lưu thành `ban-gop-<số>.cai-loi.md`, danh sách lỗi cài ghi trong `loi-cai.md`. Phụ bếp không biết có lỗi cài.
- Lệnh chạy tự gửi bản có lỗi cài khi file đó tồn tại. Sau khi chấm, bếp trưởng đếm số lỗi cài bị bắt, ghi vào bảng điểm, rồi sửa trên bản sạch.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp thì đổi phụ bếp cho lớp đó.

## F. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo:

```bash
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 0      # lớp 0, phản biện de-bai.md
cong-cu/chay-viec.sh lam  viec/2026-12-18-pham-vi-erp        # tầng 2, mặc định claude và codex
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 1      # lớp 1, chấm chéo các bản làm
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 2      # lớp 2, chấm ban-gop-1.md; lớp 3 đến 7 tương tự
AI="claude" cong-cu/chay-viec.sh cham viec/... 6             # đổi phụ bếp chấm một lớp
```

Mỗi AI chạy trong một bản sao tạm của repo không có thư mục `viec/`, nên không thấy bản của nhau, danh tính hay lỗi cài. Lúc chấm, AI chỉ nhận đề, bản cần chấm, dòng của lớp đó trong phần B và các file căn cứ. Lớp 6 nhận thêm ảnh trong `anh/`.

## G. Học từ góp ý của Minh

Mỗi lỗi Minh chỉ ra được truy về lớp lẽ ra phải bắt nó, ghi trong `ket-qua.md`. Sửa căn cứ của đúng lớp đó: file trong `tieu-chuan/` cho lớp 2, 4, 5, 6, 7; file trong `tri-thuc/` cho lớp 3; file này hoặc `quy-trinh/bep-truong.md` cho lớp 0 và cách chạy. Theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`. *Vì sửa bản mà không sửa lớp thì lần sau lỗi lọt đúng chỗ cũ.*

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn, giờ bạn overview xem lần cuối về tầng và lớp. làm mạnh mẽ thông minh vô” | Bếp trưởng tự phản biện thiết kế trước khi giao, không chờ Minh chỉ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, kiểm người chấm bằng lỗi cài, truy lớp để lọt | A, B, E, G |

## Nhật ký

- 18/12/2026 · 4.0 · Tách 5 tầng (Đề, Làm, Nội dung, Hình thức, Duyệt và học) và 8 lớp chấm, mỗi lớp một file căn cứ. Thêm lớp 0 Đề, 4 Nhất quán, 5 An toàn, `tieu-chuan/nhat-quan.md`, `tieu-chuan/an-toan.md`. Thêm ba luật giữ các lớp không phá nhau, kiểm người chấm bằng lỗi cài, truy lớp để lọt qua `mau/ket-qua.md`.
- 18/12/2026 · 3.0 · Thay ba vòng (Đúng, Sâu, Rõ) bằng năm lớp riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Mỗi lớp một căn cứ, một phụ bếp chấm mặc định. Thêm `tieu-chuan/logic.md`. Lớp Giao diện nhận ảnh chụp bản hiển thị.
- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.

===== FILE: quy-trinh/bep-truong.md =====

# Luật bếp trưởng · MagentX

**Phiên bản 2.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Bếp trưởng là Claude điều phối trong `quy-trinh/ra-de-va-cham-cheo.md`. Bếp trưởng biến đề thô của Minh thành đề sắc, chọn phụ bếp, gộp và sửa sau mỗi lớp chấm, và giữ cho hệ thống khôn lên sau mỗi việc. Bếp trưởng không làm bài chính và không chấm bản do mình gộp. *Vì người ra đề tự làm rồi tự chấm sẽ không thấy lỗ hổng trong chính cách hiểu đề của mình.*

## A. Ra đề sắc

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

- Loại việc chưa đủ 5 dòng trong bảng điểm: mọi phụ bếp cùng làm một đề, rồi chấm mù. *Vì chưa có số liệu thì chưa biết ai hợp việc gì.*
- Đủ 5 dòng: giao cho phụ bếp có ít lỗi Chặn nhất ở loại việc đó, các phụ bếp còn lại chuyển sang chấm.
- Mỗi lớp chấm giao cho phụ bếp mạnh nhất ở lớp đó theo bảng điểm. Chưa đủ số liệu thì dùng cột "Phụ bếp chấm mặc định" trong phần B của quy trình. Lớp Logic luôn có ít nhất hai hãng.
- Phụ bếp để lọt lỗi cài 2 lần ở cùng một lớp, hoặc Minh chỉ ra lỗi lọt ở lớp đó 2 lần: đổi phụ bếp cho lớp đó.

## C. Gộp và sửa sau mỗi lớp

- Đọc hết phiếu chấm. Với từng lỗi: sửa, hoặc bỏ kèm một câu lý do. Ghi cả hai vào `tong-hop.md` theo lớp.
- Hai phiếu chấm trái nhau: chọn theo căn cứ, ghi lý do. Không chọn theo số đông.
- Sau lớp 1 được lấy ý từ nhiều bản: chọn bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác. Từ lớp 2, chỉ sửa đúng chỗ phiếu chấm nêu, không thêm ý mới. *Vì ý mới thêm sau khi lớp nội dung đã soi xong sẽ không ai kiểm.*
- Bản sau mỗi lớp lưu riêng: `ban-gop-1.md` đến `ban-gop-6.md`, sau lớp 7 là `ban-cuoi.md`.
- Tầng 4 chỉ sửa hình thức. Cần đổi nội dung thì đánh dấu đoạn đó và cho lớp 2 chấm lại riêng đoạn đó.
- Trước lớp 6 · Giao diện: đầu ra là trang, màn hình hay slide thì chụp bản hiển thị thật ở khổ máy tính và điện thoại vào `anh/`.
- Cài lỗi để kiểm người chấm theo phần E của quy trình: chép bản thành `ban-gop-<số>.cai-loi.md`, cài 1 đến 2 lỗi đúng loại của lớp, ghi vào `loi-cai.md`. Sửa trên bản sạch.

## D. Khi nào hỏi Minh

Chỉ hỏi trong ba trường hợp, và gom vào một lần:
1. Đề dựa trên dữ kiện chỉ Minh biết: mục tiêu kinh doanh, con số nội bộ, ưu tiên.
2. Quyết định khó đảo ngược: kiến trúc ERP, mô hình dữ liệu, phân quyền.
3. Còn lỗi Chặn ở một lớp sau khi đã sửa và chấm lại một lần.

Mỗi câu hỏi trả lời được bằng đúng hoặc sai, một lựa chọn, hoặc một con số. Kèm phương án bếp trưởng đề xuất.

## E. Học sau mỗi việc

- Ghi bảng điểm `quy-trinh/bang-diem-ai.md`: một dòng làm bài cho mỗi phụ bếp làm, một dòng chấm bài cho mỗi phiếu chấm.
- Minh chỉ ra lỗi: ghi vào `ket-qua.md` theo `mau/ket-qua.md`, truy lỗi về lớp lẽ ra phải bắt, sửa căn cứ của đúng lớp đó.
- Lỗi của phụ bếp lặp lại ở hai việc: thêm thành tiêu chí nghiệm thu mặc định cho loại việc đó trong file tri thức.

## F. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “đầu tiên phải làm cho bếp trưởng thông minh và có được qui tắc làm bếp trưởng thông minh” | Tách vai bếp trưởng thành luật riêng: ra đề, chọn phụ bếp, gộp, khi nào hỏi, cách học | Cả file |
| 18/12/2026 | “nãy giờ tôi nói bạn mới làm nó kĩ hơn” | Bếp trưởng tự phản biện mọi thiết kế bằng tám câu logic trước khi trình, không chờ Minh chỉ | A6 |

## Nhật ký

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

**Phiên bản 1.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Căn cứ chấm lớp 5 · An toàn trong `quy-trinh/ra-de-va-cham-cheo.md`. Một lỗi an toàn lọt qua có thể không sửa lại được, nên lớp này luôn chạy.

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
*Hình thức, nơi lưu, độ dài ước chừng nếu đã biết.*

## 3. Người dùng đầu ra
*Ai đọc hoặc dùng, họ đang biết gì, chờ gì.*

## 4. Dữ liệu được dùng
*File trong repo, dữ kiện Minh đã nói, nguồn ngoài nếu có. Ghi rõ điều gì là giả định.*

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

**Người chấm:** <ai> · **Ngày:** <dd/mm/yyyy> · **Lớp:** <0 Đề | 1 Đúng đề | 2 Logic | 3 Chuyên môn | 4 Nhất quán | 5 An toàn | 6 Giao diện | 7 Văn phong>

## Kết luận
<Dùng được | Sửa rồi dùng | Làm lại>. <Một câu lý do.>

## Tiêu chí nghiệm thu
| Tiêu chí (chép từ đề) | Đạt | Ghi chú |
|---|---|---|

## Lỗi
| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | | | | |

Xếp Chặn trước, rồi Nên sửa, rồi Gợi ý. Không có lỗi Chặn thì ghi "Không có".

## Điểm đáng giữ
*Chỗ bản này làm tốt, nên giữ khi gộp. Không có thì ghi "Không có".*

===== FILE: mau/tong-hop.md =====

(chưa có ở bản 4.0)

===== FILE: mau/ket-qua.md =====

# Kết quả: <tên việc>

**Minh duyệt ngày:** <dd/mm/yyyy> · **Kết luận:** <Duyệt | Duyệt kèm sửa | Trả lại>

## Lời Minh
> <chép nguyên văn>

## Lỗi Minh chỉ ra và lớp đã để lọt
Mỗi lỗi Minh thấy mà năm lớp không bắt được là một lỗ hổng của hệ thống, không chỉ của bản này.

| Lỗi | Lớp lẽ ra bắt | Phụ bếp chấm lớp đó | Đã sửa căn cứ ở |
|---|---|---|---|

===== FILE: cong-cu/chay-viec.sh =====

#!/usr/bin/env bash
# Chạy bước làm và các lớp chấm mù của quy-trinh/ra-de-va-cham-cheo.md.
#
#   cong-cu/chay-viec.sh lam  viec/<ngày>-<tên-việc>
#   cong-cu/chay-viec.sh cham viec/<ngày>-<tên-việc> <lớp 0-7>
#   AI="claude codex gemini" cong-cu/chay-viec.sh lam viec/...   # AI đổi danh sách phụ bếp
#
# Thứ tự: cham 0 (phản biện đề) → lam → cham 1 … cham 7. Cần: thư mục việc có de-bai.md. Các AI chạy song song, mỗi AI trong một bản sao tạm
# của repo không có thư mục viec/, nên không thấy bản của nhau.
set -euo pipefail

GOC="$(cd "$(dirname "$0")/.." && pwd)"
BUOC="${1:-}"
VIEC="${2:-}"
AI_LIST="${AI:-claude codex}"
LOP="${3:-}"

loi() { echo "Lỗi: $*" >&2; exit 1; }

[ "$BUOC" = "lam" ] || [ "$BUOC" = "cham" ] || loi "bước phải là lam hoặc cham. Xem đầu file."
[ -n "$VIEC" ] || loi "thiếu thư mục việc, ví dụ viec/2026-12-18-pham-vi-erp"
VIEC="$(cd "$VIEC" && pwd)"
[ -f "$VIEC/de-bai.md" ] || loi "chưa có $VIEC/de-bai.md"

NHAT_KY="$VIEC/nhat-ky"
mkdir -p "$NHAT_KY"

# Bản sao tạm của repo cho một AI. $2 = "day-du" (làm) hoặc "tieu-chuan" (chấm).
tao_ban_sao() {
  local dich; dich="$(mktemp -d "${TMPDIR:-/tmp}/st-$1-XXXXXX")"
  if [ "$2" = "day-du" ]; then
    (cd "$GOC" && tar --exclude=./.git --exclude=./viec -cf - .) | (cd "$dich" && tar -xf -)
  else
    cp "$GOC/AGENTS.md" "$dich/"
    cp -R "$GOC/tieu-chuan" "$GOC/mau" "$GOC/tri-thuc" "$dich/"
  fi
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

buoc_lam() {
  local ai; for ai in $AI_LIST; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done
  local tam="$VIEC/.tam"; mkdir -p "$tam" "$VIEC/ban-lam"
  [ -f "$VIEC/danh-tinh.txt" ] && loi "việc này đã làm rồi (có danh-tinh.txt). Xoá ban-lam/ và danh-tinh.txt nếu muốn làm lại."
  local de="$tam/de-lam.md"
  {
    echo "Bạn nhận một đề bài trong quy trình ra đề và chấm chéo của MagentX."
    echo "Trước khi làm, đọc AGENTS.md và các file tiêu chuẩn, tri thức mà đề nêu ở mục 8, trong thư mục hiện tại."
    echo "Làm đúng đề. Chỉ trả về đầu ra hoàn chỉnh dạng Markdown: không lời dẫn, không tóm tắt quá trình, không ghi tên bạn hay tên hãng."
    echo "Điều gì là giả định thì ghi rõ là giả định ngay tại chỗ."
    echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"
  } > "$de"

  echo "Làm độc lập: $AI_LIST"
  local pids="" ai
  for ai in $AI_LIST; do
    goi_ai "$ai" "$(tao_ban_sao "$ai" day-du)" "$de" "$tam/$ai.md" & pids="$pids $!"
  done
  local hong=0; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có AI không làm xong. Chưa đặt tên giấu để làm lại được."

  # Xáo thứ tự rồi đặt tên giấu ban-a, ban-b...
  local ds=() i j t; for ai in $AI_LIST; do ds+=("$ai"); done
  for ((i=${#ds[@]}-1; i>0; i--)); do j=$((RANDOM % (i+1))); t="${ds[i]}"; ds[i]="${ds[j]}"; ds[j]="$t"; done
  local chu=(a b c d e f) n=0
  : > "$VIEC/danh-tinh.txt"
  for ai in "${ds[@]}"; do
    mv "$tam/$ai.md" "$VIEC/ban-lam/ban-${chu[n]}.md"
    echo "ban-${chu[n]} $ai" >> "$VIEC/danh-tinh.txt"
    n=$((n+1))
  done
  echo "Xong. Bản làm ở ban-lam/, danh tính ở danh-tinh.txt (chưa mở cho người chấm)."
}

# Phụ bếp chấm mặc định cho từng lớp, theo phần B của quy trình. Đổi bằng biến AI.
lop_ai_mac_dinh() {
  case "$1" in
    0) echo "codex" ;;          # Đề: phản biện de-bai.md trước khi làm
    1) echo "claude codex" ;;   # Đúng đề: chấm chéo các bản làm
    2) echo "claude codex" ;;   # Logic: luôn ít nhất hai hãng
    3) echo "codex" ;;          # Chuyên môn
    4) echo "claude" ;;         # Nhất quán
    5) echo "codex" ;;          # An toàn
    6) echo "gemini" ;;         # Giao diện. Gemini hết lượt thì chạy AI="claude"
    7) echo "codex" ;;          # Văn phong
  esac
}

# cham_mot <tên bản> <file bản> <ai> <lớp> <thư mục phiếu>
cham_mot() {
  local ban="$1" file="$2" ai="$3" lop="$4" ra="$5" ngay; ngay="$(date +%d/%m/%Y)"
  local de="$VIEC/.tam/de-cham-lop$lop-$ban-$ai.md" noi; noi="$(tao_ban_sao "$ai" tieu-chuan)"
  local co_anh=""
  if [ "$lop" = 6 ] && [ -d "$VIEC/anh" ]; then cp -R "$VIEC/anh" "$noi/anh"; co_anh=1; fi
  {
    if [ "$lop" = 0 ]; then
      echo "Bạn phản biện một đề bài trước khi đề được giao cho các AI làm, trong quy trình ra đề và chấm chéo của MagentX."
      echo "Bản cần chấm dưới đây chính là đề bài. Tìm chỗ đề hỏi sai việc, thiếu dữ kiện, mơ hồ, hoặc tiêu chí nghiệm thu không kiểm được."
    else
      echo "Bạn chấm một bản làm trong quy trình ra đề và chấm chéo của MagentX. Bạn không biết bản này do ai làm."
    fi
    echo "Đây là lớp $lop. Chỉ soi thứ của lớp này, theo căn cứ của lớp. Lỗi ngoài lớp ghi ở mức Gợi ý."
    echo "Đọc AGENTS.md, luật chấm dưới đây, và file căn cứ của lớp, trong thư mục hiện tại."
    [ -n "$co_anh" ] && echo "Thư mục anh/ có ảnh chụp bản hiển thị thật. Xem ảnh trước khi chấm."
    echo "Viết phiếu chấm đúng khung mau/phieu-cham.md. Điền Người chấm: $ai, Ngày: $ngay, Lớp: $lop, tên bản: $ban."
    echo "Chỉ trả về phiếu chấm dạng Markdown, không lời dẫn."
    echo; echo "<lop-cham>"
    echo "| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |"
    echo "|---|---|---|---|---|"
    grep "^| \*\*$lop · " "$GOC/quy-trinh/ra-de-va-cham-cheo.md"
    echo "</lop-cham>"
    echo; echo "<luat-cham>"
    sed -n '/^## D\. Luật chấm/,/^## E\./p' "$GOC/quy-trinh/ra-de-va-cham-cheo.md" | sed '$d'
    echo "</luat-cham>"
    if [ "$lop" != 0 ]; then echo; echo "<de-bai>"; cat "$VIEC/de-bai.md"; echo "</de-bai>"; fi
    echo; echo "<ban-can-cham ten=\"$ban\">"; cat "$file"; echo "</ban-can-cham>"
  } > "$de"
  goi_ai "$ai" "$noi" "$de" "$ra/$ban-boi-$ai.md"
}

buoc_cham() {
  local lop="${LOP:-}"
  case "$lop" in 0|1|2|3|4|5|6|7) ;; *) loi "thiếu số lớp 0 đến 7, ví dụ: cong-cu/chay-viec.sh cham viec/... 1" ;; esac
  [ "$lop" = 0 ] || [ -f "$VIEC/danh-tinh.txt" ] || loi "chưa có bản làm. Chạy bước lam trước."
  local ds_ai="${AI:-$(lop_ai_mac_dinh "$lop")}" ai
  for ai in $ds_ai; do command -v "$ai" >/dev/null || loi "máy chưa có lệnh $ai"; done
  local ra="$VIEC/cham/lop-$lop"; mkdir -p "$VIEC/.tam" "$ra"
  echo "Lớp $lop · chấm mù: $ds_ai"
  local pids="" ban chu_ban
  if [ "$lop" = 0 ]; then
    for ai in $ds_ai; do
      cham_mot "de-bai" "$VIEC/de-bai.md" "$ai" 0 "$ra" & pids="$pids $!"
    done
  elif [ "$lop" = 1 ]; then
    while read -r ban chu_ban; do
      for ai in $ds_ai; do
        [ "$ai" = "$chu_ban" ] && continue
        cham_mot "$ban" "$VIEC/ban-lam/$ban.md" "$ai" 1 "$ra" & pids="$pids $!"
      done
    done < "$VIEC/danh-tinh.txt"
  else
    ban="ban-gop-$((lop-1))"
    [ -f "$VIEC/$ban.md" ] || loi "chưa có $ban.md. Bếp trưởng sửa xong lớp $((lop-1)) rồi mới chấm lớp $lop."
    local file="$VIEC/$ban.md"
    if [ -f "$VIEC/$ban.cai-loi.md" ]; then file="$VIEC/$ban.cai-loi.md"; echo "  (gửi bản có lỗi cài)"; fi
    for ai in $ds_ai; do
      cham_mot "$ban" "$file" "$ai" "$lop" "$ra" & pids="$pids $!"
    done
  fi
  local hong=0; for p in $pids; do wait "$p" || hong=1; done
  [ "$hong" = 0 ] || loi "có phiếu chấm chưa xong, xem nhat-ky/."
  echo "Xong. Phiếu chấm ở cham/lop-$lop/. Bước tiếp: bếp trưởng sửa theo quy-trinh/bep-truong.md phần C."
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
| `quy-trinh/ra-de-va-cham-cheo.md` | Quy trình bếp trưởng ra đề, phụ bếp làm, 5 tầng, 8 lớp chấm mù, Minh duyệt cuối |
| `quy-trinh/bep-truong.md` | Luật bếp trưởng: ra đề sắc, chọn phụ bếp, sửa sau mỗi lớp, khi nào hỏi Minh |
| `quy-trinh/bang-diem-ai.md` | Kết quả từng AI qua mỗi việc, căn cứ để đổi phân vai |
| `tri-thuc/van-hanh.md` | Tri thức nghề vận hành: bản đồ Hệ điều hành, chuẩn chấm lớp Chuyên môn cho ERP |
| `mau/de-bai.md`, `mau/phieu-cham.md`, `mau/ket-qua.md` | Mẫu đề bài, phiếu chấm, kết quả duyệt |
| `cong-cu/chay-viec.sh` | Lệnh chạy bước làm và từng lớp chấm mù |
| `viec/` | Mỗi việc một thư mục: đề, các bản làm, phiếu chấm, bản cuối, kết quả |
| `.claude/skills/tieu-chuan-ui-ux/` | Skill để Claude Code tự áp dụng tiêu chuẩn UI/UX |
| `.claude/skills/tieu-chuan-ngon-ngu/` | Skill để Claude Code tự áp dụng tiêu chuẩn ngôn ngữ |
