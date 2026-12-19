# Đề bài: Audit ERP MagentX theo quy trình và theo màn

**Ra đề:** bếp trưởng · **Ngày:** 19/12/2026 · **Loại việc:** tài liệu

Viết theo `quy-trinh/ra-de.md`. Lời gốc của Minh ở `de-tho.md`.

## 1. Mục tiêu thật

- **Mục tiêu thật:** biết chắc mỗi phòng đã làm trọn được việc hằng ngày trên ERP chưa, gãy ở đâu, và phải sửa gì theo thứ tự nào, để khung trang chung và các phase sau xây trên nền đúng.
- **Thành công trông thế nào:** Minh đọc phần 1 trong 5 phút và biết quy trình nào chạy trọn, quy trình nào gãy, 10 việc sửa đầu tiên là gì. Bếp trưởng dựng khung trang chung từ phần 3 đến phần 5 mà không phải mở lại 118 màn. Ai cầm một phát hiện bất kỳ cũng tự kiểm lại được trong một phút bằng mã màn, số đo hoặc câu trích.
- **Dùng để:** Minh duyệt thứ tự sửa. Bếp trưởng lập đề cho việc kế tiếp "Dựng khung trang chung", việc Minh đã chốt ngày 19/12/2026.

## 2. Đầu ra

Một file Markdown, viết bằng tiếng Việt, gồm đúng sáu phần theo thứ tự:

1. **Kết luận.** Tối đa 5 câu, đứng trước mọi bảng. Rồi bảng **10 việc sửa đầu tiên**: việc, số màn ảnh hưởng, quy trình ảnh hưởng, căn cứ, làm ở đâu (khung chung, phase của màn, hay Minh quyết).
2. **Theo quy trình.** Một dòng cho mỗi quy trình trong ba file đặc tả: 12 quy trình Nhân sự, 14 Tài chính, 7 Kinh doanh, tổng 33. Thêm 7 luồng xuyên phòng trong `erp/dac-ta/quy-trinh-xuyen-phong.md`. Mỗi dòng: các bước và màn làm bước đó, kết luận **Chạy trọn**, **Gãy ở bước …** hoặc **Chưa có màn**, phép thử nào trượt, bằng chứng.
3. **Theo màn.** Đúng 118 dòng, đúng mã trong `erp/do-man/do-man.json`. Mỗi dòng: mã, tên, kiểu trang, bước nào của quy trình nào, lỗi nghiệp vụ, lỗi giao diện, lỗi câu chữ, mức ưu tiên, cách sửa. Màn không có lỗi thì ghi "Không có lỗi lớn".
4. **Lỗi chung.** Lỗi gặp ở từ 5 màn trở lên: mô tả một lần, kèm danh sách mã màn và cách sửa một lần ở khuôn. Ở phần 3 chỉ ghi tên lỗi chung, không chép lại.
5. **Mâu thuẫn giữa các bộ luật.** Chỗ hai căn cứ đòi hai điều khác nhau, đề xuất bên nào thắng và vì sao.
6. **Giới hạn.** Điều chưa kiểm được và lý do.

Độ dài ước chừng: phần 1 dưới 400 chữ trước bảng; cả file 8.000 đến 15.000 chữ, phần lớn là bảng.

## 3. Người dùng đầu ra

- **Minh**, CEO, không chuyên kỹ thuật, nghĩ bằng hình, đọc bảng nhanh hơn văn xuôi. Đọc phần 1 và 2. Không muốn nghe lại điều đã chốt, muốn thấy chỗ thiếu, chỗ thừa, chỗ đáng đào sâu.
- **Bếp trưởng** dùng phần 3 đến 5 làm đầu vào cho việc dựng khung trang chung.
- **Người của các phòng** (Kế toán, Nhân sự, Kinh doanh) không đọc file này. Họ là người được phục vụ: mọi phát hiện phải nói được việc thật của họ bị cản ra sao.

## 4. Điều đã biết và chưa biết

Dữ liệu trong app là dữ liệu mẫu. Lương, thù lao đã che trong app.

