# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 3.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua nhiều AI của nhiều hãng. Bếp trưởng (Claude) ra đề, các phụ bếp làm độc lập, rồi bài đi qua **năm lớp chấm, mỗi lớp soi riêng một thứ**, bếp trưởng sửa xong lớp trước mới sang lớp sau. Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, và một lần chấm soi mọi thứ cùng lúc thì soi thứ gì cũng nông.*

Vai bếp trưởng có luật riêng: `quy-trinh/bep-truong.md`.

```mermaid
flowchart LR
  A[Minh gửi đề thô] --> B[Bếp trưởng ra đề]
  B --> C[Phụ bếp làm độc lập]
  subgraph ND[Nội dung]
    L1[1 · Đúng đề] --> L2[2 · Logic] --> L3[3 · Chuyên môn]
  end
  subgraph HT[Hình thức]
    L4[4 · Giao diện] --> L5[5 · Văn phong]
  end
  C --> L1
  L3 --> L4
  L5 --> K{Còn lỗi Chặn?}
  K -- Không --> M[Minh duyệt]
  K -- Có --> Q[Chấm lại lớp đó, rồi hỏi Minh]
  M -- Góp ý --> H[Ghi vào tiêu chuẩn, tri thức, bảng điểm]
```

Sau mỗi lớp, bếp trưởng sửa bản rồi mới chuyển lớp sau.

## A. Các bước

Mỗi việc có một thư mục `viec/<ngày>-<tên-việc>/`, ví dụ `viec/2026-12-18-pham-vi-erp/`.

| # | Bước | Ai làm | Đầu ra |
|---|---|---|---|
| 1 | Gửi đề thô | Minh | `de-tho.md`: nguyên văn lời Minh |
| 2 | Ra đề | Bếp trưởng, theo `quy-trinh/bep-truong.md` phần A | `de-bai.md` theo `mau/de-bai.md` |
| 3 | Làm độc lập | Phụ bếp, cùng một đề, không thấy bản của nhau | `ban-lam/ban-a.md`, `ban-b.md`… tên đã giấu |
| 4 | Chấm lớp 1 đến 5 | Phụ bếp được giao cho từng lớp, xem phần B | `cham/lop-<số>/` |
| 5 | Sửa sau mỗi lớp | Bếp trưởng, theo `quy-trinh/bep-truong.md` phần C | `ban-gop-1.md` … `ban-gop-4.md`, sau lớp 5 là `ban-cuoi.md`; `tong-hop.md` |
| 6 | Duyệt | Minh | `ket-qua.md`: duyệt hay trả, lời góp ý nguyên văn |

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở sau lớp 1. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Năm lớp chấm

Mỗi lớp chỉ soi thứ của lớp đó, có căn cứ riêng và phiếu chấm riêng. Lỗi ngoài lớp ghi ở mức Gợi ý để lớp sau xử lý. Lớp nào cũng phải chạy, kể cả việc nhỏ.

| Lớp | Câu hỏi | Căn cứ chấm | Phụ bếp chấm mặc định | Lỗi Chặn điển hình |
|---|---|---|---|---|
| **1 · Đúng đề** | Có làm đúng đề và đủ đầu ra không? | Tiêu chí nghiệm thu trong `de-bai.md`, dữ kiện trong đề | Mọi phụ bếp, chấm chéo các bản làm | Sai đề, thiếu đầu ra, bịa số liệu, giả định không ghi là giả định, lộ dữ liệu nhạy cảm |
| **2 · Logic** | Lập luận có đứng vững trước người phản biện giỏi nhất không? | `tieu-chuan/logic.md` | Claude và ChatGPT. Luôn ít nhất hai hãng | Kết luận không có căn cứ, tự mâu thuẫn, thứ tự sai phụ thuộc, phản biện mạnh nhất đánh đổ kết luận |
| **3 · Chuyên môn** | Chuyên gia vận hành và ERP có chấp nhận không? | File tri thức của loại việc, ví dụ `tri-thuc/van-hanh.md` | ChatGPT | Trái chuẩn nghề, bỏ sót phần ERP nào cũng cần |
| **4 · Giao diện** | Bố cục, bảng, sơ đồ có cho thấy đúng điều quan trọng không? | `tieu-chuan/ui-ux.md`, ảnh chụp bản hiển thị thật nếu có | Gemini. Khi Gemini hết lượt: Claude | Kết luận chìm, sai hình thức (văn xuôi cho thứ cần so, bảng cho thứ có bước), lỗi hiển thị |
| **5 · Văn phong** | Minh đọc có nắm ngay, câu chữ có đúng giọng không? | `tieu-chuan/ngon-ngu.md` | ChatGPT | Sai nghĩa, tên gọi không nhất quán, câu mơ hồ ở chỗ cần quyết định |

