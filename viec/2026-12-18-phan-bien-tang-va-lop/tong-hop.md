# Tổng hợp: thiết kế tầng và lớp

Việc này chấm chính quy trình. Theo quy trình 5.0, lớp 0 và 1 từng được ghi không áp dụng. Lượt 2 lớp Logic chỉ ra lý do đó không đứng vững (đề do bếp trưởng viết, và chưa ai đối chiếu tiêu chí nghiệm thu), nên quy trình 5.1 chỉ cho bỏ lớp 3, và lớp 0, 1 của việc này được chấm bù đủ lượt. Bản làm duy nhất, quy trình 4.0, lưu ở `ban-lam/ban-a.md` (trước đây tên là ban-gop-1).

- Phạm vi gửi · hãng: codex · luật, tiêu chuẩn, mẫu, lệnh và hồ sơ của việc này · từ 17:24 ngày 18/12/2026: đã công khai, đẩy lên nhánh trước mỗi lượt, commit ghi trong sổ chạy hoặc tra theo giờ trong Git. Trước giờ đó: Minh 18/12/2026 “cho Mun chatgpt nó check thử cái điều này”
- Phạm vi gửi · hãng: claude · luật, tiêu chuẩn, mẫu, lệnh và hồ sơ của việc này · từ 17:24 ngày 18/12/2026: đã công khai như dòng trên. Trước giờ đó: chưa có lời Minh cho riêng việc gửi, ghi là chưa xác nhận được; nội dung không có dữ liệu nhạy cảm
- Lớp 3 · không áp dụng · chưa có file tri thức nghề cho thiết kế quy trình; chuẩn nghề vận hành không áp cho tài liệu này

Bản chấm tạo bằng: `cong-cu/gop-file.sh viec/2026-12-18-phan-bien-tang-va-lop/ban-gop-<số>.md quy-trinh/ra-de-va-cham-cheo.md quy-trinh/ra-de.md quy-trinh/bep-truong.md quy-trinh/bang-diem-ai.md tieu-chuan/logic.md tieu-chuan/nhat-quan.md tieu-chuan/an-toan.md tri-thuc/van-hanh.md mau/ke-hoach.md mau/de-bai.md mau/ban-giao.md mau/phieu-cham.md mau/tong-hop.md mau/ket-qua.md AGENTS.md`

## Lớp 2 · Logic · lượt 1

**Bản được chấm:** ban-gop-1 (quy trình 4.0, commit f98452d) · **Phiếu:** `cham/lop-2/luot-1-ban-gop-1-boi-codex.md` · **Bản sau khi sửa:** ban-gop-2 (quy trình 5.0)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Bản cuối có thể chưa từng qua đủ tám lớp: sửa lớp sau chỉ gọi lại Logic, lệnh không kiểm lớp đã đóng, có "Duyệt kèm sửa" | Chặn | Đã sửa | Đúng, và là phản biện mạnh nhất. Luật C1 bản 4.0 chỉ gọi lại lớp 2 | Quy trình C (sáu luật, bảng chấm lại), `mau/tong-hop.md`, `mau/ket-qua.md` bỏ "Duyệt kèm sửa", lệnh gắn mã phiên bản và từ chối khi lớp trước chưa đóng |
| Kiểm an toàn đến sau khi AI đã nhận dữ liệu; bản sao chép cả file trong `.gitignore` | Chặn | Đã sửa | Đúng. Đã thử bằng một file bí mật giả: bản sao 4.0 lấy cả file đó, bản sửa không lấy | Cổng dữ liệu ở tầng 1, `tieu-chuan/an-toan.md` 1.1, bản sao chỉ gồm file đã đưa lên Git |
| Chưa có lớp nào chịu trách nhiệm chạy thử phần mềm ERP | Chặn | Đã sửa phần quy tắc, hoãn phần lệnh | Quy tắc cần ngay. Lệnh mở bản chạy làm khi có việc code đầu tiên, vì chưa biết ERP chạy trên nền nào | Quy trình B "Phần mềm chạy được", `mau/de-bai.md` mục 2 |
| Lớp 0 không thấy lời gốc của Minh; người chấm thiếu file căn cứ và tài liệu gốc | Chặn | Đã sửa | Đúng. Lệnh 4.0 chỉ chép `tieu-chuan/`, `mau/`, `tri-thuc/` | Lớp 0 nhận `de-tho.md`, từ chối khi thiếu; bản sao có đủ file đã đưa lên Git |
| Lớp 1 có thể không có phiếu; lớp 2 có thể còn một hãng; lỗi kỹ thuật bị đẩy cho Minh | Nên sửa | Đã sửa | Đúng, đã tái hiện bằng AI giả | Lệnh từ chối ba trường hợp; `quy-trinh/bep-truong.md` D |
| Lỗi cài thay bản sạch làm lệch trọng tâm; truy lỗi lọt quy ngay về lớp | Nên sửa | Đã sửa | Đúng | Lỗi cài thành lượt chấm riêng; `mau/ket-qua.md` ghi bản phát sinh và nguyên nhân |
| Thử hai cách tổ chức chấm trên cùng một luồng để so | Nên sửa | Không sửa | Chưa có việc thật nào để so. Bảng điểm cho số liệu sau 5 việc, lúc đó mới so | — |
| Chỉ lớp 1 điền bảng tiêu chí | Gợi ý | Đã sửa | Bớt chữ thừa ở các phiếu khác | `mau/phieu-cham.md` |
| Lớp 6 và 7 chấm song song | Gợi ý | Đã sửa | Cùng chấm một bản ổn định | Quy trình A, B; lệnh `cham 6` chạy cả hai |
| Chỉ cho nhiều hãng cùng làm khi cần so phương án | Gợi ý | Sửa một phần | Giai đoạn đầu vẫn cần nhiều bản làm để có bảng điểm | `quy-trinh/bep-truong.md` B |
| Con số "khoảng 12 lượt" | Gợi ý | Đã sửa | Tính lại theo 3 lượt mỗi lớp: khoảng 30 | Quy trình B |

Ngoài phiếu, theo góp ý mới của Minh: mỗi lớp 3 lượt (quy trình 5.0). Lượt 1 chỉ có ChatGPT chấm; lượt 2, 3 có thêm Claude để đủ hai hãng.

Lớp bị ảnh hưởng đã chấm lại: chưa có lớp nào đóng lúc đó.

## Lớp 2 · Logic · lượt 2

**Bản được chấm:** ban-gop-2 · mã 92ef086a (quy trình 5.0) · **Phiếu:** `luot-2-ban-gop-2-boi-claude.md`, `luot-2-ban-gop-2-boi-codex.md` · **Sau khi sửa:** quy trình 5.1

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: bản sửa sau lượt 3 được đóng mà chưa ai chấm, lệnh không so mã | Chặn | Đã sửa | Đúng, và là chỗ hở nặng nhất. Lớp chỉ đóng trên đúng bản vừa chấm ở lượt cuối; lệnh so mã ở dòng đóng với mã trong danh sách phiếu và đếm lỗi Chặn | Chưa lớp nào đóng, nên các lớp chấm thẳng bản mới |
| Claude: còn Chặn sau lượt 3 thì không có lối ra | Chặn | Đã sửa | Đúng. Có lượt 4, 5; sau đó tách phần còn Chặn ra khỏi phạm vi (luật C5) | — |
| ChatGPT: một AI lỗi mà lượt vẫn tăng; lớp 6, 7 lệch lượt | Chặn | Đã sửa | Đúng. Mỗi lượt có danh sách phiếu phải có, chạy lại chỉ bù phiếu thiếu | — |
| ChatGPT: bỏ lớp 1 thì lớp 2 thiếu đầu vào, C6 không rõ bằng chứng của lớp bị bỏ. Claude: bếp trưởng tự quyết bỏ lớp, lý do bỏ lớp 0, 1 của việc này sai | Chặn | Đã sửa | Đúng. Chỉ lớp 3 được bỏ. Một bản làm thì chép thành ban-gop-1. Lớp 0, 1 của việc này chấm bù | — |
| Cả hai: kiểm hai hãng bị `BAN=` bỏ qua | Nên sửa | Đã sửa | Đúng. Kiểm ở cả hai đường, đếm hãng khác nhau | — |
| Cả hai: tên `.cai-loi` lộ cho người chấm | Nên sửa | Đã sửa | Đúng. Gửi dưới tên thường, phiếu cất riêng | — |
| Cả hai: bảng C2 thiếu lớp 4, thiếu lớp 5 khi đổi quyền; chấm lại ra Chặn thì không rõ làm gì | Nên sửa | Đã sửa | Đúng. Chấm lại còn Chặn thì chưa đạt; không chấm lại phải ghi "giữ kết quả" kèm bằng chứng; lệnh `kiem` đối chiếu | — |
| Claude: người chấm vào giữa lớp không nhận phiếu nào | Nên sửa | Đã sửa, khác cách đề nghị | Nhận mọi phiếu lượt trước làm bàn giao. Không tính lại từ lượt 1, vì lớp vẫn chỉ đóng khi lượt cuối của mọi người chấm hết Chặn | — |
| Claude: câu "AI không thấy" vượt căn cứ | Nên sửa | Đã sửa | Đúng. Ghi thành giả định, nói rõ bản sao không phải hàng rào | — |
| Claude: lớp 4 chỉ có Claude chấm bản của Claude | Nên sửa | Đã sửa | Đúng. Mặc định giao ChatGPT. Lớp 6 khi Gemini hết lượt: Claude và ChatGPT | — |
| Claude: `de-tho.md` nguyên văn mâu thuẫn cổng dữ liệu. ChatGPT: thứ phát sinh giữa các lượt chưa qua cổng | Nên sửa | Đã sửa | Đúng. Che có đánh dấu; cổng áp cho tổng hợp, phiếu, ảnh; lệnh quét thêm dạng khoá bí mật | — |
| Claude: `bep-truong.md` D khác C5 | Nên sửa | Đã sửa | Trỏ về C5 | — |
| ChatGPT: đề chấm lẫn hàng "2 · Làm" với "2 · Logic" | Nên sửa | Đã sửa | Đúng, đã thấy trong đề gửi đi. Chỉ lấy hàng trong phần B | — |
| ChatGPT, lỗi cũ: chưa có đường bàn giao bản chạy ERP | Chưa đóng | Sửa một phần | Đề có mục bàn giao; lệnh từ chối bước Làm với phần mềm cho tới khi có bước bàn giao. Lệnh mở cụ thể vẫn chờ biết nền tảng ERP | — |
| ChatGPT, lỗi cũ: lớp 4 có thể thiếu tài liệu gốc | Chưa đóng | Đã sửa | Mục 8 bắt buộc có dòng tài liệu gốc; lệnh từ chối khi file chưa có trên Git | — |
| ChatGPT, lỗi cũ: chọn số người làm lệch luật | Chưa đóng | Đã sửa | Luật nói rõ ít nhất hai hãng, lệnh mặc định hai hãng, thêm Gemini khi còn lượt | — |
| ChatGPT, lỗi cũ: mục G vẫn quy ngay về lớp để lọt | Đóng sai | Đã sửa | Tầng 5 và G tìm nguyên nhân trước | — |
| Claude: ai làm khi sửa chính quy trình | Gợi ý | Đã sửa | Thêm ngoại lệ, bù bằng hãng khác ở mọi lớp | — |
| Claude: file đã xoá làm `tar` lỗi | Gợi ý | Đã sửa | Bỏ qua file không còn trên máy | — |

Ngoài phiếu, theo lời mới của Minh về ra đề: thêm `quy-trinh/ra-de.md`, `mau/ke-hoach.md`, mẫu đề mới, bảng Chất lượng đề. Lệnh có bài thử `cong-cu/thu-chay-viec.sh`: 49 phép thử đạt.

## Lớp 0 · Đề · lượt 1

