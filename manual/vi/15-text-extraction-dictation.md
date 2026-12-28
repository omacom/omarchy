# Trích xuất văn bản & Đọc chính tả

Hai cách để có văn bản mà không cần gõ: kéo nó ra khỏi bất cứ thứ gì trên màn hình, hoặc nói ra.

### Trích xuất văn bản

Nhấn `Super + Ctrl + Print Screen` để chọn một vùng trên màn hình để trích xuất văn bản. Tesseract, một engine OCR (nhận dạng văn bản) mã nguồn mở, sau đó sẽ nhanh chóng chuyển vùng chọn đó thành văn bản và đặt nó vào clipboard. Sau đó bạn chỉ cần nhấn `Super + V` để dán. Nó cũng nằm trong _Trigger > Capture_ trong menu Omarchy, cùng với phần còn lại của [công cụ chụp](14-screenshots-recording.md).

Điều này rất hữu ích để lấy địa chỉ từ chân trang hình ảnh hoặc số điện thoại được nhúng trong tiêu đề trang web.

![Thông báo xác nhận rằng văn bản từ vùng chọn đã được sao chép vào clipboard](images/text-extraction.webp)

### Đọc chính tả

Giữ `Right Alt` và nói, và văn bản đã đọc sẽ xuất hiện trong vùng nhập đang được focus khi bạn thả ra. Hoặc nhấn `Alt + Space` để bắt đầu đọc và nhấn lại để dừng.

Bốn backend đọc chính tả (các chương trình thực hiện việc chuyển giọng nói thành văn bản) được hỗ trợ, và cùng một phím tắt hoạt động với mọi backend. Chọn một backend thông qua _Setup > Defaults > Dictation_ trong menu Omarchy. Việc chọn một backend sẽ cài đặt nó nếu cần và biến nó thành mặc định cho đọc chính tả.

| Backend | Cách hoạt động | Cài đặt |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Mặc định trên các bản cài đặt mới bằng mọi ngôn ngữ khác, sử dụng xử lý đám mây mà không cần tải mô hình ngoại tuyến | Cửa sổ cài đặt riêng của nó, nơi bạn chọn xử lý đám mây hoặc cục bộ. Nó được giữ cập nhật bởi `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Mặc định trên các bản cài đặt mới bằng tiếng Ả Rập, tiếng Trung, tiếng Hà Lan, tiếng Anh, tiếng Pháp, tiếng Đức, tiếng Hy Lạp, tiếng Ý, tiếng Nhật, tiếng Hàn, tiếng Ba Lan, tiếng Bồ Đào Nha, tiếng Tây Ban Nha và tiếng Việt, và nó tự nghe ra bạn đang nói ngôn ngữ nào trong số đó. Chạy hoàn toàn trên máy của bạn, không cần tài khoản hay dịch vụ nền. Một bản tải về 430MB, cộng thêm khoảng 440MB trên Intel Panther Lake, nơi nó chạy trên NPU. Cũng loại bỏ các từ "ừm" và những lần bắt đầu sai | Không có gì phải thiết lập. Trong khi nó lắng nghe, nhạc và video tạm dừng, một biểu tượng microphone hiện trong thanh trên cùng và một vầng sáng chạy theo giọng nói của bạn dọc theo đáy cửa sổ |
| [Voxtype](https://voxtype.io/) | Chạy trên máy của bạn. Tải một mô hình tiếng Anh cơ sở chiếm 150MB | Đổi mô hình bằng `voxtype setup model`, và các cài đặt khác trong `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Chạy trên máy của bạn. Tải mô hình giọng nói của nó trong quá trình thiết lập và chạy dưới dạng dịch vụ người dùng `hex.service` | Mở cửa sổ của nó từ biểu tượng khay trong thanh trên cùng hoặc bằng cách chạy `hex` để đổi mô hình và các cài đặt khác |

Chạy `omarchy default dictation` để xem backend nào đang được chọn.

Một vài điều cần biết về các phím:

- `Right Alt` cũng bắt đầu đọc chính tả khi được dùng cùng với một phím bổ trợ khác, vì vậy hãy dùng `Left Alt` cho các phím tắt cần Alt.
- Trên các bố cục bàn phím mà `Right Alt` là AltGr, kể cả khi bố cục như vậy là bố cục bạn chuyển sang, hãy giữ riêng nó một lúc để đọc chính tả. AltGr được nhấn cùng với một phím khác vẫn gõ ra ký tự của nó.
- Việc chọn Superwhisper sẽ tắt phím tắt giữ riêng của nó và đặt phím chuyển đổi riêng của nó thành `Ctrl + Alt + Space`, giữ nó tách biệt khỏi các phím ghi của Omarchy. Superwhisper yêu cầu ít nhất một phím tắt ghi riêng, và phím tắt hủy của nó vẫn khả dụng. Không cần cấu hình Superwhisper trong `~/.config/hypr/`.
- Nếu bạn đã thiết lập đọc chính tả trước khi `Alt + Space` trở thành mặc định, bạn có thể vẫn còn `F9` cho push-to-talk hoặc `Super + Ctrl + X` để bật/tắt đọc chính tả. Bảng agents cũng dùng `Super + Ctrl + X`. Để giải phóng các phím đó cho ứng dụng và bảng đó, hãy xóa mọi ràng buộc đọc chính tả cũ trong _Setup > Keyboard > Keybindings_.

Đối với phím tắt và script riêng của bạn, hãy dùng `omarchy dictation start`, `omarchy dictation stop`, và `omarchy dictation toggle`. Backend đã chọn sẽ xử lý việc ghi và chuyển giọng nói thành văn bản.

### Thêm một backend khác

Các backend bổ sung có thể tích hợp mà không cần thay đổi Omarchy:

- Cung cấp một file thực thi có tên `omarchy-dictation-<backend>` trên `PATH` chấp nhận `start`, `stop`, và `toggle` và trả về nhanh chóng, với mã trạng thái khác không khi thất bại. `stop` phải thành công khi nhà cung cấp đang nhàn rỗi hoặc không khả dụng.
- Cung cấp `omarchy-install-dictation-<backend>` để thiết lập; `omarchy default dictation <backend>` sẽ khởi chạy nó. Nó cấu hình nhà cung cấp và gọi `omarchy-dictation-use <backend>` sau khi thiết lập thành công, việc này dừng backend trước đó và lưu lựa chọn.
- Tên backend dùng chữ thường, chữ số, và dấu gạch ngang.
- Thêm một mục menu Defaults thông qua một phần mở rộng menu Omarchy để gọi bộ chọn đó.
- Tích hợp desktop tùy chọn có thể nằm trong `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
