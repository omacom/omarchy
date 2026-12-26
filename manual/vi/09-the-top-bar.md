# Thanh trên cùng

Dải nằm dọc theo cạnh trên của màn hình là thanh trên cùng. Nó hiển thị các workspace của bạn, đồng hồ, và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mỗi biểu tượng trên đó đều mở một bảng nơi bạn thay đổi những thứ đó. Đó là phần duy nhất của desktop luôn hiện trên màn hình, vì vậy đáng để biết tất cả những glyph nhỏ đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, các thông báo, các popup âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó khớp theme hoàn hảo với mọi thứ khác và lý do một bảng mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Mặc định có gì trên đó

Thanh trên cùng có ba phần:

- **Bên trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo workspace.
- **Ở giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy.
- **Bên phải:** khay hệ thống (các biểu tượng từ những ứng dụng đang chạy), bố cục bàn phím, agents, bluetooth, âm thanh, mạng, màn hình, và nguồn điện.

![Bên trái của thanh trên cùng: logo Omarchy và các số workspace](images/top-bar-left.webp)
![Ở giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới, và thời tiết](images/top-bar-center.webp)

![Bên phải của thanh trên cùng: khay, rồi agents, bluetooth, âm thanh, màn hình, mạng, và nguồn điện](images/top-bar-right.webp)

Một vài thứ trong số đó chỉ hiện lên khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở bên phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản, và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở bên phải trong khi microphone đó đang được cắm vào.

## Nhấp chuột khắp nơi

Gần như mọi widget đều làm gì đó khi nhấp trái, nhấp phải, và nhấp giữa, và nhiều widget phản hồi khi cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi rất nhiều thứ hay ho ẩn giấu.