**Bản được chấm:** de-bai · mã c793e184 · **Phiếu:** `luot-1-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Tài khoản tác vụ trong lời Minh không rõ thuộc việc này hay việc sau | Chặn | Đã sửa | Đúng, đề đã bỏ sót một ý Minh nói ngay câu đầu. Mục 2 ghi rõ phần làm, phần không làm, việc sau | 1 |
| Tiêu chí chạy thử đạt được mà chưa có ca chạy trọn; thành công lại dựa vào việc ERP chưa chốt | Chặn | Đã sửa | Đúng. Ca chạy trọn là chính việc này, không chờ ERP | 1 |
| Tiêu chí chặn trình bản cuối còn hở: phiếu đúng mã nhưng còn Chặn, hoặc chưa đủ lượt | Chặn | Đã sửa | Đúng ở câu chữ của đề. Lệnh `kiem` đã chặn cả ba trường hợp, nay thành tiêu chí có ca thử | 1 |
| Lựa chọn thiết kế lẫn với quyết định của Minh; chưa ghi Mun soi ở đâu | Nên sửa | Đã sửa | Đúng. Thêm hai dòng ở mục 4, một dòng ở mục 5 | — |

Ngoài phiếu: bộ quét khoá bí mật của lệnh đã dừng lượt 3 lớp Logic vì bài thử chứa một khoá giả viết liền. Đã tách chuỗi khoá giả, không nới bộ quét.

## Lớp 0 · Đề · lượt 2

**Bản được chấm:** de-bai · mã ccff4a84 · **Phiếu:** `luot-2-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Chấm bù không chứng minh được thứ tự từ đầu; chưa đo khả năng bắt lỗi | Chặn | Đã sửa, không chạy lại từ đầu | Đúng. Đề nói rõ giới hạn của bằng chứng: thứ tự do lệnh ép, có ca thử; ca thật đúng thứ tự là việc kế tiếp, quy trình ghi trạng thái bản thử. Thêm tiêu chí kiểm người chấm bằng lỗi cài. Chạy lại từ đầu cho chính tài liệu này tốn khoảng 30 lượt mà bản làm sẽ trùng bản đang có | 1 |
| Tiêu chí bắt đủ 3 lượt ở mọi lớp trong khi lớp 3 được miễn | Chặn | Đã sửa | Đúng. Ghi rõ điều kiện miễn và ca thử | 1 |
| Ghi Mun chấm mọi lớp như lời Minh đã chốt; chưa nói năm tầng bàn giao gì | Nên sửa | Đã sửa | Đúng. Lời Minh ứng với ba lượt lớp 2, phần còn lại là lựa chọn thiết kế | — |
| Muốn kết luận "tốt hơn" phải so hai cách | Nên sửa | Đã sửa | Đúng. Bỏ kết luận so sánh, chỉ theo dõi | — |
| Dòng rơi ra ngoài bảng | Gợi ý | Đã sửa | — | — |

## Lớp 2 · Logic · lượt 3

**Bản được chấm:** ban-gop-2 · mã c745d180 (quy trình 5.1, lần đầu có phần ra đề) · **Phiếu:** `luot-3-ban-gop-2-boi-claude.md`, `luot-3-ban-gop-2-boi-codex.md` · **Sau khi sửa:** quy trình 5.2

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: dòng "giữ kết quả" là lời khai của bếp trưởng | Chặn | Đã sửa | Đúng. Bỏ hẳn lời khai. Thay bằng phiếu đối chiếu do hãng khác Claude đọc phần khác nhau rồi kết luận từng lớp. Đề nghị của Claude bắt lớp 7 chấm lại mọi lần được thay bằng cách này, vì phiếu đối chiếu đã là một người ngoài đọc đúng phần đổi | Chưa lớp nào đóng |
| Cả hai: đề đổi mà phiếu các lớp sau vẫn còn giá trị | Chặn | Đã sửa | Đúng. Mã phiên bản gồm cả mã đề. `lam` và mọi lượt kiểm lớp 0 trên đề hiện tại | — |
| ChatGPT: phiếu thiếu bảng được đếm là 0 Chặn. Claude: "Chặn (cũ)" không được đếm | Chặn | Đã sửa | Đúng. Phiếu sai khung hoặc có mức lạ bị loại; mọi ô bắt đầu bằng Chặn đều đếm | — |
| ChatGPT: file đổi giữa lúc chấm, ảnh không nằm trong mã | Chặn | Đã sửa | Đúng. Gửi từ bản chụp theo mã; lớp 6 thêm mã ảnh; `kiem` so bản gộp với file gốc | — |
| ChatGPT: AI hết lượt giữa chừng thì không đổi được người; lớp 6, 7 lệch lượt | Chặn | Đã sửa | Đúng. Đổi người ngay trong lượt; kiểm điều kiện cả hai lớp trước khi gọi | — |
| ChatGPT: một bản làm do `lam` tạo bị rẽ vào chấm chéo | Chặn | Đã sửa | Đúng. Chọn nhánh theo số bản làm; luôn có người chấm khác người làm | — |
| Cả hai: sau lượt 5 không có lối ra; đổi người mà bản không đổi thì bị từ chối | Chặn | Đã sửa | Đúng. Dòng "mở lượt" kèm điều đã đổi | — |
| Cả hai: luật ra đề bước 5 trái luật bếp trưởng B; "5 dòng" và "5 việc" | Nên sửa | Đã sửa | Một luật ở `bep-truong.md` B, mốc là 5 việc cùng loại | — |
| Cả hai: kiểm nguồn bỏ qua file ở thư mục gốc | Nên sửa | Đã sửa | Đúng | — |
| ChatGPT: chưa có đường đưa bản chạy tới người chấm | Nên sửa | Sửa một phần | Hồ sơ bàn giao `mau/ban-giao.md` là bản được chấm, commit nằm trong hồ sơ nên gắn được phiên bản. Phần lệnh chờ Minh chốt nền tảng ERP; lệnh từ chối loại việc này tới lúc đó | — |
| ChatGPT: kiểm lỗi cài không qua kiểm hai hãng | Nên sửa | Không sửa | Đây là phép đo từng người chấm, hai hãng không có nghĩa. Đã ghi rõ ngoại lệ ở phần E | — |
| Claude: lệnh không chặn lớp chỉ có Claude chấm | Nên sửa | Đã sửa | Đúng | — |
| Claude: thêm file luật mới giữa lớp 2, chưa có luật cho lời Minh nói thêm | Nên sửa | Đã sửa | Luật C7. Ở việc này phần ra đề được tính lượt 1 là lượt 3 của lớp 2, nên lớp 2 chỉ đóng sớm nhất sau lượt 5 | — |
| ChatGPT: bản sao chứa mọi file Git | Gợi ý | Không sửa | File đã lên Git nằm ở repo công khai, nên không có gì cần giấu người chấm; cắt bớt lại dễ thiếu căn cứ | — |

Thứ tự chấm bù: lớp 0 và lớp 2 chạy xen kẽ, lớp 1 chạy khi lớp 0 đã đóng. Trước khi mở lớp 4, cả ba lớp phải có kết quả cho cùng một bản và một đề. Bài thử lệnh: 71 phép thử đạt.

## Lớp 0 · Đề · lượt 3

**Bản được chấm:** de-bai · mã 42873466 · **Phiếu:** `luot-3-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Không rõ Minh duyệt bản thử hay duyệt để áp dụng rộng | Chặn | Đã sửa | Đúng. Mục 1 ghi quyết định Minh cần đưa ra và điều kiện hết bản thử | 1 |
| Lỗi cài bắt được 0 vẫn đạt; tiền nghiệm viện nhầm `kiem` | Nên sửa | Đã sửa | Đúng. Ghi từng lỗi, xử lý khi lọt, thử lại | 1 |
| Thiếu phép kiểm ba phiếu của Mun ở lớp 2; chưa giải thích ba lượt | Nên sửa | Đã sửa | Đúng | 1 |
| Không rõ phải chứng minh Gemini tới mức nào | Nên sửa | Đã sửa | Cách gọi và thay người thử bằng AI giả, lượt thật ở việc kế tiếp | 1 |

## Lớp 0 · Đề · lượt 4

**Bản được chấm:** de-bai · mã 20dbb853 · **Phiếu:** `luot-4-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Điều kiện hết bản thử chưa đòi kết quả bắt lỗi | Chặn | Đã sửa | Đúng. Bốn điều kiện ở mục 1; để trình bản thử thì lớp thử lại không được lọt lỗi cài mức Chặn | 1 |
| Việc kế tiếp chưa có điều kiện chọn; Gemini có giữ trạng thái bản thử không | Nên sửa | Đã sửa | Tài liệu vận hành thật, chưa phải phần mềm. Gemini là phép kiểm bổ sung | 1 |
| Bài thử chưa gọi thẳng `kiem` cho từng điều kiện | Nên sửa | Đã sửa | Thêm ca thiếu lượt và ca còn Chặn, mỗi ca hỏng đúng một điều | 1, 2 |
| Danh sách đầu ra chung chung; bằng chứng Gemini giả không có ở mục 7 | Nên sửa | Đã sửa | Liệt kê 18 file; AI giả từ chối khi không được gọi bằng `-p` | 1 |

## Lớp 0 · Đề · lượt 5

**Bản được chấm:** de-bai · mã 53adb09a · **Phiếu:** `luot-5-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Điều kiện hết bản thử có trong đề, chưa có trong quy trình bàn giao | Chặn | Đã sửa | Đúng. Thêm phần H vào quy trình, đề trỏ về đó, thêm tiêu chí | 1, 2 |
| Không rõ ai cho chạy việc thử tiếp theo | Nên sửa | Đã sửa | Minh, ghi ở `de-tho.md` của việc đó | 1, 2 |
| Một ca tài liệu không đủ để áp dụng cho phần mềm | Nên sửa | Đã sửa, thu hẹp phạm vi | Đúng. Tách mốc thử phần mềm ra ngoài | 1, 2 |
| Chưa thử chiều chính Gemini hết lượt | Nên sửa | Đã sửa | Thêm ca thử | 1 |

- Lớp 0 · mở lượt 6 · thu hẹp phạm vi: áp dụng rộng chỉ gồm việc ra tài liệu, phần mềm ERP tách thành mốc thử riêng

## Lớp 0 · Đề · lượt 6

**Bản được chấm:** de-bai · mã 1ff55681 · **Phiếu:** `luot-6-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Chấm bù cũng tạo được đủ bằng chứng như chạy đúng thứ tự | Chặn | Đã sửa | Đúng. Lệnh tự ghi `so-chay.txt` có giờ, bước và mã. Sổ của việc này chỉ có từ lượt 7 lớp 0 trở đi, nên việc này không được dùng làm bằng chứng cho điều 1 | 1, 2 |
| Ca thay Gemini chưa thử ở lớp 6 chạy kèm lớp 7 | Nên sửa | Đã sửa | Thêm ca thử | 1 |

- Lớp 0 · mở lượt 7 · thêm căn cứ mới: sổ chạy do lệnh tự ghi, thay cho việc chỉ dựa vào phiếu

## Lớp 0 · Đề · lượt 7

