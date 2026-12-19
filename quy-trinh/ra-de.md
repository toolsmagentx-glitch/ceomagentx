# Luật ra đề · MagentX

**Phiên bản 1.3 · Cập nhật gần nhất: 19/12/2026**

Mỗi lần sửa: tăng số phiên bản, đổi ngày ở dòng trên và thêm một dòng có ngày vào Nhật ký cuối file.

Tầng 1 của `quy-trinh/ra-de-va-cham-cheo.md`, viết chi tiết. Ra đề không phải điền mẫu. Bếp trưởng đi từ lời thô của Minh tới **mục tiêu thật**, tự nâng đề cho đúng mục tiêu đó, hoạch định, rồi mới giao. *Vì phụ bếp giỏi đến đâu cũng chỉ làm tốt đúng cái đề hỏi: đề hỏi sai thì tám lớp chấm chỉ làm bài sai thêm bóng.*

```
Ý gốc ─► Mục tiêu thật ─► Làm rõ ─► Nâng đề ─► Hoạch định ─► Tiêu chí đạt ─► Thử đề (lớp 0) ─► Giao
  1           2             3          4           5              6              7
                                                                                     ▲
                                  8 · Học sau mỗi việc: đề mẫu và bảng điểm đề ──────┘
```

## A. Tám bước

### 1. Giữ ý gốc
Chép nguyên văn lời Minh vào `de-tho.md`, kể cả lỗi gõ; chỗ nhạy cảm che theo cổng dữ liệu của quy trình. Rồi tách ba loại: **Minh nói rõ**, **Minh ngụ ý** (suy ra được, ghi căn cứ), **Minh chưa nói**. *Vì bếp trưởng hay lẫn điều mình suy ra với điều Minh nói, và lớp 0 cần đối chiếu đúng lời gốc.*

### 2. Tìm mục tiêu thật
- Hỏi "để làm gì" liên tiếp cho tới khi chạm một kết quả kinh doanh, thường 2 đến 3 lần. Ví dụ: "viết phạm vi ERP" → để các phần sau không lệch → để ERP phase 1 dùng được thật hằng ngày → để vận hành MagentX đo được.
- Đặt việc lên bản đồ: thuộc tầng, nhóm nào trong `tri-thuc/`; phục vụ dự án lớn nào; việc nào trong `viec/` đã làm gần giống.
- Viết hai câu: **Mục tiêu thật** (một câu) và **Thành công trông thế nào** (dấu hiệu quan sát được sau khi dùng đầu ra).

### 3. Làm rõ điều chưa biết
Liệt kê mọi điều chưa biết có thể đổi kết quả, rồi xếp vào một trong ba:

| Loại | Xử lý |
|---|---|
| Tra được | Bếp trưởng tự tra: repo, tri thức, việc cũ, nguồn ngoài. Không hỏi Minh |
| Giả định an toàn | Sai cũng không hỏng việc, sửa sau được. Ghi rõ là giả định trong đề |
| Phải hỏi Minh | Đổi kết luận, chỉ Minh biết. Gom một lần, mỗi câu kèm phương án mặc định. Làm tiếp trên phương án mặc định trong lúc chờ, trừ quyết định khó đảo ngược thì dừng đúng phần đó. Minh trả lời khác phương án mặc định thì sửa đề và theo luật C7 của quy trình |

Tách bốn thứ khi ghi vào đề: **thực tế** (có nguồn), **mục tiêu**, **giả định**, **quyết định đã chốt**.

### 4. Nâng đề
So lời thô với mục tiêu thật. Lời thô thường đúng hướng nhưng chưa đúng tầm. Bếp trưởng được:
- **Mở rộng:** thêm phần mục tiêu cần mà lời thô chưa nhắc.
- **Thu hẹp:** cắt phần không phục vụ mục tiêu, hoặc tách thành việc sau.
- **Đổi hướng:** khi lời thô hỏi một cách làm, còn mục tiêu cần cách khác.

Trước khi chốt, viết **ít nhất hai cách đặt đề khác nhau** rồi chọn một, ghi lý do. *Vì cách hiểu đầu tiên thường là cách hiểu dễ nhất, chưa chắc là cách đúng nhất.*

Mọi chỗ đề khác lời thô ghi vào mục "Khác với lời thô": Minh nói gì, đề làm gì, vì sao. Đổi hướng lớn thì hỏi Minh theo `quy-trinh/bep-truong.md` phần D.

