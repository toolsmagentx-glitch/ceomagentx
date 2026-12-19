<!-- Bản được chấm: de-bai · mã 3c2a1cd4-da69e734 · lớp 0 · lượt lai · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 3c2a1cd4-da69e734 · **Lượt:** lai

**Người chấm:** codex · **Ngày:** 19/12/2026 · **Lớp:** 0 Đề

## Kết luận

Sửa rồi dùng. Đề đúng mục tiêu bản thử, nhưng tiêu chí nghiệm thu `kiem` còn để lọt trường hợp điều kiện đóng lớp chưa được đáp ứng trên bản đem đóng.

## Lỗi lượt trước

Phiếu lượt trước và ghi nhận xử lý của bếp trưởng chưa được cung cấp để đối chiếu trạng thái từng lỗi.

## Căn cứ đã kiểm và bằng chứng

- Lời gốc của Minh ngày 18/12 và lựa chọn trên thẻ ngày 19/12/2026. Đề giữ trọng tâm vận hành, ba lượt phản biện của Mun, các lớp riêng cho Logic, Giao diện và Văn phong, cùng trần năm lượt.
- `quy-trinh/ra-de.md` phần A và năm câu phần B, đối chiếu với `mau/de-bai.md`. Mục 1 xác định việc Minh cần quyết, mục 2 xác định đầu ra, mục 5 giải thích cách chia tầng và lớp. Đối chiếu mục 4 và mục 7 với luật C3, C5 cho thấy bài thử chưa phân biệt được kết quả đóng lớp trên bản hiện tại với kết quả đã mất căn cứ sau khi sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 4 và mục 7, tiêu chí `kiem` | Ca thử trước hạn chỉ nêu trường hợp chưa hãng nào chấm “Dùng được”. Khi bếp trưởng sửa bản sau lượt 3, một hãng có thể đã chấm “Dùng được” ở bản trước nhưng lượt cuối trên bản mới không còn kết luận đó. Lệnh vẫn có thể qua các ca thử đã liệt kê mà cho đóng sớm, khiến lớp sau nhận một bản chưa đủ điều kiện. Tới hạn, cặp ca thử cũng mới kiểm cách ghi Chặn còn mở, nên có thể bỏ sót điều kiện “Dùng được” còn thiếu khi trình Minh. | Thẻ 19/12 và đề xuất Minh trả lời yêu cầu có hãng chấm “Dùng được” và ghi rõ phần còn thiếu khi tới hạn. Luật C3 gắn kết luận với lượt cuối, luật C5 yêu cầu ghi từng điều kiện còn thiếu. `quy-trinh/ra-de.md` phần B, câu 5 yêu cầu tiêu chí bắt được đầu ra đạt hình thức mà vẫn sai khi dùng. | Thêm ca trước hạn có “Dùng được” trên bản cũ nhưng lượt cuối trên bản đem đóng thiếu kết luận này, kỳ vọng `kiem` từ chối. Thêm ca tới hạn chỉ thiếu điều kiện này, kỳ vọng từ chối khi chưa ghi còn mở và cho trình kèm thông báo khi đã ghi đủ. |
| Nên sửa | Mục 4 và mục 7, đoạn chuyển tiếp | Đề ghi trần năm lượt là quyết định đã chốt, rồi cho lớp 0, 1, 2 đã quá trần thêm một lượt xác nhận. Chưa ghi đây là ngoại lệ bếp trưởng đề xuất hay đã được Minh duyệt. Người nghiệm thu phải tự quyết có tính lượt vượt trần hay không. | Lời gốc ngày 19/12 chốt “tối đa 5 lượt” và chưa nêu ngoại lệ chuyển tiếp. `quy-trinh/ra-de.md` phần A bước 3 và phần B câu 4 yêu cầu phân biệt quyết định đã chốt với lựa chọn của bếp trưởng. | Ghi ngoại lệ là đề xuất riêng cho hồ sơ đang làm và nêu rõ Minh cần duyệt ngoại lệ khi nào. Ghi cách nghiệm thu hồ sơ nếu Minh giữ nguyên trần. |
| Nên sửa | Mục 5, thứ tự làm | Thứ tự phụ thuộc đã rõ, nhưng đề chưa xác định đây là việc khám phá hay thực thi và có bao nhiêu phụ bếp làm độc lập trước khi gộp. Số lượt gọi để chấm chưa cho biết chi phí của bước làm. | `quy-trinh/ra-de.md` phần A bước 5 yêu cầu phân loại việc, chọn số phụ bếp làm và ước lượng số lượt gọi AI. Mục 5 mới so sánh hai cách chấm. | Ghi loại việc, số phụ bếp làm và ước lượng lượt gọi cho bước làm. Cộng với khoảng lượt chấm để Minh thấy chi phí dự kiến của một việc thử. |

## Điểm đáng giữ

- Mục 1 cho Minh một quyết định rõ ràng về đúng một tài liệu vận hành thật và giữ mốc thử phần mềm ERP riêng.
- Mục 7 yêu cầu ba phiếu ChatGPT trên ba bản khác nhau và ghi cách xử lý giữa các lượt, giữ được vòng phản biện, sửa và kiểm lại Minh yêu cầu.
- Đề phân biệt lượt gọi CLI thật với ca Gemini giả, đồng thời ghi rõ hồ sơ chấm bù chưa chứng minh quy trình chạy đúng thứ tự từ đầu.