# Chủ đề

Một chủ đề đặt màu sắc và hình nền cho toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi ba chủ đề đẹp. Bạn có thể chọn giữa chúng qua _Giao diện > Chủ đề > Chọn_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng tới bộ chọn chủ đề bằng `Super + Ctrl + T`.

Mỗi chủ đề tạo kiểu cho màn hình nền, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ vỏ Omarchy: thanh trên cùng, menu, thông báo, cửa sổ bật lên của âm lượng và độ sáng, và màn hình khóa. Đối với Obsidian, bạn phải tự chọn chủ đề Omarchy qua _Giao diện > Chủ đề_ bên trong ứng dụng.

Các chủ đề có một bộ hình nền mà bạn có thể chọn bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình của riêng bạn.

Thẻ cuối cùng, _Thêm chủ đề_, mở các chủ đề do cộng đồng tạo trên [themes.omarchy.org](https://themes.omarchy.org). Gõ để tìm kiếm, và nhấn `Enter` để cài chủ đề bạn đã chọn và chuyển sang nó. _Giao diện > Chủ đề > Cập nhật_ lấy các phiên bản mới nhất của chúng. Bạn cũng có thể [tự tạo chủ đề của riêng mình](43-making-your-own-theme.md).

### Con trỏ chuột

Mở _Giao diện > Con trỏ > Chọn_ để xem trước các bộ theo màu sắc hiện tại của bạn. **Kite**, bộ mặc định, có một con trỏ gấp và một vòng xoay. **Arcade** kết hợp các cạnh bậc thang và một đồng hồ cát pixel với các biểu tượng Arcade. **Monolith** là bộ nghiêm túc: một cái nêm không đuôi, các cạnh thẳng và góc cứng khắp nơi, và một vòng các khối cho lúc chờ. Cả ba đều đi theo màu sắc của bạn khi bạn đổi chủ đề. Chọn **Adwaita** để trở lại con trỏ tiêu chuẩn.

Các chủ đề con trỏ bạn tự cài, từ một gói hoặc vào `~/.local/share/icons`, sẽ xuất hiện trong cùng bộ chọn với bản xem trước riêng của chúng. Chúng giữ màu sắc riêng của mình.

Bạn cũng có thể chạy `omarchy cursors list`, `omarchy cursors current` và `omarchy cursors set Kite`. Cài một bộ từ một kho Git tại _Giao diện > Con trỏ > Cài đặt_ hoặc bằng `omarchy cursors install <git-url>`. Để xóa một bộ, dùng _Giao diện > Con trỏ > Xóa_ hoặc `omarchy cursors remove <name>`. Xóa bộ đang dùng sẽ đưa Kite trở lại.

Con trỏ trên màn hình nền thay đổi ngay lập tức. Nếu một cửa sổ vẫn hiển thị con trỏ trước đó, hãy thoát và mở lại ứng dụng từ trình khởi chạy. Các ứng dụng Qt, Electron, XWayland và Flatpak có thể giữ con trỏ chúng đã tải lúc khởi động. Một terminal bạn đã mở sẵn có thể truyền lựa chọn trước đó cho các tiến trình con của nó.

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ theo màu sắc của chủ đề của bạn, nên chúng thay đổi cùng với nó. Chúng đến từ một bộ biểu tượng, mà bạn chọn tách riêng khỏi chủ đề tại _Giao diện > Biểu tượng > Chọn_, từ bản xem trước của từng bộ, giống cách bạn chọn một chủ đề:

- _Papercraft_ là bộ mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách. Các ứng dụng được nhận biết qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng của logo và khoác lên màu sắc của chủ đề.
- _Arcade_ vẽ cùng các ứng dụng đó dưới dạng pixel art 8-bit, như một máy chơi game cũ sẽ làm.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà nhà tạo ra nó đã gán cho nó.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài một bộ biểu tượng do người khác tạo bằng _Giao diện > Biểu tượng > Cài đặt_ (hoặc `omarchy icons install <git url>`), và xóa nó tại _Giao diện > Biểu tượng > Xóa_. _Giao diện > Biểu tượng > Cập nhật_ lấy phiên bản mới nhất của các bộ bạn đã cài.

Để tự tạo bộ của riêng mình, đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, mỗi ứng dụng một tệp, đặt tên theo dòng `Icon=` của tệp `.desktop` của ứng dụng (mục khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` được hiển thị nguyên như vậy.
- Một tệp kết thúc bằng `.svg.tpl` được vẽ theo màu sắc của chủ đề: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở nơi cần một màu.
- Thêm một `preview.png` để hiển thị bộ của bạn trong bộ chọn. Nếu không có, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo chủ đề. Mỗi lần bạn đổi chủ đề, chúng sẽ lấy hình nền, màu chữ, màu nhấn, và màu đỏ của nó, và hình riêng của nó thay cho logo Omarchy nếu nó có một hình như vậy, nên không có thiết kế mở khóa riêng nào phải chọn. Một chủ đề cũng có thể có một hình cho màn hình tắt máy. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ giao diện mặc định của Omarchy bất kể chủ đề nào.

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
