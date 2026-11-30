# Phông chữ

Omarchy sử dụng JetBrainsMono Nerd Font làm cả phông chữ terminal và phông chữ hệ thống theo mặc định, ngoại trừ bản cài đặt bằng tiếng Trung Giản thể, vốn bắt đầu với Maple Mono CN (xem bên dưới).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Bạn có thể thay đổi điều này qua menu _Giao diện > Phông chữ_ trong menu Omarchy (`Super + Space`). Điều đó đặt phông chữ monospace ở khắp mọi nơi: terminal, thanh bar, và bất cứ thứ gì khác yêu cầu nó.

Bạn có thể cài đặt các phông chữ lập trình phổ biến khác qua _Cài đặt > Kiểu > Phông chữ_ trong menu Omarchy: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka, và Maple Mono CN đều chỉ cách một cú nhấp chuột, ở các phiên bản Nerd Font của chúng để các glyph trên thanh bar và trong terminal vẫn tiếp tục hoạt động. Cài đặt một phông trong số đó cũng chuyển toàn bộ hệ thống sang dùng nó, và bạn có thể chuyển lại bất cứ lúc nào trong _Giao diện > Phông chữ_.

## Tiếng Trung, tiếng Nhật, và tiếng Hàn

Tiếng Trung, tiếng Nhật, và tiếng Hàn dùng chung nhiều ký tự nhưng vẽ một số ký tự trong số đó khác nhau, vì vậy cùng một ký tự trông đúng với người đọc này nhưng lại lạ với người đọc khác. Chọn một trong các ngôn ngữ này trong _Thiết lập > Khu vực > Ngôn ngữ_, hoặc phương thức nhập liệu của nó, sẽ đặt các dạng chữ tương ứng. Để tự chọn chúng, hãy chạy `omarchy font cjk jp`, `kr`, `sc`, `tc` (Đài Loan), hoặc `hk` (Hồng Kông) trong một terminal; `omarchy font cjk default` quay lại lựa chọn của hệ thống, vốn là các dạng chữ tiếng Nhật. Văn bản mà một trang web hoặc tài liệu đánh dấu bằng ngôn ngữ riêng của nó, và toàn bộ desktop khi nó đang ở một trong các ngôn ngữ này, đều giữ các dạng chữ của ngôn ngữ đó.

Đối với một terminal hiển thị tiếng Trung, Maple Mono CN tự vẽ các ký tự Hán, mỗi ký tự rộng đúng hai ô, theo cùng phong cách với các chữ cái Latin và các biểu tượng của nó. Omarchy được cài đặt bằng tiếng Trung Giản thể bắt đầu với nó; việc chuyển đổi ngôn ngữ sau đó không làm thay đổi phông chữ. Vì nó tự vẽ chữ Hán, theo các dạng chữ của Trung Quốc đại lục, cài đặt dạng chữ ở trên, và ngôn ngữ mà một trang hoặc tài liệu gắn thẻ cho văn bản của nó, chỉ đến được các phông chữ dự phòng: ở bất cứ đâu Maple Mono là phông chữ monospace, chữ Hán trong văn bản monospace đều được vẽ theo cách của nó.
