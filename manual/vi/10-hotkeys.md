# Phím tắt

Đây là tài liệu tham khảo cho mọi phím tắt mà Omarchy thiết lập. Bạn không cần phải học thuộc lòng: `Super + K` hiển thị tất cả các phím tắt chính trên màn hình (`Super + Alt + K` cho các phím tắt Tmux và `Super + Ctrl + K` cho các phím tắt Herdr). Nếu bạn mới bắt đầu, hãy đọc [cửa sổ & không gian làm việc](08-navigation.md) trước.

Super là phím Windows trên bàn phím PC và Command trên bàn phím Mac.

## Cách bố trí phím tắt

Mỗi phím tắt nằm trên một mặt phẳng, được xác định bởi các phím bổ trợ của nó, và mỗi mặt phẳng có một nhiệm vụ. Đó là điều giúp các phím tắt không bị lẫn vào nhau, và có nghĩa là bạn thường có thể đoán được một thứ nằm ở đâu.

| Mặt phẳng | Những gì nằm ở đó | Ví dụ |
| --- | --- | --- |
| `Super + key` | Hệ thống: cửa sổ, không gian làm việc, bố cục và các menu cốt lõi | `Super + Space` menu Omarchy, `Super + W` đóng cửa sổ, `Super + F` toàn màn hình |
| `Super + Shift + key` | Ứng dụng | `Super + Shift + B` trình duyệt, `Super + Shift + E` email, `Super + Shift + N` trình soạn thảo |
| `Super + Ctrl + key` | Các bảng và menu hệ thống | `Super + Ctrl + A` âm thanh, `Super + Ctrl + N` mạng, `Super + Ctrl + C` menu chụp |
| `Super + Ctrl + Alt + key` | Hành động nhanh và thông báo | `Super + Ctrl + Alt + T` hiển thị thời gian, `Super + Ctrl + Alt + B` pin, `Super + Ctrl + Alt + C` ảnh chụp màn hình |

Thêm `Alt` vào một phím tắt sẽ cho bạn một biến thể của cùng một thứ, không bao giờ là một thứ không liên quan:

- `Super + Shift + B` mở trình duyệt; `Super + Shift + Alt + B` mở một cửa sổ riêng tư
- `Super + Shift + E` mở email; `Super + Shift + Alt + E` bắt đầu một email mới
- `Super + F` vào toàn màn hình; `Super + Alt + F` vào toàn chiều rộng
- `Super + Ctrl + C` mở menu chụp; `Super + Ctrl + Alt + C` bỏ qua menu và chụp ảnh màn hình

Khi thêm một phím tắt:

1. Chọn mặt phẳng dựa trên việc nó làm, rồi chọn phím.
2. Đừng di chuyển một phím tắt hiện có để lấy chỗ. Hãy tìm một phím trống trên mặt phẳng phù hợp.
3. Chỉ dùng `Alt` cho một biến thể của phím tắt không có nó.

Một vài phím tắt phá vỡ các quy tắc này vì chúng tiện lợi. `Shift` với một phím mũi tên hoặc `Tab` sẽ di chuyển hoặc đảo ngược thay vì mở một ứng dụng, và `Print`, các phím media, `Alt + Tab` và `Ctrl + Alt + Del` hoạt động theo cách chúng hoạt động ở mọi nơi khác. Chúng là ngoại lệ, không phải khuôn mẫu để sao chép.

Nếu một mặc định không phù hợp với bạn (chẳng hạn bạn muốn `Super + Shift + S` cho ảnh chụp màn hình như trên Windows), hãy gán lại nó trong _Setup > Keyboard > Keybindings_ trong menu Omarchy.

## Điều hướng

Xem [cửa sổ & không gian làm việc](08-navigation.md) để xem hướng dẫn chi tiết về những phím này.

