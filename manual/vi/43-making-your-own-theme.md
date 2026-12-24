# Tự làm theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một file màu, `colors.toml`, file mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp theme. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ có mặt trong menu chọn theme.

Có ba cách để làm một theme:

- **Với một agent.** Chọn _Tạo thứ gì đó thật hay > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong khi agent của bạn làm việc trên nó. Nhấp vào desktop để xem hình nền mà không có cửa sổ, tự thay đổi bất kỳ màu hoặc hình nền nào, và nhấn _Áp dụng theme_ khi bạn thích nó.
- **Bằng tay.** Sao chép một trong các theme hiện có làm cơ sở (tìm trong `/usr/share/omarchy/themes`), rồi chỉnh sửa thỏa thích.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI đáng yêu để nghịch màu sắc và tìm hình nền. Khởi động nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### `colors.toml` áp theme cho những gì

File chính bạn phải chỉnh sửa là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode và Obsidian
- Các ứng dụng Qt, các biểu tượng ứng dụng, phương thức nhập liệu và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi ứng dụng. (Thả một file rỗng tên `light.mode` vào thư mục gốc của theme của bạn cũng có tác dụng tương tự.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme của bạn trên nền `background` của nó, với trường mật khẩu bằng màu `foreground` của nó và `red` cho mật khẩu sai. Bạn không cần đóng gói thêm gì cho chúng, và file `unlock.png` hoặc `preview-unlock.png` của một theme không được dùng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy dù theme là gì.

### Áp theme cho các ứng dụng Omarchy không hỗ trợ sẵn

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp theme cho nó bằng một template. Đặt một file trong `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng thêm phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu làm các placeholder. Mỗi lần bạn chuyển theme, file sẽ được tạo lại với các màu của theme đó.

Trong thư mục đó có một file `alacritty.toml.tpl.sample` được chú thích đầy đủ để bạn sao chép. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho các ứng dụng muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Các template của bạn được ưu tiên hơn template của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được áp theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Cài đặt > Giao diện > Theme_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị đúng dưới dạng chỉ `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy nó có các quy tắc:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+` và `-`.
- Chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất cứ thứ gì khác, như một dấu cách, một dấu ngoặc kép, hoặc một ký tự không phải tiếng Anh, đều bị từ chối khi cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình lên [trang các theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và file của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ mọi thứ là màu sắc, và mất đi số ít file sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và vì sao:

| File | Vì sao nó bị loại bỏ |
| --- | --- |
| Bất kỳ file `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal nêu tên chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó nêu tên một extension của VSCode để cài đặt |

Mọi thứ còn lại vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và các bản xem trước đều được giữ lại. Chỉ những gì đã bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó xoay quanh những file đó.

Omarchy phân biệt hai loại bằng việc theme có repo git riêng của nó ở bên trong hay không, đó là thứ `omarchy theme install` để lại khi nó clone.
