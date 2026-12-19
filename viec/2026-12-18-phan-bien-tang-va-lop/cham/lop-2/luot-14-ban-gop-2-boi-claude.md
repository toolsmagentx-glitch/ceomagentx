<!-- Bản được chấm: ban-gop-2 · mã 7f4409f5-1a550697 · lớp 2 · lượt 14 · claude -->
<!-- Bản được chấm: ban-gop-2 · mã 7f4409f5-1a550697 · lớp 2 · lượt 14 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 7f4409f5-1a550697 · **Lượt:** 14

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Dùng được.** Bản này không còn lỗi Chặn và không còn lỗi Nên sửa. Theo lượt này, lớp đóng được trên đúng mã 7f4409f5-1a550697.

- Phiếu lượt 13 có bốn lỗi, cả bốn đã đóng.
- Lỗi Nên sửa về thứ tự lập `ban-cuoi.md` và chụp ảnh đã đóng đúng gốc. Lệnh riêng `lap-cuoi` chạy trước khi chụp, và cả ba file nay ghi cùng một thứ tự: lập bản cuối, chụp ảnh, rồi chấm.
- Hai chỗ sửa mới là lệnh `lap-cuoi` và dòng "mở lại". Cả hai không sinh mâu thuẫn ở phần cốt lõi. Chỉ còn hai Gợi ý về chỗ viết chưa đủ.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: lệnh lập `ban-cuoi.md` khi mở lượt 1 lớp 6, nhưng ảnh cho lượt đó phải chụp từ `ban-cuoi.md` trước lượt | Thêm lệnh riêng `lap-cuoi`, chạy trước khi chụp. Có ca thử từ lúc chưa có bản cuối tới bước `kiem` | Đã đóng | Ba chỗ nay khớp nhau. Phần A: "chép từ bản Nội dung đã đóng bằng lệnh `lap-cuoi`; rồi `anh/` ảnh chụp từ bản này". Phần B: "lập `ban-cuoi.md` bằng lệnh `lap-cuoi` trước, rồi trước mỗi lượt của lớp 6 chụp". Phần F có dòng lệnh `lap-cuoi` đứng trước `cham … 6`. `bep-truong.md` C: "chạy `lap-cuoi` để có `ban-cuoi.md`, chụp ảnh từ bản này, rồi chấm lượt 1". Thứ tự nay làm được đúng như chữ viết |
| Gợi ý: chữ "ví dụ" làm file lệnh trong `bang-chung.txt` trông như tuỳ chọn | Viết lại câu ở C1 | Đã đóng | C1: "gồm kết quả bài thử và chính các file được thử". Câu nay là luật, không còn là ví dụ |
| Gợi ý: C1 và C2 không rõ bằng chứng đổi thì có được đối chiếu không | Ghi thẳng vào C1 | Đã đóng | C1: "một trong số đó đổi thì lớp 1 phải chấm lại, không đối chiếu". Hai luật không còn nói khác nhau: C2 áp khi bản hoặc đề đổi, còn C1 có quy định riêng khi bằng chứng đổi |
| Gợi ý (ngoài lớp): `bep-truong.md` chưa nâng phiên bản cho chỗ sửa tầng 4 | Nâng lên 2.7, thêm dòng Nhật ký | Đã đóng | Nhật ký 2.7: "Thứ tự tầng 4: lập bản cuối, chụp ảnh, rồi chấm." |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 7, 8.
  - Trong quy trình: đoạn mở đầu, phần A dòng tầng 4, phần B (đoạn trước bảng, đoạn "Bản thật"), C1, C2, C3, phần F (khối lệnh và danh sách lệnh tự từ chối), Nhật ký 5.11.
  - Ngoài ra: `quy-trinh/bep-truong.md` phần C và Nhật ký 2.7, `mau/tong-hop.md` dạng dòng "mở lại".
  - Đối chiếu với mục Lớp 2 lượt 13 trong `tong-hop.md`.
- **Thứ tự tầng 4 (câu 8).**
  - Tình huống của lượt trước: việc kế tiếp chạy lớp 6 lần đầu. Nay bếp trưởng chạy `lap-cuoi` và có ngay `ban-cuoi.md`. Bếp trưởng chụp ảnh từ bản này và ghi mã vào `anh/nguon.txt`. Sau đó `cham … 6` kiểm ảnh trên đúng mã đó.
  - Không còn bước nào cần đầu ra của một bước chưa chạy.
  - Lớp 6 lượt sau: `bep-truong.md` C ghi "sửa tại chỗ, chụp lại, chấm lượt sau". Vì vậy không cần chạy lại `lap-cuoi`.
- **Dòng "mở lại" (câu 1, 2).**
  - C1 nêu hai loại tình huống làm kết quả cũ sai mà mã không đổi:
    - Một phiếu hay bằng chứng dùng để kết luận Đạt bị phát hiện là sai.
    - Dòng lớp 0 ở phần B hay luật D đổi sau khi lớp 0 đóng.
  - Với cả hai loại, C1 nêu cùng một cách xử lý: ghi dòng mở lại, lệnh từ chối mọi bước cần lớp đó, cho tới khi chấm lại hết Chặn và ghi lại dòng đóng.
  - Loại thứ hai khớp với phạm vi mã. Mã lớp 0 chỉ gồm đề, lời gốc, `ra-de.md` và `mau/de-bai.md`. Dòng lớp 0 và luật D nằm trong file quy trình, mà file này chỉ thuộc mã của lớp 1 trở đi. Vì vậy đúng là chỉ lớp 0 cần dòng mở lại cho trường hợp này. Các lớp sau đã tự đổi mã theo C2.
  - `mau/tong-hop.md` có dạng dòng "mở lại" kèm luật C1, đúng như cách C1 mô tả.