### Menu và trợ giúp

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Space` | Menu Omarchy (ứng dụng và mọi thứ khác) |
| `Super + Alt + Space` | Lưới ứng dụng |
| `Super + D` | Bắt đầu hoặc dừng nói chuyện với Omavoice (nói "stop" để kết thúc) |
| `Super + Escape` | Menu hệ thống (tạm dừng, khởi động lại, v.v.) |
| `Super + Ctrl + L` | Khóa máy tính |
| `Super + K` | Hiển thị tất cả phím tắt |
| `Super + Alt + K` | Hiển thị phím tắt tmux |
| `Super + Ctrl + K` | Hiển thị phím tắt herdr |
| `Super + I` | Chuyển ngôn ngữ nhập (khi có nhiều hơn một bố cục hoặc phương thức nhập) |
| `Super + Shift + I` | Chuyển ngôn ngữ nhập trở lại |

### Cửa sổ và tiêu điểm

| Phím tắt | Chức năng |
| --- | --- |
| `Super + W` or `Super + Q` | Đóng cửa sổ |
| `Ctrl + Alt + Del` | Đóng tất cả cửa sổ |
| `Super + M` | Thu nhỏ cửa sổ xuống dock |
| `Super + T` | Chuyển đổi cửa sổ giữa dạng xếp lát/nổi |
| `Super + J` | Chuyển đổi vị trí cửa sổ (ngang/dọc) |
| `Super + O` | Bật/tắt đưa cửa sổ bật ra thành sticky'n'floating |
| `Super + F` | Vào toàn màn hình |
| `Super + Alt + F` | Vào toàn chiều rộng |
| `Super + Ctrl + F` | Vào toàn màn hình bên trong cửa sổ |
| `Super + Arrow` | Di chuyển tiêu điểm đến cửa sổ theo hướng mũi tên, chuyển sang màn hình ở phía đó khi ở mép màn hình |
| `Super + Shift + Arrow` | Hoán đổi cửa sổ với một cửa sổ khác theo hướng mũi tên, bao gồm cả một cửa sổ trên màn hình ở phía đó |
| `Super + Left Mouse` | Kéo cửa sổ xung quanh |
| `Super + Right Mouse` | Thay đổi kích thước cửa sổ |
| `Alt + Tab` | Luân chuyển tiến qua các cửa sổ trên không gian làm việc đang hoạt động |
| `Alt + Shift + Tab` | Luân chuyển lùi qua các cửa sổ trên không gian làm việc đang hoạt động |

### Bố cục

| Phím tắt | Chức năng |
| --- | --- |
| `Super + L` | Luân chuyển qua các bố cục dwindle, floating và scrolling |
| `Super + Alt + L` | Luân chuyển qua các bố cục theo chiều ngược lại |

### Không gian làm việc

| Phím tắt | Chức năng |
| --- | --- |
| `Super + 1…9/0` | Nhảy đến không gian làm việc cụ thể (0 là 10) trên màn hình đang được tập trung |
| `Super + Tab` | Nhảy đến không gian làm việc tiếp theo trên màn hình đang được tập trung |
| `Super + Shift + Tab` | Nhảy đến không gian làm việc trước đó trên màn hình đang được tập trung |
| `Super + Ctrl + Tab` | Nhảy đến không gian làm việc trước đây trên màn hình đang được tập trung |
| `Super + Shift + 1…9/0` | Di chuyển cửa sổ đến không gian làm việc trên màn hình đang được tập trung |
| `Super + Shift + Alt + 1…9/0` | Di chuyển cửa sổ đến không gian làm việc trên màn hình đang được tập trung mà không đi theo |
| `Super + Scroll Wheel` | Cuộn qua các không gian làm việc trên màn hình đang được tập trung |
| `Super + S` | Bật/tắt scratchpad toàn màn hình |
| `Super + Alt + S` | Di chuyển cửa sổ đến scratchpad toàn màn hình |
| `Super + U` | Hiện hoặc ẩn không gian làm việc của agent, nơi các agent làm việc mà không cản trở bạn |
| `Super + the key above Tab` (grave on US layouts) | Bật/tắt bảng điều khiển Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Di chuyển cửa sổ đến bảng điều khiển Quake |

Trên bàn di chuột, thao tác vuốt ba và bốn ngón tay chuyển không gian làm việc, di chuyển cửa sổ, và mở menu cùng bảng điều khiển Quake; xem [bàn phím, chuột và trackpad](35-keyboard-mouse-trackpad.md) để biết các cử chỉ.

### Màn hình và thu phóng

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Di chuyển cửa sổ đến màn hình theo hướng đó |
| `Super + Shift + Alt + Arrows` | Di chuyển không gian làm việc đến màn hình theo hướng đó |
| `Ctrl + Alt + Tab`| Luân chuyển tiêu điểm tiến qua các màn hình |
| `Ctrl + Alt + Shift + Tab`| Luân chuyển tiêu điểm lùi qua các màn hình |
| `Super + /` | Bước tiến qua các tùy chọn tỷ lệ màn hình |
| `Super + Alt + /` | Bước lùi qua các tùy chọn tỷ lệ màn hình |
| `Super + Ctrl + Z` | Phóng to trên màn hình (lặp lại để phóng to hơn) |
| `Super + Ctrl + Alt + Z` | Thu nhỏ hoàn toàn khỏi màn hình |

### Thay đổi kích thước cửa sổ

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Minus` | Mở rộng cửa sổ sang trái |
| `Super + Equal` | Thu hẹp cửa sổ sang trái |
| `Super + Shift + Minus` | Thu hẹp cửa sổ lên trên |
| `Super + Shift + Equal` | Mở rộng cửa sổ xuống dưới |
| `Super + Alt + Minus/Equal` | Thay đổi kích thước tương tự theo các bước nhỏ hơn |
| `Super + Ctrl + Minus/Equal` | Thay đổi kích thước tương tự theo các bước lớn hơn |
| `Super + Alt + Home` | Lưu chiều rộng cửa sổ |
| `Super + Home` | Khôi phục chiều rộng cửa sổ đã lưu |

