<!-- Bản được chấm: de-bai · mã c793e184-23e1df5b · lớp 0 · lượt 1 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã c793e184 · **Lượt:** 1

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề đúng hướng thiết kế quy trình cho việc vận hành, nhưng còn bỏ ngỏ phạm vi tài khoản tác vụ và có thể đạt nghiệm thu khi quy trình chưa chạy trọn hoặc vẫn cho trình bản còn lỗi Chặn.

## Lỗi lượt trước

Không có. Đây là lượt 1.

## Căn cứ đã kiểm và bằng chứng

- **Lời gốc của Minh kèm bản chấm.** Minh đặt luật bếp trưởng trước, hệ thống tài khoản tác vụ cho CLI sau. Minh chọn vận hành làm hướng tập trung, nêu ERP là khả năng, yêu cầu soi riêng logic, giao diện và văn phong, đồng thời muốn chấm rồi sửa qua ít nhất ba vòng.
- **`quy-trinh/ra-de.md`, phần A và năm câu ở phần B.** Phụ bếp có thể nói lại mục tiêu chung từ mục 1. Tuy nhiên, mục 2 chưa xác định phải làm gì với tài khoản tác vụ, mục 5 chưa giải thích hết các quyết định thêm vào, và mục 7 có thể đạt dù mục tiêu chạy trọn quy trình ở mục 1 chưa được kiểm chứng.
- **`mau/de-bai.md`, mục 2, 4, 5 và 7.** Đề đã nêu đầu ra, người dùng và giới hạn. Phần còn thiếu là ranh giới phần việc về tài khoản, căn cứ cho các lựa chọn thay đổi phạm vi và bằng chứng đạt của ca chạy thật.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 2, 4, 5 và 7 | Phụ bếp phải tự đoán hệ thống tài khoản tác vụ thuộc việc này hay việc sau. Danh sách CLI đang có chỉ cho biết công cụ hiện diện. | Minh nói “tiếp theo là có hệ thống các tài khoản tác vụ phía dưới để CLI tốt”. `quy-trinh/ra-de.md` A.3–5 và B.2, B.4 yêu cầu làm rõ điều ảnh hưởng đến đầu ra và ghi lý do khi tách việc. | Ghi rõ việc này phải bàn giao phần nào về tài khoản tác vụ và phần nào để sau. Nếu làm trong việc này, nêu vai trò, tài khoản hoặc CLI đã có quyền sử dụng và cách kiểm phân vai. Nếu tách, ghi lý do, việc kế tiếp và đầu ra bàn giao sang việc đó. |
| Chặn | Mục 1, 4 và 7 | Tiêu chí chạy thử có thể đạt bằng một lần gọi thật mỗi CLI, dù chưa có ca đi từ lời thô đến bản trình duyệt. Mục 1 lại dùng việc ERP để xác định thành công, trong khi mục 4 nói phạm vi ERP chờ duyệt riêng. | Minh nêu ERP là việc “có thể” làm. `quy-trinh/ra-de.md` B.3 và B.5 yêu cầu tiêu chí nối với mục tiêu và chặn trường hợp đạt hết mà đầu ra vẫn vô dụng. | Chọn một ca vận hành nhỏ có lời thô và đầu ra rõ, dùng ca đó để nghiệm thu quy trình. Yêu cầu bằng chứng chạy bằng hai CLI từ ra đề qua chấm, sửa và kiểm lại đến khi đủ điều kiện trình. Ghi cách đối chiếu lỗi đã cài, lớp phải bắt và lỗi còn sót trước khi Minh duyệt. |
| Chặn | Mục 7, tiêu chí chặn trình bản cuối | Tiêu chí chỉ kiểm lớp có kết quả cho đúng bản. Một phiếu đúng mã vẫn có thể báo lỗi Chặn, và một lớp có thể có phiếu trước khi đủ ba lượt. Cả hai trường hợp đều có thể qua tiêu chí chặn trình như đang viết. | Mục 7 yêu cầu ba lượt, có sửa và kiểm lại lỗi cũ. `quy-trinh/ra-de.md` B.5 yêu cầu thử tìm trường hợp đạt tiêu chí mà đầu ra vẫn vô dụng. | Yêu cầu lệnh chặn trình nếu có lớp chưa đủ lượt, phiếu cuối sai mã bản hoặc còn lỗi Chặn. Nêu ca thử cho từng điều kiện và một ca đủ điều kiện được trình. |
| Nên sửa | Mục 4, 5 và 7 | Đề ghi lý do chọn ba lượt mỗi lớp nhưng chưa ghi rõ năm tầng, tám lớp và việc dùng hãng khác Claude ở từng lớp là lựa chọn thiết kế hay quyết định Minh đã chốt. Đề cũng chưa nói đề xuất để Mun phản biện trước khi chốt được thực hiện ở đâu. | Minh yêu cầu soi riêng, làm nhiều vòng và đề xuất cho Mun ChatGPT xem trước khi chốt. `quy-trinh/ra-de.md` A.1, A.4 và B.4 yêu cầu tách lời Minh khỏi suy luận và giải thích phần nâng đề. | Ghi rõ các lựa chọn thiết kế, lý do chọn và số lượt gọi AI dùng để so với phương án gộp. Chỉ rõ Mun tham gia ở bước nào và lặp lại ở đâu, hoặc ghi lý do chọn cách bố trí khác. |

## Điểm đáng giữ

- Giữ vận hành làm hướng tập trung đầu tiên. Mục 4 nhận ra quyết định về phạm vi ERP thuộc việc riêng.
- Giữ logic, giao diện và văn phong thành các lớp riêng, có sửa và kiểm lại lỗi cũ giữa các lượt.
- Giữ luật riêng cho bếp trưởng và luật ra đề từ lời thô đến mục tiêu, hoạch định và thử đề trước khi giao.