# Bắt đầu

Omarchy được cài đặt bằng một ISO. Bạn có thể chọn giữa cài đặt toàn bộ ổ đĩa, chiếm toàn bộ ổ đĩa, hoặc cài đặt vào vùng trống, đặt Omarchy vào vùng chưa được phân bổ trên một ổ đĩa — đó là cách bạn dual boot cùng với Windows hoặc một hệ điều hành khác (xem [cài đặt dual-boot](50-dual-boot-install.md) — lưu ý rằng bạn sẽ cần tắt BitLocker trong Windows trước). Dù bằng cách nào, quá trình cài đặt luôn được mã hóa hoàn toàn, và tùy chọn toàn bộ ổ đĩa sẽ xóa sạch ổ đĩa đã chọn, vì vậy hãy chắc chắn sao lưu trước khi dùng một ổ đĩa hiện có!

Trên máy Mac dùng Apple Silicon, thay vào đó bạn cài đặt từ macOS, không cần ISO hay USB. Xem [Omarchy cho Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

Trước tiên hãy [tải ISO Omarchy](https://omarchy.org/), chép nó vào một USB (dùng [Rufus](https://rufus.ie/) trên Windows, [balenaEtcher](https://etcher.balena.io/) trên Mac, hoặc [caligula](https://github.com/ifd3f/caligula) trên Linux), và khởi động từ USB đó.

Có ba ISO, vì vậy hãy chọn ISO dành cho máy của bạn:

- **x86** dành cho PC dùng bộ xử lý Intel hoặc AMD.
- **ARM** dành cho NVIDIA DGX Spark, laptop RTX Spark từ ASUS và Dell, và Raspberry Pi 4.
- **Snapdragon** dành cho laptop dùng bộ xử lý Qualcomm Snapdragon.

Ở Trung Quốc đại lục, thay vào đó hãy tải các ISO của phiên bản Trung Quốc từ [omarchy.cn](https://omarchy.cn/).

Omarchy hỗ trợ Secure Boot, và bạn [thiết lập nó](48-security.md#secure-boot) sau khi Omarchy đã được cài đặt. Bản thân USB chưa thể khởi động khi tính năng này đang bật, vì vậy hãy tắt **Secure Boot** trong cài đặt UEFI của bạn trước khi khởi động USB, nhưng hãy để **TPM 2.0** bật.

Chưa sẵn sàng cài đặt? Nhấn `Space` trên màn hình chào mừng của trình cài đặt để thử toàn bộ desktop Omarchy mà không động vào ổ đĩa của bạn. Phần cứng và driver của máy bạn được thiết lập cho phiên làm việc, vì vậy bạn có thể kiểm tra Wi-Fi, âm thanh, theme và ứng dụng một cách thực tế.

Sau đó trả lời các câu hỏi cấu hình, và xác nhận chúng như thế này:

 ![install-config](images/install-config.webp)

Sau đó chọn một ổ đĩa cho việc cài đặt của bạn, và ngồi thư giãn xem màn trình diễn cài đặt. Việc này có thể hoàn thành trong chưa đầy một phút trên những máy hiện đại nhanh nhất, nhưng ngay cả trên một máy tính cũ hơn cũng không nên mất quá 5 phút.

 ![install-done](images/install-done.webp)

Giờ bạn đã sẵn sàng dùng Omarchy!

### Dùng bàn phím có dây hoặc 2.4ghz!

Tính năng mã hóa toàn bộ ổ đĩa sẽ không cho phép bạn nhập mật khẩu từ bàn phím Bluetooth khi khởi động. Cũng giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên một PC. Bạn sẽ cần một bàn phím dùng dongle 2.4ghz hoặc cáp (dù sao cách này cũng tốt hơn nhiều về độ trễ!). Cá nhân tôi rất thích [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Cài đặt cho một chủ sở hữu khác

Nếu bạn đang thiết lập một máy cho người khác — một thành viên gia đình, một nhân viên mới, một người mua — bạn không nên trả lời các câu hỏi cá nhân thay cho họ. Nhấn `Ctrl + C` trên màn hình đầu tiên của trình cài đặt (màn hình chọn bàn phím), và Omarchy sẽ đề xuất chuẩn bị máy cho một chủ sở hữu khác thay vào đó. Hệ thống được cài đặt ngay lập tức, nhưng toàn bộ thiết lập cá nhân — bố cục bàn phím, tên người dùng, mật khẩu — được hoãn lại cho đến khi máy khởi động lần đầu tiên. Ổ đĩa vẫn được mã hóa, và mật khẩu mà chủ sở hữu mới chọn trong lần khởi động đầu tiên đó cũng trở thành mật khẩu mã hóa. (Một máy bạn đã dùng cũng có thể được bàn giao mà không cần cài đặt lại — xem [đặt lại máy tính](48-security.md).)

### Cài đặt không cần giám sát

ISO cũng có thể tự cài đặt hoàn toàn — không cần bàn phím, không cần trình hướng dẫn — khi nó được cung cấp cấu hình của nó trên một ổ đĩa thứ hai. Đó là cách để coi Omarchy như một base image cho VM và các máy trong một fleet. Xem [cài đặt không cần giám sát](51-unattended-installs.md).

### Mã hóa

Omarchy luôn được cài đặt kèm mã hóa. Đó là lựa chọn an toàn, có trách nhiệm cho bất kỳ máy tính nào có khả năng bị mất hoặc bị đánh cắp. Bạn không muốn bất kỳ ai có quyền tiếp cận phần cứng của bạn lại có thể lấy được dữ liệu của bạn!

Đối với một máy phải khởi động khi không có ai ở đó để nhập mật khẩu ổ đĩa, như một máy từ xa hoặc một máy bạn đã giao cho một agent, thay vào đó hãy bật [đăng nhập không cần mật khẩu](48-security.md#passwordless-login).

### Ngôn ngữ

Omarchy nói được 50 ngôn ngữ — cùng một bộ như omarchy.org — và tiếng Anh là mặc định. Để chuyển đổi, hãy mở menu Omarchy và đi tới _Thiết lập > Khu vực > Ngôn ngữ_, hoặc chạy `omarchy language <code>` trong một terminal (`omarchy language list` hiển thị các mã). Menu, desktop, và các thông báo của chính Omarchy thay đổi ngôn ngữ ngay lập tức, và mọi ứng dụng bạn mở sau đó cũng làm theo. Các ứng dụng đã mở sẽ chuyển đổi khi bạn khởi động lại chúng.

Để giữ nguyên ngôn ngữ nhưng viết ngày, giờ, số, tiền, đơn vị và khổ giấy theo cách của một khu vực khác (ví dụ tiếng Anh với ngày tháng kiểu châu Âu và đồng hồ 24 giờ), hãy chọn một khu vực trong _Thiết lập > Khu vực > Định dạng_, nơi mỗi lựa chọn hiển thị một ví dụ mẫu, hoặc chạy `omarchy region formats <code>` (`omarchy region formats list` hiển thị các mã). _Giống như ngôn ngữ_ sẽ quay lại các định dạng của chính ngôn ngữ đó. Giống như việc chuyển đổi ngôn ngữ, nó áp dụng cho các ứng dụng bạn mở sau đó.

Omarchy có hai phiên bản. Phiên bản Trung Quốc có các mirror Trung Quốc của Omarchy, và các ứng dụng hoạt động ở Trung Quốc đại lục thay cho những ứng dụng bị chặn, cùng với các phím tắt của chúng; phiên bản toàn cầu là mọi thứ còn lại. Trình cài đặt chọn phiên bản Trung Quốc dựa trên múi giờ Trung Quốc đại lục. Để chuyển đổi, hãy chọn _Trung Quốc_ hoặc _Toàn cầu_ trong _Thiết lập > Khu vực > Phiên bản_, hoặc chạy `omarchy region set cn` hoặc `omarchy region set global`. Nó thêm các ứng dụng và phím tắt của phiên bản và cập nhật hệ thống từ các mirror của nó ngay lập tức; các công cụ dành cho nhà phát triển như npm, pip và Go sẽ làm theo sau lần khởi động lại tiếp theo của bạn.

### Trợ giúp nếu bạn bị kẹt

Nếu bạn bị kẹt, bạn thường có thể tìm thấy ai đó sẵn lòng giúp đỡ trong kênh _#omarchy-help_ trên [Discord cộng đồng](https://omarchy.org/discord).
