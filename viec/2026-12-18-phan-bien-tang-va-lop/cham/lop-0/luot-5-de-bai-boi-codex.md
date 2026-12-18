<!-- Bản được chấm: de-bai · mã 53adb09a-23e1df5b · lớp 0 · lượt 5 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 53adb09a · **Lượt:** 5

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề đã đặt ngưỡng bắt lỗi cho hai mốc duyệt, nhưng mục 7 vẫn cho phép bàn giao một quy trình có điều kiện hết bản thử dễ hơn điều kiện Minh được trình ở mục 1.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chấm bù chưa chứng minh ca chạy đúng thứ tự, chưa kiểm được khả năng bắt lỗi | Giữ giới hạn của ca chấm bù, dành ca chạy đúng thứ tự cho việc kế tiếp và đặt ngưỡng thử lại. | Đã đóng | Mục 1 đòi ca thật đi từ lớp 0 tới `kiem` và bắt đủ lỗi cài trong lần thử lại. |
| Nghiệm thu bắt đủ ba lượt ở mọi lớp dù việc này được miễn lớp 3 | Giữ ngoại lệ lớp 3 và ca `kiem` cho hồ sơ được miễn đúng cách. | Đã đóng | Mục 7 và 8 nêu rõ lớp được miễn và lý do. |
| Ghi Mun chấm mọi lớp như lời Minh đã chốt và chưa giải thích đầu ra của năm tầng | Giữ Mun ở lớp 2, nêu đầu ra từng tầng và ghi ba lượt mỗi lớp là lựa chọn thiết kế. | Đã đóng | Mục 7 kiểm được ba phiếu của ChatGPT và phần xử lý giữa các lượt. |
| Muốn kết luận quy trình tốt hơn mà chưa có phép so sánh | Giữ phép so sánh hai cách trên cùng một bản có lỗi đã biết nếu muốn kết luận cách nào tốt hơn. | Đã đóng | Mục 4 phân biệt số liệu theo dõi với bằng chứng so sánh. |
| Dòng về chấm khác hãng rơi ra ngoài bảng Markdown | Giữ dòng này trong bảng mục 5. | Đã đóng | Dòng có đủ ba cột trên Markdown nguồn. |
| Hai mốc nghiệm thu lẫn nhau giữa duyệt bản thử và áp dụng rộng | Giữ hai quyết định riêng và thêm bốn điều kiện chuyển từ bản thử sang trình áp dụng rộng. | Đã đóng | Mục 1 cho biết Minh quyết gì ở mỗi mốc. |
| Không rõ cần chứng minh phần Gemini tới mức nào | Giữ phép thử bằng AI giả và xác định lượt gọi Gemini thật là phép kiểm bổ sung. | Đã đóng | Việc thiếu lượt Gemini thật có cách xử lý rõ ở cả hai mốc. |
| Điều kiện hết bản thử chưa đòi kết quả bắt lỗi | Mục 7 đặt ngưỡng trình bản thử. Mục 1 đòi bắt đủ lỗi cài khi thử lại và kiểm lại lỗi thật do Minh phát hiện. | Đã đóng | Ngưỡng đã rõ trong đề. Bảng dưới ghi lỗi mới về việc đưa ngưỡng đó vào đầu ra bàn giao. |
| Việc kế tiếp chưa có điều kiện chọn, chưa rõ thiếu Gemini thật có giữ trạng thái bản thử không | Chọn một tài liệu vận hành Minh sẽ dùng và đưa lượt Gemini thật ra khỏi bốn điều kiện hết bản thử. | Đã đóng | Loại việc phù hợp với giới hạn hiện tại của `lam`. |
| Bài thử chưa gọi trực tiếp `kiem` khi thiếu lượt hoặc còn Chặn | Thêm hai ca trên hồ sơ đã đủ điều kiện, mỗi ca đổi một điều kiện. | Đã đóng | Mã thử gọi trực tiếp `kiem` và có ca đối chứng sau khi khôi phục hồ sơ. |
| Danh sách đầu ra chung chung, bằng chứng thử Gemini giả chưa có trong mục 7 | Liệt kê 18 file, thêm ca gọi `gemini -p` và ca thay AI giữa lượt. | Chưa đóng | Danh sách và ca gọi Gemini đã rõ. Ca thay người hiện mô phỏng Claude lỗi rồi đưa Gemini vào thay, chiều Gemini hết lượt vẫn thiếu bằng chứng trực tiếp. |

## Căn cứ đã kiểm và bằng chứng

