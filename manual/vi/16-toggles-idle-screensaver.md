# Các công tắc, Idle & Trình bảo vệ màn hình

Phần lớn những gì bạn thay đổi hằng ngày thực ra không phải là một cài đặt. Đó là một chế độ bạn bật trong một giờ rồi lại tắt đi: ánh sáng ban đêm khi bạn làm việc khuya, không làm phiền khi bạn đang thuyết trình, giữ máy thức khi bạn đang xem gì đó. Omarchy gọi chúng là các công tắc, và tất cả đều hoạt động theo cùng một cách: một phím tắt, một mục trong menu, và một lệnh, tất cả đều tác động vào cùng một công tắc.

Chương này cũng đề cập đến những gì xảy ra khi bạn rời khỏi máy: trình bảo vệ màn hình, khóa khi chờ, và màn hình khóa.

### Menu công tắc

`Super + Ctrl + O` mở trực tiếp _Trigger > Toggle_, hoặc bạn có thể đi tới đó từ menu Omarchy (`Super + Space`). Các công tắc cho cách desktop hiển thị nằm ngay bên cạnh, trong _Appearance_.

Từ terminal, các công tắc tương tự là `omarchy toggle <thing>`. Chạy `omarchy toggle` một mình để xem toàn bộ nhóm.

