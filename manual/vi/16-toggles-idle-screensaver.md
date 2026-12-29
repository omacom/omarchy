# Các công tắc bật/tắt, Chế độ rảnh & Trình bảo vệ màn hình

Rất nhiều thứ bạn thay đổi hằng ngày thực ra không phải là một cài đặt. Đó là một chế độ bạn bật trong một giờ rồi lại tắt: ánh sáng đêm khi bạn làm việc khuya, không làm phiền khi bạn đang thuyết trình, giữ máy thức khi bạn đang xem gì đó. Omarchy gọi những thứ đó là các công tắc bật/tắt, và tất cả đều hoạt động theo cùng một cách: một phím tắt, một mục trong menu, và một lệnh, tất cả đều tác động lên cùng một công tắc.

Chương này cũng đề cập đến những gì xảy ra khi bạn rời máy: trình bảo vệ màn hình, khóa khi rảnh, và màn hình khóa.

### Menu bật/tắt

`Super + Ctrl + O` mở trực tiếp _Trigger > Toggle_, hoặc bạn có thể đi tới đó từ menu Omarchy (`Super + Space`). Các công tắc cho cách màn hình nền hiển thị nằm ngay bên cạnh nó, dưới _Appearance_.

Từ terminal, các công tắc tương tự là `omarchy toggle <thing>`. Chạy `omarchy toggle` riêng mình để xem toàn bộ nhóm.

| Công tắc bật/tắt | Phím tắt | Lệnh |
| ------ | ------ | ------- |
| Ánh sáng đêm | — | `omarchy toggle nightlight` |
| Tắt tiếng thông báo | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Giữ máy thức (không khóa khi rảnh) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Thu thập sự cố | — | `omarchy toggle crash-capture` |
| Trình bảo vệ màn hình | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) đồng bộ giao diện | — | `omarchy toggle theme sync` |
| Thanh trên cùng | `Super + Shift + Space` | `omarchy toggle bar` |
| Màn hình nền toàn màn hình (không thanh, không khoảng trống) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hiệu ứng chuyển động, làm mờ và đổ bóng | — | `omarchy toggle animations` |
| Bàn di chuột | `Touchpad Toggle` key | `omarchy device touchpad` |
| Màn hình cảm ứng | — | `omarchy device touchscreen` |
| Tạm ngừng | — | `omarchy toggle suspend` |
| GPU lai | — | `omarchy device gpu hybrid` |

Các công tắc bàn di chuột, màn hình cảm ứng, và GPU lai nằm dưới _Trigger > Hardware_ (`Super + Ctrl + H`) thay vì dưới Toggle, vì chúng chỉ xuất hiện khi bạn thực sự có phần cứng đó. Bàn di chuột hoặc màn hình cảm ứng mà bạn tắt sẽ vẫn tắt sau khi khởi động lại.

_Appearance_ chứa thanh trên cùng (dưới _Menu Bar_) và các hiệu ứng chuyển động, cộng thêm vài thứ không phải là lệnh `omarchy toggle` nhưng hoạt động tương tự: phần trăm pin trên thanh trên cùng, bố cục workspace mặc định, và dưới _Windows_, khoảng trống giữa các cửa sổ (`Super + Shift + Backspace`) và tỉ lệ vuông 1 cửa sổ (`Super + Ctrl + Backspace`).

Khi màn hình nền không có GPU để vẽ và phải vẽ bằng CPU thay vào đó, như trên các máy Mac mà GPU của chúng chưa được hỗ trợ, trong hầu hết các máy ảo, hoặc khi trình điều khiển đồ họa không tải được, Omarchy sẽ tắt hiệu ứng chuyển động, làm mờ và đổ bóng cho phiên đó và thông báo cho bạn một lần bằng một thông báo. _Appearance > Animations On_ sẽ bật chúng trở lại, và Omarchy cũng ghi nhớ điều đó cho các phiên sau.

Để kiểm tra một công tắc bật/tắt từ script, hãy dùng `omarchy toggle enabled`, lệnh này trả lời bằng mã thoát của nó:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Hầu hết các công tắc bật/tắt là một tệp cờ dưới `~/.local/state/omarchy/toggles/`. Các cờ được đặt tên theo trạng thái tắt (`screensaver-off`, `suspend-off`, `bar-off`), vì vậy sự hiện diện của chúng có nghĩa là tính năng đã bị tắt.

### Các chỉ báo trên thanh trên cùng

