<!-- Bản được chấm: ban-gop-2 · mã 506ca5fa-c31fa288 · lớp 2 · lượt 9 · claude -->
# Phiếu chấm: ban-gop-2

**Bản được chấm:** ban-gop-2 · mã 506ca5fa-c31fa288 · **Lượt:** 9

**Người chấm:** claude · **Ngày:** 18/12/2026 · **Lớp:** 2 Logic

## Kết luận
**Sửa rồi dùng.** Bản 5.7 không còn lỗi Chặn.
- **Đã đóng:** năm lỗi của phiếu lượt 8 đều đã đóng. Bếp trưởng bỏ hẳn câu định mức Chặn ở luật D, thay vì giữ lại rồi tính lượt lại. Vì vậy mốc lượt 4 vẫn đúng.
- **Còn hai chỗ hở mức Nên sửa:**
  - Ranh giới "đổi luật thì phiếu cũ có còn giá trị không" được xử lý theo hai cách trái nhau.
  - Phần đã thu hẹp ở lượt 8 chỉ ghi ở `tong-hop.md`, chưa ghi vào chính văn bản quy trình.

## Lỗi lượt trước

| Lỗi lượt trước | Bếp trưởng xử lý | Trạng thái | Ghi chú |
|---|---|---|---|
| Nên sửa: câu định mức Chặn cho lệnh chạy là luật mới, chưa tính lượt lại theo C7 | Bỏ câu này khỏi luật D. Mốc giữ ở lượt 4 | Đã đóng | Luật D của bản 5.7 không còn câu đó. Nhật ký 5.7 có ghi. Bỏ luật thì không còn phần mới phải tính lượt lại, nên lý do giữ mốc lượt 4 đứng vững |
| Nên sửa: vế "AI trả lời tự mâu thuẫn" là sự cố hiếm, và vế "sau nó còn Minh duyệt" | Bỏ cùng câu trên | Đã đóng | Hai vế lý do yếu mất theo câu bị bỏ |
| Gợi ý: dòng thu hẹp chưa nêu lỗi nào thuộc phần tách | Thêm đoạn liệt kê ba loại lỗi kèm lớp, lượt, và trỏ về `viec-sau.md` mục 1 | Đã đóng | Người đối chiếu nay lần lại được phần tách chính là phần đã kẹt |
| Gợi ý: mẫu chưa nói số trong dòng thu hẹp là lượt sắp chạy | `mau/tong-hop.md` ghi "lượt <số của lượt sắp chạy>" cho cả dòng mở lượt và dòng thu hẹp | Đã đóng | Khớp với vòng đếm `i>=hep` và câu lệnh in ra khi từ chối |
| Gợi ý: chú thích `TOI_DA` còn sót từ bản cũ | Viết lại: "còn Chặn chừng này lượt liền thì phải thu hẹp phạm vi (luật C5)" | Đã đóng | — |

## Căn cứ đã kiểm và bằng chứng
- **Phạm vi đã soi.**
  - Căn cứ: `tieu-chuan/logic.md` câu 1, 2, 3, 5, 8.
  - Trong quy trình: C1, C5, C7, luật D, phần F, phần H, Nhật ký 5.7.
  - Trong `tong-hop.md`: mục Lớp 2 lượt 7 và lượt 8.
  - Trong lệnh: `buoc_lam` (từ chối khi làm lại), `duoc_bo`, `kiem_ban_lam`, các dòng ghi "chấm bù" vào sổ chạy, và hàm `grep -a`.
  - Ca thử mới ở mục 5 của bài thử.
- **Câu bị bỏ ở luật D.**
  - Luật D của bản 5.7 trùng nguyên văn với luật chấm gửi kèm đề chấm lượt này. Không còn định mức riêng cho lệnh chạy.
  - Thước chấm của lớp 2 quay về đúng như lúc mốc lượt 4.
- **Làm lại thì phải lập lại bản gộp.**
  - `buoc_lam` từ chối khi còn `danh-tinh.txt`, `cham/lop-1` hoặc bất kỳ `ban-gop-*.md` nào.
  - Ca thử "làm lại khi còn phiếu lớp 1 của lần trước" chỉ chuyển `danh-tinh.txt` đi, và lệnh vẫn từ chối vì còn `cham/lop-1`.
  - Thứ tự phụ thuộc giữa `lam` và `ban-gop-1` (câu 8) đứng vững.
- **Sổ chạy ghi chấm bù.**
  - `cham_mot` ghi "chấm bù" khi lớp 1 có dòng `- Lớp 1 · chấm bù`. Phần H điều 1 đòi sổ không có dòng này.
  - Việc nào lách được `kiem_ban_lam` bằng dòng chấm bù thì tự mất tư cách làm bằng chứng cho phần H. Cơ chế này tự khép.