Việc thay đổi kích thước dùng hai phím bên phải phím 0, bất kể bàn phím của bạn in gì trên chúng: `-` và `=` trên bàn phím US, `+` và `´` trên tiếng Đan Mạch và tiếng Thụy Điển, `+` và `\` trên tiếng Na Uy, `ß` và `´` trên tiếng Đức, `'` và `¡` trên tiếng Tây Ban Nha, và `-` và `^` trên tiếng Nhật (JIS). `Super + K` liệt kê chúng theo cách bàn phím của bạn in chúng. Trên JIS, `Super + ^` là `Super + Equal`, trong khi `Super + Shift + -` (gõ ra `=`) là `Super + Shift + Minus`. Tỷ lệ màn hình và trình quản lý mật khẩu dùng `/`; trên các bố cục chỉ gõ `/` bằng Shift, như hầu hết các bố cục châu Âu, chúng dùng phím bên trái của Shift phải thay vào đó (`-` trên tiếng Đan Mạch và tiếng Đức).

### Nhóm cửa sổ

| Phím tắt | Chức năng |
| --- | --- |
| `Super + G` | Bật/tắt nhóm cửa sổ |
| `Super + Alt + G` | Di chuyển cửa sổ ra khỏi nhóm |
| `Super + Alt + Tab` | Luân chuyển giữa các cửa sổ trong nhóm |
| `Super + Alt + Shift + Tab` | Luân chuyển lùi giữa các cửa sổ trong nhóm |
| `Super + Alt + Scroll Wheel` | Luân chuyển giữa các cửa sổ trong nhóm |
| `Super + Alt + 1/2/3/4/5` | Nhảy đến cửa sổ cụ thể trong nhóm |
| `Super + Alt + Arrow` | Di chuyển cửa sổ vào nhóm theo hướng mũi tên, bao gồm cả một cửa sổ trên màn hình ở phía đó |
| `Super + Ctrl + Left/Right` | Di chuyển giữa các cửa sổ bên trong một nhóm tiling |

