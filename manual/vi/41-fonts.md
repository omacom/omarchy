# Phông chữ

Omarchy dùng một phông chữ monospace cho mọi thứ: terminal, thanh trên cùng, và bất cứ thứ gì khác cần đến nó. Mặc định đó là JetBrainsMono Nerd Font, ngoại trừ bản cài đặt bằng tiếng Trung Giản thể, vốn bắt đầu với Maple Mono CN (xem bên dưới).

![Neovim hiển thị mã Ruby bằng JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Thay đổi nó tại _Giao diện > Phông chữ_ trong menu Omarchy (`Super + Space`).

Danh sách cũng có các phông chữ lập trình phổ biến khác: Cascadia Mono (dưới tên CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (dưới tên BitstromWera), Iosevka, và Maple Mono CN. Chọn một phông bạn chưa có, và Omarchy sẽ tải nó xuống trước khi chuyển sang dùng nó. Chúng đều ở phiên bản Nerd Font, vốn bổ sung các glyph biểu tượng mà thanh trên cùng và terminal dựa vào.

## Tiếng Trung, tiếng Nhật và tiếng Hàn

Tiếng Trung, tiếng Nhật và tiếng Hàn dùng chung nhiều ký tự nhưng vẽ một số ký tự trong số đó khác nhau, vì vậy cùng một ký tự có thể trông đúng với người đọc này nhưng lại xa lạ với người đọc khác. Chọn một trong các ngôn ngữ này tại _Thiết lập > Khu vực > Ngôn ngữ_, hoặc phương thức nhập của nó, sẽ đặt các dạng tương ứng cho bạn.

Để tự chọn chúng, hãy chạy `omarchy font cjk` trong một terminal với một trong các đối số sau:

| Đối số | Dạng |
| --- | --- |
| `jp` | Tiếng Nhật |
| `kr` | Tiếng Hàn |
| `sc` | Tiếng Trung Giản thể |
| `tc` | Tiếng Trung Phồn thể (Đài Loan) |
| `hk` | Tiếng Trung Phồn thể (Hồng Kông) |
| `default` | Lựa chọn của hệ thống, tức là dạng tiếng Nhật |

Hai thứ vẫn giữ dạng riêng của chúng bất kể bạn đặt gì: văn bản mà một trang web hoặc tài liệu đánh dấu bằng ngôn ngữ riêng của nó, và toàn bộ desktop khi ngôn ngữ của nó là một trong ba ngôn ngữ này.

Đối với một terminal hiển thị tiếng Trung, hãy dùng Maple Mono CN. Nó tự vẽ các ký tự Hán, mỗi ký tự rộng đúng hai ô, theo cùng phong cách với các chữ Latin và biểu tượng của nó. Omarchy được cài đặt bằng tiếng Trung Giản thể sẽ bắt đầu với nó, và việc chuyển ngôn ngữ sau này không làm thay đổi phông chữ.

Maple Mono CN luôn vẽ các ký tự Hán theo dạng của Trung Quốc đại lục. Vì vậy, ở bất cứ đâu nó là phông chữ monospace của bạn, văn bản Hán monospace đều trông theo cách của nó, và cả cài đặt dạng ở trên lẫn thẻ ngôn ngữ riêng của một trang đều không thay đổi điều đó. Những cài đặt đó chỉ tác động đến các phông chữ khác.