- **Miễn lớp 3.**
  - `duoc_bo` chỉ xét dòng `- Tri thức nghề:` có chuỗi trong dấu \`.
  - Ca thử việc `m` cho thấy `tri-thuc/van-hanh.md` đứng ở dòng Tài liệu gốc thì không chặn miễn.
  - Ca thử "miễn lớp 3 khi đề có tri thức nghề" ở mục 4 vẫn từ chối.
- **Ranh giới "luật đổi thì phiếu cũ còn giá trị không" (câu 2, 3).**
  - C1 bản 5.7 xử lý như sau:
    - Mã đề của lớp 1 đến 7 gồm mọi file `tieu-chuan/`, nên tiêu chuẩn đổi thì kết quả cũ hết giá trị. Lý do ghi ở lượt 7: "Minh góp ý là tiêu chuẩn đổi".
    - Luật ra đề đổi thì không làm lớp 0 đã đóng hết giá trị. Lý do: "mỗi góp ý của Minh về cách ra đề sẽ mở lại mọi việc đang chạy".
  - Hai lý do này đối nghịch nhau: cùng là góp ý của Minh làm đổi căn cứ chấm, nhưng hai bên xử lý ngược nhau.
  - Bảng lớp ở phần B ghi căn cứ lớp 0 gồm `quy-trinh/ra-de.md`, "nhất là năm câu ở phần B". Vậy lý do "lớp 0 chỉ so đề với lời Minh" hẹp hơn căn cứ chính bản đã ghi.
  - Bên cạnh đó, chính file quy trình (luật D, dòng lớp ở phần B) được dán thẳng vào đề chấm. File này không nằm trong mã nào, nhưng bản không ghi đây là giả định.
  - Ngay ở việc này, luật D đã đổi giữa lượt 7 và lượt 9. Ở việc thường, nơi bản đem chấm không phải chính quy trình, mã phiên bản sẽ không đổi theo.
- **Phần đã thu hẹp chưa vào văn bản quy trình (câu 1, 3).**
  - Dòng thu hẹp lượt 8 tách "độ bền của lệnh trước sự cố hiếm": máy bị ngắt, lưu phiếu dở dang.
  - Phần F chỉ loại khỏi cam kết ba điều: nhiều bếp trưởng, nhiều lệnh cùng lúc, sửa file khi lệnh đang chạy. Máy bị ngắt không nằm trong danh sách đó.
  - Đọc riêng bản quy trình, người chấm sẽ hiểu lệnh vẫn cam kết đúng khi bị ngắt.
  - Không luật nào bảo người chấm không xếp Chặn cho phần đã tách. Nếu một lượt sau nêu Chặn mới đúng loại đó, lệnh vẫn đếm.
- **Phản biện mạnh nhất (câu 5).**
  - Lời phản biện: "Lớp 2 đóng được vì bếp trưởng tách đúng phần ChatGPT hay bắt lỗi ra khỏi phạm vi, chứ không vì lệnh đã bền."
  - Cái thật trong lời phản biện: phần tách chưa được ghi vào văn bản quy trình, nên Minh đọc bản cuối không thấy giới hạn này.
  - Vì sao không đánh đổ kết luận chính:
    - Các ca cụ thể đã gặp đều đã sửa và có ca thử.
    - Phần tách có lý do và có rủi ro ghi ở `viec-sau.md`.
    - Minh thấy `viec-sau.md` khi duyệt, theo C5.
  - Vì vậy phiếu xếp Nên sửa.

## Lỗi của bản này

| Mức | Vị trí | Lỗi | Căn cứ | Cách sửa |
|---|---|---|---|---|
| Chặn | — | Không có | — | — |
| Nên sửa | Quy trình C1, câu "Luật ra đề đổi sau khi lớp 0 đã đóng thì áp cho đề của việc sau"; `tong-hop.md` Lớp 2 lượt 8, dòng thứ ba | Tiêu chuẩn đổi thì kết quả lớp 1 tới 7 hết giá trị, vì "Minh góp ý là tiêu chuẩn đổi". Luật ra đề đổi thì lớp 0 vẫn giữ, vì "mỗi góp ý của Minh về cách ra đề sẽ mở lại mọi việc". Cùng một loại sự kiện mà xử lý ngược nhau. Lý do "lớp 0 chỉ so đề với lời Minh" hẹp hơn căn cứ lớp 0 ở phần B, vốn gồm `quy-trinh/ra-de.md`. Thêm một giả định ẩn chưa ghi: luật D và dòng lớp ở phần B đổi giữa chừng thì phiếu cũ vẫn tính | logic.md câu 2 (tự mâu thuẫn về cùng một thứ) và câu 3 (giả định ẩn). Phần B, dòng lớp 0: căn cứ gồm `quy-trinh/ra-de.md` | Chọn một nguyên tắc rồi ghi ở C1. Cách gọn: "Luật trong `quy-trinh/` (ra đề, luật chấm, bảng lớp) đổi giữa việc thì áp cho lượt chấm sau và việc sau; phiếu đã có giữ nguyên. Tiêu chuẩn trong `tieu-chuan/` nằm trong mã, vì đó là thước đo nội dung bản". Kèm một câu lý do vì sao hai loại khác nhau |
| Nên sửa | Quy trình phần F, đoạn "Điều kiện để lệnh bảo đảm đúng"; `tong-hop.md` dòng "Lớp 2 · thu hẹp · lượt 8" | Phần đã tách ở lượt 8 (lệnh bị ngắt giữa chừng, lưu phiếu dở) chỉ ghi ở `tong-hop.md` và `viec-sau.md`. Phần F vẫn chỉ loại ba điều khỏi cam kết, nên văn bản quy trình ngầm nhận là lệnh vẫn bền khi bị ngắt. Người chấm lượt sau đọc bản thấy lời hứa này, và Chặn mới về đúng loại đó vẫn bị lệnh đếm | logic.md câu 1 (bản nhận nhiều hơn điều đã bảo đảm) và câu 3. C5: thu hẹp là tách phần kẹt ra khỏi phạm vi | Thêm vào F: "Máy hoặc lệnh bị ngắt giữa chừng: lệnh đã xử lý các ca đã gặp, nhưng chưa cam kết cho mọi ca. Xem `viec-sau.md` của việc thiết kế quy trình." Dòng này cũng giúp Minh thấy giới hạn ngay trong bản trình |
| Gợi ý | `cong-cu/chay-viec.sh`, hàm `duoc_bo` | Dòng Tri thức nghề ghi đường dẫn mà quên dấu \` thì lớp 3 được miễn mà không ai hay, và `nguon_cua_de` cũng không lấy file đó vào mã | logic.md câu 3: giả định đề luôn bọc đường dẫn trong dấu \` | Coi dòng Tri thức nghề là có file khi có chữ `tri-thuc/`, có dấu \` hay không cũng vậy. Hoặc kiem_nguon từ chối dòng này nếu có chữ `tri-thuc/` mà không có dấu \` |
| Gợi ý | Quy trình C1, câu "các file nguồn nêu ở mục 8 của đề `AGENTS.md` và mọi file trong `tieu-chuan/`" | Thiếu dấu phẩy sau "của đề", nên câu đọc thành "đề `AGENTS.md`". Ngoài lớp, ghi cho lớp 7 | ngon-ngu.md (lớp 7) | Viết "nêu ở mục 8 của đề, `AGENTS.md` và mọi file trong `tieu-chuan/`" |
| Gợi ý | `tong-hop.md` Lớp 2 lượt 8, dòng "Cả hai: câu định mức Chặn…" | Cột Mức ghi Chặn cho cả hai phiếu, nhưng phiếu của Claude xếp hai lỗi này là Nên sửa. Ngoài lớp, ghi cho lớp 4 | Phiếu lượt 8 của Claude, bảng Lỗi của bản này | Ghi "ChatGPT: Chặn; Claude: Nên sửa", hoặc tách thành hai dòng |

## Điểm đáng giữ
- **Bỏ luật thay vì vá luật.** Khi bị chỉ ra là đang đổi thước chấm giữa lúc bản của mình bị chấm, bếp trưởng rút câu đó ra. Đó là cách sạch nhất, và giữ mốc lượt 4 đúng nghĩa.
- **Dòng chấm bù tự khép.** Lách `kiem_ban_lam` bằng dòng chấm bù thì sổ chạy ghi "chấm bù", nên việc đó tự mất tư cách bằng chứng ở phần H. Không cần thêm luật cấm.
- **Làm lại thì phải dọn cả bản gộp và phiếu lớp 1.** Điều này chặn đúng đường mà lớp 1 có thể chấm một bản gộp lập từ bản làm cũ.
- **Lỗi `grep` với ngôn ngữ C lộ ra khi chạy thật** và có ca thử riêng. Đây là bằng chứng cho thấy chạy bằng AI thật bắt được thứ mà bài thử giả bỏ sót.
