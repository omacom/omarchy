# Chủ đề

Một chủ đề đặt màu sắc và hình nền cho toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi tám chủ đề đẹp. Bạn có thể chọn giữa chúng qua _Appearance > Theme > Choose_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng tới bộ chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề định kiểu cho desktop, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ Omarchy shell: thanh trên cùng, menu, thông báo, các cửa sổ bật lên cho âm lượng và độ sáng, cùng màn hình khóa. Với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Appearance > Themes_ ở bên trong ứng dụng.

Các chủ đề có một bộ hình nền mà bạn có thể chọn qua lại bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình của riêng bạn.

_Vintage Machines_ là một thẻ riêng của nó ở gần cuối. Nhấn `Enter` để mở nó và chọn từ _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ và _Omac OS X_, những chủ đề biến toàn bộ desktop thành một chiếc máy tính khác, với biểu tượng, con trỏ, thanh tiêu đề, thanh bar và trình bảo vệ màn hình của riêng chúng. `Escape` quay lại.

Thẻ cuối cùng, _More themes_, mở các chủ đề do cộng đồng làm trên [themes.omarchy.org](https://themes.omarchy.org). Gõ để tìm kiếm, và nhấn `Enter` để cài chủ đề bạn đã chọn và chuyển sang nó. _Appearance > Theme > Update_ lấy các phiên bản mới nhất của chúng. Bạn cũng có thể [tự làm chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Appearance > Cursors > Choose_ để xem trước các bộ theo màu hiện tại của bạn. **Kite**, mặc định, có một con trỏ gập và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và một đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là bộ nghiêm túc: một hình nêm không đuôi, cạnh thẳng và góc cứng xuyên suốt, cùng một vòng các khối cho lúc chờ đợi. Cả ba đều tuân theo màu của bạn khi bạn thay đổi chủ đề. Chọn **Adwaita** để quay lại con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài, từ một gói hoặc vào `~/.local/share/icons`, sẽ xuất hiện trong cùng bộ chọn với phần xem trước của riêng chúng. Chúng giữ màu của riêng chúng.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài một bộ từ một kho Git dưới _Appearance > Cursors > Install_ hoặc bằng `omarchy cursors install <git-url>`. Để xóa một bộ, dùng _Appearance > Cursors > Remove_ hoặc `omarchy cursors remove <name>`. Xóa bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ desktop thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ chúng đã tải lúc khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước sang các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ theo màu của chủ đề của bạn, nên chúng thay đổi theo nó. Chúng đến từ một bộ biểu tượng, thứ bạn chọn riêng với chủ đề dưới _Appearance > Icons > Choose_, từ các phần xem trước của mỗi bộ, theo cùng cách bạn chọn một chủ đề:

- _Papercraft_ là mặc định: mọi thứ đi kèm khi cài đặt, được vẽ theo một phong cách. Các ứng dụng được nhận biết qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ hình dạng của nó và mang màu của chủ đề.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng pixel art 8-bit, như một máy chơi game cũ sẽ làm.
- _Original_ hiển thị mỗi ứng dụng với biểu tượng mà nhà sản xuất đã cấp cho nó.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài một bộ biểu tượng do người khác làm bằng _Appearance > Icons > Install_ (hoặc `omarchy icons install <git url>`), và xóa nó lại dưới _Appearance > Icons > Remove_. _Appearance > Icons > Update_ lấy phiên bản mới nhất của các bộ bạn đã cài.

Để tự làm bộ của riêng bạn, hãy đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, một tệp cho mỗi ứng dụng, đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục trình khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` được hiển thị như nguyên bản.
- Một tệp kết thúc bằng `.svg.tpl` được vẽ theo màu của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở chỗ cần một màu.
- Thêm một `preview.png` để hiển thị bộ của bạn trong bộ chọn. Không có nó, Omarchy sẽ vẽ một phần xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một chỗ tốt để bắt đầu. Để thay đổi một biểu tượng đơn lẻ của bộ mặc định, hãy đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng tuân theo chủ đề. Mỗi khi bạn chuyển chủ đề, chúng sẽ lấy hình nền, văn bản, màu nhấn, và màu đỏ của nó, cùng hình riêng của nó thay cho logo Omarchy nếu nó có một hình như vậy, nên không có thiết kế mở khóa riêng nào để chọn cả. Một chủ đề cũng có thể có một hình cho màn hình tắt máy. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ vẻ ngoài mặc định của Omarchy bất kể chủ đề nào.

![Màn hình mật khẩu ổ đĩa trong ba chủ đề, mỗi chủ đề có logo Omarchy và trường mật khẩu theo màu của chủ đề đó](images/themes-login.webp)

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