**Bản được chấm:** de-bai · mã ff4aacbf · **Phiếu:** `luot-7-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Có thể chạy `lam` đúng lúc rồi đem bản soạn trước ra chấm | Chặn | Sửa phần ghi nguồn, không làm phần chống tráo | Ghi nguồn bản gộp là đúng, vì quên ghi là lỗi dễ gặp. Còn tình huống nêu trong phiếu chỉ xảy ra khi bếp trưởng cố ý tráo bản; không hồ sơ tự khai nào chặn được việc đó. Quy trình ghi rõ giả định này và định nghĩa Chặn theo tình huống dùng bình thường | 1, 2 |
| Chưa có bằng chứng Minh dùng tài liệu thật | Nên sửa | Đã sửa | `mau/ket-qua.md` có dòng "Dùng vào việc" | 1 |
| Tên ca thử nói quá điều nó kiểm | Gợi ý | Đã sửa | — | — |

- Lớp 0 · mở lượt 8 · đổi căn cứ: ghi giả định hồ sơ chống nhầm, không chống cố ý làm giả

## Lớp 0 · Đề · lượt 8

**Bản được chấm:** de-bai · mã e8fa55b6 · **Phiếu:** `luot-8-de-bai-boi-codex.md` · không còn lỗi Chặn

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Mở nhầm bản nháp cũ cùng tên mà không biết | Nên sửa | Đã sửa trong quy trình, đề giữ nguyên | Ghi thêm mã của bản gộp vừa lập | 1, 2 |
| Áp dụng rộng cho tài liệu vận hành hay mọi tài liệu | Nên sửa | Đã sửa trong quy trình, đề giữ nguyên | Phần H ghi chỉ gồm tài liệu vận hành; đề trỏ về phần H | 1, 2 |
| Tiêu chí luật ra đề mới kiểm sự có mặt | Nên sửa | Không sửa đề | Hồ sơ đề của việc này đã có đủ các thứ phiếu nêu (mục 1, 5, 7) và lớp 1 đọc được. Ví dụ từ việc thật sẽ thành đề mẫu theo bước 8 của luật ra đề | — |

- Lớp 0 · đóng · de-bai · mã e8fa55b6-23e1df5b

Từ quy trình 5.3, mã lớp 0 thêm mã của lời gốc. `de-tho.md` không đổi trong cả 8 lượt, nên mã 23e1df5b được thêm vào đầu các phiếu và danh sách phiếu của lớp 0; nội dung phiếu giữ nguyên. Kiểm được bằng Git: `de-tho.md` sửa lần cuối ở commit 7bc8c9b, trước khi lượt 1 lớp 0 chạy.

## Lớp 1 · Đúng đề · lượt 1

**Bản được chấm:** ban-gop-1 · mã ccb620aa-e8fa55b6 · **Phiếu:** `luot-1-ban-gop-1-boi-codex.md`

`ban-gop-1.md` của lần chấm bù lập bằng `gop-file.sh` từ các file hiện tại, cùng nội dung với `ban-gop-2.md`. Không dùng bản 4.0, vì ba lượt phải rơi vào bản sẽ trình.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Một phiếu chấm lại lớp 0 đủ để `lam` giao việc | Chặn | Đã sửa | Đúng theo đề. `lam` đòi lớp 0 đóng trên đúng đề và đúng lời gốc, có ca thử | 2 |
| Chấm lại trên đúng mã đã đóng ra Chặn mà `kiem` bỏ qua | Chặn | Đã sửa | Đúng. Xét phiếu chấm lại trước, có ca thử | 2 |
| Dòng miễn lớp 3 còn sót cho qua dù đề có tri thức nghề | Chặn | Đã sửa | Đúng. Đối chiếu mục 8 của đề hiện tại, có ca thử | 2 |
| Chưa thấy ba phiếu của ChatGPT ở lớp 2 | Chặn | Không sửa bản, chỉ ra bằng chứng | Phiếu có sẵn, lượt 1 không gửi kèm: `cham/lop-2/luot-1-ban-gop-1-boi-codex.md` (bản 4.0), `luot-2-ban-gop-2-boi-codex.md` (mã 92ef086a, bản 5.0), `luot-3-ban-gop-2-boi-codex.md` (mã c745d180, bản 5.1), `luot-4-ban-gop-2-boi-codex.md` (mã ccb620aa, bản 5.2). Bốn bản khác nhau, xử lý từng lượt ghi ở các mục Lớp 2 trong file này | — |
| Ca thử bản cuối đổi làm lệch nhiều lớp cùng lúc | Nên sửa | Đã sửa | Thêm ca chỉ một lớp đóng trên mã khác. Bài thử in "Đạt 99 · trượt 0" | — |

## Lớp 2 · Logic · lượt 4

**Bản được chấm:** ban-gop-2 · mã ccb620aa-e8fa55b6 (quy trình 5.2) · **Phiếu:** `luot-4-ban-gop-2-boi-claude.md`, `luot-4-ban-gop-2-boi-codex.md` · **Sau khi sửa:** quy trình 5.3

Claude: không còn Chặn. ChatGPT: 6 Chặn. Theo luật C4, xét từng lỗi theo căn cứ, không theo việc hãng kia không thấy.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Bảng cụt được tính là 0 Chặn | Chặn | Đã sửa | Đúng, đã tái hiện. Đòi đúng tiêu đề, đủ cột, có dòng Chặn. Phiếu chỉ vào `cham/` sau khi qua kiểm này, nên lúc đóng lớp không kiểm khung lại từng lượt cũ | 1 |
| Lời gốc đổi mà mã lớp 0 giữ nguyên; chấm lại chạy khi lớp 0 chưa có kết quả | Chặn | Đã sửa | Đúng | 1 |
| Ảnh thay giữa lượt; đối chiếu lớp 6 chỉ trên chữ. Claude: ảnh không gắn với bản được chụp; Markdown chấm chữ thô | Chặn | Đã sửa | Đúng. Chụp ảnh theo mã, `anh/nguon.txt`, lớp 6 luôn cần ảnh và luôn chấm lại | 1 |
| Đối chiếu dừng khi đề đổi; nhãn Giữ không cần căn cứ; thay đổi bắt buộc vẫn được Giữ. Claude: đối chiếu lại để xin kết luận khác | Chặn | Đã sửa, trừ một ý | Lỗi dừng là lỗi thật, đã thử. Bắt có căn cứ, và Chấm lại thì không đối chiếu nữa. Không để máy tự phân loại thay đổi: người đối chiếu nhận bảng C2 và là người ngoài, máy không phân biệt được đổi quyền với đổi chữ | 1 |
| Từ lượt 2 chỉ kiểm lớp 0; phần mới muộn tính cả lượt cũ. Claude: cùng ý ở C7 | Chặn | Sửa phần tính lượt, giữ phần kiểm | C7 áp cho mọi phần mới, lệnh đòi đủ 3 lượt từ mốc. Các lớp trước vẫn được kiểm khi mở lớp sau và ở `kiem`, nên không bản nào tới Minh mà thiếu; kiểm ở từng lượt chỉ tốn thêm | 1 |
| Lớp 6, 7 lệch lượt khi bị ngắt; bù trên bản đã đổi. Claude: lớp 6 kẹt khi lớp 7 đã xong | Chặn | Đã sửa | Đúng. Mở sổ cả hai trước khi gọi, bù trên bản chụp của lượt, lớp đã xong thì không chạy thêm | 1 |
| Chấm chéo chỉ có Claude | Nên sửa | Đã sửa | Đúng | — |
| Miễn lớp 3 không theo đề mới | Nên sửa | Đã sửa | Như lớp 1 | — |
| Số phụ bếp cho việc khám phá sau mốc 5 việc | Nên sửa | Đã sửa | Luật ở `bep-truong.md` B xếp theo thứ tự xét, `ra-de.md` chỉ trỏ về | — |
| Claude: lớp 1 chấm bù trên bản nào | Nên sửa | Đã sửa | Ghi ở mục Lớp 1 lượt 1 phía trên | — |
| Claude: chi phí 30 lượt thấp hơn thực tế | Nên sửa | Đã sửa | Dự trù 40 đến 50 | 1 |
| Claude: sơ đồ ghi lượt 5 là trần | Nên sửa | Đã sửa | — | 6 |
| Đường dẫn có đuôi lạ; file sửa dở trên máy chưa qua cổng | Gợi ý | Đã sửa | Nhận mọi đuôi file; tên file trong repo không có dấu cách theo `AGENTS.md` mục 3; quét khoá cả bản sao | 5 |
| Claude: câu ở F nói quá; mã ảnh theo đường dẫn tuyệt đối | Gợi ý | Đã sửa | — | — |

- Lớp 2 · tính lượt từ 4 · phần H, sổ chạy, câu định nghĩa lỗi Chặn ở luật D (vào bản ở lượt 4)

## Lớp 1 · Đúng đề · lượt 2

**Bản được chấm:** ban-gop-1 · mã d6a66de4-e8fa55b6 · **Phiếu:** `luot-2-ban-gop-1-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Chấm lại đúng đề đã đóng ra Chặn mà `lam` vẫn giao | Chặn | Đã sửa | Đúng. `lam` và mọi bước khác dùng chung một điều kiện cho lớp 0, có ca thử | 2 |
| Kết quả đã bị bác ở bản A vẫn được đối chiếu sang bản B | Chặn | Đã sửa | Đúng. Mã bị bác không còn làm gốc đối chiếu, có ca thử | 2 |
| Không mở được ba phiếu của ChatGPT ở lớp 2 | Chặn | Đã sửa | Đúng, người chấm không có file. `bang-chung.txt` gửi kèm phiếu và file này cho lớp 1 | — |
| Ca thử lời gốc chạy trên đề đã đổi | Nên sửa | Đã sửa | Đúng | — |

## Lớp 2 · Logic · lượt 5

**Bản được chấm:** ban-gop-2 · mã d6a66de4-e8fa55b6 (quy trình 5.3) · **Phiếu:** `luot-5-ban-gop-2-boi-claude.md`, `luot-5-ban-gop-2-boi-codex.md` · **Sau khi sửa:** quy trình 5.4

Claude: không còn Chặn. ChatGPT: 6 Chặn, đều ở lệnh chạy.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lớp 0 có hai điều kiện khác nhau ở hai đường | Chặn | Đã sửa | Đúng. Lớp 0 phải đóng lại trên đúng đề và lời gốc mới | 1 |
| Mốc đã bị bác vẫn dùng; Giữ trái bảng C2 | Chặn | Đã sửa | Đúng. Lượt 4 em không nhận ý "máy áp bảng C2"; nay nhận, vì người đối chiếu chỉ cần ghi số dòng gặp phải, phần còn lại máy áp được | 1 |
| Bảng thiếu dòng phân cách | Chặn | Đã sửa | Đúng. Khung được kiểm trước khi phiếu vào `cham/`, nên không kiểm lại từng lượt cũ; phiếu lượt 1 lớp 2 có trước khi có khung | 1 |
| Quên chép ảnh; người chấm chưa xem ảnh mà vẫn đạt; kiểm và chụp ảnh ở hai thời điểm | Chặn | Đã sửa | Đúng. Kiểm trên bộ đã chụp, đủ hai khổ, phiếu ghi tên từng ảnh | 1 |
| Ngắt giữa hai lần mở sổ lớp 6, 7 | Chặn | Đã sửa | Đúng. Ghi cặp lượt vào một file trước khi mở sổ, có ca thử ngắt thật | 1 |
| Lớp 1 chạy khi chưa có bước Làm | Chặn | Đã sửa | Đúng. Phải có bản làm từ `lam`, hoặc ghi rõ là chấm bù | 1 |
| C3 và lệnh mô tả thời điểm kiểm khác nhau (cả hai hãng) | Nên sửa | Đã sửa | Viết theo đúng điều lệnh làm | — |
| `diff` hỏng thật bị nuốt lỗi | Nên sửa | Đã sửa | Đúng | — |
| Nguồn đổi nội dung mà mã giữ nguyên | Nên sửa | Đã sửa | Đúng. Mã đề gồm mã từng nguồn | 1 |
| Claude: C5 trái C7 khi đếm lượt | Nên sửa | Đã sửa | Đếm từ phần mới nhất | — |
| Claude: khoá Chấm lại chỉ theo mã mới | Nên sửa | Đã sửa | Khoá theo lớp và bản gốc | — |
| Nguồn không đuôi; dữ liệu khách trong file sửa dở | Gợi ý | Sửa ý đầu | Dòng Tài liệu gốc, Tri thức nghề nhận mọi tên. Dữ liệu khách không có mẫu để máy bắt, nên thuộc cổng dữ liệu do bếp trưởng kiểm | 5 |
| Claude: lời khai về `de-tho.md`; phạm vi phần H hẹp hơn đề | Gợi ý | Đã sửa | Ghi commit; ghi lý do ở phần H | — |

- Lớp 1 · chấm bù · ban-gop-1.md lập bằng gop-file.sh từ các file hiện tại trong repo; việc này không được tính là chạy đúng thứ tự

Phiếu có trước khi lệnh đặt khung chặt (quy trình 5.5) được đánh dấu `khung-cu` trong danh sách phiếu: `lop-2/luot-1-ban-gop-1-boi-codex.md`. Không phiếu nào trong số này là lượt cuối dùng để đóng lớp.

## Lớp 1 · Đúng đề · lượt 3

