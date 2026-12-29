# Cài đặt Omarchy

Trên máy Mac dùng Apple Silicon, bạn cài đặt từ macOS thay vào đó, không cần ISO hay USB. Xem [Omarchy cho Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Trên các máy được hỗ trợ khác, Omarchy cài đặt từ USB trong chưa đầy một phút trên những máy hiện đại nhanh nhất và không quá 5 phút ngay cả trên máy tính cũ hơn. Quá trình cài đặt luôn được mã hóa hoàn toàn, và cài đặt toàn bộ đĩa sẽ xóa sạch ổ đĩa đã chọn, vì vậy hãy nhớ sao lưu trước khi dùng một ổ đĩa hiện có!

1. [Tải Omarchy ISO](https://omarchy.org/) cho máy của bạn (xem [ISO nào](#which-iso) bên dưới).
2. Ghi nó vào USB. Dùng [Rufus](https://rufus.ie/) trên Windows, [balenaEtcher](https://etcher.balena.io/) trên Mac, hoặc [caligula](https://github.com/ifd3f/caligula) trên Linux.
3. Tắt **Secure Boot** trong cài đặt UEFI của bạn (màn hình firmware mà các PC cũ gọi là BIOS), nhưng vẫn bật **TPM 2.0**. Omarchy hỗ trợ Secure Boot, nhưng bản thân USB chưa thể khởi động khi nó đang bật, vì vậy bạn [thiết lập nó](49-security.md#secure-boot) sau khi Omarchy đã được cài đặt.
4. Khởi động từ USB.
5. Trả lời các câu hỏi cấu hình, và xác nhận chúng như thế này:

![Bảng xem lại các câu trả lời của bạn trong trình cài đặt, với Yes và "No, change it" ở bên dưới](images/install-config.webp)

6. Chọn một ổ đĩa cho bản cài đặt của bạn, rồi ngồi thư giãn và xem màn trình diễn cài đặt.

![Trình cài đặt báo rằng Omarchy đã được cài đặt trong 2.51 giây, với nút Reboot Now](images/install-done.webp)

Giờ bạn đã sẵn sàng dùng Omarchy!

Chưa sẵn sàng cài đặt? Nhấn `Space` trên màn hình chào mừng của trình cài đặt để thử toàn bộ desktop Omarchy mà không động vào ổ đĩa của bạn. Phần cứng và driver của máy bạn được thiết lập cho phiên làm việc, vì vậy bạn có thể kiểm tra Wi-Fi, âm thanh, theme và ứng dụng một cách thực tế.

### ISO nào

Có ba ISO, vì vậy hãy chọn ISO dành cho máy của bạn:

- **x86** cho PC dùng bộ xử lý Intel hoặc AMD.
- **ARM** cho NVIDIA DGX Spark, laptop RTX Spark của ASUS và Dell, và Raspberry Pi 4.
- **Snapdragon** cho laptop dùng bộ xử lý Qualcomm Snapdragon.

Ở Trung Quốc đại lục, thay vào đó hãy tải các ISO của phiên bản Trung Quốc từ [omarchy.cn](https://omarchy.cn/).

### Cài toàn bộ đĩa hay dual boot

Trình cài đặt cung cấp hai kiểu cài đặt:

- **Cài đặt toàn bộ đĩa** chiếm toàn bộ ổ đĩa và xóa sạch nó.
- **Cài đặt vào vùng trống** đặt Omarchy vào vùng chưa được cấp phát trên một ổ đĩa. Đó là cách bạn dual boot cùng Windows hoặc một hệ điều hành khác. Trước tiên bạn sẽ cần tắt BitLocker trong Windows. Xem [cài đặt dual-boot](04-dual-boot-install.md).

### Dùng bàn phím có dây hoặc 2.4ghz!

Mã hóa toàn bộ đĩa sẽ không cho phép bạn nhập mật khẩu từ bàn phím Bluetooth lúc khởi động, giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên PC. Bạn sẽ cần một bàn phím dùng dongle 2.4ghz hoặc cáp (dù sao cách này cũng tốt hơn nhiều về độ trễ!). Cá nhân tôi rất thích [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Cài đặt cho một chủ sở hữu khác

Nếu bạn đang thiết lập máy cho người khác (một thành viên gia đình, một nhân viên mới, một người mua), bạn không nên trả lời các câu hỏi cá nhân thay cho họ. Nhấn `Ctrl + C` trên màn hình đầu tiên của trình cài đặt (phần chọn bàn phím), và Omarchy sẽ đề xuất chuẩn bị máy cho một chủ sở hữu khác thay vào đó.

Hệ thống cài đặt ngay lập tức, nhưng toàn bộ thiết lập cá nhân (bố cục bàn phím, tên người dùng, mật khẩu) được hoãn lại cho đến khi máy khởi động lần đầu tiên. Ổ đĩa vẫn được mã hóa, và mật khẩu mà chủ sở hữu mới chọn trong lần khởi động đầu tiên đó cũng trở thành mật khẩu mã hóa.

Một máy bạn đã sử dụng cũng có thể được bàn giao mà không cần cài đặt lại. Xem [đặt lại máy tính](49-security.md).

### Cài đặt không cần giám sát

ISO cũng có thể tự cài đặt hoàn toàn, không cần bàn phím và không cần trình hướng dẫn, khi nó được cung cấp cấu hình trên một ổ đĩa thứ hai. Đó là cách coi Omarchy như một image nền cho VM và các máy trong hệ thống lớn. Xem [cài đặt không cần giám sát](06-unattended-installs.md).

### Mã hóa

Không có tùy chọn cài đặt mà không mã hóa. Đó là lựa chọn an toàn, có trách nhiệm cho bất kỳ máy tính nào có khả năng bị mất hoặc bị đánh cắp. Bạn không muốn bất kỳ ai có quyền tiếp cận phần cứng của bạn cũng có thể lấy được dữ liệu của bạn!

Đối với một máy phải khởi động mà không có ai ở đó để nhập mật khẩu đĩa, như máy từ xa hoặc máy bạn đã giao cho một agent, thay vào đó hãy bật [Đăng nhập không cần mật khẩu](49-security.md#passwordless-login).

### Ngôn ngữ

Omarchy hỗ trợ 50 ngôn ngữ, cùng bộ ngôn ngữ với omarchy.org, và tiếng Anh là mặc định. Để chuyển đổi, mở menu Omarchy và đi tới _Setup > Region > Language_, hoặc chạy `omarchy language <code>` trong terminal (`omarchy language list` hiển thị các mã). Menu, desktop và thông báo riêng của Omarchy thay đổi ngôn ngữ ngay lập tức, và mọi ứng dụng bạn mở sau đó cũng làm theo. Các ứng dụng đã mở sẽ chuyển đổi khi bạn khởi động lại chúng.

![Menu Omarchy chuyển đổi giữa tiếng Anh, tiếng Catalan, tiếng Hy Lạp, tiếng Ba Lan và tiếng Sinhala](images/language-menu.webp)

Để giữ nguyên ngôn ngữ nhưng viết ngày, giờ, số, tiền, đơn vị và khổ giấy theo cách của một khu vực khác (ví dụ tiếng Anh với ngày tháng châu Âu và đồng hồ 24 giờ), chọn một khu vực trong _Setup > Region > Formats_, nơi mỗi lựa chọn hiển thị một mẫu, hoặc chạy `omarchy region formats <code>` (`omarchy region formats list` hiển thị các mã). _Same as language_ quay lại định dạng riêng của ngôn ngữ. Giống như chuyển đổi ngôn ngữ, nó áp dụng cho các ứng dụng bạn mở sau đó.

Omarchy có hai phiên bản. Phiên bản Trung Quốc có các mirror Trung Quốc của Omarchy (các máy chủ tải bản cập nhật), và các ứng dụng hoạt động ở Trung Quốc đại lục thay cho những ứng dụng bị chặn, cùng với phím tắt của chúng. Phiên bản toàn cầu là mọi thứ còn lại. Trình cài đặt chọn phiên bản Trung Quốc dựa trên múi giờ Trung Quốc đại lục.

Để chuyển đổi, chọn _China_ hoặc _Global_ trong _Setup > Region > Edition_, hoặc chạy `omarchy region set cn` hoặc `omarchy region set global`. Nó thêm các ứng dụng và phím tắt của phiên bản và cập nhật hệ thống từ các mirror của nó ngay lập tức; các công cụ dành cho nhà phát triển như npm, pip và Go sẽ làm theo sau lần khởi động lại tiếp theo của bạn.

### Trợ giúp nếu bạn bị kẹt

Nếu bạn bị kẹt, bạn thường có thể tìm thấy ai đó sẵn lòng giúp đỡ trong kênh _#omarchy-help_ trên [Discord cộng đồng](https://omarchy.org/discord).
