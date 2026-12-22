# Trích xuất văn bản & Nhập liệu bằng giọng nói

Hai cách để có văn bản mà không cần gõ: lấy ra từ bất cứ thứ gì trên màn hình, hoặc nói ra.

### Trích xuất văn bản

Nhấn `Super + Ctrl + Print Screen` để chọn một vùng trên màn hình để trích xuất văn bản. Tesseract, một công cụ OCR (nhận dạng văn bản) mã nguồn mở, sẽ nhanh chóng chuyển vùng đã chọn đó thành văn bản và đặt vào clipboard. Sau đó bạn chỉ cần nhấn `Super + V` để dán. Tính năng này cũng nằm trong _Trigger > Capture_ của menu Omarchy, cùng với các [công cụ chụp màn hình](14-screenshots-recording.md) còn lại.

Điều này rất hữu ích để lấy địa chỉ từ chân trang hình ảnh hoặc số điện thoại nằm trong tiêu đề trang web.

![Thông báo xác nhận rằng văn bản từ vùng đã chọn đã được sao chép vào clipboard](images/text-extraction.webp)

### Nhập liệu bằng giọng nói

Giữ `Right Alt` và nói, văn bản được đọc sẽ xuất hiện trong vùng nhập đang được tập trung khi bạn thả phím ra. Hoặc nhấn `Alt + Space` để bắt đầu đọc và nhấn lại để dừng.

Ba backend nhập liệu bằng giọng nói (các chương trình thực hiện việc chuyển giọng nói thành văn bản) được hỗ trợ, và các phím tắt giống nhau hoạt động với mọi backend. Chọn một backend thông qua _Setup > Defaults > Dictation_ trong menu Omarchy. Việc chọn một backend sẽ cài đặt nó nếu cần và đặt nó làm mặc định cho nhập liệu bằng giọng nói.

| Backend | Cách hoạt động | Cài đặt |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Mặc định trên các bản cài đặt mới, sử dụng xử lý trên đám mây mà không cần tải mô hình ngoại tuyến | Cửa sổ cài đặt riêng của nó, nơi bạn chọn xử lý trên đám mây hoặc cục bộ. Nó được `omarchy update` giữ cho luôn cập nhật |
| [Voxtype](https://voxtype.io/) | Chạy trên máy của bạn. Tải một mô hình tiếng Anh cơ bản chiếm 150MB | Đổi mô hình bằng `voxtype setup model`, và các cài đặt khác trong `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Chạy trên máy của bạn. Tải mô hình giọng nói của nó trong quá trình thiết lập và chạy dưới dạng dịch vụ người dùng `hex.service` | Mở cửa sổ của nó từ biểu tượng trên khay hệ thống ở thanh trên cùng hoặc bằng cách chạy `hex` để thay đổi mô hình và các cài đặt khác |

Chạy `omarchy default dictation` để xem backend nào đang được chọn.

Một vài điều cần biết về các phím:

- `Right Alt` cũng bắt đầu nhập liệu bằng giọng nói khi được dùng cùng với một phím bổ trợ khác, vì vậy hãy dùng `Left Alt` cho các phím tắt cần Alt.
- Trên các bố cục bàn phím mà `Right Alt` là AltGr, kể cả khi bố cục đó là bố cục bạn chuyển sang, hãy giữ riêng phím này một lúc để đọc. AltGr được nhấn cùng với một phím khác vẫn nhập ký tự của nó.
- Việc chọn Superwhisper sẽ vô hiệu hóa phím tắt giữ riêng của nó và đặt phím tắt chuyển đổi của nó thành `Ctrl + Alt + Space`, giữ nó tách biệt với các phím ghi âm của Omarchy. Superwhisper yêu cầu ít nhất một phím tắt ghi âm riêng, và phím tắt hủy của nó vẫn luôn khả dụng. Không cần cấu hình Superwhisper nào trong `~/.config/hypr/`.
- Nếu bạn thiết lập nhập liệu bằng giọng nói trước khi `Alt + Space` trở thành mặc định, bạn có thể vẫn còn `F9` cho push-to-talk hoặc `Super + Ctrl + X` để bật/tắt nhập liệu bằng giọng nói. Bảng agents cũng sử dụng `Super + Ctrl + X`. Để giải phóng các phím đó cho các ứng dụng và bảng, hãy loại bỏ mọi ràng buộc phím nhập liệu bằng giọng nói cũ trong _Setup > Keyboard > Keybindings_.

Đối với các phím tắt và script của riêng bạn, hãy dùng `omarchy dictation start`, `omarchy dictation stop`, và `omarchy dictation toggle`. Backend đã chọn sẽ xử lý việc ghi âm và chuyển thành văn bản.

### Thêm một backend khác

Các backend bổ sung có thể tích hợp mà không cần thay đổi Omarchy:

- Cung cấp một file thực thi có tên `omarchy-dictation-<backend>` trên `PATH` chấp nhận `start`, `stop`, và `toggle` và trả về ngay lập tức, với trạng thái khác không khi thất bại. `stop` phải thành công khi nhà cung cấp đang rảnh hoặc không khả dụng.
- Cung cấp `omarchy-install-dictation-<backend>` để thiết lập; `omarchy default dictation <backend>` sẽ khởi chạy nó. Nó cấu hình nhà cung cấp và gọi `omarchy-dictation-use <backend>` sau khi thiết lập thành công, việc này sẽ dừng backend trước đó và lưu lựa chọn.
- Tên backend sử dụng chữ thường, chữ số, và dấu gạch ngang.
- Thêm một mục menu Defaults thông qua một tiện ích mở rộng menu Omarchy để gọi bộ chọn đó.
- Tích hợp desktop tùy chọn có thể nằm trong `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