**Bản được chấm:** ban-gop-1 · mã xem đầu phiếu · **Phiếu:** `luot-3-ban-gop-1-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Dòng Giữ thừa trong phiếu đối chiếu được tính cho lớp không giao | Chặn | Đã sửa | Đúng. Chỉ lưu dòng của lớp được giao, có ca thử | 2 |
| Phiếu báo không mở được ảnh vẫn đạt | Chặn | Đã sửa | Đúng. Phiếu phải ghi "đã mở" cho từng ảnh, có ca thử | 2 |
| `lam` đọc lại đề sau khi đã kiểm | Chặn | Đã sửa | Đúng. Chụp một lần, dùng cùng bản chụp để kiểm, gửi và ghi sổ | 2 |
| Ca thử chưa kiểm phiếu Giữ lưu trước khi bản gốc bị bác | Nên sửa | Đã sửa | Đúng trình tự phiếu nêu: giữ được, rồi bác bản gốc, `kiem` từ chối | — |

## Lớp 2 · Logic · lượt 6

**Phiếu:** `luot-6-ban-gop-2-boi-claude.md`, `luot-6-ban-gop-2-boi-codex.md` (quy trình 5.4) · **Sau khi sửa:** quy trình 5.5

Claude: không còn Chặn, lượt thứ ba liên tiếp. ChatGPT: 5 Chặn, đều ở lệnh chạy.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lớp 1 nhận bản làm theo đề cũ | Chặn | Đã sửa | Đúng. `lam` ghi đề đã dùng; khác đề hiện tại thì làm lại hoặc ghi chấm bù | 1 |
| Cả hai: nhiều gốc đối chiếu nên lách được kết luận Chấm lại | Chặn | Đã sửa tận gốc | Đúng. Mỗi lớp chỉ còn một gốc là lần chấm sạch gần nhất, và kết luận Chấm lại khoá theo lớp | 1 |
| Nguồn đổi giữa lượt; người đối chiếu không thấy nội dung nguồn đổi | Chặn | Đã sửa | Đúng. Nguồn chụp theo mã, gửi kèm phần khác nhau của từng nguồn | 1 |
| Phiếu báo chưa mở ảnh vẫn đạt; lỗi cài lớp 6 dùng ảnh bản sạch | Chặn | Đã sửa | Đúng | 1 |
| Lệch số cột; lượt cũ chưa kiểm khung | Chặn | Đã sửa | Đúng. Đúng năm cột; mọi lượt đều kiểm khung, phiếu cũ đánh dấu ngoại lệ | 1 |
| `lam` đọc lại đề | Nên sửa | Đã sửa | Như lớp 1 | — |
| Đo lại ghi đè phiếu lỗi cài | Nên sửa | Đã sửa | Phiếu theo mã bản | — |
| Claude: trần 5 lượt không xét còn Chặn | Nên sửa | Đã sửa | Đúng cả hai chiều, có ca thử | 1 |
| Claude: C1 nói mã lớp 0 chưa rõ; ca thử có vế thừa | Gợi ý | Đã sửa | — | — |

- Lớp 2 · mở lượt 7 · đổi căn cứ: quy trình phần F ghi điều kiện để lệnh bảo đảm đúng. Lượt này chưa tách phần nào; dòng cũ ghi nhầm là thu hẹp, Claude chỉ ra ở lượt 7

## Lớp 1 · Đúng đề · lượt 4

**Phiếu:** `luot-4-ban-gop-1-boi-codex.md` (quy trình 5.5)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Phiếu báo không mở được ảnh nhưng trích cụm "đã mở" vẫn đạt | Chặn | Đã sửa | Đúng. Chỉ đọc mục Ảnh đã xem, có câu báo chưa mở được là loại, có ca thử | 2 |
| Bị ngắt giữa lúc lưu phiếu đối chiếu thì mất khoá Chấm lại | Chặn | Đã sửa | Đúng. Ghi khoá trước, lưu phiếu sau | 2 |
| Ca thử chưa xác nhận phiếu bác có thật | Nên sửa | Đã sửa | Đúng | — |

## Lớp 2 · Logic · lượt 7

**Phiếu:** `luot-7-ban-gop-2-boi-claude.md`, `luot-7-ban-gop-2-boi-codex.md` (quy trình 5.5) · **Sau khi sửa:** quy trình 5.6

Claude: không còn Chặn, lượt thứ tư liên tiếp. ChatGPT: 4 Chặn, đều ở lệnh chạy.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Nguồn đổi sau bước Làm, hoặc đề đổi sau lượt 1 lớp 1, bản làm cũ vẫn được nhận | Chặn | Đã sửa | Đúng. So cả đề, lời gốc, nguồn ở mọi lượt lớp 1, có ca thử | 1 |
| Tiêu chuẩn chấm đổi mà mã giữ nguyên | Chặn | Đã sửa | Đúng, và hay gặp: Minh góp ý là tiêu chuẩn đổi. Mã đề gồm mọi file `tieu-chuan/` | 1 |
| Nguồn bị bỏ hoặc mất bản chụp, người đối chiếu không thấy | Chặn | Đã sửa | Đúng. So cả nguồn thêm, bỏ, sửa; mất bản chụp thì dừng | 1 |
| Phiếu ảnh tự mâu thuẫn | Chặn | Đã sửa | Như lớp 1 | — |
| Dòng phân cách sai cú pháp, nhãn lạ; ca thử gộp hai lỗi | Nên sửa | Đã sửa | Nhãn lạ nay bị loại, ca thử đã tách | — |
| Đo lại ghi đè phiếu | Nên sửa | Đã sửa | Phiếu theo mã đầy đủ và số lần đo | — |
| Ca thử khoá chưa chứng minh lệnh chạy được | Nên sửa | Đã sửa | Cùng ca có lớp được đối chiếu và lớp bị khoá | — |
| Cả hai: dòng mở lượt vì đổi người cũng dời trần; dòng thu hẹp ở lượt 7 không thu hẹp gì | Nên sửa | Đã sửa | Đúng. Đếm 5 lượt liền còn Chặn, chỉ dòng thu hẹp hoặc lượt sạch đếm lại. Đã sửa lại dòng lượt 7 | 1 |
| "1 và 3" chỉ được đọc là 1 | Nên sửa | Đã sửa | Sai cú pháp thì loại phiếu | — |
| Claude: chấm lại trên bản cũ cũng gỡ khoá; chú thích sót | Gợi ý | Đã sửa | — | — |

ChatGPT còn Chặn từ lượt 2 tới lượt 7, tức 6 lượt liền, nên theo luật C5 phải thu hẹp. Phần tách: độ bền của lệnh trước sự cố hiếm, ghi ở `viec-sau.md` kèm rủi ro. Cùng lúc, luật D thêm định mức Chặn cho lỗi của lệnh chạy. Đây là bếp trưởng đổi thước chấm chính bản của mình, nên hai người chấm cần soi riêng câu này ở lượt 8, và Minh được báo khi trình.

- Lớp 2 · thu hẹp · lượt 8 · tách độ bền của lệnh trước sự cố hiếm, ghi ở viec-sau.md mục 1

Các lỗi đã gặp thuộc phần tách này: ngắt giữa hai lần mở sổ lớp 6, 7 (lớp 2 lượt 4, 5); ngắt khi lưu phiếu đối chiếu (lớp 1 lượt 4); sửa file giữa lúc chấm (lớp 2 lượt 3, 4, 6). Các ca cụ thể này đã sửa; phần tách là những ca cùng loại chưa gặp.

## Lớp 1 · Đúng đề · lượt 5

**Phiếu:** `luot-5-ban-gop-1-boi-codex.md` (quy trình 5.6)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Dẫn file tri thức làm tài liệu tham khảo thì không được miễn lớp 3 | Chặn | Đã sửa | Đúng. Chỉ xét dòng Tri thức nghề, có ca cho qua và ca từ chối | 2 |
| Kết quả "trượt 0" chưa xác nhận được | (trong kết luận) | Đã sửa | Kết quả chạy bài thử lưu ở `ket-qua-bai-thu.txt`, gửi kèm trong `bang-chung/` | — |
| Câu trích mẫu ở mục sau được tính là xác nhận ảnh | Nên sửa | Đã sửa | Đúng, có ca thử | 2 |
| Sổ chạy không phân biệt chấm bù | Nên sửa | Đã sửa | Đúng. Sổ ghi "chấm bù", phần H xét dòng này | 2 |

## Lớp 2 · Logic · lượt 8

**Phiếu:** `luot-8-ban-gop-2-boi-claude.md`, `luot-8-ban-gop-2-boi-codex.md` (quy trình 5.6) · **Sau khi sửa:** quy trình 5.7

Claude: không còn Chặn, lượt thứ năm liên tiếp. ChatGPT: 3 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: câu định mức Chặn cho lệnh chạy là luật mới chưa đủ 3 lượt, và một vế lý do không đứng vững | Chặn | Đã bỏ câu này | Đúng. Bếp trưởng không nên đổi thước chấm giữa lúc bản của mình đang bị chấm. Bỏ luật thì không còn phần mới phải tính lượt lại; mốc giữ là lượt 4 | 1 |
| Làm lại mà lớp 1 vẫn chấm bản gộp cũ; chấm lại bỏ qua phép so | Chặn | Đã sửa | Đúng. `lam` từ chối khi còn bản gộp hay phiếu lớp 1 cũ; chấm lại lớp 1 qua cùng phép so | 1 |
| Luật ra đề đổi sau khi lớp 0 đóng; lớp 4 dùng `AGENTS.md` mà không có trong mã | Chặn | Sửa phần `AGENTS.md`, không sửa phần luật ra đề | Câu hỏi của lớp 0 là đề có đúng lời Minh không; luật ra đề đổi không làm câu trả lời cũ sai. Bắt chấm lại thì mỗi góp ý của Minh về cách ra đề sẽ mở lại mọi việc đang chạy. Quy trình C1 ghi rõ: luật mới áp cho việc sau. Lớp 0 mặc định một người chấm, nên không có hai người đọc hai bản luật trong cùng lượt | 1 |
| Ảnh: câu trích ở mục khác; cột thừa thiếu gạch; "0,3" | Nên sửa | Đã sửa | Đúng, mỗi lỗi một ca thử | — |
| Claude: dòng thu hẹp chưa chỉ ra lỗi nào thuộc phần tách; mẫu chưa rõ số lượt; chú thích sót | Gợi ý | Đã sửa | — | — |

Ngoài phiếu: lượt 8 chạy thật lộ một lỗi bài thử chưa có. Khi máy chạy nền với ngôn ngữ C, `grep` coi chữ Việt là dữ liệu nhị phân, nên nguồn chụp theo mã không được chép vào bản sao; người chấm đọc file đang có trên máy, trùng nội dung vì không file nào đổi trong lúc chấm. Đã sửa và thêm ca thử. Bài thử: 172 đạt, trượt 0.

## Lớp 2 · Logic · lượt 9

**Phiếu:** `luot-9-ban-gop-2-boi-claude.md`, `luot-9-ban-gop-2-boi-codex.md` (quy trình 5.7) · **Sau khi sửa:** quy trình 5.8

Claude: không còn Chặn, lượt thứ sáu liên tiếp. ChatGPT: 3 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Luật ra đề đổi: ngoại lệ ở 5.7 trái nguyên tắc chung (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Đã sửa, rút lại quyết định lượt 8 | Cả hai đúng: phần B ghi luật ra đề là căn cứ lớp 0. Nay luật ra đề và mẫu đề nằm trong mã lớp 0, một nguyên tắc cho mọi lớp | 0, 1 |
| Ngoại lệ đó là luật mới chưa đủ 3 lượt | Chặn | Hết, vì đã bỏ ngoại lệ | Không còn phần mới; mốc giữ ở lượt 4 | — |
| Hàng Chặn thiếu gạch mở bị bỏ qua | Chặn | Đã sửa | Đúng, có ca thử | — |
| Bản gộp lập nhầm từ bản cũ; `BAN` chấm lớp 1 khi chưa có bước làm | Nên sửa | Đã sửa | Đúng. Lệnh đòi ghi nguồn bản gộp và so mã | 1 |
| Ví dụ trong mục ảnh được tính là xác nhận | Nên sửa | Đã sửa | Khớp trọn từng mục, có ca thử | — |
| Bộ bằng chứng gửi lớp 1 không có trong mã | Nên sửa | Sửa một phần | Mã bộ bằng chứng ghi vào sổ chạy. Không đưa vào mã phiên bản, vì `tong-hop.md` đổi sau mỗi lượt sẽ làm lớp 1 mất giá trị liên tục | — |
| Claude: phần thu hẹp chưa ghi vào quy trình | Nên sửa | Đã sửa | Phần F | — |
| Claude: dòng Tri thức nghề quên dấu nháy; thiếu dấu phẩy; cột Mức ghi gộp hai hãng | Gợi ý | Đã sửa | Từ lượt này ghi mức của từng hãng | — |

**Thu hẹp phạm vi theo luật C5.** Lớp 1 còn Chặn 5 lượt liền, và từ lượt 5 lớp 2 gần như mọi Chặn đều nằm ở mã lệnh. Tách "soi mã lệnh chạy" thành việc riêng (`viec-sau.md` mục 1) và sửa đề mục 2, mục 7. Lệnh vẫn giao kèm: đã sửa theo mọi phiếu tới lượt 9, bài thử 180 ca đạt. Bản chấm từ đây gồm 15 file tài liệu. Minh được báo rõ phần tách này khi trình.

- Lớp 1 · thu hẹp · lượt 6 · tách soi mã lệnh chạy thành việc riêng, ghi ở viec-sau.md mục 1
- Lớp 2 · thu hẹp · lượt 10 · tách soi mã lệnh chạy thành việc riêng, ghi ở viec-sau.md mục 1

Đề đổi và căn cứ lớp 0 nay gồm luật ra đề, nên lớp 0 chạy thêm lượt 9 trên đề mới rồi đóng lại, trước khi lớp 1 và 2 chạy tiếp.

## Lớp 0 · Đề · lượt 9

**Phiếu:** `luot-9-de-bai-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Kết quả bài thử có thể thuộc bản lệnh cũ | Chặn | Đã sửa | Đúng. Bài thử in mã ba file lệnh, đề đòi khớp mã file đang giao | 1 |
| Phần H chưa so mã bản gộp với lần đầu đem chấm | Nên sửa | Đã sửa | Đúng. Phần H và mẫu tổng hợp | 1, 2 |
| Mục 1 vẫn ghi "việc ra tài liệu" | Nên sửa | Đã sửa | Lượt 8 em giữ nguyên đề là sai, vì đề và phần H nói hai phạm vi | 1 |
| Tiêu chí luật ra đề chỉ kiểm sự có mặt | Nên sửa | Đã sửa | Đúng. Tiêu chí bắt lần hồ sơ của chính việc này; đề thêm thứ tự làm | 1 |

## Lớp 0 · Đề · lượt 10

**Bản được chấm:** de-bai · mã f18b15a0-720c4dff · **Phiếu:** `luot-10-de-bai-boi-codex.md` · kết luận "Dùng được", không còn lỗi Chặn

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Phần Minh đọc chưa có quyết định cần đưa ra và giới hạn | Nên sửa | Đã sửa trong quy trình, đề giữ nguyên | Thêm một đoạn ở đầu quy trình, dẫn tới phần B, F, H đã có sẵn; không thêm luật mới | 1, 2 |
| Chưa có cách kiểm CLI nào sẵn sàng | Nên sửa | Đã sửa trong quy trình, đề giữ nguyên | Phần F: gọi thử một câu trước khi mở việc | 1, 2 |

- Lớp 0 · đóng · de-bai · mã f18b15a0-720c4dff

## Lớp 1 · Đúng đề · lượt 6

**Phiếu:** `luot-6-ban-gop-1-boi-codex.md` (quy trình 5.8, lần đầu chỉ gồm tài liệu)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Phần H điều 4 chỉ tính lỗi mà một lớp đáng lẽ bắt được | Chặn | Đã sửa | Đúng. Lỗi do đề hay thiếu căn cứ cũng phải sửa và thử lại. `mau/ket-qua.md` thêm cột Thử lại | 2 |
| Nhánh một bản làm không được dặn ghi nguồn | Nên sửa | Đã sửa | Đúng. Mọi nhánh ghi cả hai dòng | 2 |

## Lớp 2 · Logic · lượt 10

**Phiếu:** `luot-10-ban-gop-2-boi-claude.md`, `luot-10-ban-gop-2-boi-codex.md` (quy trình 5.8) · **Sau khi sửa:** quy trình 5.9

