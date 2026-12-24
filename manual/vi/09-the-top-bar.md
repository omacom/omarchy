# Thanh trên cùng

Dải dọc theo cạnh trên của màn hình là thanh trên cùng. Nó hiển thị các workspace của bạn, đồng hồ, và trạng thái của âm thanh, mạng, pin và phần còn lại, và mọi biểu tượng trên đó đều mở một panel nơi bạn thay đổi những thứ đó. Đó là mảnh duy nhất của desktop luôn luôn hiện trên màn hình, nên rất đáng để biết tất cả những glyph nhỏ bé đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, thông báo, các popup âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó khớp theme hoàn hảo với mọi thứ còn lại và lý do một panel mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Mặc định có gì trên đó

Thanh trên cùng có ba phần:

- **Trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo workspace.
- **Giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy.
- **Phải:** khay hệ thống (các biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, agents, bluetooth, audio, network, display, và power.

![Phía trái của thanh trên cùng: logo Omarchy và các số workspace](images/top-bar-left.webp)
![Phía giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới, và thời tiết](images/top-bar-center.webp)

![Phía phải của thanh trên cùng: khay, rồi agents, bluetooth, audio, display, network, và power](images/top-bar-right.webp)

Một vài trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở phía phải trong khi webcam của bạn đang được sử dụng, với gamma, contrast, và saturation cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở phía phải trong khi microphone đó được cắm vào.

## Nhấp chuột xung quanh

Gần như mọi widget đều làm gì đó khi nhấp trái, phải, và giữa, và một số phản hồi với thao tác cuộn. Đây là phần mọi người bỏ lỡ: các nút phải và giữa là nơi rất nhiều thứ hay ho ẩn giấu.

| Widget | Trái | Phải | Giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Đưa focus vào workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước đó |
| Clock | Popup lịch | Chuyển vòng định dạng nhãn | Giữa: bộ chọn múi giờ |
| World clock | Panel đồng hồ thế giới | Làm mới | Giữa: làm mới |
| Weather | Popup dự báo | Thời tiết đầy đủ dưới dạng thông báo | Giữa: làm mới |
| Audio | Panel Audio | Tắt tiếng | Giữa: panel · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Giữa: panel audio · cuộn: âm lượng đầu vào |
| Network | Panel Network | — | — |
| Bluetooth | Panel Bluetooth | Bật/tắt radio | — |
| Display | Panel Display | — | Cuộn: độ sáng |
| Power | Panel Power | Bật/tắt phần trăm pin | — |
| Media | Phát/tạm dừng | Popup ảnh bìa | Giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Panel Agents | Khởi chạy agent của bạn | Giữa: làm mới mức sử dụng |
| Tray | Di chuột để lộ ngăn kéo | Nhấp phải vào chevron để quản lý | — |
| Omarchy update | Chạy bản cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên cùng của bạn ngay từ đầu. Widget media (thứ đang phát lúc này, với một track và nghệ sĩ cuộn) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Thêm chúng nếu bạn muốn, như được mô tả trong [sắp xếp lại thanh](#rearranging-the-bar).

## Các panel

Nhấp vào một biểu tượng trên thanh trên cùng mở một panel, đó là một popup đúng nghĩa với các thanh trượt, danh sách, và điều hướng bằng bàn phím thay vì một tooltip. Mỗi panel cũng có một hotkey, nên bạn không bao giờ phải ngắm vào một glyph 16-pixel:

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
| `Super + Ctrl + 1-9` | Bật/tắt panel thứ n trong phần bên phải |

Các panel không phải là các bản đọc chỉ số. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng tổng, một bộ chọn thiết bị đầu ra, và một mixer theo từng ứng dụng, nên bạn có thể giảm âm lượng của đúng tab trình duyệt đó mà không động vào mọi thứ còn lại.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với connect/disconnect và mức pin. Ghép nối một thiết bị mới được trình bày trong [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị mức sạc, dung lượng, và sức khỏe của pin của bạn, và lần sleep trước đã dùng bao nhiêu pin. Nó vẽ biểu đồ mức pin trong 24 giờ qua và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian bật màn hình của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần nạp đầy tới 100% cho khi bạn đi du lịch), và chuyển đổi các power profile (nó ghi nhớ lựa chọn riêng cho pin và AC).
- **Display** hiển thị một màn hình tại một thời điểm, với độ sáng, kích thước chữ, scale, độ phân giải, và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng theo kích thước tương đối của chúng: kéo một cái bên cạnh một cái khác để sắp xếp chúng, nhấp phải vào một cái để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [màn hình](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với số tuần ISO và chuyển bước theo tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra như thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, nên Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và cho biết bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển tới đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp nút hình người để cho biết ai sống ở đó: tên thường, hoặc handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi panel đều tiếp nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` chuyển bước tới panel kề bên, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các panel từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có panel riêng. Nên con số khớp với biểu tượng mà bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên cùng chỉ một khi bạn cài đặt dịch vụ tương ứng từ _Install > Service_, và cả hai đều làm nhiều hơn việc báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết về chính các dịch vụ.

Panel **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn đi ra qua đó (cả các máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi file tới nó qua Taildrop, tính năng truyền file của Tailscale, đó là cách nhanh nhất để chuyển một file tới điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` tên của nó, và `d` tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp hơn. Điều tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [mạng](36-networking.md) để biết thêm.

Panel **Dropbox** xử lý đăng nhập, hiển thị bạn đã dùng bao nhiêu dung lượng lưu trữ, và liệt kê các file đã đồng bộ gần đây.

Gỡ bỏ một trong hai dịch vụ sẽ đưa widget của nó ra khỏi thanh trên cùng trở lại.

## Âm thanh và Bluetooth

Hai panel bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trong thanh trên cùng.

### Kết nối tai nghe, loa, chuột, và bàn phím Bluetooth

1. Đặt thiết bị vào chế độ ghép nối. Đó thường là nhấn giữ lâu vào nút nguồn hoặc nút Bluetooth của nó cho đến khi một đèn nhấp nháy.
2. Mở panel Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth tắt, hãy bật nó trong panel trước.
3. Tìm thiết bị dưới _AVAILABLE_ và nhấn _Pair_.

Chỉ vậy thôi. Thiết bị di chuyển lên _CONNECTED_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó ở lại trong panel dưới _PAIRED_ trong khi nó ở xa, nơi bạn có thể _Connect_ nó bằng tay, _Disconnect_ nó, hoặc _Forget_ nó để bắt đầu lại.

Nếu âm thanh vẫn tiếp tục phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong panel Audio.

### Chọn nơi âm thanh phát ra và đi vào

Panel Audio có ba phần:

- _OUTPUT_ có âm lượng, và mọi nơi âm thanh có thể đi tới: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một cái để gửi mọi thứ tới đó, kể cả những gì đang phát.
- _INPUT_ làm điều tương tự cho microphone.
- _SOURCES_ liệt kê mỗi ứng dụng đang phát ra âm thanh ngay lúc này với âm lượng riêng của nó, nên bạn có thể giảm âm lượng của một tab trình duyệt hoặc một game mà không động vào phần còn lại. Nó chỉ xuất hiện trong khi có gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước mịn hơn. `Shift + Mute` nhảy tới đầu ra tiếp theo, đó là cách nhanh để lật giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Lệnh | Nó làm gì |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có bật hay không, và cái gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị gần đó |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy, và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của panel |
| `omarchy audio output switch` | Nhảy tới đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước mịn |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [khắc phục sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các glyph trạng thái cho các chế độ bạn đã bật: không làm phiền, đèn đêm, một [lời nhắc](13-reminders.md) đã xếp hàng, một bản ghi màn hình đang hoạt động, và giữ thức, cộng với các cảnh báo đỏ trong khi sudo không mật khẩu hoặc [đăng nhập không mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không thì tránh đường. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ nằm, và những cái đó mờ hiện ra, nên bạn có thể nhấp vào một cái để bật nó mà không cần biết hotkey của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó trở lại. Một cái nữa chỉ là trạng thái: một phiên từ xa sáng đỏ trong khi ai đó đang kết nối tới máy này qua gliff. Chính các chế độ được trình bày trong [các nút bật/tắt](16-toggles-idle-screensaver.md).

Nếu bạn muốn chúng luôn hiển thị, đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [file cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm tới một số trong chúng, hãy liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, nên các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Bạn không phải mở một file cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Giữ một mảng trống của thanh quanh khu vực giữa và kéo nó về phía một cạnh màn hình khác, và thanh di chuyển tới đó. Trái, phải, trên, hoặc dưới đều hoạt động, và mọi widget đều thích ứng (các thanh dọc quay về các dạng chỉ có biểu tượng gọn nhẹ). Một thao tác nhấp-và-giữ bắt đầu cùng một thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp trái vào cùng khoảng trống đó để chuyển vòng nền thanh từ trong suốt tới kính mờ tới mờ đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt tách ra để nhường chỗ nơi nó sẽ hạ xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều giữ ở giữa như một nhóm, và các widget ở hai phía của nó treo vào các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường kẻ ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ hạ xuống trong hộp, hộp lớn ra để nhận widget vào.

Một widget bạn muốn có quanh đây nhưng không phải lúc nào cũng hiện trong tầm nhìn có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để nhận nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi panel của nó đang hiện. Kéo nó trở lại ra thanh để đặt nó trở lại.

Nếu bạn thích chọn từ một menu hơn, _Appearance > Menu Bar_ có vị trí, và _Background_ chọn cách thanh được vẽ: _Opaque_, _Glassy_ (trong suốt, với những gì phía sau nó bị làm mờ), hoặc _Clear_.

Những điều tương tự có các lệnh, đó là điều bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc loại bỏ một widget hoàn toàn, sử dụng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết kèm theo id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh tắt và bật trở lại. Các panel và hotkey vẫn hoạt động, bạn chỉ lấy lại các pixel. Nó cũng có trong menu dưới _Appearance > Menu Bar > Hide_.

## File cấu hình

Tất cả được lưu trữ trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản đã cắt gọn:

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

Mọi widget là một mục trong một trong năm mảng layout, và các cài đặt của nó nằm inline trên mục đó. Không có file cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (định dạng mà nhấp phải chuyển vòng tới), và `verticalFormat` của đồng hồ đều sống ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo vào hai phía của hộp, đó là cách đồng hồ giữ ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget trong `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, đó là cái được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc file mặc định của Omarchy. Ngay khoảnh khắc bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa file, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào file của bạn, nên các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt layout đã xuất xưởng trở lại bất cứ khi nào bạn muốn một khởi đầu sạch.

File tương tự cũng giữ các thời gian idle của bạn ở cấp cao nhất, ngoài khóa `bar`. Xem [idle](16-toggles-idle-screensaver.md#idle).
