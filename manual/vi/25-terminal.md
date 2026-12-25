# Terminal

Terminal là nơi bạn gõ lệnh, và trong Omarchy bạn sẽ dùng nó rất nhiều. Bạn mở một terminal mới bằng `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) là terminal mặc định của Omarchy. Nó nhanh, nhẹ, và tương thích ngay cả với những máy tính cũ. Tuy nhiên, nó không hỗ trợ tab hay chia pane nguyên bản.

Nếu bạn dùng [Tmux](#tmux), bạn có thể không bận tâm, nhưng nếu không, Omarchy cũng hỗ trợ đầy đủ _Alacritty_, _Ghostty_, và _Kitty_ như các lựa chọn thay thế. Chọn tùy chọn bạn thích trong _Install > Terminal_ trong menu Omarchy. `Super + Return` sẽ tự động trỏ tới bất kỳ terminal nào bạn đã cài theo cách đó, và bạn có thể chuyển đổi giữa các terminal đã cài trong _Setup > Defaults > Terminal_.

## Tmux

Tmux chia một terminal thành các pane và window (còn gọi là tab), và giữ chúng tiếp tục chạy trong một session sau khi bạn đóng terminal. Nó hoạt động giống nhau bất kể terminal của bạn là gì, và ngay cả trên các host từ xa, nên khi bạn đang SSH vào một server, bạn có thể dùng cùng một cách tiếp cận.

`Super + Alt + Return` mở Tmux trong một terminal mới. Lần đầu tiên, nó bắt đầu một session có tên Work. Đóng terminal đó không kết thúc session, và cùng phím tắt đó sẽ đưa bạn trở lại ngay trong đó.

Hầu hết các phím tắt Tmux đều bắt đầu bằng prefix key: nhấn `Ctrl + Space`, thả ra, rồi nhấn phím tiếp theo. Vậy nên `Ctrl + Space` rồi `s` sẽ hiển thị tất cả các session đang hoạt động của bạn.

Omarchy đi kèm với một cấu hình Tmux đã được tối ưu về công thái học, có rất nhiều phím tắt cần học, nên hãy giữ [bảng tra cứu phím tắt luôn sẵn sàng](10-hotkeys.md#tmux) (`Super + Alt + K` hiển thị nó trên màn hình).

## Các hàm layout của Tmux

Vì Tmux có thể lập trình được, một lệnh duy nhất có thể dựng cả một layout. Omarchy đi kèm với bốn hàm cho các layout phổ biến dành cho developer. Chạy chúng bên trong một session Tmux. Danh sách ngắn gọn có trong [các hàm shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` khởi động một giao diện chia ba giống IDE với editor của bạn ở bên trái, [AI agent](32-ai.md) bạn chọn ở bên phải (như `c` cho opencode hoặc `cx` cho Claude hoặc `codex` cho OpenAI), và sau đó là một terminal ở phía dưới.

Editor là bất cứ thứ gì `$EDITOR` trỏ tới, nên trước tiên hãy chọn Neovim (hoặc một terminal editor khác) trong _Setup > Defaults > Editor_. Plain, mặc định trên các bản cài mới, mở trong cửa sổ riêng của nó thay vì trong pane.

Vậy nên `tdl c` sẽ khởi động thế này (hoặc chỉ `ic`):

![Layout tdl: editor ở bên trái, một agent ở bên phải, và một terminal dọc phía dưới](images/tmux-tdl.webp)

Bạn cũng có thể khởi động một agent thứ hai với `tdl c cx` (opencode + claude) (hoặc chỉ `icx`):

![Layout tdl với hai agent xếp chồng ở bên phải](images/tmux-tdl2.webp)

Còn có `tds`, khởi động một bố cục vuông bốn phần với Neovim ở góc trên bên trái, một trình theo dõi diff trực tiếp ở góc trên bên phải, một terminal ở góc dưới bên trái, và opencode ở góc dưới bên phải. Nó cần Hunk từ _Install > CLI_ và OpenCode từ _Install > AI > CLI_.

Bạn cũng có thể khởi động cấu hình layout này cho mọi thư mục con trong thư mục hiện tại bằng `tdlm [agent]`, rồi điều hướng bằng `Alt + 1/2/3/4/5/...`:

![Layout tdlm với một window tmux cho mỗi thư mục dự án](images/tmux-tdlm.webp)

Cuối cùng, bạn có thể khởi động một bầy agent bằng `tsl [panes] [command]`. Vậy nên `tsl 4 c` sẽ cho bạn một lưới bốn phần gồm các agent opencode:

![Layout tsl với bốn agent trong một lưới](images/tmux-tsl.webp)
