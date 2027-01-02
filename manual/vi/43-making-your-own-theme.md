# Tự tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu sắc, `colors.toml`, thứ mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó tạo theme. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ được đưa vào menu chọn theme.

Có ba cách để tạo một theme:

- **Cùng một agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một cảm xúc, hoặc một nơi chốn. Theme Studio vẽ theme dưới dạng một desktop trong lúc agent của bạn làm việc trên đó. Chuyển đổi nó giữa các cửa sổ, menu và các bảng, và chỉ wallpaper, tự thay đổi bất kỳ màu sắc hay wallpaper nào, và nhấn _Apply theme_ khi bạn ưng ý. Chọn _Full theme_ để nhận một theme với mọi thứ mà một theme có thể chứa: sáng và tối, góc cửa sổ, khoảng hở và đường viền, hoạt ảnh, terminal trong suốt, menu, con trỏ, và logo. _Add to this theme_ bổ sung những gì một theme còn thiếu, để một theme đơn giản có thể phát triển về sau.
- **Thủ công.** Sao chép một trong các theme hiện có làm nền tảng (tìm trong `/usr/share/omarchy/themes`), rồi tinh chỉnh theo ý thích của bạn.
- **Bằng Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI đáng yêu để chơi đùa với màu sắc và tìm kiếm hình nền. Khởi chạy nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### `colors.toml` tạo theme cho những gì

Tệp chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các ứng dụng Qt, biểu tượng ứng dụng, phương thức nhập liệu, và bộ chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang tạo một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép nối với chế độ sáng cho mọi ứng dụng. (Thả một tệp rỗng có tên `light.mode` vào thư mục gốc của theme cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu dùng màu `foreground` và `red` cho mật khẩu sai. Không có gì cần đóng gói thêm cho chúng, nhưng một theme có thể: một `splash/unlock.png` sẽ thay thế logo, và một `splash/shutdown.png` thay thế biểu tượng của màn hình tắt máy. Các hình ảnh nhỏ lên tới 320 x 200 pixel được coi là pixel art và được phóng to theo các bước nguyên; các hình ảnh lớn hơn hiển thị mượt mà ở độ phân giải đầy đủ (lên tới 1920 x 1200 cho unlock và 960 x 540 cho shutdown). Để làm cho một hình chuyển động, hãy thêm các khung hình tiếp theo của nó bên cạnh dưới dạng `unlock-2.png`, `unlock-3.png` và cứ thế tiếp tục (hoặc `shutdown-2.png`), lên tới 16 khung hình cùng kích thước: hình unlock phát trong lúc ổ đĩa được mở khóa, và hình shutdown cho đến khi máy tắt. Một `unlock.png` hoặc `preview-unlock.png` bên cạnh `colors.toml` sẽ không được dùng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme là gì.

### Âm thanh khởi động

Một theme có thể chào đón bạn bằng một âm thanh khi bạn đăng nhập. Thêm một `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme; bất cứ thứ gì quá hai giây rưỡi đều bị cắt bỏ. Âm thanh khởi động tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi cũng phát âm thanh của theme hiện tại để bạn có thể nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo của riêng nó cho mỗi thứ. Chúng hiển thị trong lúc theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay lại với theme tiếp theo:

- `icons/` chứa các biểu tượng ứng dụng, được bố trí giống như [một bộ biểu tượng](39-themes.md). Để dùng một bộ mà Omarchy đã có, thay vào đó hãy đặt tên nó trong `theme.toml`: `name = "Cutout"` dưới `[icons]`. Với cả hai, biểu tượng của bạn sẽ phủ lên bộ đó.
- `cursors/` chứa các con trỏ chuột, được bố trí giống như một bộ con trỏ.
- `screensaver/` chứa một `screensaver.mp4` lặp lại, hoặc một shader `screensaver.frag` để card đồ họa vẽ.
- `fonts/` chứa các phông chữ cho thanh, menu và thông báo. `family`, tên của phông chữ, và `file`, tệp của nó trong thư mục, chọn một phông: dưới `[font]` trong `shell.toml` đối với một theme có `colors.toml`, hoặc dưới `[shell.font]` đối với một theme có `theme.toml`, thứ chứa toàn bộ theme và thay thế `colors.toml`. Terminal giữ phông chữ mọi người đã chọn, trừ khi một `theme.toml` có một `font` dưới `[terminal]`.

### Tạo theme cho các ứng dụng Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy tạo theme cho nó bằng một template. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng các placeholder. Mỗi khi bạn chuyển theme, tệp sẽ được tạo lại với màu sắc của theme đó.

Có một `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để sao chép. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho các ứng dụng muốn màu sắc của chúng không có `#` hoặc dưới dạng RGB thập phân. Các template của bạn được ưu tiên hơn của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp được tạo theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme hiển thị chính xác chỉ là `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Các chữ hoa được hạ xuống thành chữ thường cho bạn.
- Bất cứ thứ gì khác, như một khoảng trắng, một dấu trích dẫn, hoặc một ký tự không phải tiếng Anh, đều bị từ chối vào lúc cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme này khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ là màu sắc, và mất đi một số ít tệp sẽ chạy mã trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| File | Why it's dropped |
| --- | --- |
| Bất kỳ tệp `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal đặt tên chương trình mà terminal của bạn khởi chạy |
| `vscode.json` | Nó đặt tên một extension VSCode để cài đặt |

Trừ khi theme có một `theme.toml`, mọi thứ khác vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và bất kỳ biểu tượng, con trỏ, trình bảo vệ màn hình và phông chữ nào đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Thay vào đó hãy đặt diện mạo tương tự vào một `theme.toml`, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại này bằng việc theme có repo git riêng bên trong nó hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, độ trong suốt của terminal, bố cục cửa sổ, khoảng hở, góc, bóng đổ, hoạt ảnh, titlebar và khung hình ảnh, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Nó cũng có thể sắp xếp thanh, dock và các biểu tượng trên desktop, và của bạn sẽ quay lại khi bạn chuyển sang một theme khác. Sau đó chỉ các hình ảnh nằm bên cạnh nó, và các tệp cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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