- **Lời gốc của Minh kèm hồ sơ.** Đề giữ đúng việc thiết kế cách bếp trưởng ra đề, hoạch định và điều phối phụ bếp qua CLI, tập trung vào vận hành. Logic, Giao diện và Văn phong có lớp riêng. Phương án năm tầng, tám lớp và ba lượt mỗi lớp có lý do. Phạm vi ERP còn để Minh duyệt ở việc riêng.
- **`quy-trinh/ra-de.md` phần A, năm câu phần B và `mau/de-bai.md`.** Phụ bếp có thể nói lại mục tiêu và xác định đủ 18 file cần giao. Khi thử tình huống đầu ra đạt hết mục 7 nhưng vẫn giữ dòng trạng thái hiện có của quy trình, mục 1 và đầu ra bàn giao cho hai cách xác định thời điểm hết bản thử.
- **Tổng hợp xử lý, `quy-trinh/ra-de-va-cham-cheo.md` và `cong-cu/thu-chay-viec.sh`.** Đã đối chiếu các ca `kiem`, ca thay người và điều kiện hết bản thử trên Markdown và mã nguồn. Chưa chạy lệnh hoặc xem bản hiển thị.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 1 và mục 7, điều kiện hết bản thử trong đầu ra bàn giao | Phụ bếp có thể đạt hết mục 7 mà vẫn giữ dòng trạng thái hiện tại của quy trình: bản thử tới khi một việc thật đi trọn từ lớp 0. Theo dòng đó, bếp trưởng có thể chuyển sang áp dụng rộng dù Minh chưa duyệt đầu ra hoặc lần thử lại vẫn lọt lỗi cài. | `quy-trinh/ra-de-va-cham-cheo.md` dòng 3. `quy-trinh/ra-de.md` A.6, B.3 và B.5. | Thêm tiêu chí mục 7 yêu cầu quy trình bàn giao ghi đủ bốn điều kiện, bằng chứng cho từng điều và quyết định áp dụng rộng của Minh. Nêu ai đối chiếu hồ sơ trước khi trình. |
| Nên sửa | Mục 1, phạm vi cho phép chạy thử | Mục 1 xin Minh duyệt đúng một việc, rồi ghi cứ thiếu điều kiện thì chạy thêm một việc nữa. Bếp trưởng phải đoán lần duyệt đầu có bao gồm việc thử tiếp hay cần xin Minh duyệt lại. | Hai đoạn về quyết định của Minh và điều kiện hết bản thử ở mục 1. `quy-trinh/ra-de.md` A.5 và B.2. | Ghi rõ ai quyết định chạy thử việc tiếp theo và quyết định đó được lưu ở đâu. |
| Nên sửa | Mục 1, phạm vi áp dụng rộng | Một ca tài liệu đạt có thể được dùng để trình áp dụng cho cả việc phần mềm ERP, trong khi đề đã xác định `lam` chưa thu được mã và ca thử chỉ dùng tài liệu. | Mục 1 của đề. `quy-trinh/ra-de-va-cham-cheo.md` phần B, đoạn về phần mềm chạy được. `quy-trinh/ra-de.md` A.5 và B.3. | Ghi phạm vi áp dụng rộng mà ca tài liệu có thể làm căn cứ. Giữ ca bàn giao và chấm trên phần mềm chạy được làm điều kiện riêng trước khi áp dụng cho việc viết ERP. |
| Nên sửa | Mục 2 và 7, bằng chứng thay Gemini khi hết lượt | Ca gọi `gemini -p` có bằng chứng trong mã thử. Ca thay người cho Gemini vào thay Claude bị lỗi, nên vẫn có thể đạt mục 7 mà chưa kiểm đường thay người khi chính Gemini hết lượt. | Mục 2 hẹn thử cả cách gọi và cách thay người đối với Gemini. `cong-cu/thu-chay-viec.sh` dòng 72–74. `quy-trinh/ra-de.md` B.3 và B.5. | Yêu cầu một ca Gemini giả dừng ở vai mặc định, AI thay thế bù đúng phiếu thiếu và số lượt giữ nguyên. |

## Điểm đáng giữ

- Giữ phạm vi lần duyệt này ở một tài liệu vận hành Minh sẽ dùng và ghi rõ giới hạn của ca chấm bù.
- Giữ phép thử lại bằng lỗi khác cùng loại và yêu cầu sửa đúng nguyên nhân khi Minh phát hiện lỗi lọt.
- Giữ danh sách 18 file, các ca `kiem` trực tiếp có đối chứng và ba phiếu của Mun kèm phần xử lý giữa các lượt.