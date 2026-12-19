<!-- Bản được chấm: de-bai · mã 20dbb853-23e1df5b · lớp 0 · lượt 4 · codex -->
# Phiếu chấm: de-bai

**Bản được chấm:** de-bai · mã 20dbb853 · **Lượt:** 4

**Người chấm:** codex · **Ngày:** 18/12/2026 · **Lớp:** 0 Đề

## Kết luận

**Sửa rồi dùng.** Đề đã chốt Minh duyệt cho chạy thử một việc, nhưng điều kiện kết thúc bản thử vẫn cho phép trình áp dụng rộng khi phép thử bắt lỗi trượt hoặc khi Minh phát hiện lỗi đáng lẽ một lớp phải bắt.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Chấm bù chưa chứng minh ca chạy đúng thứ tự, chưa kiểm được khả năng bắt lỗi | Mục 1 và 7 giới hạn lần duyệt này ở bản thử, dành ca chạy đúng thứ tự bằng AI thật cho việc kế tiếp, thêm hồ sơ lỗi cài và lượt thử lại. | Chưa đóng | Phần thứ tự và mốc duyệt đã rõ. Phần bắt lỗi vẫn thiếu kết quả tối thiểu để kết thúc bản thử. |
| Nghiệm thu bắt đủ ba lượt ở mọi lớp dù việc này được miễn lớp 3 | Giữ điều kiện miễn lớp 3 và ca kiểm hồ sơ được miễn. | Đã đóng | Mục 7 và 8 xác định lớp được miễn và lý do. |
| Ghi Mun chấm mọi lớp như lời Minh đã chốt và chưa giải thích đầu ra của năm tầng | Mục 4 giao Mun phản biện ở lớp 2, mục 5 nêu đầu ra từng tầng và lý do chọn ba lượt mỗi lớp, mục 7 yêu cầu ba phiếu của ChatGPT cùng phần xử lý giữa các lượt. | Đã đóng | Có bằng chứng để kiểm Mun đã phản biện qua lại. Ba lượt cho từng lớp được ghi là lựa chọn của bếp trưởng. |
| Muốn kết luận quy trình tốt hơn mà chưa có phép so sánh | Giữ việc theo dõi kết quả và chi phí. Chỉ kết luận hơn cách khác khi thử hai cách trên cùng một bản có lỗi đã biết. | Đã đóng | Mục 4 đặt phép so sánh đúng chỗ. |
| Dòng về chấm khác hãng rơi ra ngoài bảng Markdown | Giữ dòng này trong bảng mục 5. | Đã đóng | Dòng nằm đúng trong bảng trên Markdown nguồn. |
| Hai mốc nghiệm thu lẫn nhau giữa duyệt bản thử và áp dụng rộng | Mục 1 đặt lần duyệt này trước đúng một việc thật, sau đó trình Minh quyết định áp dụng rộng. | Đã đóng | Hai quyết định đã có thứ tự. Điều kiện về chất lượng để kết thúc bản thử còn thiếu, ghi ở bảng lỗi dưới đây. |
| Không rõ cần chứng minh phần Gemini tới mức nào | Mục 2 yêu cầu thử cách gọi và thay người bằng AI giả ở lần này, dời lượt Gemini thật sang việc kế tiếp khi có lượt. | Đã đóng | Bằng chứng cần có ở lần trình này đã rõ. Cách xử lý nếu việc kế tiếp diễn ra khi Gemini vẫn hết lượt còn thiếu. |

## Căn cứ đã kiểm và bằng chứng

