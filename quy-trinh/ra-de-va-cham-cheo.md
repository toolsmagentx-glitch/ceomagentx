# Quy trình ra đề và chấm chéo · MagentX

**Phiên bản 1.0 · Cập nhật gần nhất: 18/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Một việc đi qua nhiều AI của nhiều hãng: Claude ra đề, các AI làm độc lập, chấm chéo khi không biết bản nào của ai, Claude gộp và sửa, Minh chỉ duyệt bản cuối. *Vì nhiều phiên bản của cùng một model kiểm nhau vẫn chung một lối nghĩ, còn model của hãng khác dễ thấy chỗ model kia bỏ sót.*

```mermaid
flowchart LR
  A[Minh gửi đề thô] --> B[Claude ra đề]
  B --> C{Đề có giả định<br/>chỉ Minh xác nhận được?}
  C -- Có --> D[Minh duyệt đề]
  C -- Không --> E
  D --> E[Các AI làm độc lập]
  E --> F[Chấm mù chéo]
  F --> G[Claude gộp và sửa]
  G --> H{Còn lỗi mức Chặn?}
  H -- Có, chưa quá 2 vòng --> F
  H -- Không --> I[Minh duyệt bản cuối]
  I -- Góp ý --> J[Ghi vào tiêu chuẩn và bảng điểm]
```

## A. Sáu bước

Mỗi việc có một thư mục `viec/<ngày>-<tên-việc>/`, ví dụ `viec/2026-12-18-pham-vi-erp/`.

| # | Bước | Ai làm | Đầu ra |
|---|---|---|---|
| 1 | Gửi đề thô | Minh | `de-tho.md`: nguyên văn lời Minh, không sửa |
| 2 | Ra đề | Claude điều phối | `de-bai.md` theo `mau/de-bai.md` |
| 3 | Làm độc lập | Các AI làm, cùng một đề, không thấy bản của nhau | `ban-lam/ban-a.md`, `ban-b.md`… tên đã giấu |
| 4 | Chấm mù chéo | Mỗi AI chấm mọi bản trừ bản của mình | `cham/ban-a-boi-<ai>.md` theo `mau/phieu-cham.md` |
| 5 | Gộp và sửa | Claude điều phối | `ban-cuoi.md` và `tong-hop.md`: lấy gì từ bản nào, sửa lỗi nào, bỏ lỗi nào và vì sao |
| 6 | Duyệt | Minh | `ket-qua.md`: duyệt hay trả, lời góp ý nguyên văn |

**Khi nào Minh duyệt đề ở bước 2:** chỉ khi đề dựa trên giả định mà chỉ Minh xác nhận được (mục tiêu kinh doanh, con số nội bộ, ưu tiên), hoặc việc đó quyết định kiến trúc ERP. Còn lại Claude tự chốt đề để Minh chỉ nhìn một lần ở cuối.

**Danh tính bản làm** nằm trong `danh-tinh.txt`, chỉ mở ra sau khi chấm xong. *Vì AI chấm biết bản của hãng nào sẽ chấm theo định kiến.*

## B. Phân vai

| AI | Lệnh trên máy | Vai mặc định | Căn cứ |
|---|---|---|---|
| Claude điều phối | Claude Code | Ra đề, gộp, sửa. Không chấm bản cuối của chính mình | Mạnh về hệ thống và lập kế hoạch |
| Claude làm | `claude -p` | Làm, chấm | Phiên riêng, không thấy đề thô và trao đổi của điều phối |
| ChatGPT | `codex exec` | Làm, chấm | Minh nhận xét: câu chữ tiếng Việt tốt, gọn |
| Gemini | `gemini -p` | Làm, chấm. Thêm vai chấm hình ảnh khi việc có giao diện | Lời kể, chưa kiểm. Kiểm bằng bảng điểm |

Phân vai là giả định ban đầu. Sau mỗi việc, ghi kết quả vào `quy-trinh/bang-diem-ai.md`. Đủ 5 việc cùng loại thì xem lại vai theo bảng điểm, không theo lời kể.

## C. Luật chấm

Mỗi phiếu chấm theo `mau/phieu-cham.md`:

- Chỉ ra lỗi kèm **vị trí, căn cứ, cách sửa**. Căn cứ là một dòng trong đề bài hoặc trong `tieu-chuan/`, hoặc một sự thật kiểm được.
- Xếp lỗi theo ba mức. **Chặn:** sai sự thật, sai đề, thiếu đầu ra bắt buộc, vi phạm bảo mật. **Nên sửa:** đúng nhưng yếu, dễ hiểu sai, lệch tiêu chuẩn. **Gợi ý:** tốt hơn nếu đổi, không đổi cũng được.
- Nêu điểm đáng giữ của bản này, nếu có. *Vì bước gộp cần biết lấy gì, không chỉ biết bỏ gì.*
- Kết luận một trong ba: **Dùng được**, **Sửa rồi dùng**, **Làm lại**.
- Không chấm điểm số cảm tính. Không bịa lỗi cho đủ số. Không có lỗi Chặn thì ghi "Không có".

## D. Khi nào dừng

- Bản gộp không còn lỗi Chặn: chuyển Minh duyệt.
- Sau 2 vòng chấm lại vẫn còn lỗi Chặn: dừng, ghi rõ lỗi nào các AI không thống nhất, chuyển Minh quyết.
- Hai AI chấm trái nhau về một điểm: Claude điều phối chọn theo căn cứ, ghi lý do trong `tong-hop.md`. Không chọn theo số đông.

## E. Chạy bằng lệnh

Trên máy có Claude Code, Codex CLI và Gemini CLI, đứng ở thư mục repo:

```bash
cong-cu/chay-viec.sh lam  viec/2026-12-18-pham-vi-erp           # bước 3, mặc định claude và codex
cong-cu/chay-viec.sh cham viec/2026-12-18-pham-vi-erp           # bước 4
AI="claude codex gemini" cong-cu/chay-viec.sh lam viec/...      # thêm Gemini khi còn lượt
```

Mỗi AI chạy trong một bản sao tạm của repo, không có thư mục `viec/`, nên không thấy bản của nhau. Lúc chấm, AI chỉ nhận đề, bản cần chấm và các file tiêu chuẩn.

## F. Học từ góp ý của Minh

Góp ý về chất lượng bản cuối sửa vào `tieu-chuan/`. Góp ý về cách ra đề, phân vai hay chấm sửa vào file này, theo đúng 5 bước ở phần D của `tieu-chuan/ngon-ngu.md`.

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|

## Nhật ký

- 18/12/2026 · 1.0 · Bản đầu: sáu bước, phân vai giả định, luật chấm ba mức, điều kiện dừng, lệnh `cong-cu/chay-viec.sh`.
