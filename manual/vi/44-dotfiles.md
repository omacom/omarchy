# Tệp cấu hình (Dotfiles)

Hầu như mọi thứ về Omarchy đều được đặt trong các tệp văn bản thuần, và việc thay đổi thiết lập của bạn có nghĩa là chỉnh sửa một trong số chúng. Trên Linux chúng được gọi là dotfiles, vì chúng nằm trong các thư mục ẩn có tên bắt đầu bằng dấu chấm. Có hai nơi cần biết:

- `~/.config` chứa các tệp của bạn, dành cho các thay đổi của bạn. Các bản cập nhật sẽ để yên chúng, trừ trường hợp hiếm hoi khi một bản cập nhật phải khôi phục một cấu hình về bản gốc, và khi đó phiên bản của bạn được giữ bên cạnh nó dưới dạng tệp `.bak.<timestamp>`.
- `/usr/share/omarchy` chứa các mặc định của riêng Omarchy. Đừng chỉnh sửa những tệp này: chúng thuộc về gói Omarchy, nên các thay đổi của bạn sẽ bị ghi đè ngay ở bản cập nhật tiếp theo. Để thay đổi một mặc định, hãy ghi đè giá trị của nó trong `~/.config` thay vào đó.

Cách vào dễ nhất là menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_, và _Setup > Config > [file]_ sẽ mở các cấu hình quan trọng trong trình soạn thảo của bạn (Plain trên các bản cài mới, Neovim trên các máy được cài trước 4.6; thay đổi nó trong _Setup > Defaults > Editor_). Khi bạn chỉnh sửa một tệp theo cách này, bất cứ thứ gì cần khởi động lại đều sẽ được khởi động lại cho bạn khi bạn đóng trình soạn thảo.

### Các tệp quan trọng

