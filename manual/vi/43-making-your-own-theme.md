# Tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu, `colors.toml`, mà Omarchy biến thành các config đồng bộ cho mọi app mà nó áp dụng theme. Chỉ cần theme của bạn nằm trong thư mục đó, nó sẽ có mặt trong menu chọn theme.

Có ba cách để tạo một theme:

- **Với một agent.** Chọn _Vibe Studios > Theme_ trong panel các agent, mở Theme Studio từ app launcher, hoặc chạy `omarchy studio theme`, và mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong lúc agent của bạn làm việc trên đó. Nhấn vào desktop để xem menu và các panel, và nhấn lần nữa để chỉ xem hình nền, tự thay đổi bất kỳ màu hoặc hình nền nào, và nhấn _Apply theme_ khi bạn ưng ý. Đánh dấu _A full theme_ để nhận một theme có mọi thứ mà một theme có thể chứa: sáng và tối, góc cửa sổ, khoảng hở và viền, hiệu ứng chuyển động, terminal trong suốt, menu, con trỏ, và logo. _In this theme_ cho thấy một theme có những gì và bổ sung những gì còn thiếu, để một theme đơn giản có thể phát triển thêm sau này.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền (xem trong `/usr/share/omarchy/themes`), rồi tinh chỉnh thỏa thích.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI dễ chịu để nghịch màu sắc và tìm hình nền. Khởi động nó từ lưới app bằng `Super + Alt + Space`.

### colors.toml áp dụng theme cho những gì

Tệp chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo config cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD, và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode, và Obsidian
- Các app Qt, icon của app, phương thức nhập liệu, và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu tệp `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi app. (Thả một tệp rỗng tên là `light.mode` vào thư mục gốc của theme của bạn cũng có tác dụng.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với trường mật khẩu dùng màu `foreground` và màu `red` cho mật khẩu sai. Không có gì thêm phải đóng gói cho chúng, nhưng một theme có thể: một `splash/unlock.png` thay thế vị trí của logo, và một `splash/shutdown.png` thay biểu tượng của màn hình tắt máy. Các ảnh nhỏ tối đa 320 x 200 pixel được coi là pixel art và được phóng to theo các bước nguyên; các ảnh lớn hơn hiển thị mượt mà ở độ phân giải đầy đủ (tối đa 1920 x 1200 cho unlock và 960 x 540 cho shutdown). Một `unlock.png` hoặc `preview-unlock.png` nằm cạnh `colors.toml` không được sử dụng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme nào.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một tệp `startup.mp3`, `startup.ogg` hoặc `startup.wav` dài khoảng hai giây vào thư mục gốc của theme của bạn; bất kỳ phần nào vượt quá hai giây rưỡi sẽ bị cắt bỏ. Âm thanh khởi động đang tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi cũng phát âm thanh của theme hiện tại để bạn có thể nghe thử. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Icon, con trỏ, trình bảo vệ màn hình và font chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo của riêng mỗi thứ trong số này. Chúng hiển thị trong khi theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay lại với theme tiếp theo:

- `icons/` chứa icon của app, được bố trí giống như [một bộ icon](39-themes.md).
- `cursors/` chứa con trỏ chuột, được bố trí giống như một bộ con trỏ.
- `screensaver/` chứa một `screensaver.mp4` phát lặp lại, hoặc một shader `screensaver.frag` để card đồ họa vẽ.
- `fonts/` chứa font cho thanh, menu và thông báo. `family`, tên của font, và `file`, tệp của nó trong thư mục, chọn một font: dưới `[font]` trong `shell.toml` đối với một theme có `colors.toml`, hoặc dưới `[shell.font]` đối với một theme có `theme.toml`, tệp chứa toàn bộ theme và thay thế `colors.toml`. Terminal giữ font mà mọi người đã chọn, trừ khi một `theme.toml` có một `font` dưới `[terminal]`.

### Áp dụng theme cho các app mà Omarchy không bao phủ

Nếu bạn dùng một app không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng theme cho nó bằng một template. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo config mà nó tạo ra cộng thêm phần mở rộng `.tpl`, và viết config với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng các placeholder. Mỗi lần bạn chuyển theme, tệp sẽ được tạo lại với màu của theme đó.

Có một tệp `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để sao chép theo. Nó liệt kê mọi biến bạn có thể dùng, cùng với các modifier `_strip` và `_rgb` cho các app muốn màu của chúng không có dấu `#` hoặc dưới dạng RGB thập phân. Các template của bạn được ưu tiên hơn của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một app tích hợp sẵn được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó lên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme hiển thị chính xác chỉ là `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc dành cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Chữ hoa được chuyển thành chữ thường cho bạn.
- Bất kỳ thứ gì khác, như dấu cách, dấu ngoặc kép, hoặc ký tự không phải tiếng Anh, đều bị từ chối tại thời điểm cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme theo cách khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ là màu sắc, và mất đi một số ít tệp sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| Tệp | Lý do bị loại bỏ |
| --- | --- |
| Bất kỳ tệp `.lua` nào | Một `hyprland.lua` của theme là Lua mà compositor của bạn chạy khi đăng nhập |
| Các config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một config terminal đặt tên chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó đặt tên một extension VSCode để cài đặt |

Trừ khi theme có một `theme.toml`, mọi thứ khác vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và bất kỳ icon, con trỏ, trình bảo vệ màn hình và font nào đều được giữ lại. Chỉ những gì đã bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Hãy đặt cùng một diện mạo vào một `theme.toml` thay thế, và chúng sẽ hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại bằng việc theme có repo git riêng của nó bên trong hay không, đó là thứ mà `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, độ trong suốt của terminal như thế nào, bố cục của cửa sổ, khoảng hở, góc, bóng đổ, hiệu ứng chuyển động, thanh tiêu đề và khung ảnh, thanh, menu và các panel, con trỏ chuột, và logo trong About. Nó cũng có thể sắp xếp thanh, dock và các icon trên desktop, và của bạn sẽ quay lại khi bạn chuyển sang một theme khác. Khi đó chỉ các hình ảnh nằm cạnh nó, và các tệp cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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

Chuyển đổi giữa chúng bằng `omarchy theme mode light` và `omarchy theme mode dark`. [Mọi cài đặt đều được liệt kê ở đây](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
