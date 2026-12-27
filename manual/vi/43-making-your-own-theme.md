# Tự tạo chủ đề của riêng bạn

Một chủ đề là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu, `colors.toml`, mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp dụng chủ đề. Chỉ cần chủ đề của bạn nằm trong thư mục đó, nó sẽ xuất hiện trong menu chọn chủ đề.

Có ba cách để tạo một chủ đề:

- **Với một agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ chủ đề dưới dạng một màn hình nền trong khi agent của bạn làm việc trên đó. Nhấp vào màn hình nền để xem menu và các bảng, và nhấp lần nữa để chỉ xem hình nền, tự thay đổi bất kỳ màu hoặc hình nền nào, và nhấn _Apply theme_ khi bạn ưng ý. Đánh dấu _A full theme_ để nhận một chủ đề có mọi thứ mà một chủ đề có thể chứa: sáng và tối, góc cửa sổ, khoảng hở và viền, hiệu ứng chuyển động, terminal trong suốt, menu, con trỏ, và logo. _In this theme_ cho thấy một chủ đề có những gì và bổ sung những gì nó còn thiếu, để một chủ đề đơn giản có thể phát triển thêm sau này.
- **Bằng tay.** Sao chép một trong các chủ đề hiện có làm nền (xem trong `/usr/share/omarchy/themes`), rồi tinh chỉnh theo ý thích của bạn.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một chủ đề mới bằng một GUI dễ thương để vọc màu sắc và tìm kiếm hình nền. Khởi chạy nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### colors.toml áp dụng chủ đề cho những gì

Tệp chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập, và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một chủ đề chế độ sáng, hãy đặt `mode = "light"` ở đầu tệp `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho tất cả các ứng dụng. (Thả một tệp trống có tên `light.mode` vào thư mục gốc của chủ đề của bạn cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của chủ đề của bạn trên nền `background` của nó, với trường mật khẩu bằng màu `foreground` của nó và `red` cho mật khẩu sai. Bạn không cần phải cung cấp thêm gì cho chúng, và tệp `unlock.png` hoặc `preview-unlock.png` của một chủ đề không được dùng. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể chủ đề là gì.

### Âm thanh khởi động

Một chủ đề có thể chào đón bạn bằng một âm thanh khi bạn đăng nhập. Thêm một tệp `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của chủ đề của bạn; bất kỳ phần nào vượt quá hai giây rưỡi sẽ bị cắt bỏ. Âm thanh khởi động tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi đó cũng phát âm thanh của chủ đề hiện tại để bạn có thể nghe. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Áp dụng chủ đề cho các ứng dụng Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng chủ đề cho nó bằng một mẫu. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng thêm phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng các trình giữ chỗ. Mỗi lần bạn chuyển chủ đề, tệp sẽ được tạo lại với màu sắc của chủ đề đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép từ đó. Nó liệt kê mọi biến bạn có thể dùng, cộng thêm các bổ trợ `_strip` và `_rgb` cho các ứng dụng muốn màu của chúng không có dấu `#` hoặc dưới dạng RGB thập phân. Các mẫu của bạn được ưu tiên hơn mẫu của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được áp dụng chủ đề.

### Phân phối chủ đề của bạn

Để chia sẻ chủ đề của bạn, hãy đặt nó trên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và chủ đề sẽ hiển thị chính xác chỉ là `[themename]` trong menu chọn chủ đề sau khi cài đặt. `[themename]` đó trở thành tên thư mục của chủ đề, vì vậy có các quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Các chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất kỳ thứ gì khác, như một dấu cách, một dấu ngoặc kép, hoặc một ký tự không phải tiếng Anh, sẽ bị từ chối khi cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa chủ đề của mình vào [trang các chủ đề bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một chủ đề đã cài đặt có thể chứa những gì

Cài đặt chủ đề của ai đó nên thay đổi diện mạo màn hình nền của bạn, không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại chủ đề khác nhau:

- **Một chủ đề bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một chủ đề được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ thuộc về màu sắc, và mất đi một số ít tệp sẽ chạy mã trên máy của bạn.

Những gì bị loại bỏ khỏi một chủ đề đã cài đặt, và lý do:

| Tệp | Lý do nó bị loại bỏ |
| --- | --- |
| Bất kỳ tệp `.lua` nào | Tệp `hyprland.lua` của một chủ đề là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal đặt tên chương trình mà terminal của bạn khởi chạy |
| `vscode.json` | Nó đặt tên một tiện ích mở rộng VSCode để cài đặt |

Trừ khi chủ đề có một `theme.toml`, mọi thứ còn lại vẫn hoạt động chính xác như tác giả chủ đề đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và các bản xem trước đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một chủ đề, đừng xây dựng nó quanh những tệp đó. Thay vào đó hãy đặt cùng diện mạo đó vào một `theme.toml`, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại bằng việc chủ đề có repo git riêng bên trong nó hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ chủ đề

Một `theme.toml` có thể chứa mọi thứ: màu sắc, mức độ trong suốt của terminal, bố cục cửa sổ, khoảng hở, góc, bóng đổ và hiệu ứng chuyển động, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Sau đó chỉ các hình ảnh nằm bên cạnh nó, và các tệp cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của chủ đề:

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

Chuyển đổi giữa chúng bằng `omarchy theme mode light` và `omarchy theme mode dark`. [Mọi cài đặt được liệt kê tại đây](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
