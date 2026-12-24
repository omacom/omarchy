# Giao diện

Một giao diện thiết lập màu sắc và hình nền cho toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi ba giao diện tuyệt đẹp. Bạn có thể chọn giữa chúng qua _Appearance > Theme_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng tới bộ chọn giao diện bằng `Super + Ctrl + T`.

Mỗi giao diện tạo kiểu cho màn hình nền, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ shell Omarchy: thanh trên cùng, menu, thông báo, các cửa sổ bật lên cho âm lượng và độ sáng, và màn hình khóa. Đối với Obsidian, bạn phải tự chọn giao diện Omarchy qua _Appearance > Themes_ bên trong ứng dụng.

Các giao diện có một bộ hình nền mà bạn có thể chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình nền của riêng bạn.

Bạn có thể tìm thêm nhiều giao diện nữa trên [trang giao diện bổ sung](https://omarchy.org/themes/) hoặc thậm chí [tự tạo giao diện của riêng bạn](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Appearance > Cursors_ để xem trước các bộ trong màu sắc hiện tại của bạn. **Kite** có một con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và một đồng hồ cát pixel với các biểu tượng Arcade. Cả hai đều đi theo màu sắc của bạn khi bạn thay đổi giao diện. Chọn **Adwaita** để trở lại con trỏ tiêu chuẩn.

Các giao diện con trỏ bạn tự cài đặt, từ một gói hoặc vào `~/.local/share/icons`, xuất hiện trong cùng bộ chọn với bản xem trước của riêng chúng. Chúng giữ màu sắc riêng của chúng.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài đặt một bộ từ một kho Git trong _Install > Style > Cursors_ hoặc bằng `omarchy cursors install <git-url>`. Để xóa một bộ, hãy dùng _Remove > Cursors_ hoặc `omarchy cursors remove <name>`. Xóa bộ đang hoạt động sẽ đưa Adwaita trở lại.

Con trỏ trên màn hình nền thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ mà chúng đã tải khi khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ bằng màu sắc của giao diện của bạn, vì vậy chúng thay đổi cùng với nó. Chúng đến từ một bộ biểu tượng, mà bạn chọn tách riêng khỏi giao diện trong _Appearance > Icons_, từ các bản xem trước của mỗi bộ, theo cách giống như bạn chọn một giao diện:

- _Papercraft_ là mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách duy nhất. Các ứng dụng được nhận biết bằng logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng của logo và khoác lên màu sắc của giao diện.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng nghệ thuật pixel 8-bit, như một máy chơi game console cũ sẽ làm.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà nhà sản xuất của nó đã cung cấp.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài đặt một bộ biểu tượng do người khác tạo bằng _Install > Style > Icons_ (hoặc `omarchy icons install <git url>`), và xóa nó đi trong _Remove > Icons_. _Update > Extra Icons_ lấy phiên bản mới nhất của các bộ bạn đã cài đặt.

Để tự tạo bộ của riêng bạn, hãy đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, mỗi ứng dụng một tệp, đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục trình khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` được hiển thị nguyên như vậy.
- Một tệp kết thúc bằng `.svg.tpl` được vẽ bằng màu sắc của giao diện: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` tại vị trí đặt một màu.
- Thêm một `preview.png` để hiển thị bộ của bạn trong bộ chọn. Nếu không có, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, hãy đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo giao diện. Mỗi khi bạn chuyển giao diện, chúng tiếp nhận hình nền, màu văn bản, màu nhấn và màu đỏ của nó, vì vậy không có thiết kế mở khóa riêng nào để chọn. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ diện mạo mặc định của Omarchy bất kể giao diện nào.

![Màn hình mật khẩu ổ đĩa trong ba giao diện, mỗi giao diện có logo Omarchy và trường mật khẩu trong màu sắc của giao diện đó](images/themes-login.webp)

### Các giao diện

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
