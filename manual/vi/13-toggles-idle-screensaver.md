# Công tắc bật/tắt, Chế độ chờ & Trình bảo vệ màn hình

Rất nhiều thứ bạn thay đổi hằng ngày thực ra không phải là một cài đặt. Đó là một chế độ bạn bật lên trong một giờ rồi lại tắt đi: ánh sáng ban đêm khi bạn làm việc khuya, không làm phiền khi bạn đang thuyết trình, giữ máy thức khi bạn đang xem gì đó. Omarchy gọi những thứ đó là công tắc bật/tắt, và tất cả đều hoạt động theo cùng một cách — một phím tắt, một mục trong menu, và một lệnh, tất cả đều tác động lên cùng một công tắc.

### Menu công tắc bật/tắt

`Super + Ctrl + O` mở trực tiếp _Trigger > Toggle_, hoặc bạn có thể đi tới đó từ menu Omarchy (`Super + Space`). Mọi thứ trong danh sách đó đều là một công tắc bạn có thể gạt mà không cần nghĩ xem trạng thái nằm ở đâu. Các công tắc cho cách màn hình nền trông như thế nào nằm ngay bên cạnh nó, dưới _Appearance_.

Từ terminal, các công tắc tương tự là `omarchy toggle <thing>`. Chạy `omarchy toggle` riêng lẻ để xem toàn bộ nhóm.