| Widget | Nhấp trái | Nhấp phải | Nhấp giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Đưa tiêu điểm tới workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước đó |
| Đồng hồ | Popup lịch | Chuyển định dạng nhãn theo vòng lặp | Nhấp giữa: bộ chọn múi giờ |
| Đồng hồ thế giới | Bảng đồng hồ thế giới | Làm mới | Nhấp giữa: làm mới |
| Thời tiết | Popup dự báo | Thời tiết đầy đủ dưới dạng thông báo | Nhấp giữa: làm mới |
| Âm thanh | Bảng âm thanh | Tắt tiếng | Nhấp giữa: bảng · cuộn: âm lượng |
| Microphone | Tắt tiếng micrô | — | Nhấp giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Mạng | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Màn hình | Bảng màn hình | — | Cuộn: độ sáng |
| Nguồn điện | Bảng nguồn điện | Bật/tắt phần trăm pin | — |
| Đa phương tiện | Phát/tạm dừng | Popup ảnh bìa | Nhấp giữa: tiếp theo · cuộn: trước đó/tiếp theo |
| Agents | Bảng Agents | Khởi chạy agent của bạn | Nhấp giữa: làm mới mức sử dụng |
| Khay | Di chuột để hiện ngăn kéo | Nhấp phải vào dấu chevron để quản lý | — |
| Cập nhật Omarchy | Chạy cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên cùng của bạn ngay từ đầu. Widget đa phương tiện (thứ đang phát hiện tại, với một bản nhạc và nghệ sĩ cuộn qua) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Hãy thêm chúng nếu bạn muốn, như được mô tả trong phần [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng

Nhấp vào một biểu tượng trên thanh trên cùng sẽ mở một bảng, đó là một popup đúng nghĩa với các thanh trượt, danh sách, và điều hướng bằng bàn phím chứ không phải một tooltip. Mỗi bảng cũng có một phím tắt, vì vậy bạn không bao giờ phải ngắm vào một glyph 16 pixel:

| Phím tắt | Bảng |
| --- | --- |
| `Super + Ctrl + A` | Âm thanh |
| `Super + Ctrl + N` | Mạng |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Màn hình |
| `Super + Ctrl + P` | Nguồn điện |
| `Super + Ctrl + Alt + D` | Lịch |
| `Super + Ctrl + Alt + E` | Đồng hồ thế giới |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Bật/tắt bảng thứ n trong phần bên phải |

Bluetooth, Audio, Display, và Power cũng nằm trong menu Omarchy dưới _Setup > Hardware_, và Wi-Fi nằm dưới _Setup > Network_, mỗi mục trong chừng nào biểu tượng của nó còn ở trên thanh.

Các bảng không phải là những bảng chỉ để đọc thông số. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng chính, một bộ chọn thiết bị đầu ra, và một bộ trộn theo ứng dụng, vì vậy bạn có thể giảm âm lượng của đúng một tab trình duyệt đó mà không đụng tới mọi thứ khác.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được trình bày trong phần [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị mức sạc, dung lượng, và tình trạng của pin của bạn, và lần ngủ gần nhất đã dùng bao nhiêu pin. Nó vẽ biểu đồ mức pin trong 24 giờ qua và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần nạp đầy tới 100% cho khi bạn đi du lịch), và chuyển đổi các hồ sơ nguồn điện (nó ghi nhớ một lựa chọn riêng cho pin và AC).
- **Display** hiển thị một màn hình tại một thời điểm, với độ sáng, kích thước văn bản, tỷ lệ, độ phân giải, và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ ở dưới hiển thị tất cả chúng với kích thước tương đối của chúng: kéo một màn hình tới cạnh một màn hình khác để sắp xếp chúng, nhấp phải vào một màn hình để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [monitors](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với các số tuần ISO và việc chuyển bước theo tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, vì vậy Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và cho biết bạn đang ở đâu. Chọn một nơi ở một múi giờ khác và đồng hồ hệ thống cũng di chuyển tới đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp vào nút hình người để cho biết ai sống ở đó: tên thường, hoặc các handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng đều dùng được bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` chuyển bước tới bảng kề bên, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng riêng. Vì vậy con số khớp với biểu tượng mà bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên cùng chỉ khi bạn cài đặt dịch vụ tương ứng từ _Install > Service_, và cả hai đều làm được nhiều hơn việc báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết về chính các dịch vụ đó.

Bảng **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn đi ra qua đó (cả các máy của chính bạn và các vùng Mullvad đều hiện lên trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi các file tới nó qua Taildrop, tính năng truyền file của Tailscale, đó là cách nhanh nhất để chuyển một file tới điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` sao chép tên của nó, và `d` sao chép tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp hơn. Việc tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [networking](36-networking.md) để biết thêm.

Bảng **Dropbox** xử lý việc đăng nhập, hiển thị bạn đã dùng bao nhiêu dung lượng lưu trữ, và liệt kê các file được đồng bộ gần đây.

Việc gỡ bỏ một trong hai dịch vụ sẽ đưa widget của nó trở lại khỏi thanh trên cùng.

## Âm thanh và Bluetooth

Hai bảng bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trên thanh trên cùng.

### Kết nối tai nghe, loa, chuột, và bàn phím Bluetooth

1. Đặt thiết bị ở chế độ ghép nối. Đó thường là nhấn giữ lâu vào nút nguồn hoặc nút Bluetooth của nó cho tới khi một đèn nhấp nháy.
2. Mở bảng Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth đang tắt, hãy bật nó trong bảng trước.
3. Tìm thiết bị dưới _AVAILABLE_ và nhấn _Pair_.

Vậy là xong. Thiết bị di chuyển lên _CONNECTED_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó ở lại trong bảng dưới _PAIRED_ trong khi nó ở xa, nơi bạn có thể _Connect_ nó bằng tay, _Disconnect_ nó, hoặc _Forget_ nó để bắt đầu lại.

Nếu âm thanh cứ tiếp tục phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong bảng Audio.

### Chọn nơi âm thanh phát ra và thu vào

Bảng Audio có ba phần:

- _OUTPUT_ có âm lượng, và mọi nơi âm thanh có thể tới: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một nơi để gửi mọi thứ tới đó, kể cả những gì đã đang phát. AirPods có chống ồn cũng hiển thị pin của chúng và ba chế độ nghe ở đây: _Noiseless_ chặn thế giới bên ngoài, _Adaptive_ điều chỉnh theo nó, và _Transparent_ để nó đi vào.
- _INPUT_ làm điều tương tự cho các microphone.
- _SOURCES_ liệt kê mỗi ứng dụng đang tạo ra âm thanh ngay lúc này với một âm lượng riêng của nó, vì vậy bạn có thể giảm âm lượng của một tab trình duyệt hoặc một trò chơi mà không đụng tới phần còn lại. Nó chỉ hiện lên trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước nhỏ hơn. `Shift + Mute` nhảy tới đầu ra tiếp theo, đó là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng micrô.

### Từ terminal

| Lệnh | Tác dụng của nó |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có đang bật không, và thứ gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị ở gần |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy, và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của bảng |
| `omarchy audio output switch` | Nhảy tới đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước nhỏ |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [xử lý sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget indicators. Đây là các glyph trạng thái cho những chế độ bạn đã bật: không làm phiền, ánh sáng ban đêm, một [lời nhắc](13-reminders.md) đang xếp hàng, một bản ghi màn hình đang hoạt động, và giữ máy thức, cộng với các cảnh báo màu đỏ trong khi sudo không cần mật khẩu hoặc [đăng nhập không cần mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và ngược lại thì tránh đường. Di chuột ngay bên cạnh chúng, nơi những chỉ báo không hoạt động sẽ nằm, và những chỉ báo đó hiện mờ dần vào, vì vậy bạn có thể nhấp vào một cái để bật nó mà không cần biết phím tắt của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó trở lại. Một cái nữa chỉ dành cho trạng thái: một phiên từ xa sáng lên màu đỏ trong khi ai đó đang kết nối tới máy này qua gliff. Chính các chế độ được trình bày trong [toggles](16-toggles-idle-screensaver.md).

Nếu bạn muốn chúng luôn hiển thị, hãy đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [file cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm tới một vài trong số chúng, hãy liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget indicators, vì vậy các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Bạn không phải mở một file cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Nắm lấy một khoảng trống của thanh quanh phần giữa và kéo nó về phía một cạnh màn hình khác, và thanh di chuyển tới đó. Trái, phải, trên cùng, hoặc dưới cùng đều hoạt động, và mọi widget đều thích ứng (các thanh dọc quay về các dạng nhỏ gọn chỉ có biểu tượng). Một thao tác nhấp-và-giữ bắt đầu cùng một thao tác kéo đó.
- **Thay đổi nền của nó.** Nhấp đúp chuột trái vào cùng khoảng trống đó để chuyển nền của thanh theo vòng lặp từ trong suốt tới dạng kính tới mờ đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt tách ra để nhường chỗ tại nơi nó sẽ đáp xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì ở trong đó đều ở giữa thành một nhóm, và các widget ở hai phía của nó treo vào các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ đáp xuống trong hộp, hộp phình ra để tiếp nhận widget vào.

Một widget bạn muốn ở quanh nhưng không phải lúc nào cũng trong tầm nhìn có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để tiếp nhận nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, hiện lên mỗi khi ngăn kéo hiện lên, và giữ ngăn kéo của nó mở trong khi bảng của nó đang mở. Kéo nó trở lại ra ngoài lên thanh để đặt nó trở lại.

Nếu bạn muốn chọn từ một menu hơn, _Appearance > Menu Bar_ có vị trí, và _Background_ chọn cách thanh được vẽ: _Opaque_, _Glassy_ (trong suốt, với những gì ở đằng sau nó bị làm mờ), hoặc _Clear_.

Những việc tương tự cũng có lệnh, đó là thứ bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc gỡ bỏ hoàn toàn một widget, hãy dùng các lệnh plugin. `omarchy plugin list` in ra mọi widget mà shell biết cùng với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Một thanh tác vụ hay một thanh menu

Ba widget nữa được tích hợp sẵn và tắt theo mặc định, dành cho một thanh hoạt động giống như thanh trên chiếc máy tính mà bạn đã chuyển từ đó tới. Chúng hiển thị trên một thanh dọc theo trên cùng hoặc dưới cùng.

| Widget | Nó là gì | Bật nó lên |
| --- | --- | --- |
| Window list | Các cửa sổ của workspace theo biểu tượng và tiêu đề. Nhấp vào một cái để đưa tiêu điểm tới nó, hoặc để thu nhỏ cái bạn đang ở trong; nhấp giữa đóng nó | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Các menu cho ứng dụng bạn đang ở trong và các cửa sổ của nó, và một menu cho hệ thống khi menu Omarchy không ở trên thanh | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Phiên bản Omarchy và bộ nhớ còn trống | `omarchy plugin enable omarchy.screen-title` |

Window list và menu bar cũng mang các cửa sổ đã thu nhỏ trở lại, vì vậy với một trong hai thứ đang bật bạn có thể tắt dock và vẫn thu nhỏ được.

Menu Omarchy có thể mang một từ bên cạnh logo của nó, chẳng hạn như Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh tắt đi và trở lại. Các bảng và phím tắt vẫn tiếp tục hoạt động, bạn chỉ lấy lại được các pixel. Nó cũng nằm trong menu dưới _Appearance > Menu Bar > Hide_.

## File cấu hình

Tất cả điều đó được lưu trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản đã cắt gọn:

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

Mỗi widget là một mục trong một trong năm mảng layout, và các cài đặt của nó nằm nội tuyến trên mục đó. Không có file cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (thứ mà nhấp phải chuyển đổi theo vòng lặp tới), và `verticalFormat` của đồng hồ đều sống ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình thành một nhóm. `centerBegin` và `centerEnd` treo vào hai phía của hộp, đó là cách đồng hồ giữ đúng ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget vào `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` cùng `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng khắc sâu: **một khi bạn đã có `shell.json` của riêng mình, đó là cái được tính**. Cho tới khi bạn tùy chỉnh bất cứ thứ gì, shell đọc file mặc định của Omarchy. Ngay khoảnh khắc bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa file, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào file của bạn, vì vậy các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt layout được giao kèm trở lại mỗi khi bạn muốn một khởi đầu sạch sẽ.

Cùng file đó cũng giữ các thời gian idle của bạn ở cấp trên cùng, ngoài khóa `bar`. Xem [idle](16-toggles-idle-screensaver.md#idle).
