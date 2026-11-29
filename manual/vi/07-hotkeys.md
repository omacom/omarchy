# Phím tắt

Bạn có thể xem tất cả các binding phím chính bằng `Super + K` (binding Tmux bằng `Super + Alt + K` và binding Herdr bằng `Super + Ctrl + K`).

## Cách bố trí phím tắt

Mỗi phím tắt nằm trên một mặt phẳng, được đặt bởi các phím bổ trợ của nó, và mỗi mặt phẳng có một nhiệm vụ. Đó là thứ giữ cho các phím tắt không nhập nhằng vào nhau, và nó có nghĩa là bạn thường có thể đoán được một thứ gì đó nằm ở đâu.

| Mặt phẳng | Thứ gì nằm ở đó | Ví dụ |
| --- | --- | --- |
| `Super + key` | Hệ thống: cửa sổ, workspace, layout và các menu cốt lõi | `Super + Space` menu Omarchy, `Super + W` đóng cửa sổ, `Super + F` toàn màn hình |
| `Super + Shift + key` | Ứng dụng | `Super + Shift + B` trình duyệt, `Super + Shift + E` email, `Super + Shift + N` trình soạn thảo |
| `Super + Ctrl + key` | Panel và menu hệ thống | `Super + Ctrl + A` âm thanh, `Super + Ctrl + N` mạng, `Super + Ctrl + C` menu chụp/quay |
| `Super + Ctrl + Alt + key` | Hành động nhanh và thông báo ngắn | `Super + Ctrl + Alt + T` hiển thị thời gian, `Super + Ctrl + Alt + B` pin, `Super + Ctrl + Alt + C` chụp màn hình |

Thêm `Alt` vào một phím tắt sẽ cho bạn một biến thể của cùng một thứ, không bao giờ là một thứ không liên quan:

- `Super + Shift + B` mở trình duyệt; `Super + Shift + Alt + B` mở cửa sổ riêng tư
- `Super + Shift + E` mở email; `Super + Shift + Alt + E` bắt đầu một email mới
- `Super + F` vào toàn màn hình; `Super + Alt + F` vào toàn chiều rộng
- `Super + Ctrl + C` mở menu chụp/quay; `Super + Ctrl + Alt + C` bỏ qua menu và chụp màn hình

Khi thêm một phím tắt:

1. Chọn mặt phẳng từ việc nó làm, rồi chọn phím.
2. Đừng di chuyển một phím tắt hiện có để lấy chỗ. Hãy tìm một phím trống trên mặt phẳng đúng.
3. Chỉ dùng `Alt` cho một biến thể của phím tắt không có nó.

Một vài phím tắt phá vỡ các quy tắc này vì chúng tiện lợi. `Shift` với một phím mũi tên hoặc `Tab` sẽ di chuyển hoặc đảo ngược thay vì mở một ứng dụng, và `Print`, các phím media, `Alt + Tab`, và `Ctrl + Alt + Del` hoạt động theo cách chúng hoạt động ở mọi nơi khác. Chúng là ngoại lệ, không phải mẫu để sao chép.

Nếu một mặc định không hợp với bạn (ví dụ bạn muốn `Super + Shift + S` cho ảnh chụp màn hình như trên Windows), hãy binding lại nó trong `~/.config/hypr/bindings.lua`.

