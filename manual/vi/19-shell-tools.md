# Công cụ Shell

Ngoài các công cụ Linux tiêu chuẩn, Omarchy còn đi kèm với một loạt công cụ shell nâng cao. Dưới đây là những công cụ chính.

## fzf

[fzf](https://junegunn.github.io/fzf/) cho phép bạn tìm kiếm mờ các tệp thông qua alias `ff`. Đi tới bất kỳ thư mục nào, gõ `ff`, và bạn sẽ có thể tìm kiếm mờ đến bất kỳ tệp nào trong cây thư mục đó, đồng thời xem bản xem trước của các tệp bạn đang thu hẹp ở phía bên phải.

Bạn có thể dùng `Ctrl + R` để dùng fzf tìm kiếm mờ trong lịch sử lệnh của mình.

Neovim có cùng loại công cụ tìm tệp mờ được tích hợp sẵn trên `Space Space`.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) là công cụ thay thế cho cd. Nó ghi nhớ các thư mục bạn đã từng vào, để lần sau bạn có thể nhảy đến chúng dễ dàng hơn. Giả sử bạn chạy `cd ~/.config/omarchy` một lần. Lần sau, bạn chỉ cần chạy `cd omarchy` (hoặc thậm chí chỉ `cd oma`), và Zoxide sẽ đưa bạn thẳng đến đó.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) tìm kiếm nội dung của các tệp bằng cách dùng `rg <pattern> <path>`, như `rg Controller app/` để tìm tất cả các lần nhắc đến `Controller` trong thư mục app.

Công cụ này cũng được Neovim sử dụng khi bạn gõ `Space S G`.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man rg`.

## eza

[eza](https://eza.rocks/) là công cụ thay thế cho ls. Nó cho bạn danh sách thư mục với nhiều thông tin hơn, màu sắc và biểu tượng. Theo mặc định, eza đã được đặt alias là ls. Bạn cũng có thể dùng `lt` để lấy danh sách hai cấp lồng nhau. `lsa` cho bạn danh sách bao gồm các tệp ẩn. Và `lta` là danh sách lồng nhau với các tệp ẩn.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) là công cụ thay thế dễ dùng hơn cho `find`. Dùng `fd person.rb` để tìm một tệp có tên `person.rb` trong cây thư mục hiện tại. `fd person.rb /` sẽ tìm kiếm trên toàn bộ hệ thống tệp. `fd person.rb / -H` tìm kiếm trên toàn bộ hệ thống tệp, bao gồm cả các thư mục ẩn.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) là `cat` với tô sáng cú pháp, số dòng và phân trang. Chạy `bat somefile.rb` và bạn sẽ hiểu vì sao khó mà quay lại được. Nó cũng âm thầm làm việc cho bạn ở những nơi khác: nó là thứ tô màu các trang man của bạn, và là thứ hiển thị các bản xem trước trong `ff`.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man bat`.

## tldr

[tldr](https://tldr.sh/) là liều thuốc giải cho những trang man mở đầu bằng ba màn hình lịch sử trước khi cho bạn thấy một ví dụ duy nhất. `tldr tar` cho bạn một vài cách gọi lệnh mà bạn thực sự muốn.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) tải video từ YouTube và hàng trăm trang web khác. `yt-dlp <url>` tải chất lượng tốt nhất hiện có vào thư mục hiện tại.

Bạn có thể tìm thấy hướng dẫn đầy đủ qua `man yt-dlp`.

## try

[try](https://github.com/tobi/try) giúp dễ dàng quản lý các thử nghiệm lập trình với các thư mục được đóng dấu ngày tháng. Tất cả các thử nghiệm đều nằm trong `~/Work/tries` và bạn có thể truy cập chúng qua `try`.

Omarchy không tự động thêm thư mục `bin/` của một dự án vào `PATH`. Hãy chạy các công cụ cục bộ đáng tin cậy của dự án bằng đường dẫn tương đối rõ ràng, chẳng hạn như `bin/rails` hoặc `./bin/dev`.