Khi một chế độ đang bật, bạn sẽ thấy một ký hiệu nhỏ ở giữa thanh trên cùng bên cạnh đồng hồ. Nhấp vào nó để tắt chế độ trở lại. Xem [các chỉ báo](09-the-top-bar.md#indicators) để biết mỗi ký hiệu có nghĩa gì và cách giữ chúng luôn hiển thị.

### Ánh sáng đêm

Ánh sáng đêm làm ấm màn hình tới 4000K, và bật/tắt nó lại sẽ đưa nó trở về 6500K. Bật nó từ menu bật/tắt (`Super + Ctrl + O`) hoặc bằng `omarchy toggle nightlight`. Nó được điều khiển bởi một chương trình có tên hyprsunset, chương trình mà công tắc bật/tắt sẽ khởi động cho bạn nếu nó chưa chạy.

Theo mặc định, màn hình vẫn không thay đổi cho đến khi bạn yêu cầu sự ấm áp. Nếu bạn muốn nó chuyển đổi theo đồng hồ, hãy mở _Setup > Config > Hyprsunset_ và thay profile bằng một profile theo thời gian:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Sau đó khởi động hyprsunset khi đăng nhập bằng cách thêm `o.launch_on_start("hyprsunset")` vào `~/.config/hypr/autostart.lua`. Cặp 4000K/6500K mà công tắc bật/tắt sử dụng là cố định, vì vậy _Setup > Config > Hyprsunset_ cũng là nơi bạn tới nếu bạn muốn một nhiệt độ khác.

### Không làm phiền

`Super + Ctrl + Alt + ,` tắt tiếng thông báo, và chỉ báo chuông bị gạch chéo nằm trên thanh trên cùng khi nó đang bật. Không có gì bị mất: các thông báo đã tắt tiếng sẽ bị giữ lại, và `Super + Shift + Alt + ,` đưa vài thông báo cuối cùng trở lại màn hình. Xem [tắt tiếng thông báo](12-notices.md#silencing-notifications) để biết những gì vẫn được hiển thị.

### Chế độ rảnh

Khi bạn ngừng sử dụng máy, trình bảo vệ màn hình khởi động sau hai phút rưỡi và màn hình khóa sau năm phút. Các thời gian là một khối `idle` ở cấp cao nhất trong `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Cả hai số đều là giây tính từ thời điểm bạn bắt đầu rảnh, không phải tính từ nhau. Vì vậy với các mặc định, màn hình khóa sẽ tiếp quản ở phút thứ năm, dù trình bảo vệ màn hình có chạy hay không. Lưu tệp và shell sẽ áp dụng các thời gian mới ngay lập tức.

Nếu bạn tắt trình bảo vệ màn hình trước thời hạn khóa, điều đó được tính là hoạt động và việc khóa đang chờ sẽ bị hủy. Bạn sẽ không bị khóa ngoài vì liếc nhìn máy của mình.

Để ngừng khóa khi rảnh hoàn toàn, `Super + Ctrl + I` (hoặc `omarchy toggle idle`) bật giữ máy thức, và chỉ báo tách cà phê xuất hiện trên thanh trên cùng. Đó là nút cần nhấn trước một buổi thuyết trình dài hoặc một bản build bạn muốn theo dõi. Nhấn lại để trở về bình thường. `omarchy toggle idle status` in trạng thái hiện tại dưới dạng JSON nếu bạn cần nó từ script.

Đây là về khóa và trình bảo vệ màn hình, không phải về nguồn điện. Tạm ngừng và ngủ đông có cài đặt riêng trong [chế độ ngủ của hệ thống](37-system-sleep.md).

### Trình bảo vệ màn hình

Trình bảo vệ màn hình của Omarchy là nghệ thuật ASCII chạy qua các hiệu ứng văn bản ngẫu nhiên, một phiên bản cho mỗi màn hình. Bất kỳ phím, nhấp chuột, cuộn hoặc di chuyển chuột nào cũng đóng nó.

Bạn có thể khởi động nó theo yêu cầu từ _System > Screensaver_ (`Super + Esc` mở menu System), việc này buộc nó hiển thị ngay cả khi bạn đã tắt trình bảo vệ màn hình khi rảnh. Theo mặc định nó không có phím tắt riêng.

`omarchy toggle screensaver` là thứ tắt trình bảo vệ khi rảnh, nếu bạn muốn đi thẳng từ làm việc tới bị khóa.

Logo mà nó vẽ là của bạn để thay đổi, dưới _Appearance > Branding > Screensaver_. Tải lên một png hoặc svg và Omarchy chuyển đổi nó thành ASCII. Xem [thương hiệu](42-branding.md).

Cái đó được gọi là Terminal Effects, và nó là mặc định, nhưng nó không phải là cái duy nhất. Chọn _Medusa_ dưới _Appearance > Screensaver_ cho những con sứa trong suốt bơi về phía ánh sáng, với màu sắc của giao diện của bạn. Chọn một cái sẽ hiển thị nó ngay lập tức.

_Install_ bên dưới danh sách thêm một cái từ một git repository (`omarchy screensaver install <url>`), và _Update_ và _Remove_ xuất hiện khi bạn có một số của riêng mình. Hoặc nhờ agent của bạn tạo một cái từ đầu: yêu cầu máy nướng bánh bay, một bầu trời sao, hoặc bất cứ thứ gì bạn nhớ một cách trìu mến, và kỹ năng omarchy-make-screensaver sẽ đảm nhiệm từ đó. Một trình bảo vệ màn hình do người khác tạo là mã chạy trên máy của bạn, giống như một [plugin](46-shell-plugins.md), vì vậy hãy cài đặt từ những người bạn tin tưởng. Trên một máy không có GPU để vẽ, như hầu hết các VM, Omarchy hiển thị Terminal Effects bất kể bạn đã chọn gì.

### Màn hình khóa

`Super + Ctrl + L` khóa máy. Điều đó chạy màn hình khóa từ shell Omarchy, làm trống màn hình, đặt lại bố cục bàn phím của bạn về bố cục đầu tiên để bạn không gõ mật khẩu của mình bằng bảng chữ cái sai, và, nếu bạn đang chạy nó, khóa 1Password trên đường ra.

Màn hình khóa nhận một mật khẩu, và nó cũng sẽ nhận một dấu vân tay khi bạn đã thiết lập một cái. Điều đó, và các cách khác để xác thực, được đề cập trong [xác thực phần cứng](38-hardware-authentication.md).

`omarchy lock screen layout` chọn cách nó hiển thị: `field` cho trường mật khẩu đơn độc, `clock` cho một đồng hồ lớn phía trên nó, `corner` cho một đồng hồ nhỏ ở góc, hoặc `splash` cho cùng một màn hình mở khóa ổ đĩa của bạn. `omarchy lock screen blur off` để hình nền sắc nét, và `omarchy-shell lock preview` hiển thị kết quả mà không khóa. Một số giao diện mang theo màn hình khóa riêng của chúng, và của bạn sẽ trở lại khi bạn chuyển sang giao diện tiếp theo.
