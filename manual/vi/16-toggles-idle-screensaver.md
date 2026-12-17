# Công tắc bật/tắt, thời gian rảnh & trình bảo vệ màn hình

Rất nhiều thứ bạn thay đổi hàng ngày thực ra không phải là một cài đặt. Đó là một chế độ bạn bật trong một giờ rồi lại tắt: ánh sáng ban đêm khi bạn làm việc khuya, không làm phiền khi bạn đang thuyết trình, giữ máy luôn thức khi bạn đang xem gì đó. Omarchy gọi chúng là các công tắc bật/tắt, và tất cả đều hoạt động theo cùng một cách: một phím tắt, một mục trong menu, và một lệnh, tất cả đều chạm vào cùng một công tắc.

Chương này cũng đề cập đến những gì xảy ra khi bạn rời khỏi máy: trình bảo vệ màn hình, khóa khi rảnh, và màn hình khóa.

### Menu công tắc bật/tắt

`Super + Ctrl + O` mở trực tiếp _Trigger > Toggle_, hoặc bạn có thể đi đến đó từ menu Omarchy (`Super + Space`). Các công tắc điều chỉnh diện mạo của desktop nằm ngay bên cạnh, trong _Appearance_.

Từ terminal, các công tắc tương tự là `omarchy toggle <thing>`. Chạy `omarchy toggle` riêng lẻ để xem toàn bộ nhóm.

| Công tắc | Phím tắt | Lệnh |
| ------ | ------ | ------- |
| Ánh sáng ban đêm | — | `omarchy toggle nightlight` |
| Tắt tiếng thông báo | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Giữ máy luôn thức (không khóa khi rảnh) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Ghi lại sự cố | — | `omarchy toggle crash-capture` |
| Trình bảo vệ màn hình | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) đồng bộ giao diện | — | `omarchy toggle theme sync` |
| Thanh trên cùng | `Super + Shift + Space` | `omarchy toggle bar` |
| Desktop toàn màn hình (không thanh, không khoảng trống) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Hiệu ứng chuyển động, làm mờ và bóng đổ | — | `omarchy toggle animations` |
| Bàn di chuột | phím `Touchpad Toggle` | `omarchy device touchpad` |
| Màn hình cảm ứng | — | `omarchy device touchscreen` |
| Tạm dừng hệ thống | — | `omarchy toggle suspend` |
| GPU lai | — | `omarchy device gpu hybrid` |

Các công tắc bàn di chuột, màn hình cảm ứng và GPU lai nằm trong _Trigger > Hardware_ (`Super + Ctrl + H`) thay vì trong Toggle, vì chúng chỉ xuất hiện khi bạn thực sự có phần cứng đó. Bàn di chuột hoặc màn hình cảm ứng mà bạn tắt sẽ vẫn tắt sau khi khởi động lại.

_Appearance_ chứa thanh trên cùng (trong _Menu Bar_) và các hiệu ứng chuyển động, cộng với một vài thứ không phải là lệnh `omarchy toggle` nhưng hoạt động giống như vậy: phần trăm pin trên thanh trên cùng, bố cục workspace mặc định, và trong _Windows_, khoảng trống giữa các cửa sổ (`Super + Shift + Backspace`) và tỷ lệ khung hình vuông cho 1 cửa sổ (`Super + Ctrl + Backspace`).

Khi desktop không có GPU để vẽ và phải vẽ bằng CPU thay thế, như trên các máy Mac có GPU chưa được hỗ trợ, trong hầu hết các máy ảo, hoặc khi driver đồ họa không tải được, Omarchy sẽ tắt hiệu ứng chuyển động, làm mờ và bóng đổ trong phiên đó và thông báo cho bạn một lần bằng một thông báo. _Appearance > Animations On_ sẽ bật lại chúng, và Omarchy cũng ghi nhớ điều đó cho các phiên sau.

Để kiểm tra một công tắc từ một script, hãy dùng `omarchy toggle enabled`, lệnh này trả lời bằng mã thoát của nó:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Hầu hết các công tắc là một file cờ trong `~/.local/state/omarchy/toggles/`. Các cờ được đặt tên theo trạng thái tắt (`screensaver-off`, `suspend-off`, `bar-off`), vì vậy sự hiện diện của chúng có nghĩa là tính năng đã bị vô hiệu hóa.

### Các chỉ báo trên thanh trên cùng