| Loại | Nội dung | Nguồn hoặc cách xử lý |
|---|---|---|
| Thực tế | ERP có 6 khu: Công việc, Đề xuất, Kinh doanh, Tài chính, Nhân sự, Điều hành (chỉ CEO thấy). Bản bấm thử có 118 màn, mở thẳng bằng trình duyệt, mỗi màn mở bằng `index.html#<mã màn>` | `erp/ban-bam-thu/index.html` |
| Thực tế | Số đo máy của cả 118 màn ở khổ 1440 × 1000: phase, số thao tác đã khai báo, vị trí dòng dữ liệu đầu, số ký tự trên màn đầu, cỡ chữ nhỏ nhất, ngăn phải cố định, dòng "Luật/Sau khi". Chữ hiện trên từng màn ở `erp/do-man/chu/`, ảnh thu nhỏ ở `erp/do-man/anh/` | `erp/do-man/do-man.md`, chạy lại bằng `cong-cu/erp-do-man.js` |
| Thực tế | Bản bấm thử là một khung vẽ cố định 1440 × 1000, thu nhỏ cả khung theo cửa sổ. Ở laptop 1440 × 900 thu còn 0,9 lần; ở điện thoại 390 px thu còn 0,27 lần | Dòng đầu của `erp/do-man/do-man.md`; ảnh `erp/do-man/anh/dien-thoai-hom-nay-nhan-vien-kinh-doanh.jpg` |
| Thực tế | Đặc tả nghiệp vụ tới từng trường và luật chặn của 3 phòng, 7 luồng xuyên phòng, chức năng theo khu, phân quyền, trang mở đầu theo vai, kế hoạch nâng cấp 10 đợt | `erp/dac-ta/` |
| Thực tế | Bộ luật ERP: 32 luật gốc, 13 luật chữ, từ cấm, 13 luật bố cục, luật độ đậm, năm khuôn màn, luật quyền | `erp/bo-luat-erp.md` |
| Quyết định đã chốt | Cấu trúc 5 khu cộng Điều hành thay cho 9 khối | Minh, 17/12/2026 |
| Quyết định đã chốt | Không vẽ mọi màn theo kiểu danh sách kèm bảng bên phải; chọn cách xem theo loại việc | Minh, 17/12/2026 |
| Quyết định đã chốt | Màn làm việc hằng ngày của Nhân sự, Tài chính dùng bảng dày (luật 21 đến 27) | Minh, 17/12/2026 |
| Quyết định đã chốt | 118 màn là 118 phase. Đã xong phase 1 đến 52 (Nhân sự, Tài chính). Kế tiếp Kinh doanh 53 đến 80 | Minh, 18/12/2026 |
| Quyết định đã chốt | Dựng khung trang chung trước, rồi mới làm tiếp phase Kinh doanh | Minh, 19/12/2026, lời 2 |
| Giả định | Khung trang chung gồm 7 kiểu trang: Hôm nay, Hàng chờ, Sổ, Lịch, Hồ sơ, Biểu mẫu, Báo cáo. Người làm được đổi số kiểu hoặc tên kiểu, phải ghi lý do | Đề xuất của bếp trưởng ngày 19/12, chưa ai kiểm. Sai thì phần 3 gán kiểu lệch, sửa được ở việc khung chung |
| Giả định | Kế toán, Nhân sự dùng laptop khổ 1440 × 900 trở lên. Nhân viên kinh doanh có lúc dùng điện thoại khi ra ngoài | Chưa hỏi người dùng thật. Sai thì thứ tự sửa phần điện thoại đổi |
| Giả định | Thao tác chỉ hiện thông báo mô phỏng mà thông báo mô tả đúng việc thì tính là có bước, chưa tính là gãy. Gãy là khi thiếu hẳn bước, thiếu trường, hoặc luật chặn không hiện trên màn | Bản bấm thử chưa có máy chủ. Sai thì đếm thiếu chỗ gãy, ghi ở phần 6 |
| Đang hỏi Minh | Học phí thu trước ghi doanh thu lúc xuất hoá đơn hay chia theo buổi dạy | Mặc định: lúc xuất hoá đơn, như app đang làm. Ghi ở phần 6 các màn sẽ đổi nếu Minh chọn khác |

## 5. Khác với lời thô

| Minh nói | Đề làm | Vì sao |
|---|---|---|
| Audit "từng màn, module, khu vực nghiệp vụ" | Audit theo hai trục: quy trình (phần 2) và màn (phần 3). Module và khu vực nghiệp vụ nằm trong cột khu, cột quy trình | Soi từng màn không trả lời được câu "các phòng có làm trọn việc không". Một màn đẹp vẫn có thể nằm trong một luồng gãy |
| "Giao diện tốt hơn" | Chỉ ra lỗi, căn cứ, hướng sửa và kiểu trang. Không vẽ lại màn | Một đề một đầu ra. Vẽ lại là việc "Dựng khung trang chung" đã chốt, cần Minh duyệt mẫu riêng |
| "Vận hành được" | Thêm phần 2 theo quy trình với 6 phép thử. Đề dùng bằng chứng cố định trong repo nên mọi phụ bếp chạy được bằng lệnh | Hai nghĩa ở `de-tho.md` |
| "Toàn bộ ERP" trong gói bàn giao | Không audit mã phân quyền (Cloudflare Worker) trong gói. Chỉ dùng đặc tả phân quyền để kiểm "đúng vai" | Minh nói "ERP và giao diện ERP". Mã chưa chạy trên mạng, soi mã là một việc phần mềm riêng theo phần B của quy trình |

