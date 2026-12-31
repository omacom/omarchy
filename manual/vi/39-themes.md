# Chủ đề

Một chủ đề thiết lập màu sắc và hình nền của toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với ba mươi chủ đề tuyệt đẹp. Bạn có thể lựa chọn giữa chúng qua _Appearance > Theme > Choose_ trong menu Omarchy (`Super + Space`) hoặc đi thẳng tới trình chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề tạo phong cách cho desktop, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ shell của Omarchy: thanh trên cùng, menu, thông báo, các cửa sổ bật lên về âm lượng và độ sáng, và màn hình khóa. Đối với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Appearance > Themes_ bên trong ứng dụng.

Các chủ đề có một bộ hình nền mà bạn có thể lựa chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình nền của riêng bạn.

_Vintage Machines_ là một thẻ riêng nằm gần cuối. Nhấn `Enter` để mở nó và chọn từ _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_ và _Omac OS X_, những chủ đề biến toàn bộ desktop thành một chiếc máy tính khác, với biểu tượng, con trỏ, thanh tiêu đề, thanh bar, trình bảo vệ màn hình và màn hình khóa của riêng chúng. `Escape` sẽ quay lại.

Thẻ cuối cùng, _More themes_, mở các chủ đề do cộng đồng tạo ra trên [themes.omarchy.org](https://themes.omarchy.org). Gõ để tìm kiếm, và nhấn `Enter` để cài đặt chủ đề bạn đã chọn và chuyển sang nó. _Appearance > Theme > Update_ sẽ lấy các phiên bản mới nhất của chúng. Bạn cũng có thể [tự tạo chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Appearance > Cursors > Choose_ để xem trước các bộ theo màu sắc hiện tại của bạn. **Kite**, bộ mặc định, có một con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh dạng bậc thang và một chiếc đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là bộ nghiêm túc: một hình nêm không đuôi, các cạnh thẳng và các góc cứng xuyên suốt, và một vòng các khối để báo trạng thái chờ. Cả ba đều đi theo màu sắc của bạn khi bạn thay đổi chủ đề. Chọn **Adwaita** để quay lại con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài đặt, từ một gói hoặc vào `~/.local/share/icons`, sẽ xuất hiện trong cùng trình chọn với bản xem trước của riêng chúng. Chúng giữ nguyên màu sắc của riêng mình.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài đặt một bộ từ một kho Git trong _Appearance > Cursors > Install_ hoặc bằng `omarchy cursors install <git-url>`. Để gỡ bỏ một bộ, dùng _Appearance > Cursors > Remove_ hoặc `omarchy cursors remove <name>`. Việc gỡ bỏ bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ trên desktop thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ mà chúng đã tải lúc khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ theo màu sắc của chủ đề của bạn, vì vậy chúng thay đổi cùng với chủ đề. Chúng đến từ một bộ biểu tượng, mà bạn chọn riêng với chủ đề trong _Appearance > Icons > Choose_, từ các bản xem trước của từng bộ, theo cách giống như khi bạn chọn một chủ đề:

- _Papercraft_ là bộ mặc định: mọi thứ được cài đặt đi kèm, được vẽ theo một phong cách thống nhất. Các ứng dụng được nhận biết qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng của logo và mang màu sắc của chủ đề.
- _Arcade_ vẽ cùng những ứng dụng đó dưới dạng pixel art 8-bit, như cách một máy chơi game cũ sẽ làm.
- _Cutout_ vẽ chúng dưới dạng những bản in cắt tay đậm nét với viền giấy. Đó là bộ đi kèm với _Bound_.
- _Original_ hiển thị mỗi ứng dụng với biểu tượng mà nhà sản xuất của nó đã cung cấp.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài đặt một bộ biểu tượng do người khác tạo bằng _Appearance > Icons > Install_ (hoặc `omarchy icons install <git url>`), và gỡ bỏ nó trong _Appearance > Icons > Remove_. _Appearance > Icons > Update_ sẽ lấy phiên bản mới nhất của các bộ bạn đã cài đặt.

Để tự tạo bộ của riêng mình, hãy đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, một tệp cho mỗi ứng dụng, được đặt tên theo dòng `Icon=` trong tệp `.desktop` của ứng dụng (mục khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` sẽ được hiển thị nguyên trạng.
- Một tệp kết thúc bằng `.svg.tpl` sẽ được vẽ theo màu sắc của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở vị trí cần đặt một màu.
- Thêm một tệp `preview.png` để hiển thị bộ của bạn trong trình chọn. Nếu không có, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, hãy đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo chủ đề. Mỗi lần bạn chuyển chủ đề, chúng sẽ nhận hình nền, văn bản, màu nhấn và màu đỏ của chủ đề đó, cùng với hình ảnh riêng của nó thay cho logo Omarchy nếu có, vì vậy không có một kiểu thiết kế mở khóa riêng biệt nào để chọn. Một chủ đề cũng có thể có một hình ảnh cho màn hình tắt máy. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên giao diện mặc định của Omarchy bất kể chủ đề nào.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