Khi một chế độ đang bật, bạn sẽ thấy một ký hiệu nhỏ ở giữa thanh trên cùng, bên cạnh đồng hồ. Nhấp vào nó để tắt chế độ đó. Xem [các chỉ báo](09-the-top-bar.md#indicators) để biết mỗi chỉ báo có nghĩa là gì và cách giữ chúng luôn hiển thị.

### Ánh sáng ban đêm

Ánh sáng ban đêm làm ấm màn hình ở 4000K, và chuyển đổi lại sẽ đưa nó trở về 6500K. Bật nó từ menu công tắc bật/tắt (`Super + Ctrl + O`) hoặc bằng `omarchy toggle nightlight`. Nó được điều khiển bởi một chương trình có tên hyprsunset, chương trình này công tắc sẽ khởi động giúp bạn nếu nó chưa chạy.

Theo mặc định, màn hình vẫn giữ nguyên cho đến khi bạn yêu cầu sự ấm áp. Nếu bạn muốn nó tự chuyển theo đồng hồ, hãy mở _Setup > Config > Hyprsunset_ và thay profile bằng một profile theo thời gian:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Sau đó khởi động hyprsunset khi đăng nhập bằng cách thêm `o.launch_on_start("hyprsunset")` vào `~/.config/hypr/autostart.lua`. Cặp 4000K/6500K được công tắc sử dụng là cố định, vì vậy _Setup > Config > Hyprsunset_ cũng là nơi bạn đến nếu muốn một nhiệt độ màu khác.

### Không làm phiền

`Super + Ctrl + Alt + ,` tắt tiếng thông báo, và chỉ báo hình chuông bị gạch chéo sẽ nằm trên thanh trên cùng khi chế độ đang bật. Không có gì bị mất: các thông báo bị tắt tiếng sẽ được giữ lại, và `Super + Shift + Alt + ,` sẽ đưa vài thông báo gần nhất trở lại màn hình. Xem [tắt tiếng thông báo](12-notices.md#silencing-notifications) để biết những gì vẫn có thể hiển thị.

### Thời gian rảnh

Khi bạn ngừng sử dụng máy, trình bảo vệ màn hình sẽ khởi động sau hai phút rưỡi và màn hình sẽ khóa sau năm phút. Thời gian được cấu hình trong một khối `idle` ở cấp cao nhất trong `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Cả hai con số đều là giây được tính từ thời điểm bạn bắt đầu rảnh, chứ không tính từ nhau. Vì vậy với các giá trị mặc định, màn hình khóa sẽ xuất hiện ở phút thứ năm, bất kể trình bảo vệ màn hình có chạy hay không. Lưu file và shell sẽ áp dụng thời gian mới ngay lập tức.

Nếu bạn tắt trình bảo vệ màn hình trước thời hạn khóa, hành động đó được tính là hoạt động và lệnh khóa đang chờ sẽ bị hủy. Bạn sẽ không bị khóa chỉ vì liếc nhìn máy của mình.

Để dừng hoàn toàn việc khóa khi rảnh, `Super + Ctrl + I` (hoặc `omarchy toggle idle`) sẽ bật chế độ giữ máy luôn thức, và chỉ báo tách cà phê sẽ xuất hiện trên thanh trên cùng. Đó là phím bạn cần nhấn trước một buổi thuyết trình dài hoặc một quá trình build mà bạn muốn theo dõi. Nhấn lại lần nữa để trở lại bình thường. `omarchy toggle idle status` in trạng thái hiện tại dưới dạng JSON nếu bạn cần nó từ một script.

Điều này liên quan đến việc khóa và trình bảo vệ màn hình, không phải về nguồn điện. Chế độ tạm dừng hệ thống và ngủ đông có thiết lập riêng trong [chế độ ngủ của hệ thống](37-system-sleep.md).

### Trình bảo vệ màn hình

Trình bảo vệ màn hình của Omarchy là nghệ thuật ASCII chạy qua các hiệu ứng văn bản ngẫu nhiên, một bản cho mỗi màn hình. Bất kỳ phím nào, cú nhấp chuột, cuộn hoặc di chuyển chuột đều sẽ đóng nó.

Bạn có thể khởi động nó theo yêu cầu từ _System > Screensaver_ (`Super + Esc` mở menu System), điều này buộc nó hiển thị ngay cả khi bạn đã tắt trình bảo vệ màn hình khi rảnh. Theo mặc định, nó không có phím tắt riêng.

`omarchy toggle screensaver` là lệnh tắt trình bảo vệ màn hình khi rảnh, nếu bạn muốn chuyển thẳng từ làm việc sang bị khóa.

Logo mà nó vẽ là của bạn để thay đổi, trong _Appearance > Branding > Screensaver_. Tải lên một file png hoặc svg và Omarchy sẽ chuyển đổi nó thành ASCII. Xem [thương hiệu](42-branding.md).

### Màn hình khóa

`Super + Ctrl + L` khóa máy. Thao tác đó chạy màn hình khóa từ shell của Omarchy, làm trống màn hình hiển thị, đặt lại bố cục bàn phím của bạn về bố cục đầu tiên để bạn không nhập mật khẩu bằng bảng chữ cái sai, và, nếu bạn đang chạy nó, sẽ khóa 1Password khi thoát.

Màn hình khóa nhận mật khẩu, và nó cũng sẽ nhận dấu vân tay sau khi bạn đã thiết lập một dấu vân tay. Điều đó, cùng các cách xác thực khác, được đề cập trong [xác thực bằng phần cứng](38-hardware-authentication.md).
