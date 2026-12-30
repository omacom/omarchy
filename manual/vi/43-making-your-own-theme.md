# Tự tạo theme của riêng bạn

Một theme là một thư mục trong `~/.config/omarchy/themes`. Trái tim của nó là một tệp màu, `colors.toml`, mà Omarchy biến thành các cấu hình khớp nhau cho mọi ứng dụng mà nó áp dụng theme. Chỉ cần theme của bạn nằm trong thư mục đó, nó sẽ xuất hiện trong menu chọn theme.

Có ba cách để tạo một theme:

- **Với một agent.** Chọn _Vibe Studios > Theme_ trong bảng agents, mở Theme Studio từ trình khởi chạy ứng dụng, hoặc chạy `omarchy studio theme`, rồi mô tả một diện mạo, một tâm trạng, hoặc một địa điểm. Theme Studio vẽ theme dưới dạng một desktop trong khi agent của bạn làm việc trên đó. Nhấp vào desktop để xem menu và các bảng, và nhấp lần nữa để chỉ xem hình nền, tự thay đổi bất kỳ màu hoặc hình nền nào, rồi nhấn _Apply theme_ khi bạn ưng ý. Đánh dấu _A full theme_ để nhận một theme có mọi thứ mà một theme có thể chứa: sáng và tối, góc cửa sổ, khoảng hở và viền, hoạt ảnh, terminal trong suốt, menu, con trỏ, và logo. _In this theme_ cho thấy một theme có những gì và bổ sung những gì nó còn thiếu, để một theme đơn giản có thể phát triển thêm sau này.
- **Bằng tay.** Sao chép một trong các theme hiện có làm nền (tìm trong `/usr/share/omarchy/themes`), rồi tinh chỉnh theo ý thích của bạn.
- **Với Aether.** Ứng dụng Aether đi kèm cho phép bạn tạo một theme mới bằng một GUI đáng yêu để chơi với màu sắc và tìm kiếm hình nền. Khởi động nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### colors.toml áp dụng theme cho những gì

Tệp chính bạn phải tinh chỉnh là `colors.toml`. Nó định nghĩa bộ màu được dùng để tạo cấu hình cho:

- Toàn bộ shell của Omarchy (thanh trên cùng, menu, thông báo, OSD và màn hình khóa) và Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) và btop
- Chrome và các trình duyệt Chromium khác
- Neovim, Helix, VSCode và Obsidian
- Các ứng dụng Qt, icon ứng dụng, phương thức nhập và trình chọn chia sẻ màn hình
- Đèn nền bàn phím
- Một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Chế độ sáng

Nếu bạn đang làm một theme chế độ sáng, hãy đặt `mode = "light"` ở đầu `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho mọi ứng dụng. (Thả một tệp trống có tên `light.mode` vào thư mục gốc của theme của bạn cũng có tác dụng tương tự.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa lúc khởi động và màn hình đăng nhập vẽ logo Omarchy bằng màu `accent` của theme của bạn trên nền `background` của nó, với trường mật khẩu bằng màu `foreground` và `red` cho một mật khẩu sai. Không cần cung cấp thêm gì cho chúng, nhưng một theme có thể: một `splash/unlock.png` sẽ thay thế logo, và một `splash/shutdown.png` sẽ thay thế icon của màn hình tắt máy. Các hình ảnh nhỏ lên tới 320 x 200 pixel được coi là pixel art và được phóng to theo các bước nguyên; các hình ảnh lớn hơn được hiển thị mượt mà ở độ phân giải đầy đủ (lên tới 1920 x 1200 cho unlock và 960 x 540 cho shutdown). Để làm cho một hình ảnh chuyển động, hãy thêm các khung hình tiếp theo của nó bên cạnh dưới dạng `unlock-2.png`, `unlock-3.png` và cứ thế tiếp tục (hoặc `shutdown-2.png`), lên tới 16 khung hình cùng kích thước: hình ảnh unlock phát trong khi ổ đĩa đang được mở khóa, và hình ảnh shutdown phát cho đến khi máy tắt. Một `unlock.png` hoặc `preview-unlock.png` bên cạnh `colors.toml` sẽ không được sử dụng. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể theme nào.

### Âm thanh khởi động

Một theme có thể chào bạn bằng một âm thanh khi bạn đăng nhập. Thêm một `startup.mp3`, `startup.ogg` hoặc `startup.wav` khoảng hai giây vào thư mục gốc của theme của bạn; bất cứ thứ gì quá hai giây rưỡi đều bị cắt bỏ. Âm thanh khởi động tắt cho đến khi bạn bật chúng trong _Appearance > Sounds > Startup_, nơi này cũng phát âm thanh của theme hiện tại để bạn có thể nghe nó. Để nghe lại, hãy chạy `omarchy theme startup sound play`.

### Icon, con trỏ, trình bảo vệ màn hình và font chữ

Một theme có thể vượt ra ngoài màu sắc và mang theo của riêng nó cho mỗi thứ. Chúng hiển thị trong khi theme của bạn đang bật, và những gì mọi người đã tự chọn sẽ quay lại với theme tiếp theo:

- `icons/` chứa icon ứng dụng, được bố trí giống như [một bộ icon](39-themes.md).
- `cursors/` chứa con trỏ chuột, được bố trí giống như một bộ con trỏ.
- `screensaver/` chứa một `screensaver.mp4` phát lặp lại, hoặc một shader `screensaver.frag` để card đồ họa vẽ.
- `fonts/` chứa font chữ cho thanh, menu và thông báo. `family`, tên của font, và `file`, tệp của nó trong thư mục, chọn một font: dưới `[font]` trong `shell.toml` đối với một theme có `colors.toml`, hoặc dưới `[shell.font]` đối với một theme có `theme.toml`, tệp chứa toàn bộ theme và thay thế `colors.toml`. Terminal giữ font mà mọi người đã chọn, trừ khi một `theme.toml` có một `font` dưới `[terminal]`.

### Áp dụng theme cho các ứng dụng Omarchy không bao phủ

Nếu bạn dùng một ứng dụng không có trong danh sách trên, bạn có thể tự dạy Omarchy áp dụng theme cho nó bằng một template. Thả một tệp vào `~/.config/omarchy/themed/` được đặt tên theo cấu hình mà nó tạo ra cộng với đuôi `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` cho đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng các placeholder. Mỗi khi bạn chuyển theme, tệp được tạo lại với màu của theme đó.

Có một `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để sao chép từ đó. Nó liệt kê mọi biến bạn có thể dùng, cộng với các modifier `_strip` và `_rgb` cho các ứng dụng muốn màu của chúng không có `#` hoặc dưới dạng RGB thập phân. Các template của bạn được ưu tiên hơn của chính Omarchy, vì vậy bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp được áp dụng theme.

