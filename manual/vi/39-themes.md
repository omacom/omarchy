# Giao diện

Một giao diện sẽ thiết lập màu sắc và hình nền cho toàn bộ hệ thống cùng một lúc. Omarchy đi kèm với hai mươi ba giao diện đẹp. Bạn có thể chọn giữa chúng qua _Ngoại hình > Giao diện_ trong menu Omarchy (`Super + Space`) hoặc nhảy thẳng tới trình chọn giao diện bằng `Super + Ctrl + T`.

Mỗi giao diện sẽ tạo phong cách cho màn hình desktop, terminal, Neovim, Activity Monitor (btop), trình duyệt của bạn (Chrome, Chromium, Edge hoặc Brave), và toàn bộ shell của Omarchy: thanh trên cùng, menu, thông báo, các cửa sổ bật lên điều chỉnh âm lượng và độ sáng, cùng màn hình khóa. Với Obsidian, bạn phải tự chọn giao diện Omarchy qua _Ngoại hình > Giao diện_ bên trong ứng dụng.

Các giao diện có một bộ hình nền mà bạn có thể chọn giữa chúng bằng `Super + Ctrl + W`. Xem [hình nền](40-backgrounds.md) để thêm hình của riêng bạn.

Bạn có thể tìm thấy còn nhiều giao diện hơn nữa trên [trang giao diện bổ sung](https://omarchy.org/themes/) hoặc thậm chí [tự tạo giao diện của riêng bạn](43-making-your-own-theme.md).

### Biểu tượng ứng dụng

Các biểu tượng trong trình khởi chạy ứng dụng và dock được vẽ theo màu sắc của giao diện của bạn, vì vậy chúng thay đổi theo giao diện. Chúng đến từ một bộ biểu tượng, mà bạn chọn riêng biệt với giao diện trong _Ngoại hình > Biểu tượng_, từ các bản xem trước của từng bộ, giống như cách bạn chọn một giao diện:

- _Papercraft_ là mặc định: mọi thứ được cài sẵn, được vẽ theo một phong cách duy nhất. Các ứng dụng được nhận biết qua logo của chúng, như Chrome, HEY, hoặc YouTube, giữ nguyên hình dạng của chúng và khoác lên màu sắc của giao diện.
- _Arcade_ vẽ cùng những ứng dụng đó dưới dạng pixel art 8-bit, giống như một máy chơi game console cũ sẽ làm.
- _Original_ hiển thị mọi ứng dụng với biểu tượng mà nhà phát triển của nó đã tạo cho nó.

#### Cài đặt và tạo bộ biểu tượng

Bạn có thể cài đặt một bộ biểu tượng do người khác tạo bằng _Cài đặt > Phong cách > Biểu tượng_ (hoặc `omarchy icons install <git url>`), và gỡ bỏ nó trong _Gỡ bỏ > Biểu tượng_. _Cập nhật > Biểu tượng bổ sung_ sẽ tải phiên bản mới nhất của các bộ bạn đã cài đặt.

Để tự tạo bộ của riêng bạn, hãy đặt các biểu tượng của bạn vào `~/.config/omarchy/icons/<name>/`, mỗi ứng dụng một tệp, đặt tên theo dòng `Icon=` trong tệp `.desktop` của ứng dụng (mục khởi chạy của nó):

- Một tệp kết thúc bằng `.svg` sẽ được hiển thị nguyên như vậy.
- Một tệp kết thúc bằng `.svg.tpl` sẽ được vẽ theo màu sắc của giao diện: viết `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` hoặc `{{ icon_orange }}` ở vị trí cần đặt màu.
- Thêm một tệp `preview.png` để hiển thị bộ của bạn trong trình chọn. Nếu không có, Omarchy sẽ vẽ một bản xem trước từ các biểu tượng của bạn.

Bộ mặc định trong `/usr/share/omarchy/icons/papercraft/` là một nơi tốt để bắt đầu. Để thay đổi một biểu tượng duy nhất của bộ mặc định, hãy đặt phiên bản của bạn vào `~/.config/omarchy/icons/papercraft/`.

### Khởi động và đăng nhập

Màn hình yêu cầu mật khẩu ổ đĩa của bạn khi máy tính khởi động, và màn hình đăng nhập, cũng đi theo giao diện. Mỗi lần bạn chuyển giao diện, chúng sẽ tiếp nhận hình nền, màu chữ, màu nhấn và màu đỏ của giao diện đó, vì vậy không có thiết kế mở khóa riêng biệt nào để chọn. Trên các máy Mac dùng Apple Silicon, màn hình mật khẩu ổ đĩa giữ nguyên diện mạo mặc định của Omarchy bất kể giao diện nào.

![Màn hình mật khẩu ổ đĩa trong ba giao diện, mỗi giao diện có logo Omarchy và trường mật khẩu theo màu sắc của giao diện đó](images/themes-login.webp)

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
