# Công cụ Shell

Ngoài các công cụ Linux tiêu chuẩn, Omarchy còn đi kèm với một loạt công cụ nâng cao cho shell, dòng lệnh mà bạn gõ trong terminal. Dưới đây là những công cụ quan trọng nhất.

| Công cụ | Chức năng |
| --- | --- |
| `ff` (fzf) | Tìm file theo kiểu fuzzy |
| `cd` (Zoxide) | Nhảy tới các thư mục bạn đã từng vào |
| `rg` (ripgrep) | Tìm kiếm trong nội dung file |
| `ls` (eza) | Liệt kê thư mục |
| `fd` | Tìm file theo tên |
| `bat` | Hiển thị file với tô sáng cú pháp |
| `tldr` | Ví dụ ngắn gọn cho bất kỳ lệnh nào |
| `yt-dlp` | Tải video |
| `try` | Giữ các thử nghiệm lập trình ngăn nắp, có trật tự |

## fzf

[fzf](https://junegunn.github.io/fzf/) cho bạn khả năng tìm file theo kiểu fuzzy thông qua alias `ff`. Vào bất kỳ thư mục nào, gõ `ff`, và bạn sẽ có thể tìm đường tới bất kỳ file nào trong cây thư mục đó theo kiểu fuzzy, đồng thời xem trước các file bạn đang thu hẹp kết quả ở phía bên phải.

Bạn có thể dùng `Ctrl + R` để dùng fzf tìm kiếm theo kiểu fuzzy trong lịch sử lệnh của bạn.

Neovim có cùng kiểu trình tìm file fuzzy tích hợp sẵn trên `Space Space`.

Bạn có thể xem toàn bộ hướng dẫn qua `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) là công cụ thay thế cho cd. Nó ghi nhớ các thư mục bạn đã từng vào, để lần sau bạn có thể nhảy tới chúng dễ dàng hơn. Giả sử bạn chạy `cd ~/.config/omarchy` một lần. Lần sau, bạn chỉ cần chạy `cd omarchy` (hoặc thậm chí chỉ `cd oma`), và Zoxide sẽ đưa bạn thẳng tới đó.

Bạn có thể xem toàn bộ hướng dẫn qua `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) tìm kiếm trong nội dung file bằng cách dùng `rg <pattern> <path>`, chẳng hạn như `rg Controller app/` để tìm mọi chỗ nhắc tới `Controller` trong thư mục app.

Công cụ này cũng được Neovim sử dụng khi bạn gõ `Space S G`.

Bạn có thể xem toàn bộ hướng dẫn qua `man rg`.

## eza

[eza](https://eza.rocks/) là công cụ thay thế cho ls. Nó cho bạn danh sách thư mục với nhiều thông tin hơn, có màu sắc và biểu tượng. Theo mặc định, eza đã được đặt alias là ls. Bạn cũng có thể dùng `lt` để xem danh sách lồng nhau hai cấp. `lsa` cho bạn danh sách bao gồm cả file ẩn. Và `lta` là danh sách lồng nhau kèm file ẩn.

Bạn có thể xem toàn bộ hướng dẫn qua `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) là công cụ thay thế dễ dùng hơn cho `find`. Dùng `fd person.rb` để tìm file có tên `person.rb` trong cây thư mục hiện tại. `fd person.rb /` sẽ tìm trên toàn bộ hệ thống file. `fd person.rb / -H` tìm trên toàn bộ hệ thống file, bao gồm cả các thư mục ẩn.

Bạn có thể xem toàn bộ hướng dẫn qua `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) là `cat` với tô sáng cú pháp, số dòng và phân trang. Chạy `bat somefile.rb` và bạn sẽ hiểu vì sao rất khó quay lại cách cũ. Nó cũng đang âm thầm làm việc cho bạn ở những nơi khác: nó là thứ tô màu cho các trang man của bạn (những hướng dẫn bạn mở bằng `man`), và là thứ hiển thị bản xem trước trong `ff`.

Bạn có thể xem toàn bộ hướng dẫn qua `man bat`.

## tldr

[tldr](https://tldr.sh/) là liều thuốc giải cho những trang man mở đầu bằng ba màn hình lịch sử trước khi cho bạn thấy một ví dụ duy nhất. `tldr tar` cho bạn vài cách gọi lệnh mà bạn thực sự cần.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) tải video từ YouTube và hàng trăm trang web khác. `yt-dlp <url>` tải chất lượng tốt nhất có sẵn vào thư mục hiện tại.

Bạn có thể xem toàn bộ hướng dẫn qua `man yt-dlp`.

## try

[try](https://github.com/tobi/try) giúp bạn dễ dàng quản lý các thử nghiệm lập trình với các thư mục được đóng dấu theo ngày. Mọi thử nghiệm đều nằm trong `~/Work/tries` và bạn có thể truy cập chúng qua `try`.

## Thư mục bin của dự án

Omarchy không tự động thêm thư mục `bin/` của dự án vào `PATH`. Hãy chạy các công cụ nội bộ của dự án mà bạn tin cậy bằng đường dẫn tương đối tường minh, chẳng hạn như `bin/rails` hoặc `./bin/dev`.