### Phân phối theme của bạn

Để chia sẻ theme của bạn, hãy đặt nó trên một git server công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Appearance > Theme > Install_ trong menu Omarchy (`Super + Space`) với URL đó.

Đặt tên repo là `omarchy-[themename]-theme`, và theme hiển thị chính xác chỉ là `[themename]` trong menu chọn theme sau khi cài đặt. `[themename]` đó trở thành tên thư mục của theme, vì vậy có các quy tắc cho nó:

- Nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới.
- Phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`.
- Chữ hoa được chuyển thành chữ thường cho bạn.
- Bất cứ thứ gì khác, như một khoảng trắng, một dấu ngoặc kép, hoặc một ký tự không phải tiếng Anh, đều bị từ chối lúc cài đặt.

Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt tốt.

Bạn có thể đưa theme của mình vào [trang theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Một theme đã cài đặt có thể chứa những gì

Cài đặt theme của ai đó nên thay đổi diện mạo desktop của bạn, không bao giờ thay đổi những gì nó chạy. Vì vậy Omarchy đối xử với hai loại theme khác nhau:

- **Một theme bạn tự viết** trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn thích. Đó là máy của bạn và tệp của bạn, và Omarchy áp dụng tất cả.
- **Một theme được cài đặt từ repo của người khác** bằng `omarchy theme install` giữ lại mọi thứ thuộc về màu sắc, và mất đi một số ít tệp sẽ chạy code trên máy của bạn.

Những gì bị loại bỏ khỏi một theme đã cài đặt, và lý do:

| Tệp | Lý do bị loại bỏ |
| --- | --- |
| Bất kỳ tệp `.lua` nào | `hyprland.lua` của một theme là Lua mà compositor của bạn chạy lúc đăng nhập |
| Các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Một cấu hình terminal đặt tên chương trình mà terminal của bạn khởi động |
| `vscode.json` | Nó đặt tên một extension VSCode để cài đặt |

Trừ khi theme có một `theme.toml`, mọi thứ còn lại vẫn hoạt động chính xác như tác giả theme đã viết: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền, các bản xem trước, và bất kỳ icon, con trỏ, trình bảo vệ màn hình và font chữ nào đều được giữ lại. Chỉ những gì bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn. Vì vậy nếu bạn đang phân phối một theme, đừng xây dựng nó quanh những tệp đó. Thay vào đó hãy đặt cùng một diện mạo vào một `theme.toml`, và chúng hoạt động cho mọi người cài đặt nó.

Omarchy phân biệt hai loại bằng việc theme có repo git riêng bên trong nó hay không, đó là những gì `omarchy theme install` để lại khi nó clone.

## Một tệp cho toàn bộ theme

Một `theme.toml` có thể chứa mọi thứ: màu sắc, mức độ trong suốt của terminal, bố cục của cửa sổ, khoảng hở, góc, bóng, hoạt ảnh, thanh tiêu đề và khung hình, thanh, menu và các bảng, con trỏ chuột, và logo trong About. Nó cũng có thể sắp xếp thanh, dock và các icon trên desktop, và của bạn sẽ quay lại khi bạn chuyển sang một theme khác. Sau đó chỉ các hình ảnh nằm bên cạnh nó, và các tệp cũ hơn bị bỏ qua. Nó cũng có thể chứa một phiên bản sáng và một phiên bản tối của theme:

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