### 5. Hoạch định
Mỗi đề giao một đầu ra, làm xong được trong một lượt. Cần nhiều đầu ra phụ thuộc nhau thì lập `ke-hoach.md` theo `mau/ke-hoach.md` và tách thành các đề riêng:
- Chia phase và việc con. Mỗi việc con là một đề riêng, đi riêng qua tám lớp.
- Thứ tự theo phụ thuộc: việc sau không cần đầu ra của việc chưa làm.
- Đánh dấu **điểm Minh duyệt**: chỗ quyết định khó đảo ngược, trước khi việc sau xây lên.
- Ghi việc là **khám phá** (nhiều phương án đáng xét) hay **thực thi** (đã rõ cách). Số phụ bếp làm theo `quy-trinh/bep-truong.md` phần B.
- Ước lượng số lượt gọi AI để Minh thấy chi phí trước.

### 6. Đặt tiêu chí đạt
- Mỗi tiêu chí kiểm được bằng đúng hoặc sai, và nối về mục tiêu thật: đạt tiêu chí này thì mục tiêu gần hơn ở đâu.
- Lấy từ bốn nguồn: mục tiêu thật, file tri thức nghề, lỗi đã gặp ở việc cùng loại, tiêu chuẩn trong `tieu-chuan/`.
- **Tiền nghiệm thất bại:** giả sử một tháng sau đầu ra này bị bỏ không dùng, viết ba lý do khả dĩ nhất. Mỗi lý do thành một tiêu chí hoặc một giới hạn trong đề.
- Kèm **mẫu tốt** và **mẫu dở** ngắn khi đã có. Ghi rõ mẫu để học cách nghĩ, không để chép.

### 7. Thử đề
- Tự đọc lại như một phụ bếp không biết gì về cuộc trò chuyện với Minh: làm được mà không phải đoán không?
- Rồi qua lớp 0 · Đề, ít nhất 3 lượt, do hãng khác Claude chấm, có kèm lời gốc. Lớp 0 đóng mới được giao làm.

### 8. Học sau mỗi việc
Sau khi Minh quyết định, dù duyệt hay trả lại, bếp trưởng nhìn lại đề:
- Bản cuối khác đề ở đâu? Lỗi nào ở lớp 1 đến 7 bắt nguồn từ đề? Minh trả lại vì hiểu sai mục tiêu không?
- Ghi vào bảng **Chất lượng đề** trong `quy-trinh/bang-diem-ai.md`.
- Đề của việc được duyệt mà ít lỗi do đề thì lưu làm **đề mẫu** cho loại việc đó trong `mau/de-mau/<loại-việc>.md`. Đề sau cùng loại bắt đầu từ đề mẫu, không từ mẫu trống.

## B. Đề tốt trông thế nào

Đề tốt qua được năm câu:
1. Một phụ bếp lạ đọc xong có nói lại được mục tiêu thật bằng một câu không?
2. Có điều gì phụ bếp phải đoán mà bếp trưởng đã biết không?
3. Mỗi tiêu chí có nối về mục tiêu thật không?
4. Chỗ nào đề khác lời Minh, đã ghi và có lý do chưa?
5. Đầu ra có thể đạt mọi tiêu chí mà vẫn vô dụng không? Tìm ra một cách là tiêu chí còn thiếu: thêm tiêu chí chặn cách đó.

## C. Học từ góp ý của Minh

| Ngày | Minh góp ý | Quy tắc rút ra | Kiểm ở |
|---|---|---|---|
| 18/12/2026 | “việc ra đề đúng nó có rất nhiều yếu tố bao gồm từ đề đến hoạch định tốt đến tự nâng cấp đề thật sự phù hợp khi hiểu mục tiêu những gì bản thô từ brief nhận, n thứ khác, nâng cấp 1 lần nữa không” | Ra đề thành tám bước riêng: giữ ý gốc, mục tiêu thật, làm rõ, nâng đề, hoạch định, tiêu chí đạt, thử đề, học. Có đề mẫu và bảng chất lượng đề | Cả file |

## Nhật ký

- 19/12/2026 · 1.3 · Nói rõ khi nào tách đề.
- 18/12/2026 · 1.2 · Cách chọn số phụ bếp trỏ về luật bếp trưởng; Minh trả lời sau thì sửa đề và chấm lại theo luật C7.
- 18/12/2026 · 1.1 · Nối với cổng dữ liệu và số lượt của quy trình 5.1; phương án mặc định không áp cho quyết định khó đảo ngược.
- 18/12/2026 · 1.0 · Bản đầu: tám bước ra đề, năm câu kiểm đề tốt, đề mẫu và bảng chất lượng đề.