## Điều hướng

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menu Omarchy (ứng dụng và mọi thứ khác)    |
| `Super + Alt + Space` | Lưới ứng dụng |
| `Super + Escape` | Menu hệ thống (tạm dừng, khởi động lại, v.v.)  |
| `Super + Ctrl + L` | Khóa máy tính |
| `Super + W` or `Super + Q` | Đóng cửa sổ             |
| `Ctrl + Alt + Del` | Đóng tất cả cửa sổ |
| `Super + K` | Hiển thị tất cả phím tắt |
| `Super + Alt + K` | Hiển thị phím tắt tmux |
| `Super + Ctrl + K` | Hiển thị phím tắt herdr |
| `Super + M` | Thu nhỏ cửa sổ xuống dock |
| `Super + T`               | Chuyển đổi cửa sổ giữa xếp lát/nổi             |
| `Super + J` | Chuyển đổi vị trí cửa sổ (ngang/dọc) |
| `Super + O`               | Chuyển đổi việc bật cửa sổ thành sticky'n'floating |
| `Super + L`               | Luân chuyển qua các layout dwindle, floating và scrolling |
| `Super + Alt + L`         | Luân chuyển qua các layout theo chiều ngược lại |
| `Super + F`                 | Vào toàn màn hình              |
| `Super + Alt + F`                 | Vào toàn chiều rộng              |
| `Super + Ctrl + F`                 | Vào toàn màn hình bên trong cửa sổ              |
| `Super + 1…9/0`         | Nhảy tới workspace cụ thể (0 là 10) trên màn hình đang được focus |
| `Super + Tab` | Nhảy tới workspace tiếp theo trên màn hình đang được focus |
| `Super + Shift + Tab` | Nhảy tới workspace trước đó trên màn hình đang được focus |
| `Super + Ctrl + Tab` | Nhảy tới workspace trước đây trên màn hình đang được focus |
| `Super + Shift + 1…9/0` | Di chuyển cửa sổ tới workspace trên màn hình đang được focus |
| `Super + Shift + Alt + 1…9/0` | Di chuyển cửa sổ tới workspace trên màn hình đang được focus mà không đi theo |
| `Super + S` | Bật/tắt scratchpad toàn màn hình |
| `Super + Alt + S` | Di chuyển cửa sổ tới scratchpad toàn màn hình |
| `Super + the key above Tab` (grave on US layouts) | Bật/tắt Quake console |
| `Super + Shift + the key above Tab` (grave on US layouts) | Di chuyển cửa sổ tới Quake console |
| `Super + Shift + Ctrl + Arrows` | Di chuyển cửa sổ tới màn hình theo hướng đó |
| `Super + Shift + Alt + Arrows` | Di chuyển workspace tới màn hình theo hướng đó |
| `Super + Arrow`  | Di chuyển focus tới cửa sổ theo hướng của mũi tên, băng sang màn hình ở phía đó tại cạnh màn hình |
| `Super + Shift + Arrow`  | Hoán đổi cửa sổ với một cửa sổ khác theo hướng của mũi tên, bao gồm một cửa sổ trên màn hình ở phía đó |
| `Super + Minus` | Mở rộng cửa sổ sang trái |
| `Super + Equal` | Thu hẹp cửa sổ sang trái |
| `Super + Shift + Minus` | Thu hẹp cửa sổ lên trên |
| `Super + Shift + Equal` | Mở rộng cửa sổ xuống dưới |
| `Super + Alt + Minus/Equal` | Thay đổi kích thước tương tự theo bước nhỏ hơn |
| `Super + Ctrl + Minus/Equal` | Thay đổi kích thước tương tự theo bước lớn hơn |
| `Super + Alt + Home` | Lưu chiều rộng cửa sổ |
| `Super + Home` | Khôi phục chiều rộng cửa sổ đã lưu |
| `Super + Left Mouse` | Kéo cửa sổ đi khắp nơi |
| `Super + Right Mouse` | Thay đổi kích thước cửa sổ |
| `Super + Scroll Wheel` | Cuộn qua các workspace trên màn hình đang được focus |
| `Super + G`               | Bật/tắt nhóm cửa sổ      |
| `Super + Alt + G`               | Đưa cửa sổ ra khỏi nhóm      |
| `Super + Alt + Tab`               | Luân chuyển giữa các cửa sổ trong nhóm      |
| `Super + Alt + Shift + Tab`               | Luân chuyển ngược lại giữa các cửa sổ trong nhóm      |
| `Super + Alt + Scroll Wheel` | Luân chuyển giữa các cửa sổ trong nhóm |
| `Super + Alt + 1/2/3/4/5`               | Nhảy tới cửa sổ cụ thể trong nhóm      |
| `Super + Alt + Arrow`  | Di chuyển cửa sổ vào nhóm theo hướng của mũi tên, bao gồm một cửa sổ trên màn hình ở phía đó |
| `Super + Ctrl + Left/Right`  | Di chuyển giữa các cửa sổ bên trong một nhóm tiling |
| `Super + Ctrl + Z` | Phóng to trên màn hình (lặp lại để phóng to hơn) |
| `Super + Ctrl + Alt + Z` | Thu nhỏ hoàn toàn khỏi màn hình |
| `Super + /` | Tiến qua các tùy chọn scaling màn hình |
| `Super + Alt + /` | Lùi qua các tùy chọn scaling màn hình |
| `Alt + Tab` | Luân chuyển tiến qua các cửa sổ trên workspace đang hoạt động |
| `Alt + Shift + Tab` | Luân chuyển ngược qua các cửa sổ trên workspace đang hoạt động |
| `Ctrl + Alt + Tab`| Luân chuyển focus tiến qua các màn hình |
| `Ctrl + Alt + Shift + Tab`| Luân chuyển focus ngược qua các màn hình |
| `Super + I` | Chuyển ngôn ngữ nhập (khi có nhiều hơn một layout hoặc phương thức nhập) |
| `Super + Shift + I` | Chuyển ngôn ngữ nhập trở lại |

