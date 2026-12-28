# Trích xuất văn bản & Đọc chính tả

Hai cách để có văn bản mà không cần gõ: kéo nó ra khỏi bất cứ thứ gì trên màn hình, hoặc nói ra.

### Trích xuất văn bản

Nhấn `Super + Ctrl + Print Screen` để chọn một vùng trên màn hình cho việc trích xuất văn bản. Tesseract, một công cụ OCR (nhận dạng văn bản) mã nguồn mở, sẽ nhanh chóng chuyển vùng chọn đó thành văn bản và đặt nó vào clipboard. Sau đó bạn chỉ cần nhấn `Super + V` để dán. Nó cũng nằm trong _Trigger > Capture_ trong menu Omarchy, cùng với các [công cụ chụp](14-screenshots-recording.md) còn lại.

Điều này rất hữu ích để lấy địa chỉ từ chân trang của hình ảnh hoặc số điện thoại được nhúng trong các tiêu đề trang web.

![Một thông báo xác nhận rằng văn bản từ vùng chọn đã được sao chép vào clipboard](images/text-extraction.webp)

### Đọc chính tả

Giữ `Right Alt` và nói, và văn bản được đọc sẽ xuất hiện trong vùng nhập đang được tập trung khi bạn thả ra. Hoặc nhấn `Alt + Space` để bắt đầu đọc chính tả và nhấn lại để dừng.

Bốn backend đọc chính tả (các chương trình thực hiện việc chuyển giọng nói thành văn bản) được hỗ trợ, và cùng một phím tắt hoạt động với mọi backend. Hãy chọn một backend thông qua _Setup > Defaults > Dictation_ trong menu Omarchy. Việc chọn một backend sẽ cài đặt nó nếu cần và đặt nó làm mặc định cho đọc chính tả.

| Backend | Cách hoạt động | Cài đặt |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Mặc định trên các bản cài mới, dùng xử lý đám mây mà không cần tải mô hình ngoại tuyến | Cửa sổ cài đặt riêng của nó, nơi bạn chọn xử lý đám mây hoặc cục bộ. Nó được giữ cập nhật bởi `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Chạy hoàn toàn trên máy của bạn, không cần tài khoản hay dịch vụ nền. Một bản tải xuống 420MB. Cũng loại bỏ các tiếng "um" và những lần bắt đầu hụt, chỉ dành cho tiếng Anh | Không cần cài đặt gì. Trong khi nó đang nghe, một biểu tượng microphone xuất hiện trên thanh trên cùng và một vệt sáng đi theo giọng nói của bạn dọc theo đáy cửa sổ |
| [Voxtype](https://voxtype.io/) | Chạy trên máy của bạn. Tải một mô hình tiếng Anh cơ bản chiếm 150MB | Đổi mô hình bằng `voxtype setup model`, và các cài đặt khác trong `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Chạy trên máy của bạn. Tải mô hình giọng nói của nó trong lúc cài đặt và chạy dưới dạng dịch vụ người dùng `hex.service` | Mở cửa sổ của nó từ biểu tượng khay hệ thống trên thanh trên cùng hoặc bằng cách chạy `hex` để đổi mô hình và các cài đặt khác |

Chạy `omarchy default dictation` để xem backend nào đang được chọn.

Một vài điều cần biết về các phím:

- `Right Alt` cũng bắt đầu đọc chính tả khi được dùng cùng với một phím bổ trợ khác, vì vậy hãy dùng `Left Alt` cho các phím tắt cần Alt.
- Trên các bố cục bàn phím mà `Right Alt` là AltGr, kể cả khi bố cục đó là một bố cục bạn chuyển sang, hãy giữ riêng nó trong giây lát để đọc chính tả. AltGr được nhấn cùng với một phím khác vẫn nhập ký tự của nó.
- Việc chọn Superwhisper sẽ tắt phím tắt giữ riêng của nó và đặt phím chuyển đổi riêng của nó thành `Ctrl + Alt + Space`, giữ nó tách biệt khỏi các phím ghi âm của Omarchy. Superwhisper yêu cầu ít nhất một phím tắt ghi âm của riêng nó, và phím tắt hủy của nó vẫn luôn khả dụng. Không cần cấu hình Superwhisper nào trong `~/.config/hypr/`.
- Nếu bạn đã cài đặt đọc chính tả trước khi `Alt + Space` trở thành mặc định, bạn có thể vẫn còn `F9` cho push-to-talk hoặc `Super + Ctrl + X` để bật/tắt đọc chính tả. Bảng agents cũng dùng `Super + Ctrl + X`. Để giải phóng các phím đó cho các ứng dụng và bảng điều khiển, hãy xóa mọi ràng buộc đọc chính tả cũ trong _Setup > Keyboard > Keybindings_.

Đối với các phím tắt và script của riêng bạn, hãy dùng `omarchy dictation start`, `omarchy dictation stop` và `omarchy dictation toggle`. Backend đã chọn sẽ xử lý việc ghi âm và chuyển thành văn bản.

### Thêm một backend khác

Các backend bổ sung có thể tích hợp mà không cần thay đổi Omarchy:

- Cung cấp một tệp thực thi có tên `omarchy-dictation-<backend>` trên `PATH` chấp nhận `start`, `stop` và `toggle` và trả về ngay lập tức, với trạng thái khác không khi thất bại. `stop` phải thành công khi provider đang rảnh hoặc không khả dụng.
- Cung cấp `omarchy-install-dictation-<backend>` để cài đặt; `omarchy default dictation <backend>` sẽ khởi chạy nó. Nó cấu hình provider và gọi `omarchy-dictation-use <backend>` sau khi cài đặt thành công, việc này sẽ dừng backend trước đó và lưu lựa chọn.
- Tên backend dùng chữ cái thường, chữ số và dấu gạch nối.
- Thêm một mục menu Defaults thông qua một phần mở rộng menu Omarchy để gọi trình chọn đó.
- Tích hợp desktop tùy chọn có thể nằm trong `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
