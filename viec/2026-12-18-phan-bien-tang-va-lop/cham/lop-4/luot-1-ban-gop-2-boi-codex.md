<!-- Bản được chấm: ban-gop-2 · mã 3deb31b2-6f63e556 · lớp 4 · lượt 1 · codex -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 3deb31b2-6f63e556 · **Lượt:** 1

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 4 Nhất quán

## Kết luận

**Sửa rồi dùng.** Cần thống nhất cách xử lý khi lớp hết lượt và giữ điều kiện bàn giao của tiêu chuẩn UI/UX đã duyệt.

## Lỗi lượt trước

Lượt 1.

## Căn cứ đã kiểm và bằng chứng

- Đã mở `tieu-chuan/nhat-quan.md` và cả ba tài liệu gốc ở mục 8 của đề gồm `AGENTS.md`, `tieu-chuan/ui-ux.md` và `tieu-chuan/ngon-ngu.md`. Đối chiếu tên gọi, quyết định ngày 19/12/2026, phạm vi bản thử và các phần bàn giao giữa quy trình, luật bếp trưởng và mẫu.
- Phần H giữ đúng phạm vi bản thử ở mục 1 của đề. Minh cho chạy từng việc, việc kế tiếp là tài liệu vận hành và chỉ trình quyết định áp dụng rộng khi đủ bốn điều có bằng chứng. Phần mềm ERP có mốc thử riêng.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `quy-trinh/bep-truong.md` phần C, đoạn đóng lớp và `quy-trinh/ra-de-va-cham-cheo.md` C5 | Luật bếp trưởng dặn chạy thêm một lượt nếu muốn sửa sau lượt 5. Khi lớp 4 còn Chặn ở lượt 5 và bếp trưởng sửa được lỗi, làm theo chỉ dẫn này sẽ yêu cầu lượt 6, vượt trần Minh chốt. | Đề mục 4 và 7, quyết định tối đa 5 lượt mỗi lớp. C5 quy định ghi điều còn mở và đóng trên bản vừa chấm, sau đó dùng `BAN=` nếu bản đổi. | Thay chỉ dẫn chạy thêm lượt bằng trình tự C5. Ghi rõ lượt xác nhận chuyển tiếp của lớp 0–2 trong việc này là trường hợp riêng theo mục 7 của đề. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C1, C5, C8 và `mau/tong-hop.md`, đoạn mở lại lớp | C1 và mẫu bảo chạy thêm một lượt khi kết quả cũ bị bác dù bản giữ nguyên. C5 cấm vượt 5 lượt và chỉ mô tả chấm lại bằng `BAN=` khi bản đổi. Nếu bếp trưởng phát hiện sau lượt 5 rằng một phiếu đã dựa vào bằng chứng sai, dòng mở lại sẽ chặn lớp sau và `kiem`, trong khi hướng dẫn hiện tại chưa có đường xử lý cho bản giữ nguyên. | Đề mục 4 và 7 yêu cầu giữ trần 5 lượt. `tieu-chuan/nhat-quan.md` A2 và A4 yêu cầu khớp quyết định đã chốt và điều kiện bàn giao. | Thống nhất ở C1, C5, C8 và mẫu cách xử lý khi bác kết quả ở đúng mã đã hết lượt. Giữ trần 5 lượt và ghi rõ điều kiện chấm lại, ghi còn mở hoặc dừng trình cho trường hợp này. |
| Chặn | `quy-trinh/ra-de-va-cham-cheo.md` C5, C6 và `mau/ket-qua.md`, phần điều còn mở | Quy trình cho trình lỗi Giao diện còn mở sau lượt 5 nhưng thiếu điểm dừng trước khi giao để dùng. Nếu bản tài liệu vẫn vỡ bảng ở khổ điện thoại sau lượt 5, hồ sơ có thể qua `kiem` và được Minh duyệt với lỗi đã ghi, dù tiêu chuẩn UI/UX yêu cầu sửa lỗi nghiêm trọng trước khi giao. | Đề mục 6 giữ nguyên tiêu chuẩn đã duyệt. `AGENTS.md` mục 1 và `tieu-chuan/ui-ux.md` phần B yêu cầu kiểm bản thật và sửa hết lỗi nghiêm trọng đã biết. | Ghi rõ điều kiện trình Minh xem lỗi còn mở và điều kiện giao bản để sử dụng. Giữ trần chấm và yêu cầu sửa, kiểm lại lỗi giao diện nghiêm trọng trước khi giao để dùng. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần B và H, `quy-trinh/bep-truong.md` phần C, `mau/tong-hop.md` | Phần B mô tả hai dòng nguồn kể cả khi gộp nhiều bản. Mẫu yêu cầu một dòng `gộp từ` cho mỗi bản được lấy ý, luật bếp trưởng còn yêu cầu ghi nội dung đã ghép, còn phần H chỉ nêu cách đối chiếu bản lấy làm khung. Bếp trưởng có thể điền theo phần B và bỏ mất nguồn của phần ghép. | `tieu-chuan/nhat-quan.md` A4. Đề mục 7 yêu cầu ghi nguồn của bản gộp đầu tiên để người đối chiếu lần lại được. | Dùng cùng cách ghi ở cả bốn chỗ. Mỗi bản được dùng có một dòng ghi tên và mã, kèm phần lấy từ bản đó. Ghi một dòng mã bản gộp đầu tiên và đối chiếu các nguồn đã ghi. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` phần F, ví dụ chạy lệnh | Ví dụ đi từ lớp 2 thẳng tới `lap-cuoi` rồi chấm lớp 6. Lớp 4 và 5 luôn bắt buộc, còn lớp 3 phải có kết quả hoặc được miễn đúng cách. Người làm theo ví dụ sẽ bị chặn khi mở lớp 6. | Đề mục 7, quy trình phần A, B và C3. | Bổ sung các bước lớp 3–5 và ghi rõ chỉ chuyển tầng sau khi các lớp trước đã có kết quả hợp lệ. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md` sơ đồ đầu file và bảng phần B | Lớp 0 mang tên “Phản biện đề” trên sơ đồ và “Đề” trong bảng. Mẫu phiếu và luật ra đề dùng tên “Đề”. | `AGENTS.md` mục 3, đề mục 6 và `tieu-chuan/nhat-quan.md` A1. | Dùng “Lớp 0 · Đề” trên sơ đồ và giữ “phản biện đề” để mô tả việc lớp này làm. |

## Điểm đáng giữ

- Giữ giới hạn ở phần H và dấu vết “chấm bù” trong hồ sơ. Hai chỗ giúp Minh phân biệt bằng chứng của lần thiết kế này với bằng chứng cần có từ việc vận hành thật.
- Giữ quy tắc gắn mã bản vào phiếu, ảnh và kết quả duyệt. `mau/ket-qua.md` khớp với C6 về việc trình lại đúng mã khi sửa sau duyệt.