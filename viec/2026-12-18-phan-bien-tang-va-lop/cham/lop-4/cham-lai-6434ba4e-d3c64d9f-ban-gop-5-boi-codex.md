<!-- Bản được chấm: ban-gop-5 · mã 6434ba4e-d3c64d9f · lớp 4 · lượt lai · codex -->
# Phiếu chấm: ban-gop-5

**Bản được chấm:** ban-gop-5 · mã 6434ba4e-d3c64d9f · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 4 Nhất quán

## Kết luận

**Sửa rồi dùng.** Bước chuẩn bị bắt buộc cho lần chạy thử vượt phạm vi làm việc của `AGENTS.md`, và hồ sơ còn mở cần phân biệt rõ lỗi đã sửa với xác nhận còn thiếu.

## Lỗi lượt trước

Bộ chấm thiếu phiếu lớp 4 lượt trước và phần xử lý tương ứng trong `tong-hop.md`. Nhật ký 5.19–5.25 ghi các thay đổi nhưng chưa đủ để xác nhận trạng thái từng lỗi cũ.

## Căn cứ đã kiểm và bằng chứng

- Đã mở `tieu-chuan/nhat-quan.md` và đủ ba tài liệu gốc ở mục 8 của đề: `AGENTS.md`, `tieu-chuan/ui-ux.md`, `tieu-chuan/ngon-ngu.md`. Bốn mã nguồn đều khớp mã ghi trong đề.
- Đã đối chiếu quyết định ngày 19/12/2026 ở mục 4 và 7 của đề với C3, C5, C6 và hai mẫu tổng hợp, kết quả. C3 giữ đủ ba lượt, ít nhất một hãng chấm “Dùng được” và xác nhận của hãng nêu Chặn. C5 giữ trần năm lượt và ghi điều còn mở để Minh thấy.
- Đã đối chiếu phạm vi bản thử ở mục 1 của đề với phần mở đầu và phần H. Cả hai chỗ đều giới hạn lần duyệt này ở đúng một tài liệu vận hành kế tiếp. Chưa xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` phần F, chuẩn bị trước lần gọi AI đầu tiên | Khi chuẩn bị chạy việc thử trên máy lần đầu, bếp trưởng phải kiểm các thư mục tài khoản đọc được, xem cấu hình CLI và gọi thử từ thư mục tạm ngoài repo. Làm đủ bước có thể vượt phạm vi Minh đã cho. Giữ đúng phạm vi thì chưa hoàn thành bước bắt buộc để bắt đầu gọi AI. | `AGENTS.md` mục 5 chỉ cho đọc hoặc sửa ngoài repo khi Minh yêu cầu đích danh. `tieu-chuan/nhat-quan.md` A2 yêu cầu ghi rõ đề xuất thay đổi quyết định đã chốt. | Giao Minh hoặc người quản lý máy kiểm và xác nhận môi trường trước khi bếp trưởng gọi AI. Nếu cần AI kiểm ngoài repo, ghi rõ đường dẫn và thao tác cần Minh cho phép đích danh trước khi chạy. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` C5, C6 và dòng cuối `mau/tong-hop.md` | Hướng dẫn đổi `còn mở` thành `đã hết` khi phiếu sau cho thấy lỗi đã hết có thể bị áp vào dòng xác nhận còn thiếu. Khi hãng thay thế thấy lỗi An toàn đã sửa, bếp trưởng có thể đóng nhầm dòng này và hồ sơ trình Minh mất dấu điều kiện còn thiếu. | C3 giao việc xác nhận cho hãng đã nêu Chặn. C5 ghi mỗi điều thiếu một dòng. C6 yêu cầu giữ điểm dừng giao dùng khi hãng nêu lỗi An toàn chưa xác nhận. | Ghi riêng dòng lỗi và dòng xác nhận. Chỉ đổi dòng xác nhận thành `đã hết` khi phiếu của hãng đã nêu lỗi xác nhận trên đúng bản cần dùng. |
| Nên sửa | `AGENTS.md` mục 6 và `quy-trinh/ra-de-va-cham-cheo.md` phần A | Bản đồ repo gọi cả tám lớp là “chấm mù”, trong khi danh tính bản làm được mở sau lớp 1. Người chỉ đọc `AGENTS.md` sẽ hiểu phạm vi giấu danh tính kéo dài đến hết lớp 7. | `tieu-chuan/nhat-quan.md` A1, A3 và quy định về danh tính ở cuối phần A. | Ghi “tám lớp chấm” ở bản đồ repo và nêu rõ danh tính bản làm được giấu đến khi lớp 1 kết thúc. |

## Điểm đáng giữ

Phần mở đầu và phần H cùng giữ giới hạn Minh duyệt đúng một việc thử kế tiếp. Mục A của quy trình và `AGENTS.md` mục 4 cùng yêu cầu Minh duyệt đúng bản nội bộ sẽ đăng trước khi commit.