| Công tắc | Phím tắt | Lệnh |
| ------ | ------ | ------- |
| Ánh sáng ban đêm | — | `omarchy toggle nightlight` |
| Tắt tiếng thông báo | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Giữ máy thức (không khóa khi chờ) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Ghi lại sự cố | — | `omarchy toggle crash-capture` |
| Trình bảo vệ màn hình | — | `omarchy toggle screensaver` |
| Đồng bộ giao diện [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Thanh menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Màn hình nền toàn màn hình (không thanh, không khoảng trống) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hiệu ứng chuyển động, làm mờ và bóng đổ | — | `omarchy toggle animations` |
| Bàn di chuột | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Màn hình cảm ứng | — | `omarchy device touchscreen` |
| Tạm ngưng | — | `omarchy toggle suspend` |
| GPU lai | — | `omarchy device gpu hybrid` |

Các công tắc bàn di chuột, màn hình cảm ứng và GPU lai nằm dưới _Trigger > Hardware_ (`Super + Ctrl + H`) chứ không phải dưới Toggle, vì chúng chỉ xuất hiện khi bạn thực sự có phần cứng đó. Các công tắc bàn di chuột và màn hình cảm ứng vẫn tồn tại qua một lần tải lại Hyprland — tên của thiết bị đã bị tắt được lưu vào một tệp trạng thái nhỏ mà Hyprland đọc lúc khởi động để tắt nó lại.

_Appearance_ chứa thanh menu và hiệu ứng chuyển động, cộng thêm một vài thứ không phải là lệnh `omarchy toggle` nhưng hoạt động giống vậy: phần trăm pin trong thanh, bố cục workspace mặc định, và dưới _Windows_, khoảng trống cửa sổ (`Super + Shift + Backspace`) và tỷ lệ khung hình vuông cho 1 cửa sổ (`Super + Ctrl + Backspace`).

Khi Hyprland không có GPU để vẽ và thay vào đó kết xuất bằng CPU (llvmpipe), như trên các máy Mac mà GPU của chúng chưa được hỗ trợ, trong hầu hết các máy ảo, hoặc khi một trình điều khiển đồ họa không tải được, Omarchy tắt hiệu ứng chuyển động, làm mờ và bóng đổ cho phiên đó và thông báo cho bạn một lần bằng một thông báo. _Appearance > Animations On_ đưa chúng trở lại, và Omarchy cũng ghi nhớ điều đó cho các phiên sau.

Hầu hết những thứ này chỉ là một tệp cờ dưới `~/.local/state/omarchy/toggles/`. Nếu bạn muốn rẽ nhánh dựa trên một cờ trong một script, `omarchy-toggle-enabled` cho bạn một mã thoát thay vì bắt bạn tự đi tìm:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Các cờ được đặt tên theo trạng thái tắt — `screensaver-off`, `suspend-off`, `bar-off` — vì vậy sự hiện diện của chúng có nghĩa là tính năng đã bị tắt.

### Các chỉ báo trong thanh

Khi một chế độ đang bật, bạn nhận được một biểu tượng nhỏ ở giữa thanh trên cùng bên cạnh đồng hồ. Đó là widget chỉ báo, và nó mang theo ghi màn hình, lời nhắc đang chờ, ánh sáng ban đêm, không làm phiền, và giữ máy thức, cộng thêm các cảnh báo trong khi sudo không mật khẩu hoặc đăng nhập không mật khẩu đang bật, hoặc có ai đó đang kết nối tới một phiên từ xa.

Các chỉ báo không hoạt động sẽ bị ẩn. Di chuột ngay bên cạnh các chỉ báo đang hoạt động, nơi các chỉ báo ẩn sẽ nằm, và chúng sẽ hiện mờ dần vào, vì vậy bạn có thể nhấp vào một cái để bật nó lên mà không cần biết phím tắt của nó. Nhấp vào một chỉ báo đang hoạt động sẽ tắt nó trở lại. Nếu bạn muốn thấy tất cả chúng mọi lúc, hãy đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong `~/.config/omarchy/shell.json` — xem [thanh trên cùng](05-the-top-bar.md) để biết cách cấu hình các widget của thanh.

### Ánh sáng ban đêm

Ánh sáng ban đêm làm ấm màn hình tới 4000K, và bật/tắt nó lần nữa sẽ đưa nó trở lại 6500K. Gạt nó từ menu công tắc bật/tắt (`Super + Ctrl + O`) hoặc bằng `omarchy toggle nightlight`. Nó được điều khiển bởi hyprsunset, thứ mà công tắc sẽ khởi động cho bạn nếu nó chưa chạy.

Theo mặc định, hyprsunset hoàn toàn không làm gì với màn hình của bạn cả. `~/.config/hypr/hyprsunset.conf` đi kèm với một profile identity chính xác để màn hình vẫn không bị đụng tới cho đến khi bạn yêu cầu sự ấm áp. Nếu bạn muốn nó chuyển đổi theo đồng hồ thay vào đó, hãy thay thế cái đó bằng một profile theo thời gian:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Sau đó khởi động hyprsunset lúc đăng nhập bằng cách thêm `o.launch_on_start("hyprsunset")` vào `~/.config/hypr/autostart.lua`. Cặp 4000K/6500K mà công tắc sử dụng là cố định, vì vậy tệp cấu hình là nơi bạn đến nếu bạn muốn một nhiệt độ khác.

### Không làm phiền

`Super + Ctrl + Alt + ,` tắt tiếng thông báo. Không có toast nào bật lên trong khi nó đang bật, và chỉ báo chuông bị gạch chéo nằm trong thanh để nhắc bạn vì sao màn hình nền đã trở nên yên tĩnh.

Tuy nhiên, không có gì bị mất. Các thông báo bị tắt tiếng sẽ bị giữ lại: đưa vài thông báo gần nhất trở lại màn hình bằng `Super + Shift + Alt + ,`. Xem [thông báo](10-notices.md) để biết phần còn lại.

Ba loại tin nhắn vẫn xuyên qua được: các toast xác nhận của chính Omarchy cho việc bạn vừa làm ("Theme changed", "Screenshot saved"), các cảnh báo quan trọng được gửi từ dòng lệnh, và mã xác minh. Các ứng dụng trò chuyện đánh dấu mọi thứ là quan trọng để ép buộc chen lên trước mặt bạn thì không đạt điều kiện đó.

### Chế độ chờ

Shell của Omarchy sở hữu hành vi chờ, và các mốc thời gian là một khối `idle` cấp cao nhất trong `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Cả hai con số đều là giây được tính từ thời điểm bạn bắt đầu chờ — không phải tính từ nhau. Vì vậy với các giá trị mặc định, trình bảo vệ màn hình xuất hiện sau hai phút rưỡi và màn hình khóa tiếp quản ở phút thứ năm, bất kể trình bảo vệ màn hình có chạy hay không. Lưu tệp và shell sẽ tiếp nhận các mốc thời gian mới ngay lập tức.

Nếu bạn loại bỏ trình bảo vệ màn hình trước thời hạn khóa, điều đó được tính là hoạt động và lần khóa đang chờ sẽ bị hủy. Bạn sẽ không bị khóa ngoài chỉ vì liếc nhìn máy của mình.

Để dừng hoàn toàn việc khóa khi chờ, `Super + Ctrl + I` — hoặc `omarchy toggle idle` — gạt giữ máy thức lên, và chỉ báo tách cà phê xuất hiện trong thanh. Đó là cái cần nhấn trước một buổi thuyết trình dài hoặc một bản build bạn muốn theo dõi. Nhấn nó lần nữa để trở lại bình thường. `omarchy toggle idle status` in trạng thái hiện tại dưới dạng JSON nếu bạn cần nó từ một script.

Đây là về khóa và trình bảo vệ màn hình, không phải về nguồn điện. Tạm ngưng và ngủ đông có thiết lập riêng của chúng trong [chế độ ngủ của hệ thống](36-system-sleep.md).

### Trình bảo vệ màn hình

Trình bảo vệ màn hình của Omarchy là nghệ thuật ASCII chạy qua các hiệu ứng văn bản ngẫu nhiên, một thực thể cho mỗi màn hình. Bất kỳ phím nào hoặc di chuyển chuột đều thoát khỏi nó.

Bạn có thể khởi động nó theo yêu cầu từ _System > Screensaver_ (`Super + Esc`), thứ ép nó xuất hiện ngay cả khi bạn đã tắt trình bảo vệ màn hình khi chờ. Không có phím tắt nào được gán cho nó theo mặc định.

`omarchy toggle screensaver` là thứ tắt cái khi chờ, nếu bạn muốn đi thẳng từ làm việc tới bị khóa thay vào đó. Bất kỳ phím, nhấp chuột, cuộn hoặc di chuyển chuột nào đều đóng nó.

Logo mà nó vẽ là của bạn để thay đổi, dưới _Appearance > Branding > Screensaver_. Tải lên một png hoặc svg và Omarchy chuyển đổi nó thành ASCII. Xem [thương hiệu](41-branding.md).

### Màn hình khóa

`Super + Ctrl + L` khóa máy. Điều đó chạy màn hình khóa từ shell của Omarchy, làm trống màn hình, đặt lại bố cục bàn phím của bạn về bố cục đầu tiên để bạn không gõ mật khẩu của mình bằng bảng chữ cái sai, và — nếu bạn đang chạy nó — khóa 1Password trên đường ra.

Màn hình khóa chấp nhận mật khẩu, và nó cũng sẽ chấp nhận dấu vân tay một khi bạn đã thiết lập một cái. Điều đó, và các cách khác để xác thực, được đề cập trong [xác thực phần cứng](37-hardware-authentication.md).
