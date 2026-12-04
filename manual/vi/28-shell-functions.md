# Các hàm shell

Omarchy đi kèm một tập hợp các hàm shell để đơn giản hóa các tác vụ thường gặp và đóng gói những lần gọi tham số rườm rà.

## Nén

- `compress [file/dir]`: Tạo một tệp lưu trữ tar.gz từ file/dir.
- `decompress [file.tar.gz]`: Giải nén một file tar.gz.

## Ổ đĩa

- `iso2sd [image.iso]`: Tạo một ổ đĩa có thể khởi động trên thẻ SD bằng file iso được tham chiếu và chọn ổ đĩa một cách tương tác.
- `format-drive [device] [name]`: Định dạng toàn bộ một đĩa với một phân vùng exFAT duy nhất (cũng hoạt động trên Windows và macOS). Chạy nó mà không có đối số để xem các ổ đĩa khả dụng. Hãy cẩn thận!

## Bố cục phát triển

Các bố cục phát triển đa khung tức thì cho tmux:

- `tdl [ai]`: Tạo một Tmux Dev Layout với trình soạn thảo của bạn, một agent AI và một terminal. Sử dụng các bí danh của agent, như `tdl c` cho opencode hoặc `tdl cx` cho Claude Code, hoặc truyền một agent thứ hai để chạy cả hai, như `tdl c cx`. Đặt một trình soạn thảo terminal như Neovim trong _Setup > Defaults > Editor_ để có nó ở khung bên trái; Plain mở trong cửa sổ riêng của nó.
- `tds`: Tạo một Tmux Dev Square với Neovim, theo dõi diff (qua `hunk diff --watch`), terminal và opencode. Hãy cài đặt Hunk từ _Install > CLI_ và OpenCode từ _Install > AI > CLI_ trước.
- `tdlm [ai]`: Tạo một cửa sổ `tdl` cho mọi thư mục con trong thư mục hiện tại.
- `tsl [count] [command]`: Tạo một cụm các khung được xếp thành lưới, tất cả đều chạy cùng một lệnh (rất tuyệt cho các agent AI).

Các bố cục tương tự cũng có sẵn cho Herdr dưới dạng `hdl`, `hds`, `hdlm` và `hsl`.

## Git worktrees

- `ga [branch]`: Tạo một worktree và branch mới bên cạnh repository hiện tại và nhảy vào đó.
- `gd`: Xóa worktree hiện tại và branch của nó (hỏi xác nhận trước).

## Bộ theo dõi Rsync

- `rsw [source] [destination]`: Khởi động một bộ theo dõi nền thực hiện rsync từ source đến destination mỗi khi có bất cứ thứ gì thay đổi. Destination có thể là một host từ xa, như `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liệt kê tất cả các bộ theo dõi đang hoạt động.
- `dsw`: Dừng tất cả các bộ theo dõi đang hoạt động.

## Chuyển tiếp cổng SSH

Lý tưởng để phát triển web với các đặc quyền secure-context của localhost đối với một máy từ xa.

- `fip`: Chuyển tiếp một hoặc nhiều cổng từ một host từ xa đến localhost qua SSH.
- `dip`: Ngắt kết nối một hoặc nhiều cổng đã chuyển tiếp.
- `lip`: Liệt kê tất cả các chuyển tiếp cổng SSH đang hoạt động.

Giả sử bạn khởi động một dev server trên cổng `3000` trên một máy có thể truy cập dưới tên `nyc-dev`, khi đó bạn có thể chạy `fip nyc-dev 3000` để chuyển tiếp cổng đó, để `localhost:3000` thực tế đến được `nyc-dev:3000`, nhưng không cần chứng chỉ SSL để thiết lập secure context cần thiết cho việc kiểm thử web sockets hoặc những thứ tương tự.

## Kết nối lại SSH

Bản thân `ssh` được bọc trong một hàm dọn dẹp terminal nếu một kết nối chết trong khi một tmux, Herdr hoặc trình soạn thảo từ xa đã chiếm nó, và sau đó tự động kết nối lại khi một phiên tương tác bị rớt (Ctrl-C dừng vòng lặp thử lại).
