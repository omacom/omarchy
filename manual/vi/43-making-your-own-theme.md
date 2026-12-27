# Tự tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu sắc, `colors.toml`, thứ mà Omarchy biến thành các cấu hình phù hợp cho mọi ứng dụng mà nó áp dụng theme. Miễn là theme của bạn nằm bên trong thư mục đó, nó sẽ được đưa vào menu chọn theme.

Có ba cách để tạo một theme:

- **Bằng agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, rồi mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong lúc agent của bạn làm việc trên đó. Nhấp vào desktop để xem hình nền mà không có cửa sổ, tự thay đổi bất kỳ màu sắc hoặc hình nền nào, và nhấn _Apply theme_ khi bạn ưng ý.
- **Thủ công.** Sao chép một trong các theme hiện có làm nền (tìm trong `/usr/share/omarchy/themes`), rồi tinh chỉnh cho đến khi bạn hài lòng.
- **Bằng Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI dễ chịu để nghịch màu sắc và tìm kiếm hình nền. Khởi động nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### colors.toml áp dụng theme cho những gì

Tệp chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu sắc được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập liệu và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang tạo một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép nối với chế độ sáng cho tất cả các ứng dụng. (Việc thả một tệp trống có tên `light.mode` vào thư mục gốc của theme của bạn cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme của bạn trên `background` của nó, với trường mật khẩu bằng `foreground` của nó và `red` cho mật khẩu sai. Không có gì thêm phải đóng gói cho chúng, và `unlock.png` hoặc `preview-unlock.png` của một theme không được sử dụng. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme nào.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một tệp `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme của bạn; bất cứ thứ gì dài quá hai giây rưỡi đều bị cắt bỏ. Âm thanh khởi động bị tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi cũng phát âm thanh của theme hiện tại để bạn có thể nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Áp dụng theme cho các ứng dụng mà Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng theme cho nó bằng một template. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, cùng phần còn lại của bảng màu dưới dạng các placeholder. Mỗi lần bạn chuyển theme, tệp sẽ được tạo lại với màu sắc của theme đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép từ đó. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho các ứng dụng muốn màu sắc của chúng không có dấu `#` hoặc dưới dạng RGB thập phân. Template của bạn được ưu tiên hơn template của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đưa nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị đúng dưới dạng chỉ `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc dành cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+` và `-`.
- Các chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất kỳ ký tự nào khác, như dấu cách, dấu ngoặc kép hoặc ký tự không phải tiếng Anh, đều bị từ chối tại thời điểm cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Việc cài đặt theme của người khác nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme theo cách khác nhau:

- **Theme do chính bạn viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ thuộc về màu sắc, và loại bỏ một số ít tệp sẽ chạy mã trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| Tệp | Lý do bị loại bỏ |
| --- | --- |
| Bất kỳ tệp `.lua` nào | `hyprland.lua` của một theme là mã Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal chỉ định chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó chỉ định một extension của VSCode để cài đặt |

Trừ khi theme có một `theme.toml`, mọi thứ còn lại vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và các bản xem trước đều được giữ lại. Chỉ những gì đã bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Hãy đưa cùng diện mạo đó vào một `theme.toml` thay thế, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại này bằng cách xem theme có repo git riêng bên trong hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, độ trong suốt của các terminal, bố cục của cửa sổ, khoảng hở, các góc, đổ bóng và hiệu ứng chuyển động, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Khi đó chỉ có các hình ảnh nằm bên cạnh nó, và các tệp cũ hơn sẽ bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Chuyển đổi giữa chúng bằng `omarchy theme mode light` và `omarchy theme mode dark`. [Mọi cài đặt đều được liệt kê tại đây](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
