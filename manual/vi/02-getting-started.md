# Bắt đầu

Omarchy được cài đặt bằng một ISO. Bạn có thể chọn giữa cài đặt toàn bộ đĩa, chiếm trọn ổ đĩa, hoặc cài đặt vào vùng trống, đặt Omarchy vào vùng chưa phân bổ trên ổ đĩa — đó là cách bạn dual boot cùng Windows hoặc một hệ điều hành khác (xem [cài đặt dual-boot](50-dual-boot-install.md) — lưu ý bạn cần tắt BitLocker trong Windows trước). Dù chọn cách nào, cài đặt mặc định mã hóa toàn bộ, và tùy chọn toàn bộ đĩa sẽ xóa sạch ổ đĩa đã chọn, vì vậy hãy nhớ sao lưu trước khi dùng một ổ đĩa hiện có!

Trên Apple Silicon Mac, thay vào đó bạn cài đặt từ macOS, không cần ISO hay USB. Xem [Omarchy cho Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Tải Omarchy ISO](https://omarchy.org/) trước, chép nó vào một USB (dùng [Rufus](https://rufus.ie/) trên Windows, [balenaEtcher](https://etcher.balena.io/) trên Mac, hoặc [caligula](https://github.com/ifd3f/caligula) trên Linux), và khởi động từ USB đó.

_Bạn phải tắt Secure Boot và/hoặc TPM trong BIOS. Bạn phải tắt chúng để có thể cài đặt Omarchy. Chúng là các cơ chế bảo mật của Microsoft dành cho Windows và các bản phân phối Linux liên kết với Microsoft._

Sau đó trả lời các câu hỏi cấu hình, và xác nhận chúng như thế này:

 ![install-config](images/install-config.webp)

Sau đó chọn một ổ đĩa cho bản cài đặt của bạn, và ngồi xem màn trình diễn cài đặt. Việc này có thể hoàn tất trong dưới một phút trên các máy hiện đại nhanh nhất, nhưng ngay cả trên một máy tính cũ hơn cũng không nên mất quá 5 phút.

 ![install-done](images/install-done.webp)

Giờ bạn đã sẵn sàng để Omarchy!

### Dùng bàn phím có dây hoặc 2.4ghz!

Mã hóa toàn bộ đĩa sẽ không cho phép bạn nhập mật khẩu từ bàn phím Bluetooth lúc khởi động. Giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên PC. Bạn sẽ cần một bàn phím dùng dongle 2.4ghz hoặc cáp (dù sao cũng tốt hơn nhiều về độ trễ!). Cá nhân tôi rất thích [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Cài đặt cho chủ sở hữu khác

Nếu bạn đang cài máy cho người khác — một thành viên gia đình, một nhân viên mới, một người mua — bạn không nên trả lời các câu hỏi cá nhân thay cho họ. Nhấn `Ctrl + C` ngay tại màn hình đầu tiên của trình cài đặt (phần chọn bàn phím), và Omarchy sẽ đề nghị chuẩn bị máy cho một chủ sở hữu khác thay vào đó. Hệ thống cài đặt ngay lập tức, nhưng toàn bộ thiết lập cá nhân — bố cục bàn phím, tên người dùng, mật khẩu — được hoãn lại cho đến khi máy khởi động lần đầu tiên. Ổ đĩa vẫn được mã hóa theo mặc định, và mật khẩu chủ sở hữu mới chọn trong lần khởi động đầu tiên đó cũng trở thành mật khẩu mã hóa. (Một máy bạn đã sử dụng cũng có thể bàn giao mà không cần cài đặt lại — xem [đặt lại máy tính](48-security.md).)

### Cài đặt không cần giám sát

ISO cũng có thể tự cài đặt hoàn toàn — không bàn phím, không trình hướng dẫn — khi nó được cung cấp cấu hình trên một ổ đĩa thứ hai. Đó là cách dùng Omarchy làm ảnh nền cho các VM và dàn máy. Xem [cài đặt không cần giám sát](51-unattended-installs.md).

### Mã hóa

Omarchy luôn được cài đặt kèm mã hóa. Đó là lựa chọn an toàn, có trách nhiệm cho bất kỳ máy tính nào có thể bị mất hoặc bị đánh cắp. Bạn không muốn bất kỳ ai có quyền tiếp cận phần cứng của bạn lại có thể lấy được dữ liệu của bạn!

Đối với một máy phải khởi động mà không có ai ở đó để nhập mật khẩu đĩa, như một máy từ xa hoặc một máy bạn đã giao cho một agent, hãy bật [Đăng nhập không cần mật khẩu](48-security.md#passwordless-login) thay vào đó.

### Ngôn ngữ

Omarchy hỗ trợ 50 ngôn ngữ — cùng bộ với omarchy.org — và tiếng Anh là mặc định. Để chuyển đổi, mở menu Omarchy và đi tới _Cài đặt > Khu vực > Ngôn ngữ_, hoặc chạy `omarchy language <code>` trong terminal (`omarchy language list` hiển thị các mã). Menu, desktop và các thông báo của chính Omarchy thay đổi ngôn ngữ ngay lập tức, và mọi ứng dụng bạn mở sau đó cũng theo đó. Các ứng dụng đã mở sẽ chuyển khi bạn khởi động lại chúng.

Để giữ nguyên ngôn ngữ nhưng viết ngày, giờ, số, tiền, đơn vị và khổ giấy theo cách của một khu vực khác (ví dụ tiếng Anh với ngày kiểu châu Âu và đồng hồ 24 giờ), chọn một khu vực trong _Cài đặt > Khu vực > Định dạng_, nơi mỗi lựa chọn hiển thị một ví dụ, hoặc chạy `omarchy region formats <code>` (`omarchy region formats list` hiển thị các mã). _Giống như ngôn ngữ_ quay lại các định dạng riêng của ngôn ngữ đó. Giống như chuyển đổi ngôn ngữ, thay đổi này áp dụng cho các ứng dụng bạn mở sau đó.

Omarchy có hai phiên bản. Phiên bản Trung Quốc có các mirror Trung Quốc của Omarchy, và các ứng dụng hoạt động tại Trung Quốc đại lục thay cho các ứng dụng bị chặn, cùng với các phím tắt của chúng; phiên bản toàn cầu là mọi thứ còn lại. Trình cài đặt chọn phiên bản Trung Quốc dựa trên múi giờ Trung Quốc đại lục. Để chuyển đổi, chọn _Trung Quốc_ hoặc _Toàn cầu_ trong _Cài đặt > Khu vực > Phiên bản_, hoặc chạy `omarchy region set cn` hoặc `omarchy region set global`. Nó thêm các ứng dụng và phím tắt của phiên bản đó và cập nhật hệ thống từ các mirror của nó ngay lập tức; các công cụ dành cho nhà phát triển như npm, pip và Go sẽ theo sau lần khởi động lại tiếp theo của bạn.

### Trợ giúp nếu bạn bị kẹt

Nếu bạn bị kẹt, bạn thường có thể tìm thấy ai đó sẵn lòng giúp đỡ trong kênh _#omarchy-help_ trên [Discord cộng đồng](https://omarchy.org/discord).
