# Cài đặt Omarchy

Trên máy Mac Apple Silicon, bạn cài đặt ngay từ macOS, không cần ISO hay USB. Xem [Omarchy cho Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Trên các máy được hỗ trợ khác, Omarchy cài đặt từ một chiếc USB chỉ trong vài giây trên những máy hiện đại nhanh nhất và không quá 30 giây ngay cả trên một máy tính cũ hơn. Việc cài đặt luôn được mã hóa toàn bộ, và cài đặt toàn bộ ổ đĩa sẽ xóa sạch ổ đĩa đã chọn, vì vậy hãy nhớ sao lưu trước khi dùng một ổ đĩa hiện có!

1. [Tải ISO của Omarchy](https://omarchy.org/) cho máy của bạn (xem [chọn ISO nào](#which-iso) bên dưới).
2. Ghi nó vào một chiếc USB. Dùng [Rufus](https://rufus.ie/) trên Windows, [balenaEtcher](https://etcher.balena.io/) trên Mac, hoặc [caligula](https://github.com/ifd3f/caligula) trên Linux.
3. Tắt **Secure Boot** trong cài đặt UEFI của bạn (màn hình firmware mà các PC cũ gọi là BIOS), nhưng hãy để **TPM 2.0** bật. Omarchy hỗ trợ Secure Boot, nhưng bản thân chiếc USB chưa thể khởi động khi tính năng này đang bật, vì vậy bạn hãy [thiết lập nó](49-security.md#secure-boot) sau khi Omarchy đã được cài đặt.
4. Khởi động từ chiếc USB.
5. Trả lời các câu hỏi cấu hình, và xác nhận chúng như thế này:

   ![Bảng xem lại các câu trả lời của bạn trong trình cài đặt, với Yes và "No, change it" ở phía dưới](images/install-config.webp)

6. Chọn một ổ đĩa cho bản cài đặt của bạn, rồi ngồi thư giãn và xem màn trình diễn cài đặt.

   ![Trình cài đặt thông báo Omarchy đã được cài đặt trong 2.51 giây, với nút Reboot Now](images/install-done.webp)

Giờ bạn đã sẵn sàng để Omarchy!

Chưa sẵn sàng cài đặt? Nhấn `Space` trên màn hình chào mừng của trình cài đặt để thử toàn bộ desktop Omarchy mà không động vào ổ đĩa của bạn. Phần cứng và driver của máy bạn được thiết lập cho phiên này, vì vậy bạn có thể thử Wi-Fi, âm thanh, theme và ứng dụng một cách thật sự.

### Chọn ISO nào

Có ba ISO, vì vậy hãy chọn ISO phù hợp với máy của bạn:

- **x86** cho PC dùng bộ xử lý Intel hoặc AMD.
- **ARM** cho NVIDIA DGX Spark, laptop RTX Spark của ASUS và Dell, và Raspberry Pi 4.
- **Snapdragon** cho laptop dùng bộ xử lý Qualcomm Snapdragon.

Ở Trung Quốc đại lục, thay vào đó hãy tải các ISO của phiên bản Trung Quốc từ [omarchy.cn](https://omarchy.cn/).

### Cài toàn bộ ổ đĩa hay dual boot

Trình cài đặt cung cấp hai kiểu cài đặt:

- Một **cài đặt toàn bộ ổ đĩa** chiếm toàn bộ ổ đĩa và xóa sạch nó.
- Một **cài đặt vào vùng trống** đặt Omarchy vào vùng chưa được phân bổ trên một ổ đĩa. Đó là cách bạn dual boot cùng với Windows hoặc một OS khác. Trước tiên bạn sẽ cần tắt BitLocker trong Windows. Xem [cài đặt dual-boot](04-dual-boot-install.md).

### Hãy dùng bàn phím có dây hoặc 2.4ghz!

Việc mã hóa toàn bộ ổ đĩa sẽ không cho phép bạn nhập mật khẩu từ một bàn phím Bluetooth lúc khởi động, giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên PC vậy. Bạn sẽ cần một bàn phím dùng dongle 2.4ghz hoặc cáp (dù sao thì cáp cũng dễ chịu hơn nhiều về độ trễ!). Cá nhân tôi rất thích [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Cài đặt cho một chủ sở hữu khác

Nếu bạn đang cài đặt máy cho người khác (một thành viên gia đình, một nhân viên mới, một người mua), bạn không nên trả lời các câu hỏi cá nhân thay cho họ. Nhấn `Ctrl + C` trên màn hình đầu tiên của trình cài đặt (phần chọn bàn phím), và Omarchy sẽ đề nghị chuẩn bị máy cho một chủ sở hữu khác thay vào đó.

Hệ thống cài đặt ngay lập tức, nhưng toàn bộ phần thiết lập cá nhân (bố cục bàn phím, tên người dùng, mật khẩu) được hoãn lại cho đến khi máy khởi động lần đầu tiên. Ổ đĩa vẫn được mã hóa, và mật khẩu mà chủ sở hữu mới chọn trong lần khởi động đầu tiên đó cũng trở thành mật khẩu mã hóa.

Một máy bạn đã sử dụng cũng có thể được bàn giao mà không cần cài đặt lại. Xem [đặt lại máy tính](49-security.md).

### Cài đặt không cần người điều khiển

ISO cũng có thể tự cài đặt hoàn toàn, không cần bàn phím và không cần trình hướng dẫn, khi nó được cung cấp cấu hình trên một ổ đĩa thứ hai. Đó là cách để coi Omarchy như một image cơ sở cho các VM và các máy trong hệ thống lớn. Xem [cài đặt không cần người điều khiển](06-unattended-installs.md).

### Mã hóa

Không có tùy chọn cài đặt mà không mã hóa. Đó là lựa chọn an toàn và có trách nhiệm cho bất kỳ máy tính nào có khả năng bị mất hoặc bị đánh cắp. Bạn không muốn bất kỳ ai có quyền tiếp cận phần cứng của bạn lại có thể lấy được dữ liệu của bạn!

Đối với một máy phải khởi động khi không có ai ở đó để nhập mật khẩu ổ đĩa, như một máy từ xa hoặc một máy bạn đã giao cho một agent, thay vào đó hãy bật [Đăng nhập không cần mật khẩu](49-security.md#passwordless-login).

### Trợ giúp khi bạn bị kẹt

Nếu bạn bị kẹt, bạn thường có thể tìm thấy ai đó sẵn lòng giúp đỡ trong kênh _#omarchy-help_ trên [Discord cộng đồng](https://omarchy.org/discord).
