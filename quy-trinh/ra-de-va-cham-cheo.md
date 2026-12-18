# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 2.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua nhiều AI của nhiều hãng. Bếp trưởng (Claude) ra đề, các phụ bếp làm độc lập, rồi bài đi qua **ba vòng chấm, mỗi vòng soi một thứ khác nhau**, bếp trưởng sửa sau mỗi vòng. Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một vòng chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`.

```mermaid
flowchart LR
  A[Minh gửi đề thô] --> B[Bếp trưởng ra đề]
  B --> C[Phụ bếp làm độc lập]
  C --> V1[Vòng 1 · Đúng]
  V1 --> G1[Bếp trưởng gộp, sửa]
  G1 --> V2[Vòng 2 · Sâu]
  V2 --> G2[Bếp trưởng sửa]
  G2 --> V3[Vòng 3 · Rõ]
  V3 --> G3[Bếp trưởng sửa]
  G3 --> K{Còn lỗi Chặn?}
  K -- Không --> M[Minh duyệt]
  K -- Có --> Q[Hỏi Minh, kèm đề xuất]
  M -- Góp ý --> L[Ghi vào tiêu chuẩn, tri thức, bảng điểm]
```

## A. Các bước

Mỗi việc có một thư mục `viec/<ngày>-<tên-việc>/`, ví dụ `viec/2026-12-18-pham-vi-erp/`.

| # | Bước | Ai làm | Đầu ra |
|---|---|---|---|
| 1 | Gửi đề thô | Minh | `de-tho.md`: nguyên văn lời Minh |
| 2 | Ra đề | Bếp trưởng, theo `quy-trinh/bep-truong.md` phần A | `de-bai.md` theo `mau/de-bai.md` |
| 3 | Làm độc lập | Phụ bếp, cùng một đề, không thấy bản của nhau | `ban-lam/ban-a.md`, `ban-b.md`… tên đã giấu |
| 4 | Vòng 1 · Đúng | Mỗi phụ bếp chấm mọi bản trừ bản của mình | `cham/vong-1/` |
| 5 | Gộp | Bếp trưởng lấy bản tốt nhất làm khung, ghép điểm đáng giữ của bản khác, sửa lỗi | `ban-gop-1.md`, `tong-hop.md` |
| 6 | Vòng 2 · Sâu | Mọi phụ bếp chấm bản gộp | `cham/vong-2/` → `ban-gop-2.md` |
| 7 | Vòng 3 · Rõ | Mọi phụ bếp chấm bản gộp | `cham/vong-3/` → `ban-cuoi.md` |
| 8 | Duyệt | Minh | `ket-qua.md`: duyệt hay trả, lời góp ý nguyên văn |

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau vòng 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Ba vòng chấm

Mỗi vòng chỉ soi trọng tâm của vòng đó. Lỗi ngoài trọng tâm ghi ở mức Gợi ý để vòng sau xử lý.

| Vòng | Câu hỏi | Căn cứ chấm | Lỗi Chặn điển hình |
|---|---|---|---|
| **1 · Đúng** | Có làm đúng đề và đủ căn cứ không? | Tiêu chí nghiệm thu trong `de-bai.md`, dữ kiện trong đề | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định, lộ dữ liệu nhạy cảm |
| **2 · Sâu** | Một chuyên gia vận hành và ERP có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` phần B | Trái chuẩn chuyên môn, bỏ sót phần mà ERP nào cũng cần, quyết định không có lý do. Phải nêu phản biện mạnh nhất với bản này |
| **3 · Rõ** | Minh đọc có nắm ngay và dùng được không? | `tieu-chuan/ngon-ngu.md` và `tieu-chuan/ui-ux.md` | Kết luận chìm, thuật ngữ không nhất quán, bảng hay sơ đồ sai hình dạng của ý |

Thứ tự đi từ nội dung ra hình thức. *Vì sửa câu chữ trước khi nội dung đứng vững là sửa hai lần.*

**Khi nào dừng:**
- Sau vòng 3 không còn lỗi Chặn: chuyển Minh duyệt.
- Còn lỗi Chặn: bếp trưởng chạy thêm một vòng đúng trọng tâm của lỗi đó. Vẫn còn thì hỏi Minh theo `quy-trinh/bep-truong.md` phần D.
- Vòng nào không ra lỗi Chặn hay Nên sửa vẫn phải chạy đủ. *Vì vòng sau soi thứ khác.*

## C. Phân vai

| Vai | AI | Lệnh trên máy | Căn cứ |
|---|---|---|---|
| Bếp trưởng | Claude | Claude Code | Mạnh về hệ thống và lập kế hoạch |
| Phụ bếp | Claude | `claude -p` | Phiên riêng, không thấy đề thô và trao đổi của bếp trưởng |
| Phụ bếp | ChatGPT | `codex exec` | Minh nhận xét: câu chữ tiếng Việt tốt, gọn |
| Phụ bếp | Gemini | `gemini -p` | Lời kể là mạnh về hình ảnh, chưa kiểm. Kiểm bằng bảng điểm ở vòng 3 |

Phân vai là giả định ban đầu. Ghi kết quả từng việc vào `quy-trinh/bang-diem-ai.md`, đổi vai theo `quy-trinh/bep-truong.md` phần B.

## D. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài, trong file tri thức hoặc trong `tieu-chuan/`, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** không sửa thì không dùng được. **Nên sửa:** dùng được nhưng yếu hoặc dễ hiểu sai. **Gợi ý:** tốt hơn nếu đổi.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước gộp cần biết lấy gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## E. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo:

```bash
cong-cu/chay-viec.sh lam  viec/2026-12-18-pham-vi-erp        # bước 3, mặc định claude và codex
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 1      # vòng 1, chấm các bản làm
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 2      # vòng 2, chấm ban-gop-1.md
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 3      # vòng 3, chấm ban-gop-2.md
AI="claude codex gemini" cong-cu/chay-viec.sh lam viec/...   # thêm Gemini khi còn lượt
```

Mỗi AI chạy trong một bản sao tạm của repo không có thư mục `viec/`, nên không thấy bản của nhau. Lúc chấm, AI chỉ nhận đề, bản cần chấm, trọng tâm của vòng, tiêu chuẩn và tri thức. Bước gộp do bếp trưởng làm trong Claude Code.

## F. Học từ góp ý của Minh

Góp ý về chất lượng bản cuối sửa vào `tieu-chuan/`. Góp ý về chuyên môn sửa vào `tri-thuc/`. Góp ý về cách ra đề, chia việc, chấm sửa vào file này hoặc `quy-trinh/bep-truong.md`, theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`.

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm vòng 2. Loại đầu tiên: vận hành | B, `tri-thuc/van-hanh.md` |

## Nhật ký

- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.