Cả hai hãng không còn Chặn. ChatGPT kết luận "Dùng được". Lớp chưa đóng ở lượt này, vì lớp 1 còn một lỗi Chặn phải sửa; sửa xong thì chấm lượt 11 trên cùng bản với lớp 1.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Claude: nguyên tắc chung còn hai căn cứ nằm ngoài mã | Nên sửa | Đã sửa | Luật chấm và mẫu phiếu vào mã. Bộ bằng chứng ghi rõ là ngoại lệ, kèm lý do | 1 |
| Cả hai: C2 và F nói mã lớp 0 thiếu luật ra đề, mẫu đề | Nên sửa | Đã sửa | Cùng trỏ về mã lớp 0 ở luật 1 | — |
| Claude: phần F chưa nói mã lệnh chưa được soi riêng | Nên sửa | Đã sửa | Ghi thẳng ở phần F, nơi đầu quy trình trỏ Minh tới | — |
| ChatGPT: mã nguồn bản gộp chưa chứng minh nội dung lấy từ đó | Nên sửa | Đã sửa | Chép nguyên thì so mã; gộp thì người đối chiếu mở bản làm ra so khung | 1 |
| ChatGPT: bù phiếu có thể dùng bộ bằng chứng khác | Nên sửa | Đã sửa | Chụp theo lượt, có ca thử | — |
| ChatGPT: luật bếp trưởng nói sai thời điểm gộp ở lớp 1 | Nên sửa | Đã sửa | Đúng | — |
| ChatGPT: thiếu hãng chấm thì làm gì | Nên sửa | Đã sửa | Phần F | — |
| Claude: một bản làm; "thấy lạ" chưa rõ dấu hiệu | Gợi ý | Đã sửa | — | — |

## Lớp 1 · Đúng đề · lượt 7

**Phiếu:** `luot-7-ban-gop-1-boi-codex.md` (quy trình 5.9) · kết luận "Dùng được", không còn lỗi Chặn

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lời dẫn `mau/ket-qua.md` chỉ nhắc lỗi lớp bỏ lọt | Gợi ý | Đã sửa | — | — |
| Luật bếp trưởng chưa nói nhánh một bản làm | Gợi ý | Đã sửa | Cùng lỗi ChatGPT nêu ở lớp 2 lượt 11 | 2 |

- Lớp 1 · bản gộp đầu tiên · mã 8e34c3f1, lập từ các file trong repo ở commit eb03f1c
- Lớp 1 · đóng · ban-gop-1 · mã 52f3accf-6fe178de

## Lớp 2 · Logic · lượt 11

**Phiếu:** `luot-11-ban-gop-2-boi-claude.md`, `luot-11-ban-gop-2-boi-codex.md` (quy trình 5.9)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: công thức tên bản sai khi lớp 3 được miễn | Chặn | Đã sửa | Đúng ở câu chữ. Lệnh vốn đã lấy bản gộp mới nhất và có ca thử, chỉ luật bếp trưởng viết sai | 1 |
| ChatGPT: nhiều bản làm có thể gộp nhầm bản lưu cũ, tới phần H mới phát hiện | Nên sửa | Đã sửa | Đúng. So khung trước lượt 2 lớp 1 | 1 |
| Cả hai: bằng chứng sai bị thay sau khi lớp 1 đóng thì chưa rõ làm gì | Nên sửa | Đã sửa | Bằng chứng dùng để kết luận Đạt bị sửa hoặc rút thì chấm lại lớp 1 | 1 |
| ChatGPT: hai chỉ dẫn khác nhau cho nhánh một bản làm | Nên sửa | Đã sửa | Tách hai nhánh | 1 |
| Claude: mã lớp 0 chưa gồm luật chấm và mẫu phiếu | Nên sửa | Đã ghi ngoại lệ kèm lý do | Theo cách hai trong phiếu | — |
| Claude: vế kết ở phần F; nhánh chấm bù; hai chỗ còn nói "mã đề" | Gợi ý | Đã sửa | — | — |
| Claude: sửa một khoảng trống bằng luật mới cũng nên tính lại lượt | Gợi ý | Không sửa | Người nêu khoảng trống sẽ đọc chỗ sửa ở lượt sau, và lớp chỉ đóng khi họ không còn Chặn. Tính lại từ đầu cho mỗi chỗ vá thì không lớp nào đóng được | — |

## Lớp 2 · Logic · lượt 12

**Phiếu:** `luot-12-ban-gop-2-boi-claude.md`, `luot-12-ban-gop-2-boi-codex.md` · **Sau khi sửa:** quy trình 5.10

