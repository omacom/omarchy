# Terminal

[Foot](https://codeberg.org/dnkl/foot) là terminal mặc định của Omarchy. Nó nhanh, nhẹ và tương thích ngay cả với những máy tính cũ. Tuy nhiên, nó không hỗ trợ tab hay chia màn hình nguyên bản.

Nếu bạn dùng Tmux, có lẽ bạn không bận tâm, nhưng nếu không, chúng tôi cũng hỗ trợ đầy đủ _Alacritty_, _Ghostty_ và _Kitty_ làm các tùy chọn. Chọn tùy chọn bạn thích trong _Install > Terminal_ ở menu Omarchy.

Bạn mở một terminal mới bằng `Super + Return`. (Phím tắt này sẽ tự động trỏ tới bất kỳ Terminal nào bạn đã cài qua _Install > Terminal_, và bạn có thể chuyển đổi giữa các terminal đã cài trong _Setup > Defaults > Terminal_.)

## Tmux

Tmux cung cấp một giao diện nhất quán, có thể lập trình được cho các pane, window (hay còn gọi là tab) và các phiên có thể tiếp tục lại bất kể bạn dùng terminal nào. Nó thậm chí hoạt động trên các máy chủ từ xa, vì vậy khi bạn SSH vào một server, bạn có thể dùng cùng một cách tiếp cận.

`Super + Alt + Return` mở Tmux trong một terminal mới. Lần đầu tiên, nó khởi động một phiên có tên Work; vì Tmux là một tiến trình bền vững, việc đóng terminal đó không kết thúc nó, và cùng phím tắt đó sẽ đưa bạn trở lại ngay trong đó. Nhấn `Ctrl + Space` (được gọi là phím prefix) rồi `s` để xem tất cả các phiên đang hoạt động của bạn.

Omarchy đi kèm với một cấu hình Tmux được tối ưu về công thái học, có rất nhiều phím tắt cần học, vì vậy hãy giữ [bảng tra cứu này trong tầm tay](07-hotkeys.md#tmux).

## Các hàm bố cục Tmux

Vì Tmux có thể lập trình được, chúng ta có thể dùng các hàm để tạo bố cục. Omarchy đi kèm với bốn hàm khác nhau cho các bố cục phổ biến dành cho nhà phát triển.

`tdl [agent]` khởi động một giao diện chia ba giống IDE với trình soạn thảo của bạn ở bên trái, agent AI bạn chọn ở bên phải (như `c` cho opencode hoặc `cx` cho Claude hoặc `codex` cho OpenAI), và sau đó là một terminal ở phía dưới. Trình soạn thảo là bất cứ thứ gì `$EDITOR` trỏ tới, vì vậy hãy chọn Neovim (hoặc một trình soạn thảo terminal khác) trong _Setup > Defaults > Editor_ trước; Plain, mặc định trên các bản cài mới, mở trong cửa sổ riêng của nó thay vì trong pane.

Vậy `tdl c` sẽ khởi động cái này (hoặc chỉ `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Bạn cũng có thể khởi động một agent thứ hai bằng `tdl c cx` (opencode + claude) (hoặc chỉ `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Còn có `tds`, khởi động một bố cục vuông bốn phần với Neovim ở trên bên trái, một trình theo dõi diff trực tiếp ở trên bên phải, một terminal ở dưới bên trái, và opencode ở dưới bên phải. Nó cần Hunk từ _Install > CLI_ và OpenCode từ _Install > AI > CLI_.

Bạn cũng có thể khởi động cấu hình bố cục này cho mọi thư mục con trong thư mục hiện tại bằng `tdlm [agent]`, rồi điều hướng bằng `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Cuối cùng, bạn có thể khởi động một bầy agent bằng `tsl [panes] [command]`. Vậy `tsl 4 c` sẽ cho bạn một lưới bốn phần gồm các agent opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