Trên touchpad, vuốt ba và bốn ngón tay sẽ chuyển workspace, di chuyển cửa sổ, và mở menu và Quake console; xem [bàn phím, chuột và trackpad](34-keyboard-mouse-trackpad.md) để biết các cử chỉ.

Thay đổi kích thước dùng hai phím bên phải của 0, bất kể bàn phím của bạn in gì trên chúng: `-` và `=` trên bàn phím US, `+` và `´` trên tiếng Đan Mạch và tiếng Thụy Điển, `+` và `\` trên tiếng Na Uy, `ß` và `´` trên tiếng Đức, `'` và `¡` trên tiếng Tây Ban Nha, và `-` và `^` trên tiếng Nhật (JIS). `Super + K` liệt kê chúng như bàn phím của bạn in chúng. Trên JIS, `Super + ^` là `Super + Equal`, trong khi `Super + Shift + -` (gõ ra `=`) là `Super + Shift + Minus`. Scaling màn hình và trình quản lý mật khẩu dùng `/`; trên các layout chỉ gõ `/` bằng Shift, như hầu hết các layout châu Âu, chúng dùng phím bên trái của Shift bên phải thay vào đó (`-` trên tiếng Đan Mạch và tiếng Đức).

## Điều khiển hệ thống

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel âm thanh    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wifi/mạng    |
| `Super + Ctrl + D`           | Panel màn hình    |
| `Super + Ctrl + P`           | Panel nguồn    |
| `Super + Ctrl + X`           | Panel Agents    |
| `Super + Ctrl + Alt + D`           | Panel lịch    |
| `Super + Ctrl + Alt + E`           | Panel đồng hồ thế giới    |
| `Super + Ctrl + 1-9`           | Bật/tắt panel thanh theo vị trí    |
| `Super + Ctrl + S` | Menu chia sẻ (qua LocalSend) |
| `Super + Ctrl + C` | Điều khiển chụp/quay (chụp màn hình/-quay màn hình/bộ chọn) |
| `Super + Ctrl + O` | Bật/tắt menu |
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
| `Ctrl + Brightness Up/Down` | Đèn nền bàn phím sáng hơn/mờ hơn, trên các bàn phím không có phím riêng của chúng |
| `Mic Mute` | Tắt tiếng microphone |
| `Shift + Mute` | Chuyển đầu ra âm thanh |
| `Touchpad Toggle` | Bật hoặc tắt touchpad |
| `Display` key | Luân chuyển layout workspace |
| `Alt + Play` | Bài tiếp theo |
| `Alt + Shift + Play` | Bài trước đó |

