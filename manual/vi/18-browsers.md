# Trình duyệt

Omarchy được cài sẵn [Google Chrome](https://www.google.com/chrome/) làm trình duyệt mặc định. `Super + Shift + Return` (hoặc `Super + Shift + B`) mở nó, và `Super + Shift + Alt + B` mở một cửa sổ riêng tư. Nó được áp dụng chủ đề để khớp với phần còn lại của hệ thống, và đó là nơi mọi [ứng dụng web](19-web-apps.md) chạy bên trong.

![Google Chrome trong chủ đề Omarchy hiển thị omarchy.org](images/browsers-chrome.webp)

Chrome mở thẳng vào cửa sổ trình duyệt: không có màn hình chào mừng hay lời nhắc đăng nhập, thống kê sử dụng và báo cáo sự cố không được gửi tới Google, và các lời nhắc về quyền riêng tư quảng cáo đã bị tắt. Bạn vẫn có thể đăng nhập vào tài khoản Google của mình từ nút hồ sơ bất cứ khi nào bạn muốn đồng bộ hóa.

Nếu Chrome không hợp khẩu vị của bạn, bạn không bị kẹt với nó. Trong _Install > Browser_ ở menu Omarchy, bạn sẽ thấy [Chromium](https://www.chromium.org/) (bản dựng nguồn mở thuần túy mà Chrome được tạo ra từ đó), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/), và [Ladybird](https://ladybird.org/) (Edge chỉ có trên các máy x86). Chọn một cái và Omarchy sẽ cài đặt nó, thiết lập nó với các mặc định hợp lý, và áp dụng chủ đề hiện tại của bạn cho nó.

## Đặt một trình duyệt làm mặc định

Cài đặt một trình duyệt không tự động nâng nó lên làm mặc định. Để chuyển đổi, hãy vào _Setup > Defaults > Browser_ và chọn một cái. Trình duyệt mặc định hiện tại được đánh dấu bằng dấu kiểm, và chọn một trình duyệt bạn chưa có sẽ cài đặt nó trước.

Từ terminal thì là:

```bash
omarchy default browser firefox
```

Chạy nó mà không có đối số và nó sẽ cho bạn biết trình duyệt mặc định hiện tại. Thao tác này đặt mặc định cho toàn bộ hệ thống, vì vậy không chỉ các phím tắt của Omarchy tuân theo. Bất cứ thứ gì mở một liên kết, từ ứng dụng trò chuyện đến lệnh terminal, đều đi tới trình duyệt bạn đã chọn.

## Sao chép URL và Tải video

Các trình duyệt thuộc họ Chromium (chính Chromium, Chrome, Edge, Brave, và Brave Origin) đi kèm với ba tiện ích mở rộng của Omarchy: hai cái vươn ra khỏi trình duyệt và vào phần còn lại của hệ thống, và một cái dọn dẹp WhatsApp.

**Copy URL** đặt địa chỉ của tab hiện tại vào clipboard của bạn bằng `Alt + Shift + L`. Cách đó nhanh hơn việc nhấp vào thanh địa chỉ và sao chép, và vì nó đi qua clipboard của hệ thống thay vì của trình duyệt, bạn nhận được thông báo của Omarchy xác nhận việc đó và URL ngay lập tức có sẵn trong [lịch sử clipboard](11-unified-clipboard-history.md) và mọi ứng dụng khác. Cũng có một nút trên thanh công cụ, nếu bạn thích nhấp chuột hơn.

**Download Video** lấy video đang phát trên trang bạn đang xem bằng `Alt + Shift + D`. Nó chuyển URL cho [yt-dlp](https://github.com/yt-dlp/yt-dlp), vì vậy nó hoạt động trên nhiều trang hơn YouTube rất nhiều, và bản tải xuống sẽ nằm trong `~/Videos`. Tiến trình hiển thị trong cùng màn hình hiển thị trên màn hình mà âm lượng và độ sáng sử dụng, cập nhật tại chỗ thay vì chất đống các thông báo. Đặt `OMARCHY_YTDLP_DIR` nếu bạn muốn các tệp đi tới nơi khác. Xem [Câu hỏi thường gặp](51-faq.md) để biết nơi đặt các biến môi trường.

Cả hai tiện ích mở rộng đều giao tiếp với Omarchy thông qua một trình trợ giúp nhỏ được cài đặt cho bạn cùng với trình duyệt. Đó là mảnh ghép cho phép video của một trang web kết thúc trong thư mục home của bạn và một URL kết thúc trong lịch sử clipboard của bạn, điều mà một tiện ích mở rộng thông thường không thể tự làm được.

**WhatsApp Slim** khiến WhatsApp Web tuân theo chủ đề hệ thống của bạn và thu gọn danh sách trò chuyện của nó khi cửa sổ hẹp.

Những tiện ích này chỉ dành cho họ Chromium. Firefox và Zen không có chúng.

## Firefox và Zen

Firefox và Zen thuộc một họ khác, vì vậy chúng được đối xử khác: Omarchy thiết lập chúng với các mặc định hợp lý và chuyển chúng sang chế độ Wayland gốc (Wayland là hệ thống hiển thị mà Omarchy chạy trên đó), điều bạn muốn cho việc chia tỷ lệ phân số và cuộn bàn di chuột mượt mà.

Chúng không có các tiện ích mở rộng Chromium ở trên, và chúng không được Omarchy áp dụng chủ đề, vì vậy những phần đó của trải nghiệm là do bạn tự thiết lập.

## Ladybird

Ladybird là một trình duyệt được viết từ đầu, với engine riêng thay vì của Chromium hay Firefox. Nó vẫn đang ở giai đoạn alpha, vì vậy hãy lường trước các trang web chưa hoạt động được, và Omarchy cài đặt nó nguyên trạng: không tiện ích mở rộng, không chủ đề, không chính sách. Nó cũng không có cửa sổ riêng tư, vì vậy `Super + Shift + Alt + B` mở nó với một hồ sơ tạm thời sẽ bị xóa khi bạn đóng nó. [Ứng dụng web](19-web-apps.md) tiếp tục chạy trong Chrome hoặc Chromium.

## Gỡ bỏ lại một trình duyệt

Bất kỳ trình duyệt nào trong số này, bao gồm cả Chrome, đều có thể được gỡ bỏ lại trong _Remove > Browser_. Các liên kết sau đó sẽ đi tới Chrome hoặc Chromium nếu cái còn lại vẫn được cài đặt.
