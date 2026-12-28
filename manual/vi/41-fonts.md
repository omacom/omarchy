# Phông chữ

Omarchy dùng một phông chữ monospace cho mọi thứ: terminal, thanh trên cùng, và bất cứ thứ gì khác cần đến một phông như vậy. Mặc định đó là JetBrainsMono Nerd Font, trừ trường hợp cài đặt bằng tiếng Trung giản thể, vốn bắt đầu với Maple Mono CN (xem bên dưới).

![Neovim hiển thị mã Ruby bằng JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Thay đổi nó tại _Appearance > Font_ trong menu Omarchy (`Super + Space`).

Cài các phông chữ lập trình phổ biến khác qua _Appearance > Font > Install_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, và Maple Mono CN đều chỉ cách một cú nhấp chuột. Chúng đều là các phiên bản Nerd Font, vốn bổ sung các glyph biểu tượng mà thanh trên cùng và terminal dựa vào. Cài một phông trong số đó cũng sẽ chuyển toàn bộ hệ thống sang dùng nó, và bạn có thể chuyển lại bất cứ lúc nào tại _Appearance > Font_.

## Tiếng Trung, tiếng Nhật và tiếng Hàn

Tiếng Trung, tiếng Nhật và tiếng Hàn dùng chung nhiều ký tự nhưng vẽ một số ký tự trong đó theo cách khác nhau, vì vậy cùng một ký tự có thể trông đúng với người đọc này nhưng lại lạ lẫm với người đọc khác. Chọn một trong các ngôn ngữ này tại _Setup > Region > Language_, hoặc phương thức nhập liệu của nó, sẽ đặt các dạng chữ phù hợp cho bạn.

Để tự chọn chúng, hãy chạy `omarchy font cjk` trong terminal với một trong các đối số sau:

| Đối số | Dạng chữ |
| --- | --- |
| `jp` | Tiếng Nhật |
| `kr` | Tiếng Hàn |
| `sc` | Tiếng Trung giản thể |
| `tc` | Tiếng Trung phồn thể (Đài Loan) |
| `hk` | Tiếng Trung phồn thể (Hồng Kông) |
| `default` | Lựa chọn của hệ thống, vốn là dạng chữ tiếng Nhật |

Có hai thứ vẫn giữ dạng chữ riêng của chúng dù bạn đặt thế nào: văn bản mà một trang web hoặc tài liệu đánh dấu bằng ngôn ngữ riêng của nó, và toàn bộ desktop khi ngôn ngữ của nó là một trong ba ngôn ngữ này.

Đối với terminal hiển thị tiếng Trung, hãy dùng Maple Mono CN. Nó tự vẽ các chữ Hán, mỗi chữ rộng đúng hai ô, theo cùng phong cách với các chữ cái Latin và biểu tượng của nó. Omarchy được cài đặt bằng tiếng Trung giản thể sẽ bắt đầu với phông này, và việc chuyển ngôn ngữ sau đó không làm thay đổi phông chữ.

Maple Mono CN luôn vẽ chữ Hán theo dạng chữ của Trung Quốc đại lục. Vì vậy, ở bất cứ đâu nó là phông chữ monospace của bạn, văn bản chữ Hán dạng monospace sẽ trông theo cách của nó, và cả cài đặt dạng chữ ở trên lẫn thẻ ngôn ngữ riêng của một trang đều không thay đổi được điều đó. Những cài đặt đó chỉ tác động đến các phông chữ khác.
