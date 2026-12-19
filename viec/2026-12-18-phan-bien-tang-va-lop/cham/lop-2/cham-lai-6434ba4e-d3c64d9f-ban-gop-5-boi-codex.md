<!-- Bản được chấm: ban-gop-5 · mã 6434ba4e-d3c64d9f · lớp 2 · lượt lai · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 6434ba4e-d3c64d9f · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 2 Logic

## Kết luận

Sửa rồi dùng. Cần thống nhất cách xử lý bản làm khi đề đổi giữa chừng và cách xác nhận lỗi Chặn phát hiện khi chấm lại.

## Lỗi lượt trước

Hồ sơ chấm lần này thiếu phiếu Logic trước và phần xử lý tương ứng trong `tong-hop.md`. Chưa xác nhận được lỗi nào đã đóng, chưa đóng hoặc đóng sai.

## Căn cứ đã kiểm và bằng chứng

- Dùng tám câu kiểm ở `tieu-chuan/logic.md` phần A và mức lỗi ở phần B. Đối chiếu với mục 4 và 7 của đề, các luật C1–C8, hướng dẫn chạy ở phần F và mẫu `tong-hop.md`.
- Lần theo ba tình huống trên bản gộp: Minh đổi tiêu chí sau khi phụ bếp đã làm, lớp đã đóng phát hiện lỗi Chặn khi chấm lại, và lớp 6 cần thêm lượt sau khi lớp 7 đã đủ điều kiện đóng.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C1, C2, C7 và F | Minh đổi một tiêu chí nghiệm thu sau bước `lam`. C7 dẫn sang C2 để chấm lại bản hiện có sau khi đóng lại lớp 0, còn F quy định từ chối bản làm theo đề cũ và từ chối làm lại khi còn bản gộp hoặc phiếu lớp 1 cũ. Bếp trưởng đi theo hướng dẫn vẫn thiếu đường tiếp tục mà giữ được hồ sơ của lần trước. | `tieu-chuan/logic.md` A2, A8. C1 còn đưa căn cứ chấm vào mã đề, nên đổi căn cứ cũng có thể làm phát sinh cùng vướng mắc. | Quy định trường hợp được xét lại bản hiện có và trường hợp phải chạy `lam` lại. Với nhánh làm lại, chỉ rõ cách lưu hồ sơ cũ, mở lần làm mới và lập lại nguồn bản gộp. Đồng bộ C2, C7 và F theo hai nhánh đó. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md`, C3, C5, C6 và `mau/tong-hop.md`, dòng `đã hết` | Một hãng nêu lỗi Chặn mới khi chấm lại lớp 5 bằng `BAN=`. Sau khi sửa, hãng khác chấm hết Chặn. C5 và mẫu cho phép dùng phiếu sau để chuyển lỗi sang `đã hết`, nhưng chỉ nói phải khôi phục xác nhận cũ đã mất căn cứ. Lỗi mới chưa từng có xác nhận cũ. Nếu hồ sơ bỏ mất trạng thái chờ hãng nêu lỗi, Minh có thể duyệt giao dùng khi điều kiện C6 còn thiếu. | `tieu-chuan/logic.md` A1, A2. C3 yêu cầu hãng nêu Chặn xác nhận từng lỗi. C6 giữ điểm dừng giao dùng đối với lỗi An toàn chưa được hãng nêu xác nhận. | Áp yêu cầu xác nhận của hãng nêu lỗi cho mọi Chặn, kể cả lỗi mới ở lần chấm lại bằng `BAN=`. Khi đã sửa mà hãng đó chưa xác nhận trên đúng bản, giữ dòng còn mở và để `kiem` in trạng thái đó. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, C3 và F | C3 yêu cầu mọi lớp trước có kết quả khi mở lượt 1, còn F mở lớp 6 và 7 cùng lượt. Quy tắc hiện tại để bếp trưởng tự suy ra lớp 7 có phải chờ lớp 6 hay không và phải làm gì với phiếu lớp 7 nếu lượt sau của lớp 6 làm đổi bản. | `tieu-chuan/logic.md` A7, A8. Phần mở đầu xác định hai lớp chạy song song, C2 yêu cầu cả hai có kết quả còn giá trị trên bản cuối. | Ghi rõ hai lớp cùng nhận bản đã qua lớp 5, không phụ thuộc nhau khi mở lớp. Khi một lớp làm đổi bản, áp C2 cho lớp kia trước `kiem`. |

## Điểm đáng giữ

- Mã bản, mã đề và bản chụp nguồn cho phép truy phiếu về đúng đầu vào. C1 còn có đường mở lại khi bằng chứng bị bác dù mã giữ nguyên.
- Phần H dùng sổ chạy và nguồn của bản gộp đầu tiên để phân biệt việc chạy đúng thứ tự với việc chấm bù. Lời Minh xác nhận đã dùng tài liệu bổ sung bằng chứng cho quyết định kết thúc bản thử.