- **C7 với hai chỗ sửa mới (câu 2).**
  - Lệnh `lap-cuoi` lấp đúng khoảng trống phiếu lượt 13 chỉ ra.
  - Dòng "mở lại" lấp khoảng trống phiếu ChatGPT lượt 13 chỉ ra, cả hai ý: phiếu hay bằng chứng bị bác, và luật D hay dòng lớp 0 đổi.
  - Theo C7, sửa đúng chỗ phiếu nêu thì không tính lại lượt. Áp đúng.
- **Lần sửa có sinh mâu thuẫn mới không (câu 2, 3).**
  - Danh sách "Lệnh tự từ chối khi" ở phần F chưa có trường hợp lớp có dòng mở lại. C1 thì nói "mọi bước cần lớp này đều bị từ chối".
  - Danh sách này vốn chưa đủ, ví dụ trường hợp từ chối ảnh lớp 6 chỉ nằm ở phần B. Người đọc phần F tưởng danh sách đã đủ thì sẽ thiếu một ý. Hậu quả nhẹ, vì luật ở C1 đã rõ. Ghi Gợi ý.
  - `bang-chung.txt` liệt kê lẫn hai loại:
    - Bằng chứng cố định, vào mã lớp 1.
    - Phiếu và hồ sơ trong thư mục việc. Theo C1, `tong-hop.md`, `so-chay.txt` và phiếu trong `cham/` không vào mã.
  - Không chỗ nào nói lệnh phân biệt hai loại này ra sao. Đây là giả định ẩn về cách lệnh đọc file. Theo `tong-hop.md` lượt 12, việc này đã đưa đủ ba file lệnh vào mã. Ghi Gợi ý.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Dòng mở lại vẫn do bếp trưởng tự ghi. Bếp trưởng không thấy phiếu sai thì lần đóng cũ vẫn có giá trị. Vậy đây vẫn là lời khai."
  - Vì sao không đánh đổ kết luận chính:
    - Dòng này chỉ **thêm** điều kiện từ chối, không cho bếp trưởng tự khai để **giữ** kết quả. Đây đúng ranh giới mà C2 đặt ra.
    - Phát hiện phiếu sai thuộc phần đối chiếu của phần H, do ChatGPT làm trước khi trình.
    - Trường hợp bếp trưởng thấy mà cố ý không ghi nằm trong giả định ở phần H. Theo luật D, trường hợp đó thuộc mức Gợi ý.
- **Tình trạng của chính việc này (câu 8).**
  - Mã lớp 1 gồm quy trình và bằng chứng. Bản đổi từ 1b10f7de sang 7f4409f5, nên lớp 1 phải có kết quả cho mã mới trước bước `kiem`, theo C2 và C3.
  - Đây là việc bếp trưởng phải làm, không phải lỗi thiết kế.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Gợi ý | Quy trình phần F, danh sách "Lệnh tự từ chối khi" | Danh sách chưa có trường hợp lớp có dòng `mở lại` mà chưa ghi lại dòng đóng. C1 thì nói mọi bước cần lớp đó đều bị từ chối. Người chỉ đọc phần F sẽ không biết lệnh chặn ở chỗ này | logic.md câu 2. Quy trình C1 | Thêm vào danh sách: "lớp cần dùng có dòng mở lại mà chưa có dòng đóng mới". Hoặc ghi ở đầu danh sách rằng danh sách chỉ nêu các trường hợp chính |
| Gợi ý | Quy trình phần B, đoạn về `bang-chung.txt`, và C1 câu "bằng chứng cố định trong `bang-chung.txt`" | `bang-chung.txt` liệt kê cả bằng chứng cố định (vào mã) lẫn phiếu và hồ sơ đổi sau mỗi lượt (không vào mã). Không chỗ nào nói lệnh phân biệt hai loại ra sao. Liệt kê sai loại thì sửa file lệnh không làm mã đổi, hoặc mỗi lượt lại làm lớp 1 mất kết quả | logic.md câu 3 | Ghi cách phân biệt trong `bang-chung.txt`, ví dụ mọi dòng `repo:` vào mã, còn file trong thư mục việc thì không. Hoặc tách thành hai mục có tên riêng |

## Điểm đáng giữ
- **Lập bản cuối thành một bước riêng.** Thứ tự tầng 4 nay là ba bước rõ ràng, file nào cũng ghi giống nhau. Bếp trưởng không phải suy ra rằng mã của hai bản trùng nhau.
- **Một cơ chế "mở lại" cho mọi lý do.** Thay vì vá từng trường hợp như phiếu sai, bằng chứng sai, luật D đổi, dòng lớp 0 đổi, nay chỉ còn một dòng và một điều kiện từ chối. Cách này cũng khép luôn khoảng trống lượt trước ghi là việc bếp trưởng tự chạy lại lớp 0.
- **Ranh giới giữa đối chiếu và chấm lại ghi ngay trong luật.** C1 nói rõ bằng chứng đổi thì chấm lại, không đối chiếu. C2 chỉ áp khi bản hoặc đề đổi. Hai luật không còn đè lên nhau.
- **Phiên bản và Nhật ký theo kịp chỗ sửa.** Quy trình 5.11 và luật bếp trưởng 2.7 ghi đúng chỗ đã sửa ở lượt này.