**Thứ tự đi từ nội dung ra hình thức.** *Vì sửa câu chữ, bố cục trước khi nội dung đứng vững là sửa hai lần.*

**Phụ bếp chấm mặc định** là giả định ban đầu, lấy từ nhận xét của Minh. Mỗi lớp giao cho phụ bếp hợp nhất thay vì mọi phụ bếp chấm mọi lớp, để chi phí không nhân năm. Đổi theo `quy-trinh/bang-diem-ai.md`. Lớp nào cũng phải có ít nhất một hãng khác Claude, vì bếp trưởng là Claude.

**Khi nào dừng:**
- Sau lớp 5 không còn lỗi Chặn: chuyển Minh duyệt.
- Còn lỗi Chặn: bếp trưởng sửa rồi chấm lại đúng lớp đó một lần. Vẫn còn thì hỏi Minh theo `quy-trinh/bep-truong.md` phần D.

## C. Phân vai

| Vai | AI | Lệnh trên máy |
|---|---|---|
| Bếp trưởng | Claude | Claude Code |
| Phụ bếp | Claude | `claude -p`, phiên riêng, không thấy đề thô và trao đổi của bếp trưởng |
| Phụ bếp | ChatGPT | `codex exec` |
| Phụ bếp | Gemini | `gemini -p` |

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
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 1      # lớp 1, chấm chéo các bản làm
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp 2      # lớp 2, chấm ban-gop-1.md
...                                                          # lớp 3 đến 5 tương tự
AI="claude" cong-cu/chay-viec.sh cham viec/... 4             # đổi phụ bếp chấm một lớp
```

Mỗi AI chạy trong một bản sao tạm của repo không có thư mục `viec/`, nên không thấy bản của nhau. Lúc chấm, AI chỉ nhận đề, bản cần chấm, dòng của lớp đó trong phần B, tiêu chuẩn, tri thức, và ảnh trong `viec/<việc>/anh/` nếu có. Bước gộp do bếp trưởng làm trong Claude Code.

## F. Học từ góp ý của Minh

Góp ý về logic, giao diện, văn phong sửa vào file tiêu chuẩn tương ứng trong `tieu-chuan/`. Góp ý về chuyên môn sửa vào `tri-thuc/`. Góp ý về cách ra đề, chia việc, chấm sửa vào file này hoặc `quy-trinh/bep-truong.md`, theo 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`.

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “với 2 tầng của bạn chưa đủ thông minh, nó chưa đủ sắc nét. phải làm xong feedback rồi làm tiếp ít nhất phải 3 vòng” | Ba vòng chấm bắt buộc, mỗi vòng một trọng tâm: Đúng, Sâu, Rõ. Bếp trưởng sửa sau mỗi vòng | B (thay bằng năm lớp ở bản 3.0) |
| 18/12/2026 | “tập trung làm 1 loại việc tốt nhất … phần vận hành” | Mỗi loại việc có file tri thức nghề làm căn cứ chấm chuyên môn. Loại đầu tiên: vận hành | B lớp 3, `tri-thuc/van-hanh.md` |
| 18/12/2026 | “về tầng tôi luôn luôn muốn về logic thông minh … phải check giao diện và văn phong ngôn ngữ bên trong ( luôn phải có vòng này và làm kĩ luôn ) … phải soi và check những gì phải riêng biệt và chia nhiều lớp” | Mỗi thứ cần soi là một lớp riêng, có căn cứ riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Logic, Giao diện, Văn phong luôn có. Logic có tiêu chuẩn riêng `tieu-chuan/logic.md` | B |

## Nhật ký

- 18/12/2026 · 3.0 · Thay ba vòng (Đúng, Sâu, Rõ) bằng năm lớp riêng: Đúng đề, Logic, Chuyên môn, Giao diện, Văn phong. Mỗi lớp một căn cứ, một phụ bếp chấm mặc định. Thêm `tieu-chuan/logic.md`. Lớp Giao diện nhận ảnh chụp bản hiển thị.
- 18/12/2026 · 2.0 · Thay một vòng chấm lặp tối đa 2 lần bằng ba vòng bắt buộc có trọng tâm riêng. Tách vai bếp trưởng ra `quy-trinh/bep-truong.md`. Thêm tầng tri thức nghề `tri-thuc/`. Gọi Claude điều phối là bếp trưởng, các AI làm là phụ bếp.
- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.
