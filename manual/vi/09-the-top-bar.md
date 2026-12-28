# Thanh trên cùng

Dải nằm dọc phía trên cùng màn hình của bạn là thanh trên cùng. Nó hiển thị các workspace của bạn, đồng hồ, và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mọi biểu tượng trên đó đều mở một bảng nơi bạn thay đổi những thứ đó. Đây là phần duy nhất của desktop luôn hiển thị trên màn hình, vì vậy đáng để biết tất cả những glyph nhỏ đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, các thông báo, các popup âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó khớp theme hoàn hảo với mọi thứ khác và vì sao một bảng mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Mặc định có gì trên đó

Thanh trên cùng có ba phần:

- **Trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo workspace.
- **Giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy.
- **Phải:** khay hệ thống (các biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, agents, bluetooth, âm thanh, mạng, màn hình, và nguồn điện.

![Phía trái của thanh trên cùng: logo Omarchy và các số workspace](images/top-bar-left.webp)
![Phía giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới, và thời tiết](images/top-bar-center.webp)

![Phía phải của thanh trên cùng: khay, rồi agents, bluetooth, âm thanh, màn hình, mạng, và nguồn điện](images/top-bar-right.webp)

Một vài trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở phía bên phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản, và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở phía bên phải trong khi microphone đó được cắm vào.

## Nhấp chuột xung quanh

Hầu như mọi widget đều làm gì đó khi nhấp trái, phải, và giữa, và một số phản hồi với thao tác cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi nhiều thứ hay ho ẩn giấu.

| Widget | Trái | Phải | Giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Chuyển tiêu điểm đến workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước đó |
| Clock | Popup lịch | Chuyển đổi định dạng nhãn | Giữa: bộ chọn múi giờ |
| World clock | Bảng đồng hồ thế giới | Làm mới | Giữa: làm mới |
| Weather | Popup dự báo | Thời tiết đầy đủ dưới dạng thông báo | Giữa: làm mới |
| Audio | Bảng âm thanh | Tắt tiếng | Giữa: bảng · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Network | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Display | Bảng màn hình | — | Cuộn: độ sáng |
| Power | Bảng nguồn điện | Bật/tắt phần trăm pin | — |
| Media | Phát/tạm dừng | Popup ảnh bìa | Giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Bảng Agents | Khởi chạy agent của bạn | Giữa: làm mới mức sử dụng |
| Tray | Di chuột để hiện ngăn kéo | Nhấp phải vào chevron để quản lý | — |
| Omarchy update | Chạy bản cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên cùng của bạn ngay từ đầu. Widget media (thứ đang phát hiện tại, với một track và nghệ sĩ cuộn) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Thêm chúng nếu bạn muốn, như mô tả dưới [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng

Nhấp vào một biểu tượng trên thanh trên cùng mở một bảng, là một popup đúng nghĩa với các thanh trượt, danh sách, và điều hướng bằng bàn phím thay vì một tooltip. Mỗi bảng cũng có một hotkey, vì vậy bạn không bao giờ phải nhắm vào một glyph 16 pixel:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Bật/tắt bảng thứ n trong phần bên phải |

Bluetooth, Audio, Display, và Power cũng nằm trong menu Omarchy dưới _Setup > Hardware_, và Wi-Fi dưới _Setup > Network_, mỗi mục chừng nào biểu tượng của nó còn trên thanh.

Các bảng không phải là màn hình hiển thị thông số. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng tổng, một bộ chọn thiết bị đầu ra, và một bộ trộn theo ứng dụng, vì vậy bạn có thể giảm âm lượng của tab trình duyệt đó mà không chạm vào mọi thứ khác.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được đề cập dưới [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị mức sạc, dung lượng, và tình trạng pin của bạn, và lần ngủ gần nhất đã dùng bao nhiêu pin. Nó vẽ biểu đồ mức pin trong 24 giờ qua và thời gian dùng nguồn điện (di chuột trên một giờ để xem nó đã dùng gì) cùng với thời gian bật màn hình của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần sạc đầy lên 100% cho khi bạn đi du lịch), và chuyển đổi các hồ sơ nguồn điện (nó ghi nhớ một lựa chọn riêng cho pin và AC).
- **Display** hiển thị một màn hình tại một thời điểm, với độ sáng, kích thước chữ, tỷ lệ, độ phân giải, và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng với kích thước tương đối của chúng: kéo một cái bên cạnh cái khác để sắp xếp chúng, nhấp phải vào một cái để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [màn hình](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với số tuần ISO và chuyển đổi tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, vì vậy Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng ghi sai thành phố, nhấp vào nó và nói bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển đến đó, điều này rất tiện khi bạn đi du lịch. Di chuột trên một thành phố và nhấp nút hình người để nói ai sống ở đó: tên thường, hoặc các handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng đều nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` bước tới bảng bên cạnh, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng riêng. Vì vậy con số khớp với biểu tượng bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên cùng chỉ khi bạn cài đặt dịch vụ tương ứng từ _Install > Service_, và cả hai đều làm nhiều hơn việc báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết về chính các dịch vụ.

Bảng **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn rời đi qua đó (cả các máy của bạn và các vùng Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi các file đến nó qua Taildrop, tính năng truyền file của Tailscale, đó là cách nhanh nhất để chuyển một file đến điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` tên của nó, và `d` tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp chuột hơn. Điều tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [mạng](36-networking.md) để biết thêm.

Bảng **Dropbox** xử lý đăng nhập, hiển thị bạn đã dùng bao nhiêu dung lượng lưu trữ, và liệt kê các file đã đồng bộ gần đây.

Xóa một trong hai dịch vụ sẽ gỡ widget của nó khỏi thanh trên cùng.

## Âm thanh và Bluetooth

Hai bảng bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trên thanh trên cùng.

### Kết nối tai nghe, loa, chuột, và bàn phím Bluetooth

1. Đặt thiết bị ở chế độ ghép nối. Đó thường là một lần nhấn giữ lâu nút nguồn hoặc nút Bluetooth của nó cho đến khi một đèn nhấp nháy.
2. Mở bảng Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth tắt, bật nó trong bảng trước.
3. Tìm thiết bị dưới _AVAILABLE_ và nhấn _Pair_.

Chỉ vậy thôi. Thiết bị di chuyển lên _CONNECTED_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần đó. Nó ở lại trong bảng dưới _PAIRED_ trong khi nó vắng mặt, nơi bạn có thể _Connect_ nó bằng tay, _Disconnect_ nó, hoặc _Forget_ nó để bắt đầu lại.

Nếu âm thanh vẫn phát ra từ laptop sau khi tai nghe kết nối, chọn chúng làm đầu ra trong bảng Audio.

### Chọn nơi âm thanh phát ra và đi vào

Bảng Audio có ba phần:

- _OUTPUT_ có âm lượng, và mọi nơi âm thanh có thể đi đến: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một cái để gửi mọi thứ đến đó, bao gồm cả những gì đang phát. AirPods với chống ồn cũng hiển thị pin của chúng và ba chế độ nghe ở đây: _Noiseless_ chặn thế giới bên ngoài, _Adaptive_ điều chỉnh theo nó, và _Transparent_ cho nó vào.
- _INPUT_ làm tương tự cho các microphone.
- _SOURCES_ liệt kê mỗi ứng dụng đang tạo âm thanh ngay lúc này với một âm lượng riêng của nó, vì vậy bạn có thể giảm âm lượng một tab trình duyệt hoặc một game mà không chạm vào phần còn lại. Nó chỉ xuất hiện trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước nhỏ hơn. `Shift + Mute` nhảy tới đầu ra tiếp theo, đó là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có bật không, và những gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị gần đó |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy, và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự các nút của bảng |
| `omarchy audio output switch` | Nhảy tới đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước nhỏ |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [khắc phục sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các glyph trạng thái cho các chế độ bạn đã bật: không làm phiền, đèn đêm, một [lời nhắc](13-reminders.md) đã xếp hàng, một bản ghi màn hình đang hoạt động, và giữ tỉnh, cộng với các cảnh báo, màu đỏ trong hầu hết các theme, trong khi sudo không mật khẩu hoặc [đăng nhập không mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không sẽ tránh đường. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ nằm, và những cái đó mờ hiện ra, vì vậy bạn có thể nhấp vào một cái để bật nó mà không cần biết hotkey của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó lại. Một cái nữa chỉ là trạng thái: một phiên từ xa sáng đỏ trong khi ai đó kết nối đến máy này qua gliff. Các chế độ tự thân được đề cập trong [các nút bật/tắt](16-toggles-idle-screensaver.md).

Trong khi [Omarchy Dictation](15-text-extraction-dictation.md) đang lắng nghe, một microphone xuất hiện trong thanh. Nhấp vào nó để dừng ghi và dán văn bản.

Nếu bạn thích chúng luôn hiển thị, đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [file cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm một số trong chúng, liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, vì vậy các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Bạn không cần mở một file cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Nắm một mảng trống của thanh xung quanh phần giữa và kéo nó về phía một cạnh màn hình khác, và thanh di chuyển đến đó. Trái, phải, trên, hoặc dưới đều hoạt động, và mọi widget đều thích ứng (các thanh dọc quay lại các dạng chỉ biểu tượng nhỏ gọn). Một lần nhấp-và-giữ bắt đầu cùng thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp trái vào cùng khoảng trống đó để chuyển nền thanh từ trong suốt sang dạng kính sang đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt ra để tạo chỗ ở nơi nó sẽ hạ xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở giữa như một nhóm, và các widget ở hai phía của nó treo ở các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ hạ vào hộp, hộp lớn ra để đón widget vào.

Một widget bạn muốn giữ xung quanh nhưng không phải lúc nào cũng hiển thị có thể vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để đón nó. Nó ngồi đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi bảng của nó hiển thị. Kéo nó trở lại thanh để đặt nó lại.

Nếu bạn thích chọn từ một menu, _Appearance > Menu Bar_ có vị trí, và _Background_ chọn cách thanh được vẽ: _Opaque_, _Glassy_ (trong suốt, với thứ phía sau nó bị làm mờ), hoặc _Clear_.

Những thứ tương tự có các lệnh, đó là điều bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc xóa một widget hoàn toàn, sử dụng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Một taskbar hoặc một menu bar

Ba widget nữa được tích hợp sẵn và tắt theo mặc định, cho một thanh hoạt động như thanh trên máy tính bạn đến từ. Chúng hiển thị trên một thanh dọc phía trên hoặc dưới.

| Widget | Nó là gì | Bật nó |
| --- | --- | --- |
| Window list | Các cửa sổ của workspace theo biểu tượng và tiêu đề. Nhấp vào một cái để chuyển tiêu điểm đến nó, hoặc để thu nhỏ cái bạn đang ở; nhấp giữa đóng nó | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Các menu cho ứng dụng bạn đang ở và các cửa sổ của nó, và một menu cho hệ thống khi menu Omarchy không trên thanh | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Phiên bản Omarchy và bộ nhớ còn trống | `omarchy plugin enable omarchy.screen-title` |

Danh sách cửa sổ và menu bar cũng mang các cửa sổ đã thu nhỏ trở lại. Không có cái nào trong hai cái, một dock đang tắt sẽ xuất hiện trong khi một cửa sổ được thu nhỏ.

Menu Omarchy có thể mang một từ bên cạnh logo của nó, chẳng hạn Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh. Các bảng và hotkey vẫn hoạt động, bạn chỉ lấy lại các pixel. Nó cũng nằm trong menu dưới _Appearance > Menu Bar > Hide_.

## File cấu hình

Tất cả được lưu trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản rút gọn:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Mỗi widget là một mục trong một trong năm mảng layout, và các cài đặt của nó nằm inline trên mục đó. Không có file cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (thứ mà nhấp phải chuyển đến), và `verticalFormat` của đồng hồ đều nằm ngay đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo ở hai phía của hộp, đó là cách đồng hồ luôn ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget trong `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, đó là cái được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc file mặc định của Omarchy. Ngay khi bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa file, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào file của bạn, vì vậy các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt layout đã đi kèm trở lại bất cứ khi nào bạn muốn một khởi đầu sạch.

File tương tự cũng giữ các thời gian idle của bạn ở cấp trên cùng, ngoài khóa `bar`. Xem [idle](16-toggles-idle-screensaver.md#idle).
