# Ứng dụng Terminal

Một TUI (terminal user interface) là một ứng dụng toàn màn hình chạy bên trong terminal và được điều khiển từ bàn phím. Omarchy dựa nhiều vào chúng vì chúng nhanh, chúng tuân theo theme của bạn, và chúng hoạt động y hệt qua SSH. Đây là những ứng dụng được cài sẵn.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) là một lựa chọn thay thế thú vị cho một ứng dụng kiểu như GitHub Desktop, và nó chạy bên trong terminal.

Bạn có thể chạy nó trực tiếp, bằng cách đi tới bất kỳ thư mục nào được quản lý bởi Git và chạy `lazygit`. Hoặc bạn có thể chạy nó bên trong [Neovim](30-neovim.md) nơi nó có thể được khởi động bằng `Space G G`.

Bạn chuyển qua lại giữa các pane khác nhau bằng `Tab`. Trong pane Files, bạn chọn các file để staging bằng `Space`, và sau đó bạn có thể tạo một commit mới bằng `c`. Bạn có thể xem tất cả các lệnh có sẵn bằng `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) là một trình quản lý tài nguyên tuyệt đẹp, hiển thị mức sử dụng bộ nhớ, CPU, ổ đĩa và mạng. Nó cũng liệt kê tất cả các tiến trình đang hoạt động, và cho phép bạn quản lý chúng.

Omarchy gọi nó là Activity Monitor (Task Manager, nếu bạn đến từ Windows), và bạn khởi động nó từ app launcher hoặc bằng cách nhấn `Super + Shift + T`. Nó mở dưới dạng một cửa sổ nổi, cửa sổ mà bạn có thể tile bằng `Super + T`.

## Herdr

[Herdr](https://herdr.dev) là một trình quản lý workspace trên terminal được tạo ra để chạy các [agent](32-ai.md) lập trình. Nó cung cấp cho bạn các workspace, tab và pane, và giữ cho tất cả chúng tiếp tục chạy trong một session bền vững mà bạn có thể detach khỏi đó và quay lại sau, giống như [Tmux](25-terminal.md#tmux).

Bạn khởi động nó (hoặc reattach vào session hiện có của bạn) từ app launcher hoặc bằng `Super + Ctrl + Return`. Omarchy đi kèm với một cấu hình Herdr phản ánh cấu hình Tmux của nó, vì vậy prefix key ở đây cũng là `Ctrl + Space`. Bạn có thể duyệt tất cả các hotkey bằng `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) hiển thị thông tin hệ thống, như phiên bản kernel, uptime, theme, CPU, bộ nhớ, và nhiều hơn nữa. Nó là phiên bản kế nhiệm của công cụ neofetch phổ biến.

Omarchy đã đóng gói tính năng này thành _System > About_ trong menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) là một trình phát nhạc trên terminal mang phong cách retro, lấy cảm hứng từ Winamp 2.x, đi kèm đầy đủ các đài radio tích hợp cho lo-fi beats. Khởi động nó bằng `Super + Shift + Alt + M`, hoặc từ menu Omarchy trong mục _Apps_. Nhấn `?` để xem danh sách đầy đủ các phím.

## Còn Wi-Fi và Bluetooth thì sao?

Bạn sẽ không tìm thấy TUI nào cho Wi-Fi và Bluetooth. Những công việc đó thuộc về các panel trong [thanh trên cùng](09-the-top-bar.md#the-panels). Nhấp vào biểu tượng Wi-Fi trên thanh trên cùng (hoặc nhấn `Super + Ctrl + N`) để xem các mạng và kết nối, và nhấp vào biểu tượng Bluetooth (hoặc nhấn `Super + Ctrl + B`) để ghép nối và kết nối các thiết bị. Xem [kết nối mạng](36-networking.md) để biết thêm.

## Thêm ứng dụng của riêng bạn

Bất kỳ chương trình terminal nào cũng có thể được đối xử đầy đủ như một ứng dụng. Đi tới _Install > TUI_ trong menu Omarchy (`Super + Space`), đặt cho nó một tên, một launch command, một kiểu cửa sổ, và một icon, và nó sẽ xuất hiện trong app launcher giống như bất kỳ ứng dụng nào khác. Bạn có thể gỡ bỏ nó lại trong mục _Remove > TUI_.
