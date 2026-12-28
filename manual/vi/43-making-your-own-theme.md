# Tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một file màu, `colors.toml`, file mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp dụng theme. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ có mặt trong menu chọn theme.

Có ba cách để tạo một theme:

- **Cùng một agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme thành một desktop trong lúc agent của bạn làm việc với nó. Nhấp vào desktop để xem menu và các bảng, nhấp lần nữa để chỉ xem hình nền, tự thay đổi bất kỳ màu hoặc hình nền nào, và nhấn _Apply theme_ khi bạn ưng ý. Đánh dấu _A full theme_ để nhận một theme có mọi thứ mà một theme có thể chứa: sáng và tối, các góc cửa sổ, khoảng hở và đường viền, hiệu ứng chuyển động, terminal trong suốt, menu, con trỏ, và logo. _In this theme_ cho biết một theme có những gì và bổ sung những gì nó còn thiếu, vì vậy một theme đơn giản có thể phát triển thêm sau này.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền tảng (tìm trong `/usr/share/omarchy/themes`), rồi tinh chỉnh theo ý thích của bạn.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI dễ chịu để nghịch màu sắc và tìm hình nền. Khởi chạy nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### colors.toml áp dụng theme cho những gì

File chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các ứng dụng Qt, icon ứng dụng, phương thức nhập liệu, và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang tạo một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi ứng dụng. (Thả một file rỗng có tên `light.mode` vào thư mục gốc của theme cũng có tác dụng tương tự.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa lúc khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu dùng màu `foreground` và màu `red` cho mật khẩu sai. Bạn không cần đóng gói thêm gì cho chúng, nhưng một theme có thể: một `splash/unlock.png` sẽ thay thế vị trí của logo, và một `splash/shutdown.png` thay thế biểu tượng của màn hình tắt máy. Hãy vẽ chúng dưới dạng pixel art tối đa 320 x 200 pixel và 16 màu. Những hình lớn hơn sẽ bị thu nhỏ về kích thước đó. Một `unlock.png` hoặc `preview-unlock.png` đặt cạnh `colors.toml` sẽ không được dùng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme là gì.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme; bất kỳ phần nào quá hai giây rưỡi đều bị cắt bỏ. Âm thanh khởi động bị tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi cũng phát âm thanh của theme hiện tại để bạn nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Icon, con trỏ, trình bảo vệ màn hình và phông chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo từng thứ đó của riêng mình. Chúng hiển thị trong khi theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay lại với theme tiếp theo:

- `icons/` chứa icon ứng dụng, được bố trí giống như [một bộ icon](39-themes.md).
- `cursors/` chứa con trỏ chuột, được bố trí giống như một bộ con trỏ.
- `screensaver/` chứa một `screensaver.mp4` phát lặp lại, hoặc một `screensaver.frag` shader để card đồ họa vẽ.
- `fonts/` chứa phông chữ cho thanh, menu và thông báo. `family`, tên của phông chữ, và `file`, file của nó trong thư mục, sẽ chọn một phông: trong `[font]` ở `shell.toml` đối với một theme có `colors.toml`, hoặc trong `[shell.font]` đối với một theme có `theme.toml`, file chứa toàn bộ theme và thay thế vị trí của `colors.toml`. Terminal giữ nguyên phông chữ mọi người đã chọn.

### Áp dụng theme cho các ứng dụng Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng theme cho nó bằng một template. Thả một file vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với đuôi `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu làm các placeholder. Mỗi lần bạn chuyển theme, file đó sẽ được tạo lại với màu của theme đó.

Có một `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép theo. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho những ứng dụng muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Template của bạn được ưu tiên hơn template của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó lên một git server công khai, như GitHub. Sau đó mọi người có thể cài nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme sẽ hiển thị đúng dưới dạng chỉ `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có những quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Chữ hoa sẽ được chuyển thành chữ thường cho bạn.
- Bất kỳ thứ gì khác, như một khoảng trắng, một dấu ngoặc kép, hoặc một ký tự không phải tiếng Anh, đều bị từ chối tại thời điểm cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang các theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài có thể chứa những gì

Cài theme của ai đó nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme theo cách khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và file của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ thuộc về màu sắc, và loại bỏ số ít file sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài, và vì sao:

| File | Vì sao nó bị loại bỏ |
| --- | --- |
| Bất kỳ file `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy lúc đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal nêu tên chương trình mà terminal của bạn khởi chạy |
| `vscode.json` | Nó nêu tên một extension VSCode cần cài đặt |

Trừ khi theme có một `theme.toml`, mọi thứ còn lại vẫn hoạt động đúng như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và bất kỳ icon, con trỏ, trình bảo vệ màn hình và phông chữ nào đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những file đó. Thay vào đó hãy đặt cùng diện mạo đó vào một `theme.toml`, và chúng sẽ hoạt động cho mọi người cài nó.

Omarchy phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ `omarchy theme install` để lại khi nó clone.

## Một file cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, độ trong suốt của terminal, bố cục cửa sổ, khoảng hở, góc, bóng đổ, hiệu ứng chuyển động, thanh tiêu đề và khung ảnh, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Sau đó chỉ có các hình ảnh nằm cạnh nó, và các file cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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
