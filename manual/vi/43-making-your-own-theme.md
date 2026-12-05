# Tạo theme của riêng bạn

Bạn có thể thêm theme của riêng mình vào `~/.config/omarchy/themes`. Chỉ cần sao chép một theme sẵn có làm nền (xem trong `/usr/share/omarchy/themes`), rồi tùy chỉnh thỏa thích. Miễn là theme của bạn nằm trong thư mục đó, nó sẽ xuất hiện trong menu chọn theme.

File chính bạn cần tùy chỉnh là `colors.toml`. File này định nghĩa bộ màu, sau đó được dùng để tạo cấu hình cho terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome và các trình duyệt Chromium khác, Hyprland, Neovim, Helix, VSCode, Obsidian, các ứng dụng Qt, đèn nền bàn phím, bộ gõ, trình chọn chia sẻ màn hình, biểu tượng ứng dụng, một số công cụ AI (Claude, Pi, Hermes, T3 Code, Herdr), và toàn bộ Omarchy shell (thanh trên cùng, menu, thông báo, OSD và màn hình khóa).

Bạn cũng có thể dùng ứng dụng Aether đi kèm để tạo theme mới bằng giao diện GUI dễ chịu, tha hồ thử nghiệm màu sắc và tìm hình nền. Chỉ cần khởi chạy nó từ lưới ứng dụng bằng `Super + Alt + Space`.

### Theme đã cài đặt có thể chứa những gì

Một theme do chính bạn viết trong `~/.config/omarchy/themes` có thể chứa bất cứ thứ gì bạn muốn — đó là máy của bạn và file của bạn, và Omarchy sẽ áp dụng tất cả.

Một theme bạn cài từ repo của người khác bằng `omarchy theme install` sẽ giữ lại mọi thứ thuộc về màu sắc, và mất đi số ít file sẽ chạy code trên máy của bạn: mọi file `.lua`, các cấu hình terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), và `vscode.json`. `hyprland.lua` của một theme là Lua mà compositor của bạn chạy khi đăng nhập, một cấu hình terminal chỉ định chương trình mà terminal của bạn khởi chạy, và `vscode.json` chỉ định một extension của VSCode cần cài đặt. Cài theme của ai đó nên thay đổi diện mạo desktop của bạn, chứ không bao giờ thay đổi những gì nó chạy.

Mọi thứ còn lại vẫn hoạt động đúng như tác giả theme đã viết — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, các hình nền và bản xem trước đều được giữ lại. Chỉ những gì đã bị loại bỏ mới được tạo lại từ `colors.toml` trên máy của bạn.

Omarchy phân biệt hai loại này dựa trên việc theme có repo git riêng bên trong nó hay không, đó là thứ `omarchy theme install` để lại khi nó clone. Vậy nên theme bạn viết vẫn là của bạn, còn theme bạn tải từ internet thì chỉ là màu sắc.

### Chế độ sáng

Nếu bạn đang làm theme chế độ sáng, hãy đặt `mode = "light"` ở đầu file `colors.toml` của bạn. Sau đó nó sẽ tự động được ghép với chế độ sáng cho tất cả ứng dụng. (Cách cũ là thả một file trống tên `light.mode` vào thư mục gốc của theme vẫn hoạt động.)

### Màn hình khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa khi khởi động, và màn hình đăng nhập, vẽ logo Omarchy bằng màu `accent` của theme trên nền `background` của nó, với ô mật khẩu dùng màu `foreground` và `red` cho mật khẩu sai. Không cần thêm gì cho chúng: Omarchy không còn dùng `unlock.png` hay `preview-unlock.png` của theme nữa. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa vẫn giữ diện mạo mặc định của Omarchy dù theme là gì.

### Tạo theme cho các ứng dụng Omarchy không hỗ trợ

Nếu bạn dùng một ứng dụng không nằm trong danh sách đó, bạn có thể tự dạy Omarchy cách tạo theme cho nó bằng một template. Thả một file vào `~/.config/omarchy/themed/` với tên theo file cấu hình mà nó tạo ra cộng thêm phần mở rộng `.tpl`, và viết cấu hình với `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` đến `{{ color15 }}`, và phần còn lại của bảng màu dưới dạng placeholder. Mỗi lần bạn chuyển theme, file sẽ được tạo lại với màu sắc của theme đó.

Có một file `alacritty.toml.tpl.sample` được chú thích đầy đủ trong thư mục đó để bạn sao chép — nó liệt kê mọi biến bạn có thể dùng, cộng thêm các modifier `_strip` và `_rgb` dành cho các ứng dụng muốn màu sắc của chúng không có `#` hoặc dưới dạng RGB thập phân. Template của bạn được ưu tiên hơn template của chính Omarchy, nên bạn cũng có thể dùng cách này để ghi đè cách một ứng dụng tích hợp sẵn được tạo theme.

### Phân phối theme của bạn

Nếu bạn muốn phân phối theme của mình để người khác có thể dùng, bạn cần đặt nó trên một máy chủ git công khai, như GitHub. Sau đó mọi người có thể cài đặt nó bằng _Install > Style > Theme_ trong menu Omarchy, dùng URL đó. Bạn nên tuân theo quy ước đặt tên `omarchy-[themename]-theme`, vì nhờ vậy theme sẽ hiển thị đúng thành chỉ `[themename]` trong menu chọn theme sau khi cài đặt.

Phần `[themename]` còn lại đó trở thành tên thư mục của theme, nên nó phải là một tên mà Omarchy có thể xử lý an toàn: nó phải bắt đầu bằng một chữ cái, một chữ số, hoặc một dấu gạch dưới, và phần còn lại có thể chứa chữ cái, chữ số, `.`, `_`, `+`, và `-`. Chữ hoa sẽ được chuyển thành chữ thường cho bạn, nhưng bất cứ thứ gì khác — một khoảng trắng, một dấu ngoặc kép, một ký tự không phải tiếng Anh — đều bị từ chối ngay khi cài đặt thay vì bị biến thành tên thư mục. Vì vậy `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme`, và `omarchy-c++-theme` đều cài đặt bình thường.

Hãy nhớ rằng một khi nó được cài từ một repo, bất kỳ `.lua`, cấu hình terminal hay `vscode.json` nào nó đi kèm đều bị loại bỏ, nên đừng xây dựng theme xoay quanh những thứ đó.

Bạn có thể đưa theme của mình lên [trang các theme bổ sung](https://omarchy.org/themes/) bằng cách gửi một pull request tới [repo omarchy-site](https://github.com/omacom-io/omarchy-site).
