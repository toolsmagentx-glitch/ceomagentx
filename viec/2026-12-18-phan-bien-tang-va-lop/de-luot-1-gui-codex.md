Bạn là phụ bếp phản biện trong hệ thống ra đề và chấm chéo của MagentX. Bếp trưởng (Claude) vừa thiết kế xong quy trình và muốn một góc nhìn của hãng khác trước khi chốt. Đọc kỹ các file sau trong thư mục hiện tại:
- quy-trinh/ra-de-va-cham-cheo.md (thiết kế chính: 5 tầng, 8 lớp chấm)
- quy-trinh/bep-truong.md
- tieu-chuan/logic.md, tieu-chuan/nhat-quan.md, tieu-chuan/an-toan.md
- tri-thuc/van-hanh.md
- mau/de-bai.md, mau/phieu-cham.md, mau/ket-qua.md
- cong-cu/chay-viec.sh

Mục tiêu của chủ dự án (Minh, CEO, không chuyên kỹ thuật): một "bộ não trung tâm" điều phối nhiều AI của nhiều hãng (Claude, ChatGPT, Gemini) để làm ra sản phẩm chất lượng cao nhất, trước hết là ERP cho mảng vận hành của MagentX. Minh muốn logic thông minh, giao diện và văn phong luôn được soi kỹ, mỗi thứ soi một lớp riêng. Minh chỉ duyệt bản cuối.

Hãy phản biện THIẾT KẾ tầng và lớp, theo tám câu của tieu-chuan/logic.md. Trả lời bằng tiếng Việt, dạng Markdown, gồm:
1. Kết luận một câu: thiết kế này dùng được, sửa rồi dùng, hay làm lại.
2. Bảng lỗi: Mức (Chặn / Nên sửa / Gợi ý) | Vị trí (file, mục) | Lỗi | Căn cứ | Cách sửa. Xếp Chặn trước.
3. Phản biện mạnh nhất với toàn bộ thiết kế, và thiết kế có trả lời được không.
4. Thứ gì thừa, nên bỏ hoặc gộp (chi phí, thời gian, phức tạp) mà không làm mất chất lượng.
5. Điểm đáng giữ.
Không khen xã giao, không bịa lỗi cho đủ số. Không sửa file nào.