- **Lời gốc của Minh kèm hồ sơ.** Đề giữ đúng trọng tâm vận hành, luật bếp trưởng và phụ bếp dùng CLI. Đề giữ Logic, Giao diện và Văn phong thành các lớp riêng, có sửa rồi kiểm lại, có Mun phản biện trước khi chốt. ERP vẫn là hướng triển khai cần duyệt riêng.
- **`quy-trinh/ra-de.md`, phần A và năm câu phần B, cùng `mau/de-bai.md`.** Phụ bếp có thể nói lại mục tiêu và xác định hồ sơ cần giao. Khi thử tình huống một việc đi đủ lượt nhưng người chấm để lọt lỗi đã biết, mục 1 và 7 vẫn chưa cho cùng một kết luận về việc đã đủ điều kiện kết thúc bản thử hay chưa.
- **Tổng hợp xử lý, `quy-trinh/ra-de-va-cham-cheo.md` và `cong-cu/thu-chay-viec.sh`.** Tổng hợp xác nhận ca này chấm bù. Phần E của quy trình quy định đổi người sau hai lần lọt ở cùng một lớp. Mã bài thử có ca `kiem` cho qua hồ sơ miễn lớp 3 và ca từ chối bản cuối đã đổi. Ca thiếu lượt thử ở `lam`, còn ca đóng lớp khi có Chặn thử ở bước `cham` kế tiếp. Đã đối chiếu trên Markdown và mã nguồn. Chưa xem bản hiển thị, chưa chạy lệnh.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | Mục 1, điều kiện hết bản thử và mục 7, tiêu chí lỗi cài | Đề chưa xác định kết quả bắt lỗi nào đủ để trình áp dụng rộng. Nếu bỏ lọt mọi lỗi cài ở cả hai lần thử, hồ sơ vẫn đạt tiêu chí mục 7 sau khi ghi xử lý và báo Minh. Nếu Minh duyệt đầu ra việc thật nhưng chỉ ra một lỗi mà lớp chấm đáng lẽ bắt được, điều kiện hết bản thử ở mục 1 vẫn có thể đạt dù dấu hiệu thành công ở cùng mục chưa đạt. | `quy-trinh/ra-de.md` A.6, B.3 và B.5. Phần E của quy trình có quy tắc đổi người sau hai lần lọt ở cùng lớp, còn đề chưa nói cần bằng chứng nào sau khi đổi người để đóng lỗi. | Ghi rõ kết quả lỗi cài nào được phép báo để Minh quyết định chạy thử một việc. Khi xét áp dụng rộng, yêu cầu hồ sơ thử lại chứng minh lỗi cài từng bị lọt đã được bắt và ghi cách xác nhận đã xử lý lỗi thật do Minh phát hiện mà lớp chấm đáng lẽ bắt được. |
| Nên sửa | Mục 1 và 2, việc kế tiếp | Ca chạy thật duy nhất chưa có điều kiện chọn rõ. Nếu chọn một việc phần mềm ERP, bước `lam` hiện sẽ từ chối. Nếu Gemini vẫn hết lượt khi ca đó chạy, cách thay người đã có nhưng chưa rõ việc thiếu lượt Gemini thật có giữ trạng thái bản thử hay không. | `quy-trinh/ra-de.md` A.3, A.5 và B.2. Phần B của quy trình ghi giới hạn của `lam` với phần mềm chạy được. Mục 2 của đề hẹn thử Gemini thật khi có lại lượt. | Ghi điều kiện chọn một việc vận hành thật mà lệnh hiện hỗ trợ, chẳng hạn soạn một tài liệu vận hành có đầu ra dùng được. Chốt lượt Gemini thật là điều kiện kết thúc bản thử hay phép kiểm bổ sung được làm sau khi có lượt. |
| Nên sửa | Mục 7, tiêu chí bài thử `kiem` | Tiêu chí yêu cầu ca `kiem` cho từng điều kiện, nhưng bài thử hiện kiểm hồ sơ thiếu lượt ở `lam` và hồ sơ còn Chặn ở bước `cham` kế tiếp. Hai ca đó chưa cho lớp 1 bằng chứng trực tiếp về kết quả của `kiem` trong hai tình huống đã nêu. | Mục 7 của đề và các nhóm ca 1, 2, 4 trong `cong-cu/thu-chay-viec.sh`. `mau/de-bai.md` mục 7 yêu cầu câu kiểm cho kết quả đúng hoặc sai. | Nêu rõ hai ca riêng gọi `kiem` trên hồ sơ đủ điều kiện khác. Một ca thiếu lượt ở đúng một lớp, ca còn lại có phiếu cuối còn Chặn trên đúng mã. Giữ ca đủ điều kiện để đối chứng. |
| Nên sửa | Mục 2 và 7, phạm vi bàn giao và bằng chứng CLI | Danh sách đầu ra dùng nhóm tên như “các mẫu, lệnh chạy”. Bằng chứng thử Gemini bằng AI giả chỉ có ở mục 2, trong khi mục 7 mới kiểm vai mặc định và cách thay. Lớp 1 có thể đánh dấu đạt dù bản gộp thiếu một file bàn giao hoặc thiếu kết quả thử cách gọi Gemini. | `mau/de-bai.md` mục 2 và 7. `quy-trinh/ra-de.md` A.6 và B.5. | Dẫn danh sách đường dẫn dùng để gộp và thêm một tiêu chí đối chiếu đủ file. Đưa ca gọi Gemini giả và ca chuyển người khi hết lượt vào mục 7, kèm kết quả mong đợi và nơi lưu bằng chứng. |

## Điểm đáng giữ

- Giữ quyết định lần này ở phạm vi chạy thử đúng một việc và nêu rõ giới hạn của ca chấm bù ngay trong đề.
- Giữ vận hành là hướng đầu tiên, phạm vi ERP được duyệt ở việc riêng. Giữ phạm vi CLI ở mức gọi được, phân vai và thay người khi hết lượt.
- Giữ ba phiếu của Mun ở lớp 2 cùng hồ sơ xử lý giữa các lượt. Giữ Logic, Giao diện và Văn phong thành các lớp riêng.