# Các hàm Shell

Omarchy đi kèm với một tập hợp các hàm shell: những lệnh ngắn bạn gõ trong terminal để đơn giản hóa các tác vụ thường gặp và gói gọn những lần gọi tham số rườm rà.

## Nén

- `compress [file/dir]`: Tạo một tệp lưu trữ tar.gz từ file/dir.
- `decompress [file.tar.gz]`: Giải nén một file tar.gz.

## Ổ đĩa

- `iso2sd [image.iso]`: Tạo một ổ đĩa có khả năng khởi động trên thẻ SD bằng file iso được chỉ định và chọn ổ đĩa theo cách tương tác.
- `format-drive [device] [name]`: Định dạng toàn bộ một đĩa với một phân vùng exFAT duy nhất (cũng hoạt động trên Windows và macOS). Chạy lệnh mà không có đối số để xem các ổ đĩa khả dụng. Hãy cẩn thận!

## Bố cục phát triển

Các bố cục phát triển nhiều ngăn tức thì cho Tmux. Xem [Các hàm bố cục Tmux](25-terminal.md#tmux-layout-functions) để biết mỗi bố cục trông như thế nào.

- `tdl [ai]`: Tạo một Tmux Dev Layout với trình soạn thảo của bạn, một agent AI và một terminal. Sử dụng các bí danh agent, như `tdl c` cho opencode hoặc `tdl cx` cho Claude Code, hoặc truyền một agent thứ hai để chạy cả hai, như `tdl c cx`. Đặt một trình soạn thảo terminal như Neovim trong _Setup > Defaults > Editor_ để mở nó ở ngăn bên trái; Plain mở trong cửa sổ riêng của nó.
- `tds`: Tạo một Tmux Dev Square với Neovim, theo dõi diff (qua `hunk diff --watch`), terminal và opencode. Trước tiên hãy cài đặt Hunk từ _Install > CLI_ và OpenCode từ _Install > AI > CLI_.
- `tdlm [ai]`: Tạo một cửa sổ `tdl` cho mỗi thư mục con trong thư mục hiện tại.
- `tsl [count] [command]`: Tạo một loạt các ngăn được xếp theo lưới, tất cả đều chạy cùng một lệnh (rất tuyệt cho các agent AI).

Các bố cục tương tự cũng có sẵn cho [Herdr](29-tuis.md#herdr) dưới dạng `hdl`, `hds`, `hdlm` và `hsl`.

## Git worktrees

Một worktree là một bản checkout thứ hai của cùng một repository trong thư mục riêng của nó, vì vậy bạn có thể làm việc trên hai branch cùng lúc.

- `ga [branch]`: Tạo một worktree và branch mới bên cạnh repository hiện tại và chuyển vào đó.
- `gd`: Xóa worktree hiện tại và branch của nó (sẽ yêu cầu xác nhận trước).

## Trình theo dõi Rsync

- `rsw [source] [destination]`: Khởi động một trình theo dõi chạy nền, trình này rsync nguồn tới đích bất cứ khi nào có thay đổi. Đích có thể là một host từ xa, như `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liệt kê tất cả các trình theo dõi đang hoạt động.
- `dsw`: Dừng tất cả các trình theo dõi đang hoạt động.

## Chuyển tiếp cổng SSH

Lý tưởng để phát triển web với các đặc quyền secure-context của localhost đối với một máy từ xa.

- `fip`: Chuyển tiếp một hoặc nhiều cổng từ một host từ xa tới localhost qua SSH.
- `dip`: Ngắt kết nối một hoặc nhiều cổng đã chuyển tiếp.
- `lip`: Liệt kê tất cả các chuyển tiếp cổng SSH đang hoạt động.

Giả sử bạn khởi động một dev server trên cổng `3000` trên một máy có thể truy cập với tên `nyc-dev`, khi đó bạn có thể chạy `fip nyc-dev 3000` để chuyển tiếp cổng đó, vì vậy `localhost:3000` thực sự kết nối tới `nyc-dev:3000`, nhưng không cần chứng chỉ SSL để thiết lập secure context cần thiết cho việc kiểm thử web sockets hoặc những thứ tương tự.

## Kết nối lại SSH

Bản thân `ssh` được bọc trong một hàm dọn dẹp terminal nếu một kết nối bị ngắt trong khi một Tmux, Herdr hoặc trình soạn thảo từ xa đã chiếm lấy nó, rồi tự động kết nối lại khi một phiên tương tác bị rớt (`Ctrl + C` dừng vòng lặp thử lại).
