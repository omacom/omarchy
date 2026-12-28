# Tự tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu, `colors.toml`, tệp mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp dụng theme. Chừng nào theme của bạn còn nằm trong thư mục đó, nó sẽ được đưa vào menu chọn theme.

Có ba cách để tạo một theme:

- **Bằng agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, rồi mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong khi agent của bạn làm việc trên đó. Nhấp vào desktop để xem menu và các bảng, nhấp lần nữa để chỉ xem hình nền, tự thay đổi bất kỳ màu hay hình nền nào, và nhấn _Áp dụng theme_ khi bạn ưng ý. Đánh dấu _Một theme đầy đủ_ để nhận một theme có mọi thứ mà một theme có thể chứa: sáng và tối, góc cửa sổ, khoảng hở và viền, hoạt ảnh, terminal trong suốt, menu, con trỏ, và logo. _Trong theme này_ cho thấy một theme có những gì và bổ sung những gì nó còn thiếu, vì vậy một theme đơn giản có thể phát triển thêm về sau.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền (tìm trong `/usr/share/omarchy/themes`), rồi tinh chỉnh cho đến khi bạn hài lòng.
- **Bằng Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI đáng yêu để nghịch màu sắc và tìm hình nền. Khởi động nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### `colors.toml` áp dụng theme cho những thứ gì

Tệp chính mà bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập liệu, và bộ chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu tệp `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi ứng dụng. (Thả một tệp rỗng có tên `light.mode` vào thư mục gốc của theme cũng được.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu bằng màu `foreground` và màu `red` cho mật khẩu sai. Không cần đóng gói thêm gì cho chúng, nhưng một theme có thể: một tệp `splash/unlock.png` sẽ thay thế logo, và một tệp `splash/shutdown.png` sẽ thay thế biểu tượng của màn hình tắt máy. Hãy vẽ chúng dưới dạng pixel art tối đa 320 x 200 pixel và 16 màu. Những hình lớn hơn sẽ bị thu nhỏ xuống mức đó. Một tệp `unlock.png` hoặc `preview-unlock.png` bên cạnh `colors.toml` sẽ không được dùng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme nào.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một tệp `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme; bất kỳ phần nào quá hai giây rưỡi đều sẽ bị cắt. Âm thanh khởi động bị tắt cho đến khi bạn bật chúng trong _Giao diện > Âm thanh > Khởi động_, nơi cũng phát âm thanh của theme hiện tại để bạn có thể nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo của riêng nó cho từng thứ. Chúng hiển thị khi theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay trở lại với theme tiếp theo:

- `icons/` chứa các biểu tượng ứng dụng, được bố trí giống [một bộ biểu tượng](39-themes.md).
- `cursors/` chứa các con trỏ chuột, được bố trí giống một bộ con trỏ.
- `screensaver/` chứa một tệp `screensaver.mp4` phát lặp, hoặc một shader `screensaver.frag` để card đồ họa vẽ.
- `fonts/` chứa các phông chữ cho thanh, menu và thông báo. `family`, tên của phông chữ, và `file`, tệp của nó trong thư mục, sẽ chọn một phông: trong `[font]` ở `shell.toml` đối với một theme có `colors.toml`, hoặc trong `[shell.font]` đối với một theme có `theme.toml`, tệp chứa toàn bộ theme và thay thế `colors.toml`. Terminal giữ phông chữ mà mọi người đã chọn, trừ khi một tệp `theme.toml` có một `font` trong `[terminal]`.

### Áp dụng theme cho các ứng dụng mà Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng theme cho nó bằng một mẫu. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, cùng phần còn lại của bảng màu dưới dạng các placeholder. Mỗi lần bạn chuyển theme, tệp sẽ được tạo lại với màu của theme đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép theo. Nó liệt kê mọi biến bạn có thể dùng, cộng với các bổ ngữ `_strip` và `_rgb` cho các ứng dụng muốn màu của chúng không có dấu `#` hoặc dưới dạng RGB thập phân. Các mẫu của bạn được ưu tiên hơn mẫu của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó trên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài nó bằng _Giao diện > Theme > Cài đặt_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị chính xác chỉ là `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất kỳ thứ gì khác, như khoảng trắng, dấu trích dẫn, hoặc ký tự không phải tiếng Anh, đều sẽ bị từ chối tại thời điểm cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang các theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ là màu sắc, và mất đi một số ít tệp sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| Tệp | Lý do bị loại bỏ |
| --- | --- |
| Bất kỳ tệp `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal nêu tên chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó nêu tên một extension của VSCode để cài đặt |

Trừ khi theme có một tệp `theme.toml`, mọi thứ còn lại vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và bất kỳ biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ nào đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Thay vào đó hãy đặt cùng diện mạo vào một tệp `theme.toml`, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một tệp `theme.toml` có thể chứa mọi thứ: màu sắc, độ trong suốt của terminal, bố cục cửa sổ, khoảng hở, góc, bóng đổ, hoạt ảnh, thanh tiêu đề và khung hình, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Sau đó chỉ các hình ảnh nằm bên cạnh nó, và các tệp cũ hơn sẽ bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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
