# Chủ đề

Một chủ đề thiết lập màu sắc và hình nền của toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi tám chủ đề đẹp. Bạn có thể chọn giữa chúng qua _Appearance > Theme > Choose_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng đến bộ chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề tạo kiểu cho desktop, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ Omarchy shell: thanh trên cùng, menu, thông báo, các cửa sổ bật lên về âm lượng và độ sáng, cùng màn hình khóa. Đối với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Appearance > Themes_ bên trong ứng dụng.

Các chủ đề có một bộ hình nền mà bạn có thể chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình nền của riêng bạn.

_Vintage Machines_ là một thẻ riêng ở gần cuối. Nhấn `Enter` để mở nó và chọn từ _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ và _Omac OS X_, những chủ đề biến toàn bộ desktop thành một chiếc máy tính khác, với biểu tượng, con trỏ, thanh tiêu đề, thanh bar, trình bảo vệ màn hình và màn hình khóa riêng. `Escape` sẽ quay lại.

Thẻ cuối cùng, _More themes_, mở các chủ đề do cộng đồng tạo ra trên [themes.omarchy.org](https://themes.omarchy.org). Gõ để tìm kiếm, và nhấn `Enter` để cài đặt chủ đề bạn đã chọn và chuyển sang nó. _Appearance > Theme > Update_ sẽ lấy các phiên bản mới nhất của chúng. Bạn cũng có thể [tự tạo chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Appearance > Cursors > Choose_ để xem trước các bộ con trỏ trong màu sắc hiện tại của bạn. **Kite**, mặc định, có một con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và một đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là lựa chọn nghiêm túc: một hình nêm không đuôi, các cạnh thẳng và góc cứng ở mọi nơi, cùng một vòng các khối cho trạng thái chờ. Cả ba đều đi theo màu sắc của bạn khi bạn thay đổi chủ đề. Chọn **Adwaita** để trở về con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài đặt, từ một gói hoặc vào `~/.local/share/icons`, sẽ xuất hiện trong cùng bộ chọn với bản xem trước riêng. Chúng giữ màu sắc riêng của mình.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài đặt một bộ từ một kho Git trong _Appearance > Cursors > Install_ hoặc bằng `omarchy cursors install <git-url>`. Để gỡ bỏ một bộ, dùng _Appearance > Cursors > Remove_ hoặc `omarchy cursors remove <name>`. Gỡ bỏ bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ trên desktop thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ launcher. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ mà chúng đã tải lúc khởi động. Một terminal bạn đã mở từ trước có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong app launcher và dock được vẽ theo màu sắc của chủ đề, vì vậy chúng thay đổi cùng với chủ đề. Chúng đến từ một bộ biểu tượng, mà bạn chọn tách biệt với chủ đề trong _Appearance > Icons > Choose_, từ các bản xem trước của từng bộ, giống như cách bạn chọn một chủ đề:

- _Papercraft_ là mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách duy nhất. Các ứng dụng được biết đến qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng và khoác lên màu sắc của chủ đề.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng pixel art 8-bit, như một máy chơi game console cũ sẽ làm.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà nhà phát triển của nó đã tạo.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài đặt một bộ biểu tượng do người khác tạo bằng _Appearance > Icons > Install_ (hoặc `omarchy icons install <git url>`), và gỡ bỏ nó trong _Appearance > Icons > Remove_. _Appearance > Icons > Update_ lấy phiên bản mới nhất của các bộ bạn đã cài đặt.

Để tự tạo, hãy đặt các biểu tượng của bạn trong `~/.config/omarchy/icons/<name>/`, mỗi ứng dụng một tệp, được đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục launcher của nó):

- Một tệp kết thúc bằng `.svg` sẽ được hiển thị nguyên như vậy.
- Một tệp kết thúc bằng `.svg.tpl` sẽ được vẽ theo màu sắc của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở vị trí cần một màu.
- Thêm một `preview.png` để hiển thị bộ của bạn trong bộ chọn. Không có nó, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, hãy đặt phiên bản của bạn trong `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo chủ đề. Mỗi khi bạn chuyển chủ đề, chúng sẽ lấy hình nền, màu chữ, màu nhấn và màu đỏ của chủ đề đó, cùng hình ảnh riêng của nó thay cho logo Omarchy nếu có, vì vậy không có thiết kế mở khóa riêng nào để chọn. Một chủ đề cũng có thể có một hình ảnh cho màn hình tắt máy. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể chủ đề nào.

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