Claude: không còn Chặn, và ghi lớp đóng được. ChatGPT: 2 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Bằng chứng nghiệm thu mất hiệu lực mà kết quả lớp 1 cũ vẫn dùng được (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Đã sửa bằng lệnh | Đúng. Bằng chứng cố định vào mã lớp 1, gồm cả ba file lệnh, nên sửa lệnh là lớp 1 phải chấm lại. Có ca thử | 1 |
| ChatGPT: không có bước lập `ban-cuoi.md` khi lớp 6, 7 không yêu cầu sửa | Chặn | Đã sửa | Đúng. Lệnh tự chép khi mở lượt 1, tài liệu ghi theo, có ca thử | 1 |
| Ngoại lệ mã lớp 0 bỏ sót dòng lớp 0 và luật D (ChatGPT: Nên sửa, Claude: Gợi ý) | Nên sửa | Đã sửa | Ghi rõ chỗ lệnh chưa tự nhận ra và việc bếp trưởng phải làm. Ở việc này, hai phần đó không đổi từ khi lớp 0 đóng ở lượt 10 | — |
| C7 đọc được hai cách; dòng lớp 1 thiếu nhánh một bản; phiên bản chưa nâng; mẫu thiếu hai dạng dòng | Gợi ý | Đã sửa | — | — |

## Lớp 2 · Logic · lượt 13

**Phiếu:** `luot-13-ban-gop-2-boi-claude.md`, `luot-13-ban-gop-2-boi-codex.md` (quy trình 5.10) · **Sau khi sửa:** quy trình 5.11

Claude: không còn Chặn. ChatGPT: 2 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| `ban-cuoi.md` chỉ có khi mở lượt 1, mà ảnh phải chụp từ bản này trước lượt 1 (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Đã sửa | Đúng, lỗi do lần sửa lượt 12 sinh ra. Lệnh riêng `lap-cuoi` chạy trước khi chụp, có ca thử từ lúc chưa có bản cuối tới `kiem` | 1 |
| ChatGPT: phiếu hay bằng chứng đã dùng bị bác mà lần đóng cũ vẫn có giá trị | Chặn | Đã sửa tận gốc | Đúng. Một dòng "mở lại" cho mọi lớp và mọi lý do, lệnh từ chối từ lúc có dòng này, có ca thử | 1 |
| ChatGPT: luật D hay dòng lớp 0 đổi thì lúc nào ngưng dùng lần đóng cũ | Nên sửa | Đã sửa | Cùng cơ chế "mở lại" | — |
| Claude: chữ "ví dụ"; bằng chứng đổi có được đối chiếu không; phiên bản luật bếp trưởng | Gợi ý | Đã sửa | — | — |

## Lớp 2 · Logic · lượt 14

**Phiếu:** `luot-14-ban-gop-2-boi-claude.md`, `luot-14-ban-gop-2-boi-codex.md` (quy trình 5.11) · **Sau khi sửa:** quy trình 5.12

Claude: "Dùng được", không còn Chặn hay Nên sửa. ChatGPT: 1 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: đóng lại trên cùng mã thì phiếu Giữ cũ sống lại | Chặn | Đã sửa | Đúng. Phiếu Giữ ghi số lần mở lại của từng lớp, lệch số là hết giá trị; phiếu chấm lại cũ được cất riêng. Có ca thử đúng trình tự phiếu nêu | 1 |
| ChatGPT: "mở lại" có đủ để chạy thêm lượt không | Nên sửa | Đã sửa | Đủ. Ghi ở C1 và mẫu, có ca thử | — |
| Claude: danh sách từ chối thiếu "mở lại"; `bang-chung.txt` chưa nói loại nào vào mã | Gợi ý | Đã sửa | — | — |

## Lớp 2 · Logic · lượt 15

**Phiếu:** `luot-15-ban-gop-2-boi-claude.md`, `luot-15-ban-gop-2-boi-codex.md` (quy trình 5.12) · **Sau khi sửa:** quy trình 5.13

Claude: "Dùng được". ChatGPT: 1 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: bản sửa phạm vi sau khi Minh duyệt có thể được dùng mà Minh chưa duyệt lại | Chặn | Đã sửa | Đúng, và là lỗi thiết kế quan trọng nhất lớp này tìm ra ở các lượt sau: quyền duyệt là của Minh. Mọi sửa đổi nghĩa đều trình lại; sửa câu chữ thì báo | 1 |
| ChatGPT: tiêu chuẩn chấm đổi mà bản giữ nguyên thì lớp liên quan có thể được Giữ | Nên sửa | Đã sửa bằng lệnh | Đúng. Lệnh tự nhận file tiêu chuẩn nào đổi và buộc lớp đó chấm lại, có ca thử | — |
| Cả hai: F và C1 nói khác nhau về dòng "mở lại" | Nên sửa | Đã sửa | — | — |
| Claude: "phiếu chấm lại" đọc được hai cách; chạy thêm lượt trên bản nào | Gợi ý | Đã sửa | — | — |

ChatGPT còn Chặn 5 lượt liền (11 tới 15), nên theo luật C5 phải thu hẹp. Lỗi của năm lượt này: tên bản khi miễn lớp 3, bằng chứng bị rút, thứ tự lập bản cuối, phiếu Giữ sau khi mở lại, sửa sau khi Minh duyệt. Tất cả đã sửa. Phần tách là việc liệt kê cho hết các tình huống hồ sơ hỏng (`viec-sau.md` mục 4); thay vào đó quy trình có luật C8: chưa có luật thì chọn cách chặt hơn.

Dòng cũ, không còn hiệu lực: thu hẹp cho lượt 16, tách việc liệt kê hết tình huống hồ sơ hỏng sau khi đóng, ghi ở viec-sau.md mục 4; luật C8 làm mặc định

## Lớp 2 · Logic · lượt 16

**Phiếu:** `luot-16-ban-gop-2-boi-claude.md`, `luot-16-ban-gop-2-boi-codex.md` (quy trình 5.13) · **Sau khi sửa:** quy trình 5.14

Claude: "Dùng được". ChatGPT: 2 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: mẫu kết quả miễn duyệt lại rộng hơn luật C6. Claude: ngoại lệ dựa trên lời khai | Chặn | Đã sửa bằng cách bỏ ngoại lệ | Đúng. Mọi bản đổi sau khi Minh duyệt đều trình lại | 1 |
| Luật C8 là phần mới, chưa đủ ba lượt (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Đã sửa | Cả hai đúng. Ghi mốc lượt 16, lớp đóng sớm nhất sau lượt 18 | — |
| ChatGPT: đổi quyền của vai mà lớp 1 được Giữ | Nên sửa | Đã sửa | Đúng | — |
| ChatGPT: lần thu hẹp cho lượt 16 chưa chỉ ra cam kết nào thực sự giảm | Nên sửa | Nhận, sửa từ lượt 17 | Đúng. Lượt 16 chỉ nói bỏ việc liệt kê cho hết, vốn chưa từng là cam kết. Lần này phạm vi giảm thật: quy trình không còn nhánh "sửa sau duyệt mà không cần duyệt lại", và C8 ghi rõ là không cố liệt kê cho hết | — |
| Claude: phần đầu và C8 chưa nói giới hạn này; dòng 7 bảng C2 thiếu căn cứ | Nên sửa, Gợi ý | Đã sửa | — | — |

- Lớp 2 · tính lượt từ 16 · luật C8
- Lớp 2 · thu hẹp · lượt 17 · bỏ hẳn nhánh sửa sau khi Minh duyệt mà không cần duyệt lại, ghi ở viec-sau.md mục 5

Dòng thu hẹp cho lượt 16 ở trên không đủ căn cứ theo C5 (ChatGPT chỉ ra ở lượt 16, 17). Giữ lại làm hồ sơ, không dùng làm mốc đếm; mốc hợp lệ là lượt 17.

## Lớp 2 · Logic · lượt 17

**Phiếu:** `luot-17-ban-gop-2-boi-claude.md`, `luot-17-ban-gop-2-boi-codex.md` (quy trình 5.14) · **Sau khi sửa:** quy trình 5.15

Claude: "Dùng được". ChatGPT: 1 Chặn.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: phần mới thuộc lớp đã đóng chỉ được chấm một lượt | Chặn | Đã sửa | Đúng. C7 áp cho cả lớp đã đóng: mở lại và đủ 3 lượt cho phần mới. Lệnh đã có sẵn hai dòng cần dùng | 1 |
| Cả hai: dòng thu hẹp lượt 16, 17 | Nên sửa | Đã sửa | C5 nói rõ thế nào là thu hẹp; hồ sơ ghi dòng nào hợp lệ | — |
| ChatGPT: thử lại lỗi cài chưa kiểm đúng nguyên nhân lọt | Nên sửa | Đã sửa | Đúng | — |
| Claude: C8 trỏ về đâu; Nhật ký thiếu | Gợi ý | Đã sửa | — | — |

## Lớp 2 · Logic · lượt 18

**Phiếu:** `luot-18-ban-gop-2-boi-claude.md`, `luot-18-ban-gop-2-boi-codex.md` (quy trình 5.15) · **Chưa sửa bản, chờ Minh chọn cách đóng lớp**

Claude: "Dùng được", ghi lớp đóng được. ChatGPT: 2 Chặn, cùng gốc ở luật C7.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| C2, C6 và luật bếp trưởng vẫn dẫn tới `BAN=` khi phần mới thuộc lớp đã đóng (ChatGPT: Chặn) | Chặn | Chưa sửa | Nhận là đúng | 1 |
| Ngoại lệ "sửa theo phiếu" ở C7 chưa xét phiếu thuộc lớp nào (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Chưa sửa | Nhận là đúng | 1 |
| Lớp 0 khi Minh thêm yêu cầu lớn; dòng thu hẹp lượt 16 còn dạng lệnh đọc | Nên sửa | Đã sửa ý sau | — | — |

Bếp trưởng dừng ở đây. Từ lượt 12 tới 18, mỗi lượt ChatGPT nêu 1 hoặc 2 Chặn, lần nào cũng là ca mới hoặc sinh ra từ lần sửa trước; Claude không còn Chặn từ lượt 4. Chạy tiếp tới khi sạch hay đổi điều kiện đóng lớp là quyết định về chi phí và độ chặt, nên hỏi Minh (luật bếp trưởng phần D).

## Lớp 0 · Đề · lượt 11

**Phiếu:** `luot-11-de-bai-boi-codex.md` · đề sửa theo luật đóng lớp Minh chốt ngày 19/12/2026

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Chưa rõ Minh chốt cho lớp Logic hay mọi lớp; lớp 0 còn Chặn mà vẫn giao làm | Chặn | Đã sửa | Chép đủ chữ trên thẻ, trong đó có "Mỗi lớp có điểm dừng", nên áp cho mọi lớp. Ý thứ hai đúng: lớp 0 còn Chặn thì hỏi Minh trước khi giao làm, lệnh từ chối, có ca thử; ghi rõ đây là đề xuất, Minh chưa chốt | 1, 2 |
| Chưa có cách chuyển tiếp cho hồ sơ đã quá 5 lượt | Chặn | Đã sửa | Đúng. Mỗi lớp 0, 1, 2 còn đúng một lượt xác nhận | 1, 2 |
| Phần Minh đọc thiếu giới hạn | Nên sửa | Đã sửa | Đoạn đầu quy trình liệt kê bốn giới hạn | 1 |
| Bài thử chưa gọi thẳng `kiem` khi chạm 5 lượt | Nên sửa | Đã sửa | Thêm cặp ca | 1 |

- Lớp 0 · lượt xác nhận 12 · chuyển tiếp sang luật 5 lượt, theo đề mục 7
- Lớp 2 · lượt xác nhận 19 · chuyển tiếp sang luật 5 lượt, theo đề mục 7

## Lớp 0 · Đề · lượt 12

**Phiếu:** `luot-12-de-bai-boi-codex.md` · mã 7d69a7b2-f3e3f42b · lượt xác nhận, nên đề giữ nguyên

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lượt xác nhận chưa được tính là tới hạn | Chặn | Đã sửa ở quy trình và lệnh, ghi còn mở vì Mun chưa xác nhận | Đúng. Đề không phải sửa: đề ghi còn Chặn thì ghi là còn mở, nay lệnh làm đúng như vậy, có ca thử | 1, 2 |
| Đề chưa tách tiêu chí đóng trước hạn và tới hạn | Chặn | Thêm ca thử gọi thẳng `kiem`, ghi còn mở | Quy trình C3 và lệnh đã đòi có hãng chấm "Dùng được"; chỉ thiếu câu này trong tiêu chí của đề | 1 |
| Cặp ca `lam` và ca ghi sót một lỗi | Nên sửa | Đã thêm ca thử, đề giữ nguyên | — | — |

- Lớp 0 · còn mở · lượt 12 · đề chưa nói rõ lượt xác nhận tính là tới hạn; hậu quả: hồ sơ chuyển tiếp có thể bị kẹt; đã sửa ở quy trình C5 và lệnh, Mun chưa xác nhận
- Lớp 0 · còn mở · lượt 12 · tiêu chí của đề chưa bắt buộc có hãng chấm "Dùng được"; hậu quả: người nghiệm thu chỉ đọc đề có thể bỏ sót điều kiện này; quy trình C3 và lệnh đã ép, có ca thử
- Lớp 0 · đóng · de-bai · mã 7d69a7b2-f3e3f42b

## Lớp 2 · Logic · lượt 19

**Phiếu:** `luot-19-ban-gop-2-boi-claude.md`, `luot-19-ban-gop-2-boi-codex.md` (quy trình 5.16) · mã f9931f01-2218924e · lượt xác nhận

Hai lỗi Chặn của lượt 18 đã được ChatGPT xác nhận đóng. Các Chặn dưới đây đều ở luật đóng lớp mới viết.

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: trần 5 lượt và luật "đủ 3 lượt cho phần mới" vướng nhau | Chặn | Sửa ở bản 5.17, chấm lại | Đúng. Trần đếm từ phần mới nhất, ghi rõ là lựa chọn của bếp trưởng | 1, 2 |
| ChatGPT: lượt 5 hết Chặn mà chưa hãng nào chấm "Dùng được" (Claude: Nên sửa) | Chặn | Sửa ở bản 5.17, chấm lại | Đúng. Phải ghi dòng còn mở, lệnh ép, có ca thử | 1, 2 |
| ChatGPT: hãng nêu lỗi đã được thay thì ai xác nhận (Claude: Gợi ý) | Chặn | Sửa ở bản 5.17, chấm lại | Đúng | 1, 2 |
| Lớp 0 khi có yêu cầu mới; giá trị của kết quả tới hạn; C1, mẫu, phần B, luật bếp trưởng D | Nên sửa, Gợi ý | Đã sửa | — | — |

- Lớp 2 · còn mở · lượt 19 · Claude: trần 5 lượt vướng luật phần mới; đã sửa ở bản 5.17
- Lớp 2 · còn mở · lượt 19 · ChatGPT: trần 5 lượt vướng luật phần mới; đã sửa ở bản 5.17
- Lớp 2 · đã hết · lượt 19 · ChatGPT: thiếu cách đóng khi lượt 5 hết Chặn mà chưa hãng nào chấm Dùng được; đã sửa ở bản 5.17
- Lớp 2 · còn mở · lượt 19 · ChatGPT: thiếu cách xác nhận khi hãng nêu lỗi đã được thay; đã sửa ở bản 5.17
- Lớp 2 · đóng · ban-gop-2 · mã f9931f01-2218924e

Bản 5.17 thành bản mới, nên lớp 1 và lớp 2 chấm lại trên bản này trước khi mở lớp 4.

## Chấm lại lớp 1 và 2 trên bản 5.17 · lần một

**Bản được chấm:** ban-gop-2 · mã fa3b923f-53872a8d · **Phiếu:** `cham/lop-1/cham-lai-fa3b923f-…-boi-codex.md`, `cham/lop-2/cham-lai-fa3b923f-…-boi-claude.md`, `…-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do |
|---|---|---|---|
| Cả ba phiếu: đếm lại trần khi có phần mới làm mất điểm dừng Minh chốt | Chặn | Đã sửa, rút lại cách đếm | Đúng. Bếp trưởng không được nới điều Minh chốt. Trần cứng 5 lượt từ lượt 1; phần chưa đủ lượt ghi còn mở |
| ChatGPT (lớp 1, 2): người thay xác nhận hộ hãng nêu lỗi | Chặn | Đã sửa | Đúng. Phải là hãng đó xác nhận; vắng thì chỉ đóng khi tới hạn, có ghi. Lệnh kiểm, có ca thử |
| ChatGPT: lớp đóng khi còn Chặn thì lấy bản nào làm gốc đối chiếu | Chặn | Đã sửa | Không có gốc, phải chấm lại. Lệnh làm vậy, có ca thử |
| Ba chỗ nói khác nhau về lệnh kiểm gì giữa các lượt; `lam` khi đề còn Chặn chưa có trong phần F; chi phí chưa có mức trần; mẫu chỉ nói Chặn | Nên sửa | Đã sửa | — |
| Claude: ai xếp một chỗ sửa là phần mới | Nên sửa | Sửa gọn | Không chắc thì coi là mới |
| Claude: thêm cách bác một Chặn không có căn cứ | Nên sửa | Không sửa | Cho bếp trưởng bác Chặn là mở lại đường tự khai. Trần 5 lượt đã chặn việc kéo dài; lỗi bếp trưởng không đồng ý thì ghi còn mở kèm ý kiến để Minh thấy |

## Chấm lại lớp 1 và 2 trên bản 5.18 · lần hai, tới hạn

**Bản được chấm:** ban-gop-2 · mã 3deb31b2-6f63e556 · Claude chấm lớp 2: "Dùng được". ChatGPT: lớp 1 còn 1 Chặn, lớp 2 còn 3 Chặn. Theo luật C5, ghi còn mở và đi tiếp. Các chỗ sửa được bằng câu chữ gom vào bản sửa sau lượt 1 lớp 4.

- Lớp 1 · còn mở · chấm lại 3deb31b2-6f63e556 · hồ sơ thiếu dòng lượt xác nhận chuyển tiếp của lớp 1; lớp 1 đóng ở lượt 7, lần chấm lại này chính là lượt xác nhận của nó
- Lớp 2 · còn mở · chấm lại 3deb31b2-6f63e556 · lớp hết lượt mà bị mở lại trên đúng mã cũ thì C1 chưa ghi đường đi; lệnh đã cho chấm lại bằng BAN; sẽ sửa câu chữ ở lớp 4
- Lớp 2 · còn mở · chấm lại 3deb31b2-6f63e556 · hãng nêu Chặn rồi vắng một lượt, khi trở lại có thể không nhận được phiếu gốc của mình; cách làm tạm: bếp trưởng gửi kèm phiếu cũ; sẽ sửa lệnh
- Lớp 2 · còn mở · chấm lại 3deb31b2-6f63e556 · C2, C5 và luật bếp trưởng chưa thống nhất sau lần chấm lại thứ nhất và thứ hai; sẽ sửa câu chữ ở lớp 4

## Lớp 4 · Nhất quán · lượt 1

**Bản được chấm:** ban-gop-2 · mã 3deb31b2-6f63e556 · **Phiếu:** `luot-1-ban-gop-2-boi-codex.md` · **Bản sau khi sửa:** ban-gop-4 (quy trình 5.19)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Luật bếp trưởng còn dặn chạy thêm lượt sau lượt 5 | Chặn | Đã sửa | Đúng, câu sót từ luật cũ. Claude và ChatGPT ở lớp 2 cũng nêu | 2 |
| Hết lượt mà kết quả bị bác trên đúng bản cũ thì chưa có đường đi | Chặn | Đã sửa | Đúng. C1, C5 và mẫu cùng ghi: chấm lại bằng `BAN=`. Lệnh đã làm vậy | 2 |
| Bản còn lỗi giao diện nặng vẫn được giao dùng, trái tiêu chuẩn UI/UX đã duyệt | Chặn | Đã sửa, chặt hơn | Đúng. Tách "trình được" và "dùng được"; thêm cả lỗi an toàn | 1, 2, 5 |
| Cách ghi nguồn bản gộp khác nhau ở bốn chỗ | Nên sửa | Đã sửa | Một dòng cho mỗi bản được dùng, kèm phần được lấy | 1 |
| Ví dụ ở phần F bỏ qua lớp 3 tới 5 | Nên sửa | Đã sửa | — | — |
| Lớp 0 có hai tên | Nên sửa | Đã sửa | "Lớp 0 · Đề" ở mọi nơi | — |

Gom sửa các góp ý còn lại của lần chấm lại thứ hai (lớp 1, 2): lượt xác nhận tính là tới hạn; hãng trở lại sau khi vắng nhận đúng phiếu mình đã nêu (sửa lệnh, có ca thử); giới hạn của mốc hết bản thử ở phần H; chi phí; câu lặp.

## Lớp 4 · Nhất quán · lượt 2

**Bản được chấm:** ban-gop-4 (quy trình 5.19) · **Phiếu:** `luot-2-ban-gop-4-boi-codex.md` · **Sau khi sửa:** quy trình 5.20

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| C1, C3, C5 và mẫu chưa nói rõ lúc nào ghi lại dòng đóng sau khi mở lại | Chặn | Đã sửa | Đúng. Cả ba chỗ và mẫu dùng cùng một câu | 2 |
| "Lỗi hiển thị nặng" hẹp hơn chuẩn UI/UX | Chặn | Đã sửa | Đúng. Gồm cả trình bày khiến người đọc hiểu sai | 1, 5 |
| Mẫu: chấm bù và gộp từ; dòng lượt xác nhận | Nên sửa | Đã sửa | — | — |

## Lớp 4 · Nhất quán · lượt 3

**Bản được chấm:** ban-gop-4 (quy trình 5.20) · **Phiếu:** `luot-3-ban-gop-4-boi-codex.md` · **Sau khi sửa:** quy trình 5.21

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Chấm lại hết Chặn mà chưa hãng nào chấm "Dùng được" thì đóng lại ra sao | Chặn | Đã sửa | Đúng là chưa ghi. Chọn theo điều lệnh đang làm: chấm lại đạt khi hết Chặn | 2 |
| Hãng đã xác nhận rồi mà vắng lượt cuối vẫn bị coi là thiếu | Nên sửa | Đã sửa cả lệnh | Đúng. Xét phiếu gần nhất của từng hãng, có ca thử | 2 |
| Phần F chưa ghi việc gửi phiếu gốc cho hãng trở lại; lớp 0 còn Chặn là đề xuất chưa phải lời Minh; tên hệ cũ ở tri thức vận hành | Nên sửa | Đã sửa | — | — |

## Lớp 4 · Nhất quán · lượt 4

**Bản được chấm:** ban-gop-4 (quy trình 5.21) · **Phiếu:** `luot-4-ban-gop-4-boi-codex.md` · **Sau khi sửa:** quy trình 5.22

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Phiếu "Dùng được" bị bác mà đóng lại không cần có lại | Chặn | Đã sửa | Đúng. Điều nào bị bác thì phải có lại, không thì ghi còn mở | 2 |
| Xác nhận cũ được dùng cho bản đã đổi | Chặn | Đã sửa, quay lại cách chặt hơn | Đúng. Hãng nêu lỗi phải có phiếu ở lượt cuối. Bỏ cách nới ở bản 5.21 | 2 |
| Gửi thêm phiếu gốc cũ hơn cho hãng trở lại | Nên sửa | Không sửa | Luật D bắt ghi lại mọi lỗi chưa đóng vào bảng của phiếu mới nhất, nên phiếu gần nhất của hãng đã có đủ lỗi còn chờ | — |
| Bảng năm tầng chưa nói nhánh một bản làm; dòng còn mở thiếu mã đề | Nên sửa | Đã sửa, gồm cả lệnh | — | — |

## Lớp 4 · Nhất quán · lượt 5

**Bản được chấm:** ban-gop-4 · mã f2e260ce-2157598e (quy trình 5.22) · **Phiếu:** `luot-5-ban-gop-4-boi-codex.md` · hết lượt, đóng theo luật C5

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Bằng chứng của phiếu "Dùng được" bị bác mà C5 chỉ nói tới khi chính phiếu bị bác | Chặn | Sửa ở bản 5.23, chấm lại | Đúng. Thay các trường hợp riêng bằng một nguyên tắc: xét từng điều ở luật C3 còn căn cứ không | 2 |
| Xác nhận cũ khi chỗ sửa đã đổi ở lần chấm lại | Chặn | Sửa ở bản 5.23, chấm lại | Cùng nguyên tắc | 2 |
| C3 buộc gọi lại hãng dù xác nhận cũ còn đủ căn cứ | Nên sửa | Không sửa | Lượt 3 và lượt 4 của lớp này đòi hai chiều ngược nhau. Chọn chiều chặt và dễ kiểm bằng lệnh; trần 5 lượt đã giới hạn chi phí | — |
| Khi nào ghi lại dòng đóng | Nên sửa | Đã sửa ở mẫu | — | — |
| Số lượt ước tính | Nên sửa | Ghi rõ phép tính, giữ con số 28 | Cộng lại: 3 + 4 + 6 + 15 = 28. Phiếu tính ra 26 vì thiếu lượt chấm chéo của lớp 1 | — |

- Lớp 4 · còn mở · lượt 5 · bằng chứng của phiếu "Dùng được" bị bác thì lớp có thể đóng lại mà Minh không được báo; đã sửa ở bản 5.23
- Lớp 4 · còn mở · lượt 5 · xác nhận cũ của hãng nêu lỗi được dùng khi chỗ sửa đã đổi; đã sửa ở bản 5.23
- Lớp 4 · đóng · ban-gop-4 · mã f2e260ce-2157598e

Bản 5.23 là bản mới, nên lớp 1, 2, 4 chấm lại trên bản này trước khi mở lớp 5.

## Chấm lại lớp 1, 2, 4 trên bản 5.23 · mã 77177690-e4d7a36e

Claude chấm lớp 2: "Dùng được". ChatGPT: lớp 1 còn 1 Chặn, lớp 2 còn 2, lớp 4 còn 2. Sửa ở bản 5.24 rồi chấm lại.

| Lỗi (phiếu) | Mức | Xử lý | Lý do |
|---|---|---|---|
| Lớp 1: hồ sơ thiếu lượt xác nhận chuyển tiếp | Chặn | Sẽ chạy lượt 8 có ghi dòng xác nhận, sau lần sửa cuối của lớp 7 | Đề ghi lượt này chạy sau lần sửa cuối, nên chưa tới lúc |
| Lớp 2: lớp 0 hết lượt, chấm lại rồi mà mẫu không cho ghi dòng đóng mới | Chặn | Đã sửa | Phiếu chấm lại dùng thay dòng đóng; lệnh vốn làm vậy |
| Lớp 2: lời Minh cho giao làm dùng lại được cho đề khác | Chặn | Đã sửa cả lệnh | Đúng, quan trọng. Lời Minh gắn với đúng mã đề, có ca thử |
| Lớp 4: có phiếu đúng bản chưa chắc đã xác nhận từng lỗi | Chặn | Đã sửa | Phiếu phải ghi trạng thái từng Chặn; lệnh tự gọi lại hãng đã nêu, có ca thử |
| Lớp 4: mẫu chỉ ghi còn mở từ lần chấm lại thứ hai | Chặn | Đã sửa | — |
| Chi phí chưa có dữ liệu thật; nguồn bản gộp; trạng thái chờ Minh chốt; sơ đồ; căn cứ trùng bản chấm | Nên sửa, Gợi ý | Đã sửa | — |

## Chấm lại lớp 1, 2, 4 trên bản 5.24 · mã 03d17fd6-6ab291ca · tới hạn

Claude chấm lớp 2: "Dùng được". ChatGPT: mỗi lớp 1 Chặn. Ghi còn mở theo luật C5; phần sửa gom vào bản sau lượt 1 lớp 5.

- Lớp 1 · còn mở · chấm lại 03d17fd6-6ab291ca · lượt xác nhận chuyển tiếp của lớp 2 (lượt 19) chạy trước lần sửa cuối, nên không phải bằng chứng cho bản trình; bằng chứng cho bản trình là phiếu chấm lại trên đúng mã cuối
- Lớp 2 · còn mở · chấm lại 03d17fd6-6ab291ca · lớp còn lượt mà chấm lại bằng BAN thì chưa nói phải xét lại xác nhận của hãng nêu lỗi; sẽ sửa câu chữ ở C2
- Lớp 4 · còn mở · chấm lại 03d17fd6-6ab291ca · luật C3 và sơ đồ chưa nhắc điều kiện phần mới phải đủ 3 lượt; lệnh đã ép; sẽ sửa câu chữ ở C3

## Lớp 5 · An toàn · lượt 1

**Bản được chấm:** ban-gop-4 · mã 03d17fd6-6ab291ca · **Phiếu:** `luot-1-ban-gop-4-boi-codex.md` · **Bản sau khi sửa:** ban-gop-5 (quy trình 5.25)

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Minh cho chạy thử chưa nêu tài liệu nào được gửi, hãng nào được nhận | Chặn | Đã sửa, lệnh ép | Đúng, và là lỗi an toàn quan trọng nhất tìm được. Có dòng Phạm vi gửi mới gọi AI, hãng ngoài dòng bị từ chối, có ca thử | 1, 2, 4 |
| AI nhận cả tài liệu không cần dùng; quyền đọc ngoài bản sao | Nên sửa | Sửa phần đầu, phần sau thành việc sau | Bản sao chỉ gồm luật, tiêu chuẩn, mẫu, lệnh và nguồn ở mục 8, có ca thử. Giới hạn quyền đọc cần cài đặt máy: `viec-sau.md` mục 6 | — |
| Mẫu bàn giao dặn để mật khẩu trong file tạo dữ liệu | Nên sửa | Đã sửa | Đúng | — |

Gom sửa phần còn lại của lần chấm lại lớp 1, 2, 4 trên bản 5.24: xét lại căn cứ ở mọi lần chấm lại; điều kiện phần mới nằm trong luật C3; lớp 6 luôn chụp lại; dòng 2 bảng C2 thêm lớp 7; phần G, H; luật bếp trưởng phần D; phép tính chi phí; mẫu.
Claude đề nghị chỉ tính "Dùng được" của hãng khác Claude: không sửa, vì Minh đã chốt "ít nhất một hãng"; C3 ghi lý do.

## Lớp 5 · An toàn · lượt 2

**Bản được chấm:** ban-gop-5 (quy trình 5.25) · **Phiếu:** `luot-2-ban-gop-5-boi-codex.md` · **Sau khi sửa:** quy trình 5.26

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Dòng phạm vi gửi ghi hãng mà lời Minh không nhắc tới | Chặn | Đã sửa | Đúng. Lời Minh phải nói tới từng hãng. Dòng của việc này đã dẫn lời Minh cho cả hai hãng; mọi file của việc đều đã công khai | 1, 2, 4 |
| Đưa SOP nội bộ lên repo công khai chưa có điểm Minh duyệt | Chặn | Đã sửa | Đúng, và áp ngay cho việc ERP. Quy trình A, `AGENTS.md` mục 4, tiêu chuẩn an toàn. Thêm `viec-sau.md` mục 7 để Minh chọn nơi để tài liệu | 1, 2, 4 |
| Quyền đọc của tiến trình còn rộng | Nên sửa | Ghi điều kiện tạm, cấu hình máy là việc sau | Trong thời gian thử chỉ chạy nơi không có dữ liệu nhạy cảm thật | — |

## Lớp 5 · An toàn · lượt 3

**Bản được chấm:** ban-gop-5 (quy trình 5.26) · **Phiếu:** `luot-3-ban-gop-5-boi-codex.md` · **Sau khi sửa:** quy trình 5.27

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lời Minh về vai trò bị dùng làm lời cho phép gửi | Chặn | Đã sửa | Đúng, và dòng của việc này đã mắc đúng lỗi đó. Nay cho phép theo từng cặp hãng và nhóm tài liệu. Căn cứ của việc này là nội dung đã công khai | 1, 2, 4 |
| File công khai đang sửa thêm vẫn được coi là công khai | Chặn | Đã sửa | Đúng. Chỉ đúng nội dung đã đẩy lên mới tính. Ở việc này, các lượt từ 18/12/2026 17:24 đều đẩy lên trước khi chấm. Trước giờ đó, hồ sơ của các lượt đầu được gửi cho ChatGPT khi chưa đẩy lên; nội dung không có dữ liệu nhạy cảm và nay đã công khai | 1, 2, 4 |
| Thư mục sạch trên máy chung chưa đủ | Nên sửa | Đã sửa | Đòi máy hoặc tài khoản máy riêng | — |

## Lớp 5 · An toàn · lượt 4

**Bản được chấm:** ban-gop-5 (quy trình 5.27) · **Phiếu:** `luot-4-ban-gop-5-boi-codex.md` · **Sau khi sửa:** quy trình 5.28

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Gọi thử AI ngay trong thư mục repo trước khi qua cổng dữ liệu | Chặn | Đã sửa | Đúng. Gọi từ thư mục rỗng, chỉ gọi hãng đã được phép | 2 |
| Hồ sơ thiếu commit cho từng lượt; các lượt gửi trước khi công khai | Nên sửa | Đã sửa lệnh, ghi rõ phần không xác nhận được | Từ nay sổ chạy ghi commit lúc gửi. Với việc này: các phiếu trước 17:24 ngày 18/12/2026 (lớp 0 lượt 1 tới 8, lớp 1 lượt 1, lớp 2 lượt 2 tới 4) gửi cho ChatGPT và Claude khi bản sửa chưa đẩy lên. Căn cứ lúc đó là Minh nhờ Mun soi chính bản này; nội dung không có dữ liệu nhạy cảm. Các lượt sau chạy ngay sau khi đẩy, commit tra được theo giờ trong Git | — |
| Quyền đọc, ghi của tiến trình | Nên sửa | Thêm phép thử bằng file giả | Cấu hình máy vẫn là `viec-sau.md` mục 6 | — |

## Lớp 5 · An toàn · lượt 5

**Bản được chấm:** ban-gop-5 · mã 940fa617-ad88a055 (quy trình 5.28) · **Phiếu:** `luot-5-ban-gop-5-boi-codex.md` · hết lượt, đóng theo luật C5

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Gọi CLI thật rồi mới kiểm máy có đọc rộng không | Chặn | Sửa ở bản 5.29, chấm lại | Đúng. Kiểm máy bằng tay trước, rồi ghi phạm vi, rồi mới gọi | 2 |
| Lỗi an toàn chưa được xác nhận vẫn có thể giao dùng | Chặn | Sửa ở bản 5.29, chấm lại | Đúng | 1, 2 |
| Hai dòng Phạm vi gửi của việc này trái với phần xử lý lượt 4 | Nên sửa | Đã sửa, ghi rõ phần không xác nhận được | — | — |
| Giới hạn quyền đọc, ghi của tiến trình | Nên sửa | Việc sau | `viec-sau.md` mục 6 | — |

- Lớp 5 · còn mở · lượt 5 · gọi thử AI trước khi kiểm máy; đã sửa ở bản 5.29
- Lớp 5 · còn mở · lượt 5 · lỗi an toàn chưa được hãng nêu xác nhận vẫn có thể giao dùng; đã sửa ở bản 5.29
- Lớp 5 · đóng · ban-gop-5 · mã 940fa617-ad88a055

Bản 5.29 là bản mới, nên lớp 1, 2, 4, 5 chấm lại trên bản này trước khi lập bản cuối.

## Chấm lại lớp 1, 2, 4, 5 trên bản 5.29 · mã 6434ba4e-d3c64d9f

Claude chấm lớp 2: "Dùng được". ChatGPT: lớp 1 còn 1 Chặn, lớp 2 còn 2, lớp 4 còn 1, lớp 5 còn 1. Sửa ở bản 5.30 rồi chấm lại.

| Lỗi (phiếu) | Mức | Xử lý | Lý do |
|---|---|---|---|
| Lớp 5: CLI đọc được tài liệu chưa cho phép gửi cho hãng đó | Chặn | Đã sửa | Đúng. Chưa khoá được quyền đọc thì chỉ chạy với nội dung công khai, hoặc trên máy mà mọi tài liệu đều được phép gửi cho mọi hãng |
| Lớp 4: kiểm máy vượt phạm vi `AGENTS.md` mục 5 | Chặn | Đã sửa | Đúng. Minh hoặc người quản lý máy xác nhận |
| Lớp 2: đề đổi sau bước làm thì đi tiếp ra sao | Chặn | Đã sửa | Đúng. Hai nhánh rõ ràng |
| Lớp 2: Chặn nêu ở lần chấm lại chưa đòi hãng đó xác nhận | Chặn | Đã sửa | Đúng |
| Lớp 1: lượt xác nhận của lớp 2 chạy trước lần sửa cuối | Chặn | Ghi còn mở, trình Minh | Không chạy lại được: đề cho đúng một lượt. Bằng chứng cho bản cuối là phiếu chấm lại trên đúng mã cuối |
| Claude: đề thô tới tay Claude trước cổng dữ liệu | Nên sửa | Đã sửa | Đúng. Minh che trước khi đưa |
| Lượt lỗi cài và số hãng; lớp 6, 7 có chờ nhau không; lớp 1 cần tới lượt 4; "chấm mù" | Nên sửa | Đã sửa | — |
| Sổ gửi theo từng file | Nên sửa | Không sửa | Mã bản, mã đề (gồm nguồn) và commit lúc gửi đã đủ để lần lại nội dung đã gửi |

Bếp trưởng tự xem bản hiển thị ở hai khổ và sửa trước khi mở lớp 6: sơ đồ năm tầng chữ quá nhỏ, sơ đồ lượt và ghi chú trong khối lệnh bị cắt ở mép phải, luật C1 là một khối chữ dài.

## Chấm lại lớp 1, 2, 4, 5 trên bản 5.30 · mã 2e47688a-e1459ce8 · tới hạn

Ghi còn mở theo luật C5. Phần sửa gom vào bản sau lượt 1 lớp 6 và 7.

- Lớp 1 · còn mở · chấm lại 2e47688a-e1459ce8 · lượt xác nhận chuyển tiếp của lớp 2 đã dùng trước lần sửa cuối; cần Minh cho biết chấp nhận phiếu chấm lại trên mã cuối thay thế không
- Lớp 2 · còn mở · chấm lại 2e47688a-e1459ce8 · lớp còn lượt mà hai lần chấm lại đều còn Chặn thì chưa được đi tiếp; sẽ sửa C5
- Lớp 2 · còn mở · chấm lại 2e47688a-e1459ce8 · nhánh giữ bản làm khi đề đổi chưa khớp giữa phần B, C7 và F; sẽ sửa
- Lớp 4 · còn mở · chấm lại 2e47688a-e1459ce8 · như lớp 2, lớp còn lượt mà đi tiếp; sẽ sửa C5
- Lớp 4 · còn mở · chấm lại 2e47688a-e1459ce8 · như lớp 2, nhánh giữ bản làm khi đề đổi; sẽ sửa
- Lớp 5 · còn mở · chấm lại 2e47688a-e1459ce8 · điều kiện quyền đọc phải áp từ lần gọi thử đầu tiên và tính cả file ghi nhớ của CLI; sẽ sửa phần F
- Lớp 5 · còn mở · chấm lại 2e47688a-e1459ce8 · thêm nội dung nội bộ vào file đã công khai cũng phải Minh duyệt; sẽ sửa phần A và AGENTS.md

## Lớp 6 · Giao diện · lượt 1

**Bản được chấm:** ban-cuoi · mã 2e47688a-e1459ce8 (quy trình 5.30) · **Phiếu:** `luot-1-ban-cuoi-boi-claude.md`, `luot-1-ban-cuoi-boi-codex.md` · **Sau khi sửa:** quy trình 5.31

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: `<file>` và `<ban-a>` trong mẫu tổng hợp biến mất khi hiển thị (ChatGPT: Chặn, Claude: Nên sửa) | Chặn | Đã sửa | Đúng. Mọi dòng mẫu đưa vào khung mã; soát cả `mau/phieu-cham.md` | 4 |
| Claude: chữ trong sơ đồ lượt dưới 12 px trên điện thoại | Nên sửa | Đã sửa | Gộp nhánh thành một ô điều kiện | — |
| Claude: chi phí nằm sâu ở phần B | Nên sửa | Đã sửa | Đưa lên đoạn đầu; phần B thành bảng | — |
| ChatGPT: cột người chấm khuất bên phải trên điện thoại (Claude: Gợi ý) | Nên sửa | Đã sửa | Đưa thành cột thứ hai, thêm câu dặn kéo ngang. GitHub không cho giữ cột khi cuộn | — |
| ChatGPT: lệnh dài bị cắt trên điện thoại | Nên sửa | Đã sửa | Đặt tên ngắn cho lệnh và thư mục việc | — |
| Claude: đoạn dài ở C2, phần B; đuôi ảnh | Gợi ý | Đã sửa | — | 7 |

## Lớp 7 · Văn phong · lượt 1

**Bản được chấm:** ban-cuoi · mã 2e47688a-e1459ce8 · **Phiếu:** `luot-1-ban-cuoi-boi-codex.md` · không có Chặn

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| "`kiem` xác nhận qua đủ các lớp" dễ hiểu là đều đạt; "gộp các lớp lại"; câu dồn ở phần F; tên cột "Minh"; câu "một lượt làm đọc xong" | Nên sửa | Đã sửa cả năm | Đúng | 0 (vì `quy-trinh/ra-de.md` đổi) |

Gom sửa các điều còn mở của lần chấm lại trên bản 5.30: lớp còn lượt thì phải dùng lượt, lệnh cũng sửa theo; nhánh dùng lại bản làm có dòng riêng; quyền đọc áp từ lần gọi thử; duyệt công khai theo nội dung, không theo file.

## Chấm lại lớp 0 · mã 7d69a7b2-da69e734 · lần một

`quy-trinh/ra-de.md` đổi nên lớp 0 chấm lại. ChatGPT: 1 Chặn.

| Lỗi | Mức | Xử lý | Lý do |
|---|---|---|---|
| Tiêu chí chưa bắt kiểm hai điều kiện đóng trước hạn | Chặn | Đã sửa đề | Đúng. Hai ca đã có sẵn trong bài thử, nay thành tiêu chí |
| Ngoại lệ lớp 0 còn Chặn; ca liền mạch bằng AI giả | Nên sửa | Đã sửa đề | Bài thử đã có cả hai |

## Chấm lại lớp 0 · mã 3c2a1cd4-da69e734 · lần hai, tới hạn

Giữ nguyên đề. Hai góp ý Nên sửa (ngoại lệ chuyển tiếp là đề xuất của bếp trưởng; chi phí bước làm) được nêu khi trình Minh.

- Lớp 0 · còn mở · chấm lại 3c2a1cd4-da69e734 · đề chưa có tiêu chí cho ca phiếu "Dùng được" nằm ở bản cũ; hậu quả: người nghiệm thu chỉ đọc đề có thể bỏ sót; lệnh đã xét phiếu của lượt cuối, có ca thử thiếu "Dùng được" trước hạn và tới hạn

## Lớp 6 · Giao diện · lượt 2

**Bản được chấm:** ban-cuoi (quy trình 5.31) · **Phiếu:** `luot-2-ban-cuoi-boi-claude.md`, `luot-2-ban-cuoi-boi-codex.md` · cả hai kết luận "Dùng được", không có Chặn · **Sau khi sửa:** quy trình 5.32

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Cả hai: dòng mẫu trong khung mã bị cắt ở điện thoại | Nên sửa | Đã sửa | Nhãn ngắn trong khung, giải nghĩa ngay dưới khung | 7 |
| ChatGPT: lời dặn kéo ngang nằm sau bảng; chú thích lệnh bị cắt; sơ đồ hỏi "bốn điều" trước khi có dòng đóng | Nên sửa | Đã sửa | — | — |
| Claude: gạch dài ở C5 | Gợi ý | Đã sửa | Tách thành từng nhánh | 7 |
| Claude: sơ đồ năm tầng để trống bên phải trên máy tính; bảng góp ý hẹp trên điện thoại | Gợi ý | Giữ, thêm lời dặn kéo ngang | Đổi hướng ngang thì chữ lại nhỏ trên điện thoại | — |

## Lớp 7 · Văn phong · lượt 2

**Bản được chấm:** ban-cuoi (quy trình 5.31) · **Phiếu:** `luot-2-ban-cuoi-boi-codex.md` · không có Chặn

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| Lượt tiếp theo chấm bản nào; ghi còn mở rồi đóng khi nào; "nhiều nhất khoảng 75"; điều kiện gọi AI gộp chung; mẫu kết quả ghi "duyệt" cả khi trả lại; phần đầu thiếu ngoại lệ | Nên sửa | Đã sửa cả sáu | Đúng | 2 |

## Lớp 6 · Giao diện · lượt 3

**Bản được chấm:** ban-cuoi (quy trình 5.32) · **Phiếu:** `luot-3-ban-cuoi-boi-claude.md`, `luot-3-ban-cuoi-boi-codex.md` · cả hai kết luận "Dùng được", không có Chặn · Chưa đóng, vì lớp 7 có lỗi Chặn phải sửa trên cùng bản · **Sau khi sửa:** quy trình 5.33

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| ChatGPT: sơ đồ lượt thiếu điều kiện hãng nêu Chặn xác nhận | Nên sửa | Đã sửa | Ô hỏi dẫn về luật C3, điều kiện ghi ngay dưới sơ đồ | 2, 7 |
| ChatGPT: khung "Mỗi lượt" khuất tên phiếu và cột cuối | Nên sửa | Đã sửa | Đưa dòng "Bản được chấm" ra ngoài khung, dặn kéo ngang | — |
| ChatGPT: bảng A, B khuất cột bên phải | Nên sửa | Sửa một phần | Rút gọn tiêu đề cột; giữ câu hỏi đứng trước căn cứ ở bảng B, vì người đọc cần biết lớp hỏi gì trước | — |
| Claude: bảng G và bảng lỗi trong `mau/ket-qua.md` chưa có lời dặn | Gợi ý | Đã sửa | — | — |
| Claude: chữ phụ trong sơ đồ sát ngưỡng 12 px | Gợi ý | Không sửa | Vẫn đọc được, phóng to được | — |

## Lớp 7 · Văn phong · lượt 3

**Bản được chấm:** ban-cuoi (quy trình 5.32) · **Phiếu:** `luot-3-ban-cuoi-boi-codex.md`

| Lỗi (phiếu, vị trí) | Mức | Xử lý | Lý do | Lớp bị ảnh hưởng |
|---|---|---|---|---|
| C5 chỉ sai tên file cho lớp 6, 7 khi còn lượt | Chặn | Đã sửa | Ghi tên file theo từng lớp | 2 |
| Sơ đồ lượt; mã trong `ket-qua.md` khi trả lại; "sau khi Minh duyệt" ở `ra-de.md` và bảng điểm | Nên sửa | Đã sửa cả ba | Đúng | 0, 2 |

## Chấm lại lớp 0 trên `ra-de.md` sửa theo lượt 3 lớp Văn phong

Phiếu `cham-lai-3c2a1cd4-125cbc8a-de-bai-boi-codex.md`: 1 Chặn, 2 Nên sửa. Lớp đã hết lượt, đây là lần chấm lại thứ hai trở đi, nên ghi còn mở và giữ nguyên đề.

- Lớp 0 · còn mở · chấm lại 3c2a1cd4-125cbc8a · tiêu chí của đề chưa có ca lượt 5 không còn Chặn mà cũng chưa hãng nào chấm "Dùng được"; hậu quả: người nghiệm thu chỉ đọc đề có thể bỏ sót; lệnh đã đòi dòng còn mở cho điều này và có ca thử
