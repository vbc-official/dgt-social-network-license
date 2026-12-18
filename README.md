# Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến

> **Nhóm chuyên môn:** TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân | **Kho độc lập:** `vbc-official/dgt-social-network-license` | **Giấy phép:** MIT

Hướng dẫn chuẩn bị điều kiện kỹ thuật, xác thực người dùng qua số điện thoại/VNeID, lưu trữ dữ liệu tại Việt Nam và lập hồ sơ xin cấp Giấy phép thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp xây dựng diễn đàn, cộng đồng trực tuyến, app chia sẻ nội dung, hỏi đáp hoặc nền tảng cho phép người dùng tự tạo tài khoản đăng bài, bình luận, livestream.
- Cần phân biệt giữa mạng xã hội có lượng truy cập lớn (bắt buộc cấp phép) và mạng xã hội có lượng truy cập thấp (thực hiện thủ tục thông báo theo NĐ 147/2024/NĐ-CP).
- Chuẩn hóa quy trình kiểm duyệt nội dung, xác thực tài khoản và gỡ bỏ thông tin vi phạm theo yêu cầu cơ quan chức năng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `dgt-social-network-license` để thực hiện: Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 147/2024/NĐ-CP - quy định điều kiện cấp Giấy phép thiết lập mạng xã hội và nghĩa vụ xác thực người dùng.
- Luật An ninh mạng - yêu cầu lưu trữ dữ liệu người dùng tại Việt Nam và gỡ bỏ nội dung vi phạm trong 24 giờ.
- Luật Trẻ em và quy định về bảo vệ trẻ em trên môi trường mạng (phân loại độ tuổi, gắn nhãn nội dung).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông số lưu lượng & mô hình** | Ước tính lượt truy cập thường xuyên (lớn hơn hay nhỏ hơn 10.000 lượt/tháng hoặc 1.000 người dùng thường xuyên) để xác định cấp phép hay thông báo. |
| **Hạ tầng kỹ thuật & máy chủ** | Hợp đồng thuê máy chủ đặt tại Việt Nam, hệ thống xác thực SĐT/VNeID, bộ lọc từ khóa và lưu trữ nhật ký. |
| **Thỏa thuận cung cấp dịch vụ MXH** | Điều khoản sử dụng mạng xã hội công khai, cơ chế báo cáo vi phạm và quy trình xử lý tài khoản vi phạm. |
| **Hồ sơ nhân sự quản trị** | Thông tin người chịu trách nhiệm quản lý nội dung (tốt nghiệp đại học trở lên) và nhân sự kỹ thuật vận hành 24/7. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông số lưu lượng & mô hình": "<Ước tính lượt truy cập thường xuyên (lớn hơn hay>",
  "Hạ tầng kỹ thuật & máy chủ": "<Hợp đồng thuê máy chủ đặt tại Việt Nam, hệ thống>",
  "Thỏa thuận cung cấp dịch vụ MXH": "<Điều khoản sử dụng mạng xã hội công khai, cơ chế>",
  "Hồ sơ nhân sự quản trị": "<Thông tin người chịu trách nhiệm quản lý nội dun>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại nghĩa vụ Thông báo hay Xin cấp phép theo NĐ 147/2024
  - Đánh giá quy mô người dùng: Mạng xã hội có lượng truy cập thường xuyên thấp thực hiện Thông báo; khi vượt ngưỡng phải nộp hồ sơ Xin cấp phép.
  - Kiểm tra điều kiện ngành nghề trên ĐKKD và tính hợp lệ của tên miền .vn / quốc tế.

### Bước 2: Hoàn thiện tính năng xác thực tài khoản và kiểm duyệt kỹ thuật
  - Tích hợp bắt buộc xác thực tài khoản người dùng bằng số điện thoại di động tại Việt Nam hoặc định danh điện tử (VNeID) trước khi đăng bài, bình luận hoặc livestream.
  - Xây dựng hệ thống lọc tự động từ khóa vi phạm, công cụ báo cáo nội dung xấu độc và lưu trữ dữ liệu người dùng tại Việt Nam.

### Bước 3: Soạn thảo Thỏa thuận sử dụng dịch vụ MXH và Đề án
  - Soạn Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội nêu rõ các hành vi bị cấm, cơ chế bảo vệ dữ liệu cá nhân và bảo vệ trẻ em.
  - Hoàn thiện Đơn đề nghị và Đề án thiết lập mạng xã hội kèm sơ đồ tổ chức, nhân sự và hạ tầng kỹ thuật.

### Bước 4: Nộp hồ sơ và chuẩn bị môi trường thẩm định thực tế
  - Nộp hồ sơ tới cơ quan có thẩm quyền (Cục Phát thanh, Truyền hình và Thông tin điện tử hoặc Sở được phân cấp).
  - Cung cấp tài khoản test (User/Moderator/Admin) để cơ quan thẩm định kiểm tra luồng xác thực SĐT, đăng bài và gỡ bài.

### Bước 5: Vận hành hậu kiểm và báo cáo định kỳ
  - Hiển thị số Giấy phép/Xác nhận thông báo và đường link Thỏa thuận dịch vụ ở chân trang.
  - Thực hiện gỡ bỏ nội dung vi phạm trong vòng 24 giờ kể từ khi nhận yêu cầu từ cơ quan chức năng và báo cáo thống kê định kỳ hằng năm.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc xác thực: Chỉ tài khoản đã xác thực bằng SĐT tại Việt Nam hoặc VNeID mới được viết bài, bình luận, livestream và chia sẻ thông tin.
- Quy tắc lưu trữ: Lưu trữ thông tin tài khoản, thời gian đăng nhập/đăng xuất và địa chỉ IP tối thiểu 02 năm theo quy định.
- Quy tắc 24 giờ: Gỡ bỏ nội dung xâm phạm an ninh quốc gia, bôi nhọ, tin giả trong vòng 24 giờ (hoặc 3 giờ đối với nội dung khẩn cấp).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Xây dựng tính năng cộng đồng/diễn đàn trên app bán hàng nhưng không xin phép/thông báo mạng xã hội, dễ bị xử phạt thiết lập MXH không phép.
- [!] Cho phép người dùng đăng nhập bằng email ẩn danh và đăng bài tự do mà không xác thực số điện thoại Việt Nam.
- [!] Không hiển thị Thỏa thuận sử dụng dịch vụ MXH ngay tại màn hình đăng ký tài khoản.

### Checklist đầu ra bắt buộc
- [ ] Đơn đề nghị và Đề án thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP.
- [ ] Văn bản Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội công khai.
- [ ] Đặc tả kỹ thuật luồng xác thực SĐT/VNeID, lưu trữ IP/log tại Việt Nam và bộ lọc kiểm duyệt.
- [ ] Hồ sơ nhân sự chịu trách nhiệm nội dung/kỹ thuật và tài khoản kiểm thử phục vụ thẩm định.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/dgt-social-network-license.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\dgt-social-network-license` (Windows) hoặc `~/.gemini/config/plugins/dgt-social-network-license` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/dgt-social-network-license/` vào `.agents/skills/dgt-social-network-license` hoặc `.claude/skills/dgt-social-network-license`.

### Cấu trúc tệp trong Repository
```text
dgt-social-network-license/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/dgt-social-network-license/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
