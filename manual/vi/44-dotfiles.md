# Tệp cấu hình (Dotfiles)

Gần như mọi thứ trong Omarchy đều được đặt trong các tệp văn bản thuần, và thay đổi thiết lập của bạn nghĩa là chỉnh sửa một trong số chúng. Trên Linux chúng được gọi là dotfiles, vì chúng nằm trong các thư mục ẩn có tên bắt đầu bằng một dấu chấm. Có hai nơi cần biết:

- `~/.config` chứa các tệp của bạn, dành cho các thay đổi của bạn. Các bản cập nhật không đụng đến chúng, ngoại trừ trong trường hợp hiếm hoi khi một bản cập nhật buộc phải khôi phục một cấu hình về nguyên bản, và khi đó phiên bản của bạn được giữ bên cạnh nó dưới dạng một tệp `.bak.<timestamp>`.
- `/usr/share/omarchy` chứa các giá trị mặc định của riêng Omarchy. Đừng chỉnh sửa chúng: chúng thuộc về gói Omarchy, nên các thay đổi của bạn đơn giản là bị ghi đè ở lần cập nhật tiếp theo. Để thay đổi một giá trị mặc định, thay vào đó hãy ghi đè giá trị của nó trong `~/.config`.

Cách dễ nhất để bắt đầu là menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_, và _Setup > Config > [file]_ mở các cấu hình quan trọng trong trình soạn thảo của bạn (Plain trên các bản cài mới, Neovim trên các máy được cài đặt trước 4.6; thay đổi nó trong _Setup > Defaults > Editor_). Khi bạn chỉnh sửa một tệp theo cách này, bất cứ thứ gì cần khởi động lại đều được khởi động lại cho bạn khi bạn đóng trình soạn thảo.

### Các tệp quan trọng

