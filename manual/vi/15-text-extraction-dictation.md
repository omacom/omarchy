# Trích xuất văn bản & Đọc chính tả

Hai cách để có văn bản mà không cần gõ: lấy nó ra từ bất cứ thứ gì trên màn hình, hoặc nói ra.

### Trích xuất văn bản

Nhấn `Super + Ctrl + Print Screen` để chọn một vùng trên màn hình để trích xuất văn bản. Tesseract, một công cụ OCR (nhận dạng văn bản) mã nguồn mở, sẽ nhanh chóng chuyển vùng chọn đó thành văn bản và đặt nó vào clipboard. Sau đó bạn chỉ cần nhấn `Super + V` để dán. Nó cũng nằm dưới _Trigger > Capture_ trong menu Omarchy, cùng với phần còn lại của [các công cụ chụp](14-screenshots-recording.md).

Điều này rất hữu ích để lấy địa chỉ từ chân trang hình ảnh hoặc số điện thoại nhúng trong tiêu đề trang web.

![Thông báo xác nhận văn bản từ vùng chọn đã được sao chép vào clipboard](images/text-extraction.webp)

### Đọc chính tả

Giữ `Right Alt` và nói, và văn bản được đọc sẽ xuất hiện trong vùng nhập đang được focus. Hoặc nhấn `Alt + Space` để bắt đầu đọc và nhấn lại để dừng.

Bốn backend đọc chính tả (các chương trình thực hiện việc chuyển thành văn bản) được hỗ trợ, và cùng một phím tắt hoạt động với mọi backend. Chọn một backend qua _Setup > Dictation > Engine_ trong menu Omarchy. Việc chọn một backend sẽ cài đặt nó nếu cần và biến nó thành mặc định cho đọc chính tả.

| Backend | Cách hoạt động | Cài đặt |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Mặc định trên các bản cài mới ở mọi ngôn ngữ khác, sử dụng xử lý trên đám mây mà không cần tải mô hình ngoại tuyến | Cửa sổ cài đặt riêng của nó, nơi bạn chọn xử lý trên đám mây hoặc cục bộ. Nó được giữ cập nhật bởi `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Mặc định trên các bản cài mới ở tiếng Ả Rập, tiếng Trung, tiếng Hà Lan, tiếng Anh, tiếng Pháp, tiếng Đức, tiếng Hy Lạp, tiếng Ý, tiếng Nhật, tiếng Hàn, tiếng Ba Lan, tiếng Bồ Đào Nha, tiếng Tây Ban Nha và tiếng Việt, và nó tự nghe ra bạn đang nói ngôn ngữ nào trong số đó. Chạy hoàn toàn trên máy của bạn, không cần tài khoản hay dịch vụ nền. Một bản tải xuống 430MB, cộng thêm khoảng 440MB trên Intel Panther Lake, nơi nó chạy trên NPU. Cũng loại bỏ các tiếng "um" và những lần mở đầu ngập ngừng | Không có gì phải thiết lập. Nó gõ tất cả cùng lúc khi bạn dừng, hoặc ngay khi bạn nói với _Setup > Dictation > Live_. Các tên trong cửa sổ bạn đang đọc vào sẽ ra đúng, vì nó đọc cửa sổ trong khi bạn nói, mà không lưu trữ hay gửi bất cứ thứ gì. Liệt kê các tên và thuật ngữ khác mà nó nghe sai dưới _Setup > Dictation > Words_, mỗi mục một dòng. Trong khi nó lắng nghe, nhạc và video tạm dừng, một biểu tượng microphone hiện trên thanh trên cùng và một quầng sáng chạy theo giọng của bạn dọc theo đáy cửa sổ |
| [Voxtype](https://voxtype.io/) | Chạy trên máy của bạn. Tải một mô hình tiếng Anh cơ bản chiếm 150MB | Thay đổi mô hình bằng `voxtype setup model`, và các cài đặt khác trong `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Chạy trên máy của bạn. Tải mô hình giọng nói của nó trong quá trình thiết lập và chạy dưới dạng dịch vụ người dùng `hex.service` | Mở cửa sổ của nó từ biểu tượng khay trên thanh trên cùng hoặc bằng cách chạy `hex` để thay đổi mô hình và các cài đặt khác |

Chạy `omarchy default dictation` để xem backend nào đang được chọn.

Một vài điều cần biết về các phím:

- `Right Alt` cũng bắt đầu đọc chính tả khi được dùng cùng với một phím bổ trợ khác, vì vậy hãy dùng `Left Alt` cho các phím tắt cần Alt.
- Trên các bố cục bàn phím mà `Right Alt` là AltGr, kể cả khi bố cục như vậy là một bố cục bạn chuyển sang, hãy giữ riêng nó một lúc để đọc chính tả. AltGr được nhấn cùng với một phím khác vẫn gõ ra ký tự của nó.
- Việc chọn Superwhisper sẽ tắt phím tắt giữ riêng của nó và đặt phím chuyển đổi riêng của nó thành `Ctrl + Alt + Space`, giữ nó tách biệt khỏi các phím ghi của Omarchy. Superwhisper yêu cầu ít nhất một phím tắt ghi riêng, và phím tắt hủy của nó vẫn khả dụng. Không cần cấu hình Superwhisper trong `~/.config/hypr/`.
- Nếu bạn đã thiết lập đọc chính tả trước khi `Alt + Space` trở thành mặc định, bạn có thể vẫn còn `F9` cho push-to-talk hoặc `Super + Ctrl + X` để bật/tắt đọc chính tả. Bảng agents cũng dùng `Super + Ctrl + X`. Để giải phóng các phím đó cho các ứng dụng và bảng này, hãy xóa mọi ràng buộc đọc chính tả cũ dưới _Setup > Keyboard > Keybindings_.

Đối với các phím tắt và script của riêng bạn, hãy dùng `omarchy dictation start`, `omarchy dictation stop`, và `omarchy dictation toggle`. Backend đã chọn sẽ xử lý việc ghi và chuyển thành văn bản.

### Thêm một backend khác

Các backend bổ sung có thể tích hợp mà không cần thay đổi Omarchy:

- Cung cấp một file thực thi có tên `omarchy-dictation-<backend>` trên `PATH` chấp nhận `start`, `stop`, và `toggle` và trả về ngay lập tức, với trạng thái khác không khi thất bại. `stop` phải thành công khi nhà cung cấp đang rảnh hoặc không khả dụng.
- Cung cấp `omarchy-install-dictation-<backend>` để thiết lập; `omarchy default dictation <backend>` sẽ khởi chạy nó. Nó cấu hình nhà cung cấp và gọi `omarchy-dictation-use <backend>` sau khi thiết lập thành công, việc này dừng backend trước đó và lưu lựa chọn.
- Tên backend dùng chữ thường, chữ số, và dấu gạch nối.
- Thêm một mục menu dưới `setup.dictation.engine` thông qua một phần mở rộng menu của Omarchy để gọi bộ chọn đó.
- Tích hợp desktop tùy chọn có thể nằm trong `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
