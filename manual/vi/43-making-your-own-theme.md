# Tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu duy nhất, `colors.toml`, được Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp theme. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ xuất hiện trong menu chọn theme.

Có ba cách để tạo một theme:

- **Bằng agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, rồi mô tả một diện mạo, một cảm xúc, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong lúc agent của bạn làm việc trên đó. Nhấp vào desktop để xem menu và các bảng, nhấp lần nữa để chỉ thấy hình nền, tự thay đổi bất kỳ màu hoặc hình nền nào, rồi nhấn _Apply theme_ khi bạn ưng ý. Đánh dấu _A full theme_ để có một theme chứa mọi thứ một theme có thể chứa: sáng và tối, góc cửa sổ, khoảng cách và viền, hiệu ứng động, terminal trong suốt, menu, con trỏ, và logo. _In this theme_ cho biết một theme có những gì và bổ sung những gì nó thiếu, để một theme đơn giản có thể phát triển thêm về sau.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền (xem trong `/usr/share/omarchy/themes`), rồi chỉnh sửa cho đến khi bạn hài lòng.
- **Bằng Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI dễ thương để chơi với màu sắc và tìm hình nền. Khởi chạy nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### colors.toml áp theme cho những gì

Tệp chính bạn phải chỉnh sửa là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập liệu, và bộ chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang tạo một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi ứng dụng. (Đặt một tệp trống có tên `light.mode` ở thư mục gốc của theme cũng có tác dụng tương tự.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu dùng màu `foreground` và `red` cho mật khẩu sai. Không cần gửi thêm gì cho chúng, và `unlock.png` hay `preview-unlock.png` của một theme không được sử dụng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa vẫn giữ diện mạo mặc định của Omarchy bất kể theme nào.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một tệp `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme; bất cứ phần nào vượt quá hai giây rưỡi đều bị cắt bỏ. Âm thanh khởi động bị tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi cũng phát âm thanh của theme hiện tại để bạn nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo từng thứ của riêng nó. Chúng hiển thị trong khi theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay lại với theme tiếp theo:

- `icons/` chứa các biểu tượng ứng dụng, được bố trí giống như [một bộ biểu tượng](39-themes.md).
- `cursors/` chứa các con trỏ chuột, được bố trí giống như một bộ con trỏ.
- `screensaver/` chứa một `screensaver.mp4` phát lặp lại, hoặc một shader `screensaver.frag` để card đồ họa vẽ.
- `fonts/` chứa phông chữ cho thanh, menu và thông báo. `family`, tên của phông chữ, và `file`, tệp của nó trong thư mục, chọn một phông: trong `[font]` ở `shell.toml` đối với theme có `colors.toml`, hoặc trong `[shell.font]` đối với theme có `theme.toml`, tệp chứa toàn bộ theme và thay thế cho `colors.toml`. Terminal vẫn giữ phông chữ mọi người đã chọn.

### Áp theme cho các ứng dụng Omarchy không hỗ trợ

Nếu bạn dùng một ứng dụng không nằm trong danh sách trên, bạn có thể tự dạy Omarchy áp theme cho nó bằng một mẫu. Đặt một tệp trong `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng thêm phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, cùng phần còn lại của bảng màu làm các trình giữ chỗ. Mỗi lần bạn chuyển theme, tệp sẽ được tạo lại với màu của theme đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép. Nó liệt kê mọi biến bạn có thể dùng, cộng với các bổ trợ `_strip` và `_rgb` cho các ứng dụng muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Các mẫu của bạn được ưu tiên hơn mẫu của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được áp theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đưa nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị đúng chỉ dưới dạng `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy nó có các quy tắc:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Chữ hoa được chuyển thành chữ thường cho bạn.
- Bất cứ thứ gì khác, như dấu cách, dấu ngoặc kép, hoặc ký tự không phải tiếng Anh, đều bị từ chối tại thời điểm cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang các theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Việc cài đặt theme của người khác nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy xử lý hai loại theme khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ thuộc về màu sắc, và mất đi số ít tệp sẽ chạy mã trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| File | Why it's dropped |
| --- | --- |
| Any `.lua` file | A theme's `hyprland.lua` is Lua your compositor runs at login |
| The terminal configs (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | A terminal config names the program your terminal starts |
| `vscode.json` | It names a VSCode extension to install |

Trừ khi theme có một `theme.toml`, mọi thứ khác vẫn hoạt động đúng như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và mọi biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Hãy đặt cùng diện mạo đó vào một `theme.toml` thay vào đó, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, mức độ trong suốt của terminal, bố cục cửa sổ, khoảng cách, góc, bóng và hiệu ứng động, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Sau đó chỉ có hình ảnh nằm bên cạnh nó, và các tệp cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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