## Điều khiển hệ thống

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Bảng âm thanh    |
| `Super + Ctrl + B`           | Bảng Bluetooth    |
| `Super + Ctrl + N`           | Bảng Wifi/mạng    |
| `Super + Ctrl + D`           | Bảng màn hình    |
| `Super + Ctrl + P`           | Bảng nguồn    |
| `Super + Ctrl + X`           | Bảng Agents    |
| `Super + Ctrl + Alt + D`           | Bảng lịch    |
| `Super + Ctrl + Alt + E`           | Bảng đồng hồ thế giới    |
| `Super + Ctrl + 1-9`           | Bật/tắt bảng thanh theo vị trí    |
| `Super + Ctrl + S` | Menu chia sẻ (qua LocalSend) |
| `Super + Ctrl + C` | Menu chụp (ảnh chụp màn hình, quay màn hình, bộ chọn màu) |
| `Super + Ctrl + O` | Menu chuyển đổi |
| `Super + Ctrl + H` | Menu phần cứng |
| `Super + Ctrl + E` | Bộ chọn emoji |
| `Super + Ctrl + .` | Chuyển mã media |
| `Super + Shift + Ctrl + A` | Khởi động agent mặc định của bạn |
| `Power` key | Menu hệ thống |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Điều chỉnh

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Độ sáng màn hình tối đa |
| `Shift + Brightness Down` | Độ sáng màn hình tối thiểu |
| `Alt + Brightness Up/Down` | Thay đổi độ sáng chính xác 1% |
| `Alt + Volume Up/Down` | Thay đổi âm lượng chính xác 1% |
| `Keyboard Brightness Up/Down` | Đèn nền bàn phím sáng hơn/mờ hơn |
| `Keyboard Backlight` | Luân chuyển các mức đèn nền bàn phím |
| `Ctrl + Brightness Up/Down` | Đèn nền bàn phím sáng hơn/mờ hơn, trên các bàn phím không có phím riêng |
| `Mic Mute` | Tắt tiếng microphone |
| `Shift + Mute` | Chuyển đầu ra âm thanh |
| `Touchpad Toggle` | Bật hoặc tắt bàn di chuột |
| `Display` key | Luân chuyển bố cục không gian làm việc |
| `Alt + Play` | Bài tiếp theo |
| `Alt + Shift + Play` | Bài trước |

