# Chủ đề

Một chủ đề thiết lập màu sắc và hình nền của toàn bộ hệ thống cùng một lúc. Omarchy đi kèm ba mươi chủ đề tuyệt đẹp. Bạn có thể chọn giữa chúng qua _Giao diện > Chủ đề > Chọn_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng tới trình chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề định kiểu cho màn hình nền, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ shell của Omarchy: thanh trên cùng, menu, thông báo, các cửa sổ bật lên cho âm lượng và độ sáng, cùng màn hình khóa. Đối với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Giao diện > Các chủ đề_ bên trong ứng dụng.

Các chủ đề có một tập hợp hình nền mà bạn có thể chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình của riêng bạn.

_Vintage Machines_ là một thẻ riêng ở gần cuối. Nhấn `Enter` để mở nó và chọn từ _Omarchy 95_, _Omadore 64_, _Omiga Workbench_, _Omac OS 9_, _Omac OS X_ và _Omarchy XP_, những chủ đề biến toàn bộ màn hình nền thành một chiếc máy tính khác, với các biểu tượng, con trỏ, thanh tiêu đề, thanh, trình bảo vệ màn hình và màn hình khóa riêng của chúng. `Escape` quay lại.

Thẻ cuối cùng, _Thêm chủ đề_, mở các chủ đề do cộng đồng tạo trên [themes.omarchy.org](https://themes.omarchy.org). Gõ để tìm kiếm, và nhấn `Enter` để cài chủ đề bạn đã chọn và chuyển sang nó. _Giao diện > Chủ đề > Cập nhật_ lấy các phiên bản mới nhất của chúng. Bạn cũng có thể [tự tạo chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Giao diện > Con trỏ > Chọn_ để xem trước các bộ trong màu sắc hiện tại của bạn. **Kite**, mặc định, có một con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và một đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là bộ trầm tĩnh: một hình nêm không đuôi, các cạnh thẳng và các góc cứng khắp nơi, cùng một vòng các khối cho trạng thái chờ. Cả ba đều theo màu sắc của bạn khi bạn thay đổi chủ đề. Chọn **Adwaita** để trở về con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài, từ một gói hoặc vào `~/.local/share/icons`, xuất hiện trong cùng trình chọn với bản xem trước riêng của chúng. Chúng giữ màu sắc riêng của mình.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài một bộ từ một kho Git dưới _Giao diện > Con trỏ > Cài đặt_ hoặc bằng `omarchy cursors install <git-url>`. Để gỡ một bộ, dùng _Giao diện > Con trỏ > Gỡ bỏ_ hoặc `omarchy cursors remove <name>`. Gỡ bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ trên màn hình nền thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ chúng đã tải lúc khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ bằng màu sắc của chủ đề của bạn, nên chúng thay đổi theo nó. Chúng đến từ một bộ biểu tượng, mà bạn chọn riêng khỏi chủ đề dưới _Giao diện > Biểu tượng > Chọn_, từ các bản xem trước của mỗi bộ, theo cách giống như bạn chọn một chủ đề:

- _Papercraft_ là mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách. Các ứng dụng được biết đến qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng của logo và khoác lên màu sắc của chủ đề.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng nghệ thuật pixel 8-bit, như một máy chơi game console cũ sẽ làm.
- _Cutout_ vẽ chúng dưới dạng các bản in cắt tay đậm nét với một viền giấy. Đây là bộ đi kèm với _Bound_.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà người tạo ra nó đã cấp cho nó.

#### Cài đặt và tạo các bộ biểu tượng

Bạn có thể cài một bộ biểu tượng do người khác tạo bằng _Giao diện > Biểu tượng > Cài đặt_ (hoặc `omarchy icons install <git url>`), và gỡ nó đi dưới _Giao diện > Biểu tượng > Gỡ bỏ_. _Giao diện > Biểu tượng > Cập nhật_ lấy phiên bản mới nhất của các bộ bạn đã cài.

Để tự tạo bộ của riêng mình, đặt các biểu tượng của bạn trong `~/.config/omarchy/icons/<name>/`, một tệp cho mỗi ứng dụng, được đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` được hiển thị như nguyên bản.
- Một tệp kết thúc bằng `.svg.tpl` được vẽ bằng màu sắc của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở nơi đặt màu.
- Thêm một `preview.png` để hiển thị bộ của bạn trong trình chọn. Nếu không có, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, đặt phiên bản của bạn trong `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng theo chủ đề. Mỗi lần bạn chuyển chủ đề, chúng tiếp nhận hình nền, màu chữ, màu nhấn và màu đỏ của nó, cùng hình riêng của nó thay cho logo Omarchy nếu nó có một hình như vậy, vì vậy không có thiết kế mở khóa riêng nào để chọn. Một chủ đề cũng có thể có một hình cho màn hình tắt máy. Trên các máy Mac Apple Silicon, màn hình mật khẩu ổ đĩa giữ giao diện mặc định của Omarchy dù chủ đề là gì.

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