Cách đặt đề khác đã xét: chạy lại 118 phase, mỗi màn một lượt. Không chọn vì đó là việc đang làm dở, không trả lời câu luồng có chạy trọn không, và mất hàng trăm lượt gọi AI. Cách thứ hai: chia 6 đề theo khu. Không chọn vì lỗi chung xuyên khu bị cắt vụn, Minh mất toàn cảnh. Nếu lớp 0 thấy một lượt làm không đọc hết, tách thành hai đề: quy trình và màn.

## 6. Phần phải giữ và giới hạn

- Giữ tên khu, tên mục, mã màn, mã chứng từ như trong app. Muốn đổi tên thì ghi "đổi A thành B" kèm luật, vì một thứ một tên trên mọi màn.
- Không vẽ, không sửa app, không đề xuất màn mới mà không chỉ ra bước quy trình nó phục vụ, vì luật 28 "Nghiệp vụ trước, màn sau".
- Số đo lấy từ `erp/do-man/`. Tự đo thêm thì ghi cách đo, khổ màn và lệnh, để người khác chạy lại ra cùng số.
- Mỗi phát hiện ghi mức chắc chắn: **Đo** (số máy), **Đọc** (trích chữ hoặc đặc tả), **Suy luận** (kèm căn cứ). Vì Minh quyết theo mức chắc chắn đó.
- Không chấm theo sở thích. Lỗi giao diện hay câu chữ nào không trỏ được tới một luật hoặc một việc bị cản thì bỏ.
- Khi hai căn cứ va nhau, thứ tự: đúng nghiệp vụ và an toàn dữ liệu, rồi ngưỡng tối thiểu của `tieu-chuan/ui-ux.md` mục A4 (chữ từ 12 px, tương phản), rồi luật riêng của ERP trong `erp/bo-luat-erp.md`, rồi mặc định của tiêu chuẩn. Ghi mọi va chạm vào phần 5 của đầu ra.
- Không đưa lương, thù lao, số liệu tài chính thật, tên khách thật, vì repo công khai.
- Ưu tiên sửa xếp theo: chặn quy trình, rồi sai dữ liệu hoặc sai quyền, rồi cản thao tác hằng ngày, rồi hình thức.

## 7. Tiêu chí nghiệm thu

- [ ] Phần 1 mở bằng tối đa 5 câu kết luận, trước mọi bảng, dưới 400 chữ
- [ ] Bảng 10 việc sửa đầu tiên có đúng 10 dòng, dòng nào cũng đủ năm cột: việc, số màn, quy trình, căn cứ, làm ở đâu
- [ ] Phần 2 có đủ 33 quy trình của ba file nghiệp vụ và 7 luồng xuyên phòng, không thiếu dòng nào
- [ ] Mỗi dòng phần 2 có một kết luận trong ba: Chạy trọn, Gãy ở bước …, Chưa có màn; dòng không phải Chạy trọn ghi tên phép thử trượt
- [ ] Sáu phép thử được dùng đúng tên: đủ bước, đủ trường, luật chặn hiện trên màn, dữ liệu chảy và một sổ gốc, đúng vai, dùng nhanh hằng ngày
- [ ] Phần 3 có đúng 118 dòng, khớp mã trong `erp/do-man/do-man.json`, không thêm không thiếu
- [ ] Màn ghi "Không có lỗi lớn" không được có số đo trượt luật trong `erp/do-man/do-man.json` (dòng dữ liệu đầu quá 180 px theo luật 22, chưa qua phase, có dòng "Luật/Sau khi") trừ khi lỗi đó đã nằm ở phần 4 và dòng ghi tên lỗi chung
- [ ] Mỗi màn có đúng một kiểu trang; kiểu nằm ngoài danh sách đã dùng thì có lý do
- [ ] Mỗi màn ghi bước của quy trình nó phục vụ, hoặc ghi "Không thuộc quy trình nào" như một phát hiện
- [ ] Mỗi lỗi giao diện trỏ về một luật cụ thể (mục của `tieu-chuan/ui-ux.md` hoặc số luật trong `erp/bo-luat-erp.md`) và một bằng chứng
- [ ] Mỗi lỗi câu chữ trích nguyên văn chữ đang có trên màn, trỏ về luật (`tieu-chuan/ngon-ngu.md` mục C4, hoặc luật chữ, từ cấm trong `erp/bo-luat-erp.md`) và đưa câu sửa
- [ ] Mỗi phát hiện ghi mức chắc chắn: Đo, Đọc hoặc Suy luận
- [ ] Mọi số đo trích ra khớp `erp/do-man/do-man.json`
- [ ] Lỗi gặp ở từ 5 màn gom ở phần 4 kèm danh sách mã màn; phần 3 không chép lại mô tả
- [ ] Phần 5 xét ít nhất bốn chỗ va: năm khuôn màn trong bộ luật (có "Danh sách nhóm kèm bảng bên phải") với quyết định 17/12; luật 15 tối đa 8 mục thanh bên với số mục thanh bên hiện có; thang chữ có cỡ 11 với ngưỡng 12 px; dòng dữ liệu 52 ở luật bố cục 5 với dòng 22 đến 24 ở luật 21 và 32 đến 36 ở tiêu chuẩn mục A4
- [ ] Có kết luận về khổ dùng thật (laptop 1440 × 900, điện thoại), dựa trên số đo khung thu nhỏ
- [ ] Mỗi việc sửa ghi làm ở đâu: khung chung, phase của màn, hay Minh quyết
- [ ] Không đề xuất màn mới mà không có bước quy trình đi kèm
- [ ] Không có lương, thù lao, số liệu tài chính thật hay tên khách thật
- [ ] Phần 6 nêu điều chưa kiểm được, gồm ít nhất: chưa có người dùng thật, chưa có máy chủ, ảnh hưởng của câu hỏi học phí thu trước

