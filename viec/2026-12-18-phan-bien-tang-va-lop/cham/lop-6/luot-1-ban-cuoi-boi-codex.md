<!-- Bản được chấm: ban-cuoi · mã 2e47688a-e1459ce8-23838e22 · lớp 6 · lượt 1 · codex -->
# Phiếu chấm: ban-cuoi

**Bản được chấm:** ban-cuoi · mã 2e47688a-e1459ce8-23838e22 · **Lượt:** 1

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 6 Giao diện

## Kết luận

Sửa rồi dùng. Mẫu tổng hợp bị mất hai trường cần điền trên bản hiển thị, khiến bếp trưởng có thể lập hồ sơ thiếu tên file được phép công khai hoặc tên bản làm được dùng để gộp.

**Ảnh đã xem:** dien-thoai-bep-truong-1.jpg · đã mở, dien-thoai-ket-qua-1.jpg · đã mở, dien-thoai-quy-trinh-1.jpg · đã mở, dien-thoai-quy-trinh-2.jpg · đã mở, dien-thoai-quy-trinh-3.jpg · đã mở, dien-thoai-quy-trinh-4.jpg · đã mở, dien-thoai-quy-trinh-5.jpg · đã mở, dien-thoai-tong-hop-1.jpg · đã mở, may-tinh-bep-truong-1.jpg · đã mở, may-tinh-bep-truong-2.jpg · đã mở, may-tinh-ket-qua-1.jpg · đã mở, may-tinh-quy-trinh-1.jpg · đã mở, may-tinh-quy-trinh-2.jpg · đã mở, may-tinh-quy-trinh-3.jpg · đã mở, may-tinh-quy-trinh-4.jpg · đã mở, may-tinh-quy-trinh-5.jpg · đã mở, may-tinh-quy-trinh-6.jpg · đã mở, may-tinh-quy-trinh-7.jpg · đã mở, may-tinh-quy-trinh-8.jpg · đã mở, may-tinh-tong-hop-1.jpg · đã mở

## Lỗi lượt trước

Lượt 1, chưa có phiếu lượt trước.

## Căn cứ đã kiểm và bằng chứng

- `tieu-chuan/ui-ux.md` phần A, B và mục C2 về tài liệu. Áp dụng quy tắc bảng ở C5 và sơ đồ ở C7 cho từng thành phần, có đối chiếu bảng góp ý ở phần D.
- Đã xem 20 ảnh của quy trình, luật bếp trưởng, mẫu tổng hợp và mẫu kết quả trên hai khổ. `anh/nguon.txt` ghi `2e47688a`, khớp phần mã bản. Việc kiểm hiển thị các tài liệu còn lại và thao tác cuộn ngang cần bản xem trực tiếp.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | `mau/tong-hop.md`, dòng “Minh cho công khai” và “Lớp 1 · gộp từ” | Cả hai khổ đều mất trường `<file>` và `<ban-a>`, chỉ còn hai dấu `·` liền nhau. Bếp trưởng điền theo mẫu hiển thị có thể bỏ tên file hoặc tên bản làm, khiến người đối chiếu thiếu thông tin để xác định đúng đối tượng theo hồ sơ. | B2 và B4. Hai trường có trong Markdown nguồn nhưng biến mất ở `dien-thoai-tong-hop-1.jpg` và `may-tinh-tong-hop-1.jpg`. | Cho các trường giữ chỗ hiển thị nguyên văn bằng cách thoát dấu ngoặc nhọn trong mẫu. Mở lại cả hai khổ và thử điền trọn hai dòng theo mẫu. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, bảng phần A và B trên điện thoại | Cột “Đầu ra” ở phần A bị cắt bên phải. Ở phần B, cột “Phụ bếp chấm mặc định” chỉ hiện một phần và cột “Lỗi Chặn điển hình” nằm ngoài vùng nhìn thấy. Người tra theo lớp khó đọc cùng lúc tên lớp và hãng được giao. | A4 về đổi khổ, B2–B3 và C5. Thấy ở `dien-thoai-quy-trinh-1.jpg` và `dien-thoai-quy-trinh-2.jpg`. | Cho cuộn ngang trong vùng bảng, có dấu hiệu còn cột bên phải và giữ cột “Tầng” hoặc “Lớp” khi cuộn. Thử tra hãng mặc định của lớp 6 trên khổ điện thoại. |
| Nên sửa | `quy-trinh/ra-de-va-cham-cheo.md`, khối lệnh phần F trên điện thoại | Mép phải ảnh cắt phần cuối của các dòng lệnh dài, gồm ví dụ `BAN=ban-gop-4` và `AI_LOP_6`. Người tra để gõ lại lệnh không thấy đủ đối số trong khung đang đọc. | B2–B4. So `dien-thoai-quy-trinh-3.jpg` với các dòng đầy đủ trong `may-tinh-quy-trinh-6.jpg`. | Cho khối lệnh xuống dòng khi hiển thị trên khổ hẹp và giữ nguyên nội dung khi sao chép. Kiểm lại hai dòng ví dụ trên điện thoại. |

## Điểm đáng giữ

Sơ đồ năm tầng dùng một hướng đọc từ trên xuống. Tên tầng và các lớp đi cùng từng bước, giúp Minh thấy chỗ chấm và chỗ duyệt trong cùng một luồng. Mẫu kết quả đặt ngày duyệt, kết luận và mã bản ngay dưới tiêu đề để tiện đối chiếu.