| Tệp | Mục đích |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Cấu hình Hyprland chính. Nạp các giá trị mặc định của Omarchy cùng với các tệp ghi đè của bạn bên dưới. [Tìm hiểu thêm về cấu hình Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Các phím tắt của riêng bạn và các ghi đè lên giá trị mặc định. |
| `~/.config/hypr/monitors.lua` | Cài đặt màn hình mà bảng điều khiển màn hình không bao quát, như xoay, các chế độ phụ thêm, hoặc giữ một màn hình tắt. |
| `~/.config/hypr/input.lua` | Điều khiển bố cục bàn phím, chuột, và cài đặt bàn di chuột của bạn. |
| `~/.config/hypr/looknfeel.lua` | Điều khiển khoảng trống, viền, hoạt ảnh, và phần còn lại của diện mạo. |
| `~/.config/hypr/autostart.lua` | Điều khiển các tiến trình phụ thêm được khởi động cùng với phiên. |
| `~/.config/omarchy/shell.json` | Điều khiển Omarchy shell: vị trí thanh, bố cục, và các widget, cùng với thời gian trình bảo vệ màn hình, khóa, và trạng thái idle. |
| `~/.config/foot/foot.ini` | Điều khiển terminal của bạn (foot là mặc định). |
| `~/.XCompose` | Định nghĩa emoji truy cập nhanh và tính năng tự động hoàn thành tên/email của bạn. Hãy nhớ chạy `omarchy restart xcompose` sau khi thực hiện thay đổi. |

Nếu cuối cùng bạn thực hiện nhiều thay đổi để tinh chỉnh thiết lập của riêng mình, tốt nhất là sao lưu tất cả các dotfiles này. [Stow là một cách tuyệt vời để làm điều đó](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Đặt lại về mặc định

Nếu bạn làm rối tung cấu hình của mình, có ba cấp độ hoàn tác, từ nhẹ đến quyết liệt:

| Cái gì | Cách làm | Nó làm gì |
| --- | --- | --- |
| Một cấu hình | _Update > Config_ trong menu Omarchy | Đặt lại cấu hình bạn chọn về mặc định của Omarchy |
| Tất cả cấu hình | `omarchy reinstall configs` | Đặt lại mọi cấu hình về mặc định |
| Cấu hình và gói | `omarchy reinstall` | Cài lại tất cả các gói Omarchy mặc định, đưa bạn về kênh stable (edge trên Apple Silicon), hạ cấp bất kỳ gói nào quá mới, và đặt lại tất cả các tệp cấu hình |

Cả ba đều ghi đè các thay đổi của riêng bạn lên các cấu hình mà chúng đặt lại, vì vậy hãy sao chép bất cứ thứ gì bạn muốn giữ trước.

Nếu vấn đề đến từ một bản cập nhật chứ không phải do bạn tự chỉnh sửa, thay vào đó hãy [quay lại một snapshot](48-system-snapshots.md).

### Thay đổi một phím tắt

Bạn có thể thay đổi gần như mọi giá trị mặc định từ `~/.config`, như các phím tắt mặc định. Chỉnh sửa `~/.config/hypr/bindings.lua` để, chẳng hạn, thay [Obsidian](https://obsidian.md/) bằng [Joplin](https://joplinapp.org/) (cài đặt với `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` loại bỏ liên kết hiện có trước khi thêm liên kết thay thế của nó. Nó nhận cùng các đối số như `o.bind`, bao gồm các hàm hỗ trợ khởi chạy và các tùy chọn liên kết. Dùng `o.bind` để thêm một liên kết, hoặc `hl.unbind` để loại bỏ một liên kết mà không thay thế nó.

### Khởi động các ứng dụng của riêng bạn cùng với phiên

Nếu bạn muốn thứ gì đó chạy mỗi khi bạn đăng nhập, như một daemon đồng bộ, một ứng dụng trò chuyện, hoặc script của riêng bạn, hãy đặt nó trong `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Điều đó khởi động lệnh như một phần của phiên, vì vậy nó được dọn dẹp đúng cách khi bạn đăng xuất trở lại.

### Thêm các export, hàm, và alias shell của riêng bạn

Omarchy đi kèm với một loạt alias tiện dụng và các hàm hữu ích, nhưng việc muốn thêm của riêng bạn là rất phổ biến. Thêm alias, hàm, và export trong `~/.bashrc`. Tệp này sẽ không bị ghi đè khi cập nhật. Nếu bạn muốn thay đổi bất kỳ giá trị mặc định nào của Omarchy, bạn cũng có thể làm điều đó một cách an toàn ở đây.

### Đặt biến môi trường cho desktop

Các biến mà toàn bộ desktop cần thấy, không chỉ terminal của bạn, thuộc về các tệp dưới `~/.config/uwsm/env.d/` (UWSM là trình quản lý phiên khởi động desktop). Các tệp này chạy trước khi desktop của bạn khởi động, vì vậy một lỗi shell trong một trong số chúng có thể đưa bạn trở lại màn hình đăng nhập. Giữ một terminal đang hoạt động mở trong khi chỉnh sửa chúng. Để vô hiệu hóa một ghi đè, hãy di chuyển nó ra khỏi `env.d`. Xem [khôi phục đăng nhập](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) nếu một thay đổi ngăn cản việc đăng nhập.

### Thêm các mục menu của riêng bạn

Menu Omarchy (`Super + Space`) có thể được mở rộng với các hàng của riêng bạn bằng cách chỉnh sửa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Các mục được khóa bằng một id dạng chấm, và id là thứ đặt chúng vào cây, vì vậy `personal` xuất hiện trên menu gốc và `personal.notes` xuất hiện bên trong nó:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Tái sử dụng một id hiện có và bạn sẽ ghi đè hàng đó thay vì thêm một hàng mới. Tệp đi kèm với tất cả các trường có sẵn được ghi lại dưới dạng chú thích.

### Chạy script theo các sự kiện hệ thống

Omarchy kích hoạt các hook tại một vài thời điểm, và bạn có thể treo các script của riêng mình lên chúng. Chúng nằm trong `~/.config/omarchy/hooks/<event>.d/`, một thư mục cho mỗi sự kiện, và mọi tệp trong đó không kết thúc bằng `.sample` đều chạy bằng bash, với tư cách người dùng của bạn, khi sự kiện xảy ra:

| Sự kiện | Khi nào nó chạy |
| ----- | ------------ |
| `post-boot` | Ngay sau khi desktop đã khởi động |
| `post-update` | Gần cuối của `omarchy update`, sau các gói, các migration, và khởi động lại dịch vụ, trước khi các công cụ mise được cập nhật |
| `pre-refresh-pacman` | Sau khi `omarchy refresh pacman` đồng bộ lại cấu hình gói, trước khi nó cập nhật các gói; việc chuyển kênh chạy nó trong cùng bước refresh đó |
| `theme-set` | Sau khi thay đổi theme (tên theme trong `$1`) |
| `font-set` | Sau khi thay đổi font (tên font trong `$1`) |
| `battery-low` | Khi pin yếu (phần trăm trong `$1`) |

Mỗi thư mục trong số đó đã chứa một tệp `.sample` cho thấy hình dạng của một hook. Bỏ `.sample` khỏi tên để đưa nó vào hoạt động. Để cài đặt một script bạn đã viết ở nơi khác, hãy dùng `omarchy hook install post-boot ~/my-hook`, lệnh này sao chép nó vào và biến nó thành có thể thực thi được.

Hai lưu ý cho các hook gói:

- `pre-refresh-pacman` là nơi các kho tùy chỉnh hoặc các dòng `IgnorePkg` thuộc về, vì nó chạy trước giao dịch gói.
- Một hook dùng `sudo` sẽ không hỏi mật khẩu của bạn lần nữa: `post-update` chạy trong khi quyền sudo của `omarchy update` vẫn còn mới, và `pre-refresh-pacman` chạy ngay sau khi `omarchy refresh pacman` đã tự dùng sudo.

### Tự tay can thiệp vào chính Omarchy

Nghe này, đây là máy tính của bạn. Bạn có thể làm bất cứ điều gì bạn muốn với nó. Nhưng nếu bạn khăng khăng muốn thay đổi các tệp nội bộ của Omarchy, đừng chỉnh sửa `/usr/share/omarchy`. Thay vào đó hãy chuyển sang kênh dev qua _Update > Channel > Dev_. Điều đó liên kết Omarchy với một bản checkout git của mã nguồn trong `~/omarchy`, nơi bạn tự do thay đổi thỏa thích. Chẳng có ai ở đây để bảo bạn phải làm gì đâu!