**Tiền nghiệm thất bại**, giả sử một tháng sau file này bị bỏ không dùng:

1. Quá dài, Minh không đọc tới chỗ quan trọng. Chặn bằng: phần 1 dưới 400 chữ, bảng 10 việc, lỗi chung gom một lần.
2. Phát hiện không kiểm lại được, mỗi người hiểu một kiểu, cãi nhau thay vì sửa. Chặn bằng: mỗi lỗi có luật, bằng chứng, mức chắc chắn, số đo khớp file.
3. Danh sách sửa không gắn vào việc sắp làm nên không ai cầm đi làm. Chặn bằng: cột "làm ở đâu" và giả định 7 kiểu trang nối thẳng với việc khung chung.

## 8. Tiêu chuẩn, tri thức và mẫu

- Tri thức nghề: `tri-thuc/van-hanh.md`
- Tài liệu gốc: `erp/dac-ta/nghiep-vu-nhan-su.md`, `erp/dac-ta/nghiep-vu-tai-chinh.md`, `erp/dac-ta/nghiep-vu-kinh-doanh.md`, `erp/dac-ta/quy-trinh-xuyen-phong.md`, `erp/dac-ta/chuc-nang-theo-khu.md`, `erp/dac-ta/phan-quyen.md`, `erp/dac-ta/trang-mo-dau-theo-vai.md`, `erp/dac-ta/ke-hoach-nang-cap-10-dot.md`, `erp/bo-luat-erp.md`
- Bằng chứng đo: `erp/do-man/do-man.md`, `erp/do-man/do-man.json`, chữ từng màn trong `erp/do-man/chu/`, bản chạy `erp/ban-bam-thu/index.html`
- Tiêu chuẩn cho chính app được audit: `tieu-chuan/ui-ux.md` phần A, B, mục C1 và C5; `tieu-chuan/ngon-ngu.md` phần A, B và mục C4
- Tiêu chuẩn cho file audit: `tieu-chuan/ui-ux.md` mục C2, C3 và C5; `tieu-chuan/ngon-ngu.md` mục C2
- Mẫu tốt, để học cách nghĩ, không để chép:

  | Màn | Kiểu trang | Lỗi | Căn cứ | Chắc chắn | Sửa | Làm ở đâu |
  |---|---|---|---|---|---|---|
  | 11c Phiếu chi | Hàng chờ | Dòng dữ liệu đầu ở 318 px | Luật 22: phần đầu không quá 180 px | Đo | Dải 5 bước thành chip lọc có số đếm, 5 thẻ số thành dòng tổng của bảng | Khung chung |

- Mẫu dở: "Giao diện còn hơi rối, nên tối ưu trải nghiệm người dùng." Không có màn, không có luật, không có bằng chứng, không biết sửa gì.
