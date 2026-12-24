# Phông chữ

Omarchy sử dụng một phông chữ monospace cho mọi thứ: terminal, thanh trên cùng, và bất cứ thứ gì khác cần đến một phông như vậy. Mặc định đó là JetBrainsMono Nerd Font, ngoại trừ trên bản cài đặt bằng Tiếng Trung Giản thể, vốn bắt đầu với Maple Mono CN (xem bên dưới).

![Neovim hiển thị mã Ruby trong JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Thay đổi nó tại _Giao diện > Phông chữ_ trong menu Omarchy (`Super + Space`).

Cài đặt các phông lập trình phổ biến khác qua _Cài đặt > Phong cách > Phông chữ_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, và Maple Mono CN đều chỉ cách một cú nhấp chuột. Chúng có trong các phiên bản Nerd Font của mình, vốn bổ sung các glyph biểu tượng mà thanh trên cùng và terminal dựa vào. Cài đặt một phông trong số đó cũng chuyển toàn bộ hệ thống sang dùng nó, và bạn có thể chuyển lại bất cứ lúc nào tại _Giao diện > Phông chữ_.

## Tiếng Trung, Tiếng Nhật, và Tiếng Hàn

Tiếng Trung, Tiếng Nhật, và Tiếng Hàn dùng chung nhiều chữ nhưng vẽ một số chữ trong số đó khác nhau, nên cùng một chữ trông đúng với người đọc này và xa lạ với người đọc khác. Việc chọn một trong các ngôn ngữ này tại _Thiết lập > Khu vực > Ngôn ngữ_, hoặc phương thức nhập liệu của nó, sẽ đặt các dạng chữ phù hợp cho bạn.

Để tự chọn chúng, hãy chạy `omarchy font cjk` trong một terminal với một trong các đối số sau:

| Đối số | Dạng chữ |
| --- | --- |
| `jp` | Tiếng Nhật |
| `kr` | Tiếng Hàn |
| `sc` | Tiếng Trung Giản thể |
| `tc` | Tiếng Trung Phồn thể (Đài Loan) |
| `hk` | Tiếng Trung Phồn thể (Hồng Kông) |
| `default` | Lựa chọn của hệ thống, tức là dạng chữ Tiếng Nhật |

Hai thứ vẫn giữ nguyên dạng chữ của riêng chúng bất kể bạn đặt gì: văn bản mà một trang web hoặc tài liệu đánh dấu bằng ngôn ngữ riêng của nó, và toàn bộ desktop khi ngôn ngữ của nó là một trong ba ngôn ngữ này.

Đối với một terminal hiển thị Tiếng Trung, hãy sử dụng Maple Mono CN. Nó tự vẽ các chữ Hán, mỗi chữ rộng đúng hai ô, theo cùng phong cách với các chữ Latinh và biểu tượng của nó. Omarchy được cài đặt bằng Tiếng Trung Giản thể sẽ bắt đầu với phông này, và việc chuyển đổi ngôn ngữ sau đó không làm thay đổi phông chữ.

Maple Mono CN luôn vẽ chữ Hán theo dạng chữ của Trung Quốc đại lục. Vì vậy, ở bất cứ đâu nó là phông monospace của bạn, văn bản chữ Hán monospace đều trông theo cách của nó, và cả cài đặt dạng chữ ở trên lẫn thẻ ngôn ngữ riêng của một trang đều không thay đổi điều đó. Những thứ đó chỉ tác động đến các phông chữ khác.