## Khởi chạy ứng dụng

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (trình quản lý agent) |
| `Super + Shift + Return` or `Super + Shift + B`  | Trình duyệt    |
| `Super + Shift + Alt + B`           | Trình duyệt (riêng tư/ẩn danh)    |
| `Super + Shift + F`           | Trình quản lý tệp    |
| `Super + Shift + Alt + F`           | Trình quản lý tệp trong cwd của terminal    |
| `Super + Shift + M`           | Nhạc (Spotify)    |
| `Super + Shift + Alt + M`           | Nhạc (cliamp)    |
| `Super + Shift + /`           | Trình quản lý mật khẩu (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Máy tính (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, sau khi đã cài đặt)    |
| `Super + Shift + T`           | Hoạt động (btop)    |
| `Super + Shift + N`           | Trình soạn thảo (Plain, hoặc mặc định bạn đã chọn)  |
| `Super + Shift + C`           | Lịch ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Email mới ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Nhắn tin (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Nhắn tin (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Nhắn tin (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Viết (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (bài đăng mới) |
| `Super + Shift + Y`           | YouTube |

Thay đổi hoặc thêm phím tắt trong _Setup > Keyboard > Keybindings_.

Trên phiên bản Trung Quốc, các phím tắt cho các dịch vụ không hoạt động ở Trung Quốc đại lục sẽ đi đến các dịch vụ thay thế tại địa phương của chúng: `Super + Shift + A` mở DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, và `Super + Shift + X` Weibo. Các phím tắt Spotify, Signal, HEY, WhatsApp, Google Messages và Google Photos được để không gán ở đó.

## Clipboard chung

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + A`           | Chọn tất cả trong các ứng dụng hỗ trợ `Ctrl + A`    |
| `Super + C`           | Sao chép    |
| `Super + X`           | Cắt (không áp dụng trong terminal)    |
| `Super + V`           | Dán    |
| `Super + Ctrl + V`           | Trình quản lý clipboard    |

Những phím này hoạt động ở mọi nơi, bao gồm cả terminal. Xem [clipboard](11-unified-clipboard-history.md).

## Chụp

| Phím tắt              | Chức năng                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ảnh chụp màn hình                      |
| `Super + Ctrl + Alt + C`            | Ảnh chụp màn hình (cùng một kiểu chụp, dành cho bàn phím không có phím Print Screen) |
| `Super + Ctrl + C` | Menu chụp |
| `Alt + Print Screen`            | Quay màn hình                     |
| `Super + Shift + Ctrl + Alt + C` | Quay màn hình không có âm thanh, bỏ qua menu (nhấn lại để dừng) |
| `Super + Print Screen` | Bộ chọn màu |
| `Super + Ctrl + Print Screen` | Trích xuất văn bản vào clipboard |
| `Super + Alt + [` | Thu nhỏ lớp phủ webcam khi đang quay |
| `Super + Alt + ]` | Phóng to lớp phủ webcam khi đang quay |
| `Alt + Shift + L` | Sao chép URL hiện tại từ webapp hoặc trình duyệt |
| `Alt + Shift + D` | Tải video trên trang hiện tại xuống `~/Videos` |
| `Alt + Space` | Bắt đầu/dừng đọc chính tả (yêu cầu _Setup > Defaults > Dictation_) |
| `Right Alt` | Giữ để đọc chính tả (yêu cầu _Setup > Defaults > Dictation_) |

Với quay màn hình, phím tắt trước tiên hỏi bạn muốn âm thanh nào, rồi bắt đầu quay. Nhấn lại để dừng. Xem [ảnh chụp màn hình và quay màn hình](14-screenshots-recording.md) để biết chi tiết.

Tất cả các tùy chọn chụp cũng có thể truy cập trong _Trigger > Capture_ trong menu Omarchy (`Super + Space`).

## Thông báo

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + ,` | Thực hiện hành động trên thông báo mới nhất: mở nó hoặc nhấn nút duy nhất của nó, chọn từ các lựa chọn của nó, hoặc bỏ qua nó khi nó không có lựa chọn nào  |
| `Super + Shift + ,` | Bỏ qua tất cả thông báo |
| `Super + Ctrl + ,` | Điều khiển thông báo bằng bàn phím  |
| `Super + Alt + ,` | Bỏ qua thông báo mới nhất  |
| `Super + Shift + Alt + ,` | Mở lịch sử thông báo  |
| `Super + Ctrl + Alt + ,` | Bật/tắt tắt tiếng thông báo  |

## Phong cách

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Chọn một theme mới (cũng là `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Chọn hình nền theme (cũng là `Super + Ctrl + Space`) |
| `Super + Backspace` | Bật/tắt độ trong suốt trên một cửa sổ |
| `Super + Ctrl + Backspace` | Bật/tắt tỷ lệ vuông cho một cửa sổ |

Thêm hình nền của riêng bạn bằng _Install > Style > Background_ trong menu Omarchy.

Tất cả các tùy chọn phong cách cũng có thể truy cập trong _Appearance_ trong menu Omarchy (`Super + Space`).

## Công tắc bật/tắt

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Bật/tắt khóa khi không hoạt động |
| `Super + Ctrl + Delete` | Bật/tắt màn hình laptop |
| `Super + Ctrl + Alt + Delete` | Bật/tắt phản chiếu màn hình laptop |
| `Super + Shift + Space` | Bật/tắt thanh trên cùng  |
| `Shift + Play` | Chuyển sang nguồn media tiếp theo |
| `Super + Shift + Backspace` | Bật/tắt khoảng trống cửa sổ |
| `Super + Ctrl + Alt + F` | Bật/tắt màn hình desktop toàn màn hình (thanh trên cùng + khoảng trống cửa sổ) |

## Lời nhắc

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Đặt một lời nhắc  |
| `Super + Ctrl + Alt + R` | Xem tất cả lời nhắc  |
| `Super + Ctrl + Shift + R` | Xóa tất cả lời nhắc  |

## Thông báo ngắn

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Hiển thị thời gian dưới dạng thông báo  |
| `Super + Ctrl + Alt + B` | Hiển thị pin dưới dạng thông báo  |
| `Super + Ctrl + Alt + W` | Bật/tắt hiển thị thời tiết dưới dạng thông báo  |

## Tmux

Hầu hết các phím tắt Tmux bắt đầu bằng phím tiền tố: nhấn nó, thả ra, rồi nhấn phím tiếp theo. Tiền tố là `Ctrl + Space` (`Ctrl + B` cũng hoạt động). Bạn có thể thay đổi các phím tắt này trong `~/.config/tmux/tmux.conf`. Xem [terminal](25-terminal.md#tmux) để biết Tmux là gì.

### Các ngăn

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + v` | Chia ngăn bên cạnh (dọc) |
| `Prefix + h` | Chia ngăn bên dưới (ngang) |
| `Prefix + x` | Đóng ngăn |
| `Prefix + z` | Bật/tắt thu phóng ngăn (toàn màn hình) |
| `Alt + Return` | Chia ngăn bên dưới (không cần tiền tố) |
| `Alt + Shift + Return` | Chia ngăn bên cạnh (không cần tiền tố) |
| `Alt + Escape` | Đóng ngăn (không cần tiền tố) |
| `Ctrl + Alt + Arrows` | Di chuyển giữa các ngăn |
| `Ctrl + Alt + Shift + Arrows` | Thay đổi kích thước các ngăn |

### Cửa sổ

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + c` | Cửa sổ mới |
| `Prefix + k` | Đóng cửa sổ |
| `Prefix + r` | Đổi tên cửa sổ |
| `Alt + 1-9` | Đi đến cửa sổ cụ thể |
| `Alt + Arrow Left/Right` | Di chuyển giữa các cửa sổ |
| `Alt + Shift + Arrow Left/Right` | Di chuyển cửa sổ sang trái/phải |

### Phiên

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + C` | Phiên mới |
| `Prefix + K` | Đóng phiên |
| `Prefix + R` | Đổi tên phiên |
| `Prefix + N` | Phiên tiếp theo |
| `Prefix + P` | Phiên trước |
| `Alt + Arrow Up/Down` | Di chuyển giữa các phiên |
| `Prefix + s` | Liệt kê các phiên |
| `Prefix + d` | Tách khỏi phiên |

### Chế độ sao chép (kiểu vi)

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + [` | Vào chế độ sao chép |
| `v` | Bắt đầu chọn (trong chế độ sao chép) |
| `y` | Sao chép vùng chọn (trong chế độ sao chép) |

### Chung

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + q` | Tải lại cấu hình |
| `Prefix + ?` | Hiển thị phím tắt Tmux |
| `Prefix + :` | Dấu nhắc lệnh |

### Các hàm bố cục Tmux

Các hàm này phải được chạy bên trong một phiên Tmux. Xem [các hàm bố cục Tmux](25-terminal.md#tmux-layout-functions) để biết mỗi hàm trông như thế nào.

| Lệnh | Chức năng |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Tạo bố cục phát triển với trình soạn thảo, AI và terminal |
| `tdlm <ai> [<second_ai>]` | Tạo bố cục phát triển cho mỗi thư mục con |
| `tds` | Tạo bố cục dev square với trình soạn thảo, trình theo dõi diff, terminal và opencode |
| `tsl <count> <command>` | Tạo bố cục swarm nhiều ngăn |

## Ghostty Terminal

Ghostty là một trong các [terminal](25-terminal.md) bạn có thể cài đặt bằng _Install > Terminal_ trong menu Omarchy.

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Chia mới bên dưới |
| `Ctrl + Shift + O` | Chia mới bên cạnh |
| `Ctrl + Alt + Arrows` | Di chuyển giữa các phần chia |
| `Super + Ctrl + Shift + Arrows` | Thay đổi kích thước phần chia thêm 10 dòng |
| `Super + Ctrl + Shift + Alt + Arrows` | Thay đổi kích thước phần chia thêm 100 dòng |
| `Ctrl + Shift + T` | Tab mới  |
| `Ctrl + Shift + Arrows` | Di chuyển giữa các tab |
| `Alt + Numbers` | Đi đến tab cụ thể |
| `Shift + Pg Up/Down` | Cuộn lịch sử |
| `Ctrl + Left mouse` | Mở liên kết trong trình duyệt |

## Trình quản lý tệp

| Phím tắt              | Chức năng                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Đi đến đường dẫn                     |
| `Space`               | Xem trước tệp (các phím mũi tên để điều hướng) |
| `Alt + Up`       | Đi lên thư mục cha        |

## Neovim (w/ lazyvim)

### Điều hướng

| Phím tắt                   | Chức năng                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Hiển thị các tùy chọn lệnh            |
| `Space Space`              | Mở tệp qua tìm kiếm mờ      |
| `Space E`                  | Bật/tắt thanh bên                  |
| `Space G G`                | Hiển thị các điều khiển git               |
| `Space S G`                | Tìm kiếm nội dung tệp             |
| `Ctrl + W W`               | Nhảy giữa thanh bên và trình soạn thảo |
| `Ctrl + Left/right arrow`  | Thay đổi kích thước thanh bên          |
| `Shift + H`                      | Đi đến tab tệp bên trái             |
| `Shift + L`                      | Đi đến tab tệp bên phải            |
| `Space B D`                | Đóng tab tệp                  |

### Khi ở trong thanh bên

| Phím tắt                   | Chức năng                        |
| ------------------------ | ------------------------------- |
| `A`                        | Thêm tệp mới trong thư mục cha      |
| `Shift + A`                | Thêm thư mục con mới trong thư mục cha    |
| `D`                        | Xóa tệp/thư mục được tô sáng     |
| `M`                        | Di chuyển tệp/thư mục được tô sáng       |
| `R`                        | Đổi tên tệp/thư mục được tô sáng     |
| `?`                        | Hiển thị trợ giúp cho tất cả các lệnh      |

[Xem tất cả các phím tắt Neovim do LazyVim cấu hình](https://www.lazyvim.org/keymaps).

## Emoji nhanh

Bạn có thể dùng `Super + Ctrl + E` để hiển thị một bộ chọn emoji đầy đủ, bộ chọn này gõ lựa chọn của bạn thẳng vào ứng dụng bạn đang dùng, hoặc bạn có thể dùng các tùy chọn truy cập nhanh này. Nhấn `Shift + CapsLock`, thả ra, rồi gõ hai phím tiếp theo.

| Phím tắt       | EM | Gợi ý       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | cười      |
| `Shift + CapsLock M C` | 😂 | khóc        |
| `Shift + CapsLock M L` | 😍 | yêu       |
| `Shift + CapsLock M V` | ✌️ | chiến thắng    |
| `Shift + CapsLock M H` | ❤️ | trái tim      |
| `Shift + CapsLock M Y` | 👍 | có        |
| `Shift + CapsLock M N` | 👎 | không         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | ước       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | hôn       |
| `Shift + CapsLock M E` | 🙄 | trợn mắt    |
| `Shift + CapsLock M I` | 😉 | nháy mắt       |
| `Shift + CapsLock M P` | 🙏 | cầu nguyện |
| `Shift + CapsLock M D` | 🤤 | chảy nước dãi      |
| `Shift + CapsLock M M` | 💰 | tiền      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | nâng ly      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | chào hỏi |
| `Shift + CapsLock M A` |💪 | cánh tay |
| `Shift + CapsLock M B` |🤯 | bùng nổ |

## Hoàn thành nhanh

| Phím tắt       | Hoàn thành       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Tên của bạn (như đã nhập khi thiết lập)  |
| `Shift + CapsLock Space E` | Email của bạn (như đã nhập khi thiết lập)  |

Bạn có thể thêm nhiều hơn nữa bằng cách chỉnh sửa `~/.XCompose`, rồi chạy `omarchy restart xcompose` trong terminal để các thay đổi được áp dụng.