| Tệp                  | Mục đích              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Cấu hình Hyprland chính. Tải các mặc định của Omarchy cộng với các tệp ghi đè của bạn ở dưới. [Tìm hiểu thêm về cấu hình Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Các phím nóng của riêng bạn và các ghi đè lên mặc định. |
| `~/.config/hypr/monitors.lua` | Các thiết lập màn hình mà bảng điều khiển màn hình không bao quát, như xoay, các chế độ bổ sung, hoặc giữ một màn hình tắt. |
| `~/.config/hypr/input.lua` | Điều khiển bố cục bàn phím, chuột và thiết lập bàn di chuột của bạn. |
| `~/.config/hypr/looknfeel.lua` | Điều khiển khoảng hở, viền, hiệu ứng chuyển động và phần còn lại của giao diện. |
| `~/.config/hypr/autostart.lua` | Điều khiển các tiến trình bổ sung được khởi động cùng phiên. |
| `~/.config/omarchy/shell.json` | Điều khiển shell Omarchy: vị trí thanh, bố cục và widget, cộng với trình bảo vệ màn hình, khóa và thời gian chờ khi không hoạt động. |
| `~/.config/foot/foot.ini` | Điều khiển terminal của bạn (foot là mặc định). |
| `~/.XCompose` | Định nghĩa emoji truy cập nhanh và tự động hoàn thành tên/email của bạn. Hãy nhớ chạy `omarchy restart xcompose` sau khi thay đổi. |

Nếu cuối cùng bạn thực hiện nhiều thay đổi để tinh chỉnh thiết lập của riêng mình, bạn nên sao lưu tất cả các dotfiles này. [Stow là một cách tuyệt vời để làm điều đó](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Đặt lại về mặc định

Nếu bạn làm rối tung cấu hình của mình, có ba mức hoàn tác, từ nhẹ đến quyết liệt:

| Cái gì | Cách làm | Nó làm gì |
| --- | --- | --- |
| Một cấu hình | _Update > Config_ trong menu Omarchy | Đặt lại cấu hình bạn chọn về mặc định của Omarchy |
| Tất cả cấu hình | `omarchy reinstall configs` | Đặt lại mọi cấu hình về mặc định |
| Cấu hình và gói | `omarchy reinstall` | Cài lại tất cả các gói Omarchy mặc định, đưa bạn về kênh stable (edge trên Apple Silicon), hạ cấp bất kỳ gói nào quá mới, và đặt lại tất cả các tệp cấu hình |

Cả ba đều ghi đè các thay đổi của riêng bạn đối với các cấu hình mà chúng đặt lại, vì vậy hãy sao chép bất cứ thứ gì bạn muốn giữ lại trước.

Nếu vấn đề đến từ một bản cập nhật chứ không phải từ các chỉnh sửa của chính bạn, hãy [quay lại một snapshot](48-system-snapshots.md) thay vào đó.

### Thay đổi một phím nóng

Bạn có thể thay đổi gần như mọi mặc định từ `~/.config`, như các phím nóng mặc định. Chỉnh sửa `~/.config/hypr/bindings.lua` để, chẳng hạn, thay thế [Obsidian](https://obsidian.md/) bằng [Joplin](https://joplinapp.org/) (cài đặt bằng `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` loại bỏ liên kết hiện có trước khi thêm liên kết thay thế của nó. Nó nhận các đối số giống như `o.bind`, bao gồm các helper khởi chạy và các tùy chọn liên kết. Dùng `o.bind` để thêm một liên kết, hoặc `hl.unbind` để loại bỏ một liên kết mà không thay thế nó.

### Khởi động các ứng dụng của riêng bạn cùng với phiên

Nếu bạn muốn một thứ gì đó chạy mỗi khi bạn đăng nhập, như một daemon đồng bộ, một ứng dụng trò chuyện, hoặc script của riêng bạn, hãy đặt nó vào `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Điều đó khởi động lệnh như một phần của phiên, vì vậy nó sẽ được dọn dẹp đúng cách khi bạn đăng xuất lại.

### Thêm các export, hàm và alias shell của riêng bạn

Omarchy đi kèm với một loạt alias tiện dụng và các hàm hữu ích, nhưng việc muốn thêm của riêng bạn là rất phổ biến. Thêm alias, hàm và export trong `~/.bashrc`. Tệp này sẽ không bị ghi đè khi cập nhật. Nếu bạn muốn thay đổi bất kỳ mặc định nào của Omarchy, bạn cũng có thể làm điều đó một cách an toàn tại đây.

### Đặt biến môi trường cho desktop

Các biến mà toàn bộ desktop nên thấy, bao gồm các ứng dụng đồ họa, thuộc về các tệp nằm dưới `~/.config/uwsm/env.d/`. Helper phiên của Omarchy đọc các tệp Bash này trước khi khởi động Hyprland. Hãy giữ một terminal đang hoạt động mở trong khi chỉnh sửa chúng. Để vô hiệu hóa một ghi đè, hãy di chuyển nó ra khỏi `env.d`. Xem [khôi phục đăng nhập](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) nếu một thay đổi ngăn cản việc đăng nhập.

### Thêm các mục menu của riêng bạn

Menu Omarchy (`Super + Space`) có thể được mở rộng bằng các hàng của riêng bạn bằng cách chỉnh sửa `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Các mục được khóa bằng một id có dấu chấm, và id là thứ đặt chúng vào cây, vì vậy `personal` xuất hiện trên menu gốc và `personal.notes` xuất hiện bên trong nó:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Tái sử dụng một id hiện có và bạn sẽ ghi đè hàng đó thay vì thêm một hàng mới. Tệp đi kèm với tất cả các trường có sẵn được ghi lại dưới dạng comment.

### Chạy script theo sự kiện hệ thống

Omarchy kích hoạt các hook vào một số thời điểm, và bạn có thể gắn các script của riêng mình vào chúng. Chúng nằm trong `~/.config/omarchy/hooks/<event>.d/`, một thư mục cho mỗi sự kiện, và mọi tệp trong đó không kết thúc bằng `.sample` đều chạy bằng bash, với tư cách người dùng của bạn, khi sự kiện xảy ra:

| Sự kiện | Khi nó chạy |
| ----- | ------------ |
| `post-boot` | Ngay sau khi desktop đã khởi động |
| `post-update` | Gần cuối `omarchy update`, sau các gói, quá trình di chuyển và khởi động lại dịch vụ, trước khi các công cụ mise được cập nhật |
| `pre-refresh-pacman` | Sau khi `omarchy refresh pacman` đồng bộ lại cấu hình gói, trước khi nó cập nhật các gói; một lần chuyển kênh sẽ chạy nó trong cùng bước refresh đó |
| `theme-set` | Sau khi thay đổi theme (tên theme trong `$1`) |
| `font-set` | Sau khi thay đổi font (tên font trong `$1`) |
| `battery-low` | Khi pin yếu (phần trăm trong `$1`) |

Mỗi thư mục trong số đó đã chứa một tệp `.sample` cho thấy hình dạng của một hook. Bỏ `.sample` khỏi tên để đưa nó vào hoạt động. Để cài đặt một script bạn đã viết ở nơi khác, hãy dùng `omarchy hook install post-boot ~/my-hook`, lệnh này sẽ sao chép nó vào và làm cho nó có thể thực thi được.

Hai lưu ý cho các hook gói:

- `pre-refresh-pacman` là nơi các kho tùy chỉnh hoặc các dòng `IgnorePkg` thuộc về, vì nó chạy trước giao dịch gói.
- Một hook sử dụng `sudo` sẽ không hỏi lại mật khẩu của bạn: `post-update` chạy trong khi ủy quyền sudo của `omarchy update` vẫn còn mới, và `pre-refresh-pacman` chạy ngay sau khi `omarchy refresh pacman` đã tự sử dụng sudo.

### Tự hack Omarchy

Nghe này, đây là máy tính của bạn. Bạn có thể làm bất cứ điều gì bạn muốn với nó. Nhưng nếu bạn khăng khăng muốn thay đổi các tệp nội bộ của Omarchy, đừng chỉnh sửa `/usr/share/omarchy`. Thay vào đó hãy chuyển sang kênh dev qua _Update > Channel > Dev_. Điều đó liên kết Omarchy với một bản checkout git của mã nguồn trong `~/omarchy`, nơi bạn tự do thay đổi thỏa thích. Chẳng có ai ở đây để bảo bạn phải làm gì cả!