| Công tắc | Phím tắt | Lệnh |
| ------ | ------ | ------- |
| Ánh sáng ban đêm | — | `omarchy toggle nightlight` |
| Tắt tiếng thông báo | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Giữ máy thức (không khóa khi chờ) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Ghi lại sự cố | — | `omarchy toggle crash-capture` |
| Trình bảo vệ màn hình | — | `omarchy toggle screensaver` |
| Đồng bộ theme [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Thanh trên cùng | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop toàn màn hình (không thanh, không khoảng trống) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hiệu ứng động, làm mờ và bóng đổ | — | `omarchy toggle animations` |
| Bàn di chuột | phím `Touchpad Toggle` | `omarchy device touchpad` |
| Màn hình cảm ứng | — | `omarchy device touchscreen` |
| Suspend | — | `omarchy toggle suspend` |
| GPU lai | — | `omarchy device gpu hybrid` |

Các công tắc bàn di chuột, màn hình cảm ứng và GPU lai nằm trong _Trigger > Hardware_ (`Super + Ctrl + H`) thay vì trong Toggle, vì chúng chỉ hiện ra khi bạn thực sự có phần cứng đó. Bàn di chuột hoặc màn hình cảm ứng bạn tắt sẽ vẫn tắt sau khi khởi động lại.

_Appearance_ chứa thanh trên cùng (trong _Menu Bar_) và hiệu ứng động, cùng một vài thứ không phải là lệnh `omarchy toggle` nhưng hoạt động giống như vậy: phần trăm pin trên thanh trên cùng, bố cục workspace mặc định, và trong _Windows_, khoảng trống giữa các cửa sổ (`Super + Shift + Backspace`) và tỉ lệ vuông cho 1 cửa sổ (`Super + Ctrl + Backspace`).

Khi desktop không có GPU để vẽ và phải vẽ bằng CPU thay vào đó, như trên các máy Mac mà GPU chưa được hỗ trợ, trong hầu hết các máy ảo, hoặc khi driver đồ họa không tải được, Omarchy tắt hiệu ứng động, làm mờ và bóng đổ cho phiên đó và thông báo cho bạn một lần. _Appearance > Animations On_ bật chúng trở lại, và Omarchy cũng ghi nhớ điều đó cho các phiên sau.

Để kiểm tra một công tắc từ script, hãy dùng `omarchy toggle enabled`, lệnh này trả lời bằng mã thoát của nó:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Hầu hết các công tắc là một file cờ trong `~/.local/state/omarchy/toggles/`. Các cờ được đặt tên theo trạng thái tắt (`screensaver-off`, `suspend-off`, `bar-off`), vì vậy sự hiện diện của chúng có nghĩa là tính năng đã bị vô hiệu hóa.

### Các chỉ báo trên thanh trên cùng

Khi một chế độ đang bật, bạn sẽ thấy một ký hiệu nhỏ ở giữa thanh trên cùng, cạnh đồng hồ. Nhấp vào đó để tắt chế độ trở lại. Xem [các chỉ báo](09-the-top-bar.md#indicators) để biết mỗi chỉ báo có nghĩa là gì và cách giữ chúng luôn hiển thị.

### Ánh sáng ban đêm

Ánh sáng ban đêm làm màn hình ấm hơn ở 4000K, và chuyển đổi lại sẽ đưa nó trở về 6500K. Bật/tắt nó từ menu công tắc (`Super + Ctrl + O`) hoặc bằng `omarchy toggle nightlight`. Nó được điều khiển bởi một chương trình có tên hyprsunset, chương trình mà công tắc sẽ khởi động cho bạn nếu nó chưa chạy.

Theo mặc định, màn hình vẫn giữ nguyên cho đến khi bạn yêu cầu làm ấm. Nếu bạn muốn nó chuyển đổi theo giờ, hãy mở _Setup > Config > Hyprsunset_ và thay profile bằng một profile theo thời gian:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Sau đó khởi động hyprsunset khi đăng nhập bằng cách thêm `o.launch_on_start("hyprsunset")` vào `~/.config/hypr/autostart.lua`. Cặp 4000K/6500K mà công tắc sử dụng là cố định, vì vậy _Setup > Config > Hyprsunset_ cũng là nơi bạn đến nếu muốn một nhiệt độ khác.

### Không làm phiền

`Super + Ctrl + Alt + ,` tắt tiếng thông báo, và chỉ báo chuông bị gạch chéo nằm trên thanh trên cùng trong khi nó đang bật. Không có gì bị mất: các thông báo bị tắt tiếng sẽ được giữ lại, và `Super + Shift + Alt + ,` đưa vài thông báo gần nhất trở lại màn hình. Xem [tắt tiếng thông báo](12-notices.md#silencing-notifications) để biết những gì vẫn được phép hiện qua.

### Idle

Khi bạn ngừng sử dụng máy, trình bảo vệ màn hình khởi động sau hai phút rưỡi và màn hình khóa sau năm phút. Thời gian được đặt trong một khối `idle` ở cấp cao nhất trong `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Cả hai con số đều là giây tính từ thời điểm bạn bắt đầu chờ, không phải tính từ nhau. Vì vậy với các giá trị mặc định, màn hình khóa sẽ chiếm quyền ở phút thứ năm, dù trình bảo vệ màn hình có chạy hay không. Lưu file và shell sẽ áp dụng thời gian mới ngay lập tức.

Nếu bạn tắt trình bảo vệ màn hình trước thời hạn khóa, điều đó được tính là hoạt động và việc khóa đang chờ sẽ bị hủy. Bạn sẽ không bị khóa ngoài chỉ vì liếc nhìn máy của mình.

Để ngừng khóa khi chờ hoàn toàn, `Super + Ctrl + I` (hoặc `omarchy toggle idle`) bật chế độ giữ máy thức, và chỉ báo tách cà phê xuất hiện trên thanh trên cùng. Đó là phím cần nhấn trước một buổi thuyết trình dài hoặc một bản build bạn muốn theo dõi. Nhấn lại để trở về bình thường. `omarchy toggle idle status` in trạng thái hiện tại dưới dạng JSON nếu bạn cần nó từ một script.

Đây là về khóa và trình bảo vệ màn hình, không phải về nguồn điện. Suspend và ngủ đông có thiết lập riêng trong [chế độ ngủ của hệ thống](37-system-sleep.md).

### Trình bảo vệ màn hình

Trình bảo vệ màn hình của Omarchy là nghệ thuật ASCII chạy qua các hiệu ứng văn bản ngẫu nhiên, mỗi màn hình một bản. Bất kỳ phím, cú nhấp, cuộn hoặc di chuyển chuột nào cũng đóng nó.

Bạn có thể khởi động nó theo yêu cầu từ _System > Screensaver_ (`Super + Esc` mở menu System), menu này buộc nó hiện lên ngay cả khi bạn đã tắt trình bảo vệ màn hình khi chờ. Theo mặc định nó không có phím tắt riêng.

`omarchy toggle screensaver` là lệnh tắt trình bảo vệ màn hình khi chờ, nếu bạn muốn đi thẳng từ làm việc sang bị khóa.

Logo mà nó vẽ là của bạn để thay đổi, trong _Appearance > Branding > Screensaver_. Tải lên một file png hoặc svg và Omarchy chuyển đổi nó thành ASCII. Xem [nhận diện thương hiệu](42-branding.md).

Cái đó có tên là Terminal Effects, và nó là mặc định, nhưng nó không phải là cái duy nhất. Chọn _Medusa_ trong _Appearance > Screensaver_ để có những con sứa trong suốt bơi về phía ánh sáng, với màu sắc của theme của bạn. Chọn một cái sẽ hiển thị nó ngay lập tức.

_Install_ bên dưới danh sách thêm một cái từ một git repository (`omarchy screensaver install <url>`), và _Update_ và _Remove_ xuất hiện khi bạn đã có một vài cái của riêng mình. Hoặc để agent của bạn tạo một cái từ đầu: yêu cầu máy nướng bánh mì bay, một bầu trời sao, hoặc bất cứ thứ gì bạn nhớ một cách trìu mến, và skill omarchy-make-screensaver sẽ lo phần còn lại. Một trình bảo vệ màn hình do người khác tạo là mã chạy trên máy của bạn, giống như một [plugin](46-shell-plugins.md), vì vậy hãy cài đặt từ những người bạn tin tưởng. Trên một máy không có GPU để vẽ, như hầu hết các máy ảo, Omarchy hiển thị Terminal Effects bất kể bạn đã chọn gì.

### Màn hình khóa

`Super + Ctrl + L` khóa máy. Thao tác đó chạy màn hình khóa từ shell Omarchy, làm trống màn hình, đặt lại bố cục bàn phím của bạn về bố cục đầu tiên để bạn không gõ mật khẩu bằng bảng chữ cái sai, và, nếu bạn đang chạy nó, khóa 1Password trên đường ra.

Màn hình khóa chấp nhận mật khẩu, và nó cũng sẽ chấp nhận dấu vân tay khi bạn đã thiết lập một cái. Điều đó, và các cách xác thực khác, được đề cập trong [xác thực phần cứng](38-hardware-authentication.md).