## Khởi động ứng dụng

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (trình quản lý agent) |
| `Super + Shift + Return` or `Super + Shift + B`  | Trình duyệt    |
| `Super + Shift + Alt + B`           | Trình duyệt (riêng tư/ẩn danh)    |
| `Super + Shift + F`           | Trình quản lý tập tin    |
| `Super + Shift + Alt + F`           | Trình quản lý tập tin trong cwd của terminal    |
| `Super + Shift + M`           | Nhạc (Spotify)    |
| `Super + Shift + Alt + M`           | Nhạc (cliamp)    |
| `Super + Shift + /`           | Trình quản lý mật khẩu (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Máy tính (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, sau khi đã cài đặt)    |
| `Super + Shift + T`           | Hoạt động (btop)    |
| `Super + Shift + N`           | Trình soạn thảo (Plain, hoặc trình mặc định bạn đã chọn)  |
| `Super + Shift + C`           | Lịch ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Email mới ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Trình nhắn tin (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Trình nhắn tin (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Trình nhắn tin (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Viết (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (bài đăng mới) |
| `Super + Shift + Y`           | YouTube |

Thay đổi/thêm binding trong `~/.config/hypr/bindings.lua`.

## Clipboard dùng chung

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + A`           | Chọn tất cả trong các ứng dụng hỗ trợ `Ctrl + A`    |
| `Super + C`           | Sao chép    |
| `Super + X`           | Cắt (không dùng trong terminal)    |
| `Super + V`           | Dán    |
| `Super + Ctrl + V`           | Trình quản lý clipboard    |

Thông thường trên Linux, bạn cần `Ctrl + Shift + C/V` để sao chép và dán trong terminal và `Ctrl + C/V` để làm điều đó ở mọi nơi khác. Các phím tắt clipboard hợp nhất này của Omarchy hoạt động ở mọi nơi.

## Chụp/quay

| Phím tắt              | Chức năng                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Chụp màn hình                      |
| `Super + Ctrl + Alt + C`            | Chụp màn hình (cùng một kiểu chụp, dành cho bàn phím không có phím Print Screen) |
| `Super + Ctrl + C` | Menu chụp/quay |
| `Alt + Print Screen`            | Quay màn hình                     |
| `Super + Shift + Ctrl + Alt + C` | Quay màn hình không có âm thanh, bỏ qua menu (nhấn lại để dừng) |
| `Super + Print Screen` | Bộ chọn màu |
| `Super + Ctrl + Print Screen` | Trích xuất văn bản vào clipboard |
| `Super + Alt + [` | Làm lớp phủ webcam nhỏ hơn trong khi quay |
| `Super + Alt + ]` | Làm lớp phủ webcam lớn hơn trong khi quay |
| `Alt + Shift + L` | Sao chép URL hiện tại từ webapp hoặc trình duyệt |
| `Alt + Shift + D` | Tải video trên trang hiện tại xuống `~/Videos` |
| `Alt + Space` | Bắt đầu/dừng đọc chính tả (yêu cầu _Setup > Defaults > Dictation_) |
| `Right Alt` | Giữ để đọc chính tả (yêu cầu _Setup > Defaults > Dictation_) |

Với quay màn hình, phím tắt trước tiên hỏi bạn muốn âm thanh nào, rồi bắt đầu quay. Nhấn lại để dừng. Xem [ảnh chụp màn hình và quay màn hình](12-screenshots-recording.md) để biết chi tiết.

Tất cả tùy chọn chụp/quay cũng có thể truy cập dưới _Trigger > Capture_ trong menu Omarchy (`Super + Space`).

## Thông báo

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + ,` | Thao tác trên thông báo mới nhất: mở nó hoặc nhấn nút duy nhất của nó, chọn từ các lựa chọn của nó, hoặc bỏ qua nó khi nó không có lựa chọn nào  |
| `Super + Shift + ,` | Bỏ qua tất cả thông báo |
| `Super + Ctrl + ,` | Điều khiển thông báo bằng bàn phím  |
| `Super + Alt + ,` | Bỏ qua thông báo mới nhất  |
| `Super + Shift + Alt + ,` | Mở lịch sử thông báo  |
| `Super + Ctrl + Alt + ,` | Bật/tắt việc tắt tiếng thông báo  |

## Phong cách

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Chọn theme mới (cũng là `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Chọn hình nền theme (cũng là `Super + Ctrl + Space`) |
| `Super + Backspace` | Bật/tắt độ trong suốt trên một cửa sổ |
| `Super + Ctrl + Backspace` | Bật/tắt tỉ lệ vuông cho một cửa sổ |

Hình nền bổ sung nằm trong `~/.config/omarchy/backgrounds/<theme name>`. Cũng có sẵn qua _Install > Style > Background_ trong menu Omarchy.

Tất cả tùy chọn phong cách cũng có thể truy cập dưới _Appearance_ trong menu Omarchy (`Super + Space`).

## Bật/tắt

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Bật/tắt khóa khi rảnh |
| `Super + Ctrl + Delete` | Bật/tắt màn hình laptop |
| `Super + Ctrl + Alt + Delete` | Bật/tắt phản chiếu màn hình laptop |
| `Super + Shift + Space` | Bật/tắt thanh trên cùng  |
| `Shift + Mute` | Chuyển sang đầu ra âm thanh tiếp theo |
| `Shift + Play` | Chuyển sang nguồn media tiếp theo |
| `Super + Shift + Backspace` | Bật/tắt khoảng trống cửa sổ |
| `Super + Ctrl + Alt + F` | Bật/tắt desktop toàn màn hình (thanh trên cùng + khoảng trống cửa sổ) |

## Nhắc nhở

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Đặt một nhắc nhở  |
| `Super + Ctrl + Alt + R` | Xem tất cả nhắc nhở  |
| `Super + Ctrl + Shift + R` | Xóa tất cả nhắc nhở  |

## Thông báo ngắn

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Hiển thị thời gian dưới dạng thông báo  |
| `Super + Ctrl + Alt + B` | Hiển thị pin dưới dạng thông báo  |
| `Super + Ctrl + Alt + W` | Bật/tắt thời tiết dưới dạng thông báo  |

## Tmux

Phím prefix là `Ctrl + Space` (`Ctrl + B` cũng hoạt động). Bạn có thể thay đổi các binding này trong `~/.config/tmux/tmux.conf`.

### Ngăn

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + v` | Chia ngăn sang bên cạnh (dọc) |
| `Prefix + h` | Chia ngăn xuống dưới (ngang) |
| `Prefix + x` | Hủy ngăn |
| `Prefix + z` | Bật/tắt zoom ngăn (toàn màn hình) |
| `Alt + Enter` | Chia ngăn xuống dưới (không cần prefix) |
| `Alt + Shift + Enter` | Chia ngăn sang bên cạnh (không cần prefix) |
| `Alt + Escape` | Hủy ngăn (không cần prefix) |
| `Ctrl + Alt + Arrows` | Di chuyển giữa các ngăn |
| `Ctrl + Alt + Shift + Arrows` | Thay đổi kích thước ngăn |

### Cửa sổ

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + c` | Cửa sổ mới |
| `Prefix + k` | Hủy cửa sổ |
| `Prefix + r` | Đổi tên cửa sổ |
| `Alt + 1-9` | Đi tới cửa sổ cụ thể |
| `Alt + Arrow Left/Right` | Di chuyển giữa các cửa sổ |
| `Alt + Shift + Arrow Left/Right` | Di chuyển cửa sổ sang trái/phải |

### Session

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + C` | Session mới |
| `Prefix + K` | Hủy session |
| `Prefix + R` | Đổi tên session |
| `Prefix + N` | Session tiếp theo |
| `Prefix + P` | Session trước đó |
| `Alt + Arrow Up/Down` | Di chuyển giữa các session |
| `Prefix + s` | Liệt kê session |
| `Prefix + d` | Tách khỏi session |

### Chế độ sao chép (kiểu vi)

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + [` | Vào chế độ sao chép |
| `v` | Bắt đầu chọn (trong chế độ sao chép) |
| `y` | Sao chép vùng chọn (trong chế độ sao chép) |

### Chung

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Prefix + q` | Tải lại config |
| `Prefix + ?` | Hiển thị keybinding Tmux |
| `Prefix + :` | Dấu nhắc lệnh |

### Hàm layout Tmux

Các hàm này phải được chạy bên trong một session Tmux.

| Lệnh | Chức năng |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Tạo layout dev với editor, AI và terminal |
| `tdlm <ai> [<second_ai>]` | Tạo layout dev theo từng thư mục con |
| `tsl <count> <command>` | Tạo layout swarm nhiều ngăn |

## Terminal Ghostty

Terminal Ghostty được cài đặt bằng _Install > Terminal_ qua menu Omarchy.

| Phím tắt                  | Chức năng              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Chia mới xuống dưới |
| `Ctrl + Shift + O` | Chia mới sang bên cạnh |
| `Ctrl + Alt + Arrows` | Di chuyển giữa các phần chia |
| `Super + Ctrl + Shift + Arrows` | Thay đổi kích thước phần chia thêm 10 dòng |
| `Super + Ctrl + Shift + Alt + Arrows` | Thay đổi kích thước phần chia thêm 100 dòng |
| `Ctrl + Shift + T` | Tab mới  |
| `Ctrl + Shift + Arrows` | Di chuyển giữa các tab |
| `Alt + Numbers` | Đi tới tab cụ thể |
| `Shift + Pg Up/Down` | Cuộn lịch sử |
| `Ctrl + Left mouse` | Mở liên kết trong trình duyệt |

## Trình quản lý tập tin

| Phím tắt              | Chức năng                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Đi tới đường dẫn                     |
| `Space`               | Xem trước tập tin (các mũi tên để điều hướng) |
| `Alt + Up`       | Đi lên thư mục cha        |

## Neovim (với lazyvim)

### Điều hướng

| Phím tắt                   | Chức năng                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Hiển thị tùy chọn lệnh            |
| `Space Space`              | Mở tập tin qua tìm kiếm mờ      |
| `Space E`                  | Bật/tắt thanh bên                  |
| `Space G G`                | Hiển thị điều khiển git               |
| `Space S G`                | Tìm kiếm nội dung tập tin             |
| `Ctrl + W W`               | Nhảy giữa thanh bên và editor |
| `Ctrl + Left/right arrow`  | Thay đổi kích thước thanh bên          |
| `Shift + H`                      | Đi tới tab tập tin bên trái             |
| `Shift + L`                      | Đi tới tab tập tin bên phải            |
| `Space B D`                | Đóng tab tập tin                  |

### Khi ở trong thanh bên

| Phím tắt                   | Chức năng                        |
| ------------------------ | ------------------------------- |
| `A`                        | Thêm tập tin mới trong thư mục cha      |
| `Shift + A`                | Thêm thư mục con mới trong thư mục cha    |
| `D`                        | Xóa tập tin/thư mục được đánh dấu     |
| `M`                        | Di chuyển tập tin/thư mục được đánh dấu       |
| `R`                        | Đổi tên tập tin/thư mục được đánh dấu     |
| `?`                        | Hiển thị trợ giúp cho tất cả lệnh      |

[Xem tất cả phím tắt Neovim do LazyVim cấu hình](https://www.lazyvim.org/keymaps).

## Emoji nhanh

Bạn có thể dùng `Super + Ctrl + E` để hiển thị một bộ chọn emoji đầy đủ sẽ đặt lựa chọn vào clipboard hoặc bạn có thể dùng các tùy chọn truy cập nhanh này.

| Phím tắt       | EM | Gợi ý       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | cười      |
| `Shift + CapsLock M C` | 😂 | khóc        |
| `Shift + CapsLock M L` | 😍 | yêu       |
| `Shift + CapsLock M V` | ✌️ | chiến thắng    |
| `Shift + CapsLock M H` | ❤️ | trái tim      |
| `Shift + CapsLock M Y` | 👍 | đồng ý        |
| `Shift + CapsLock M N` | 👎 | không         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | ước       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | hôn       |
| `Shift + CapsLock M E` | 🙄 | đảo mắt    |
| `Shift + CapsLock M I` | 😉 | nháy mắt       |
| `Shift + CapsLock M P` | 🙏 | cầu nguyện |
| `Shift + CapsLock M D` | 🤤 | chảy nước dãi      |
| `Shift + CapsLock M M` | 💰 | tiền      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | nâng ly      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | chào |
| `Shift + CapsLock M A` |💪 | cánh tay |
| `Shift + CapsLock M B` |🤯 | bùng nổ |

## Hoàn thành nhanh

| Phím tắt       | Hoàn thành       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Tên của bạn (như đã nhập khi cài đặt)  |
| `Shift + CapsLock Space E` | Email của bạn (như đã nhập khi cài đặt)  |

Bạn có thể thêm nhiều mục của riêng mình bằng cách chỉnh sửa `~/.XCompose`, rồi chạy `omarchy restart xcompose` trong terminal để các thay đổi được áp dụng.
