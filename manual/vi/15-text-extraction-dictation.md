# Trích xuất văn bản & Đọc chính tả

Có hai cách để có văn bản mà không cần gõ: lấy nó ra từ bất cứ thứ gì trên màn hình, hoặc nói ra.

### Trích xuất văn bản

Nhấn `Super + Ctrl + Print Screen` để chọn một vùng trên màn hình nhằm trích xuất văn bản. Tesseract, một công cụ OCR (nhận dạng văn bản) mã nguồn mở, sẽ nhanh chóng chuyển vùng chọn đó thành văn bản và đặt vào clipboard. Sau đó bạn chỉ cần nhấn `Super + V` để dán. Tính năng này cũng nằm trong _Trigger > Capture_ trong menu Omarchy, cùng với các [công cụ chụp](14-screenshots-recording.md) còn lại.

Điều này rất hữu ích để lấy địa chỉ từ chân trang hình ảnh hoặc số điện thoại được nhúng trong tiêu đề trang web.

![Thông báo xác nhận văn bản từ vùng chọn đã được sao chép vào clipboard](images/text-extraction.webp)

### Đọc chính tả

Giữ `Right Alt` và nói, và văn bản được đọc sẽ xuất hiện trong vùng nhập đang được focus khi bạn thả ra. Hoặc nhấn `Alt + Space` để bắt đầu đọc và nhấn lại để dừng.

Có bốn backend đọc chính tả (các chương trình thực hiện việc chuyển giọng nói thành văn bản) được hỗ trợ, và cùng một phím tắt hoạt động với mọi backend. Chọn một backend qua _Setup > Defaults > Dictation_ trong menu Omarchy. Việc chọn một backend sẽ cài đặt nó nếu cần và đặt nó làm mặc định cho đọc chính tả.

| Backend | Cách hoạt động | Cài đặt |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Mặc định trên các bản cài đặt mới, sử dụng xử lý trên đám mây mà không cần tải model ngoại tuyến | Cửa sổ cài đặt riêng của nó, nơi bạn chọn xử lý trên đám mây hoặc cục bộ. Nó được giữ cập nhật bởi `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chạy hoàn toàn trên máy của bạn, không cần tài khoản hay dịch vụ nền. Bản tải về 420MB. Nó cũng loại bỏ các từ "um" và những đoạn mở đầu ngập ngừng, chỉ trong tiếng Anh | Không có gì cần thiết lập. Một biểu tượng microphone hiện trên thanh trên cùng trong khi nó đang nghe |
| [Voxtype](https://voxtype.io/) | Chạy trên máy của bạn. Tải một model tiếng Anh cơ bản chiếm 150MB | Thay đổi model bằng `voxtype setup model`, và các cài đặt khác trong `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Chạy trên máy của bạn. Tải model giọng nói của nó trong quá trình thiết lập và chạy dưới dạng dịch vụ người dùng `hex.service` | Mở cửa sổ của nó từ biểu tượng khay hệ thống trên thanh trên cùng hoặc bằng cách chạy `hex` để thay đổi model và các cài đặt khác |

Chạy `omarchy default dictation` để xem backend nào đang được chọn.

Một vài điều cần biết về các phím:

- `Right Alt` cũng bắt đầu đọc chính tả khi được dùng cùng với một phím bổ trợ khác, vì vậy hãy dùng `Left Alt` cho các phím tắt cần Alt.
- Trên các bố cục bàn phím mà `Right Alt` là AltGr, kể cả khi bố cục đó là một bố cục bạn chuyển sang, hãy giữ riêng phím đó một lúc để đọc chính tả. AltGr được nhấn cùng với một phím khác vẫn nhập ký tự của nó.
- Việc chọn Superwhisper sẽ vô hiệu hóa phím tắt giữ để ghi của chính nó và đặt phím tắt chuyển đổi của riêng nó thành `Ctrl + Alt + Space`, giữ nó tách biệt khỏi các phím ghi của Omarchy. Superwhisper yêu cầu ít nhất một phím tắt ghi của riêng nó, và phím tắt hủy của nó vẫn khả dụng. Không cần cấu hình Superwhisper trong `~/.config/hypr/`.
- Nếu bạn đã thiết lập đọc chính tả trước khi `Alt + Space` trở thành mặc định, bạn có thể vẫn còn `F9` cho push-to-talk hoặc `Super + Ctrl + X` để bật/tắt đọc chính tả. Panel agents cũng dùng `Super + Ctrl + X`. Để giải phóng các phím đó cho các ứng dụng và panel, hãy xóa mọi ràng buộc đọc chính tả cũ trong _Setup > Keyboard > Keybindings_.

Đối với phím tắt và script của riêng bạn, hãy dùng `omarchy dictation start`, `omarchy dictation stop` và `omarchy dictation toggle`. Backend được chọn sẽ xử lý việc ghi và chuyển giọng nói thành văn bản.

### Thêm một backend khác

Các backend bổ sung có thể tích hợp mà không cần thay đổi Omarchy:

- Cung cấp một file thực thi có tên `omarchy-dictation-<backend>` trên `PATH` chấp nhận `start`, `stop` và `toggle` và trả về ngay lập tức, với trạng thái khác không khi thất bại. `stop` phải thành công khi provider đang rảnh hoặc không khả dụng.
- Cung cấp `omarchy-install-dictation-<backend>` cho việc thiết lập; `omarchy default dictation <backend>` sẽ khởi chạy nó. Nó cấu hình provider và gọi `omarchy-dictation-use <backend>` sau khi thiết lập thành công, việc này dừng backend trước đó và lưu lại lựa chọn.
- Tên backend dùng chữ thường, chữ số và dấu gạch nối.
- Thêm một mục menu Defaults thông qua một extension menu Omarchy để gọi trình chọn đó.
- Tích hợp desktop tùy chọn có thể nằm trong `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
