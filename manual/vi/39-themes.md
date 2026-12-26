# Chủ đề

Một chủ đề thiết lập màu sắc và hình nền cho toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi ba chủ đề tuyệt đẹp. Bạn có thể chọn giữa chúng qua _Giao diện > Chủ đề > Chọn_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng đến trình chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề tạo phong cách cho màn hình nền, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ shell của Omarchy: thanh trên cùng, menu, thông báo, cửa sổ bật lên điều chỉnh âm lượng và độ sáng, và màn hình khóa. Đối với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Giao diện > Chủ đề_ bên trong ứng dụng.

Mỗi chủ đề có một bộ hình nền mà bạn có thể chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình nền của riêng bạn.

Bạn có thể tìm thêm nhiều chủ đề nữa trên [trang chủ đề bổ sung](https://omarchy.org/themes/) hoặc thậm chí [tự tạo chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Giao diện > Con trỏ > Chọn_ để xem trước các bộ theo màu sắc hiện tại của bạn. **Kite**, mặc định, có con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là bộ nghiêm túc: một hình nêm không đuôi, các cạnh thẳng và góc cứng khắp nơi, cùng một vòng các khối để chờ. Cả ba đều đi theo màu sắc của bạn khi bạn thay đổi chủ đề. Chọn **Adwaita** để quay lại con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài đặt, từ một gói hoặc vào `~/.local/share/icons`, sẽ xuất hiện trong cùng trình chọn với bản xem trước riêng. Chúng giữ màu sắc riêng của chúng.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài đặt một bộ từ kho Git dưới _Giao diện > Con trỏ > Cài đặt_ hoặc bằng `omarchy cursors install <git-url>`. Để xóa một bộ, hãy dùng _Giao diện > Con trỏ > Xóa_ hoặc `omarchy cursors remove <name>`. Xóa bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ trên màn hình nền thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ chúng đã tải lúc khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ bằng màu sắc của chủ đề của bạn, nên chúng thay đổi theo chủ đề. Chúng đến từ một bộ biểu tượng, mà bạn chọn riêng biệt với chủ đề dưới _Giao diện > Biểu tượng > Chọn_, từ bản xem trước của từng bộ, giống như cách bạn chọn một chủ đề:

- _Papercraft_ là mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách thống nhất. Các ứng dụng được nhận biết qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng và khoác lên màu sắc của chủ đề.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng pixel art 8-bit, như một máy chơi game cũ sẽ làm.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà nhà phát triển của nó đã cung cấp.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài đặt một bộ biểu tượng do người khác tạo bằng _Giao diện > Biểu tượng > Cài đặt_ (hoặc `omarchy icons install <git url>`), và xóa nó lại dưới _Giao diện > Biểu tượng > Xóa_. _Giao diện > Biểu tượng > Cập nhật_ sẽ tải phiên bản mới nhất của các bộ bạn đã cài đặt.

Để tự tạo bộ của riêng mình, hãy đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, mỗi ứng dụng một tệp, được đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` được hiển thị nguyên như vậy.
- Một tệp kết thúc bằng `.svg.tpl` được vẽ bằng màu sắc của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở nơi một màu sẽ đi vào.
- Thêm một `preview.png` để hiển thị bộ của bạn trong trình chọn. Nếu không có, Omarchy sẽ vẽ bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, hãy đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo chủ đề. Mỗi lần bạn chuyển chủ đề, chúng sẽ tiếp nhận hình nền, màu chữ, màu nhấn, và màu đỏ của nó, nên không có thiết kế mở khóa riêng biệt nào để chọn. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể chủ đề nào.

![Màn hình mật khẩu ổ đĩa trong ba chủ đề, mỗi chủ đề có logo Omarchy và trường mật khẩu theo màu sắc của chủ đề đó](images/themes-login.webp)

### Các chủ đề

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
