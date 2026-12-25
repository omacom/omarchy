# Tự tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một file màu, `colors.toml`, mà Omarchy biến thành các cấu hình khớp nhau cho mọi app mà nó áp theme. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ được đưa vào menu chọn theme.

Có ba cách để tạo một theme:

- **Với một agent.** Chọn _Make something cool > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy app, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong lúc agent của bạn làm việc với nó. Nhấp vào desktop để xem hình nền mà không có cửa sổ, tự thay đổi bất kỳ màu hoặc hình nền nào, và nhấn _Apply theme_ khi bạn ưng ý.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền (tìm trong `/usr/share/omarchy/themes`), rồi chỉnh sửa cho đến khi bạn hài lòng.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI dễ thương để nghịch với màu sắc và tìm hình nền. Khởi động nó từ lưới apps bằng `Super + Alt + Space`.

### `colors.toml` áp theme cho những gì

File chính bạn phải chỉnh sửa là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode và Obsidian
- Các app Qt, biểu tượng app, phương thức nhập liệu và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép nối với chế độ sáng cho tất cả các app. (Thả một file trống có tên `light.mode` vào thư mục gốc của theme của bạn cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu dùng màu `foreground` và màu `red` cho mật khẩu sai. Bạn không cần đóng gói thêm gì cho chúng, và `unlock.png` hoặc `preview-unlock.png` của một theme không được dùng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme nào.

### Áp theme cho các app mà Omarchy không bao phủ

Nếu bạn dùng một app không có trong danh sách trên, bạn có thể tự dạy Omarchy áp theme cho nó bằng một template. Thả một file vào `~/.config/omarchy/themed/` được đặt tên theo file cấu hình mà nó tạo ra cộng với phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng các placeholder. Mỗi lần bạn chuyển theme, file sẽ được tạo lại với màu của theme đó.

Có một file `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép theo. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho các app muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Các template của bạn được ưu tiên hơn template của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một app tích hợp sẵn được áp theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị đúng dưới dạng chỉ `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+` và `-`.
- Chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất cứ thứ gì khác, như khoảng trắng, dấu trích dẫn, hoặc ký tự không phải tiếng Anh, sẽ bị từ chối khi cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và file của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ là màu sắc, và mất đi số ít file sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và vì sao:

| File | Vì sao nó bị loại bỏ |
| --- | --- |
| Bất kỳ file `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal nêu tên chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó nêu tên một extension VSCode cần cài đặt |

Mọi thứ khác vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và các bản xem trước đều được giữ lại. Chỉ những gì đã bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó xoay quanh những file đó.

Omarchy phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.
