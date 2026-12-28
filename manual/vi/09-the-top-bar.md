# Thanh trên cùng

Dải dọc theo cạnh trên của màn hình là thanh trên cùng. Nó hiển thị các workspace của bạn, đồng hồ, và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mọi biểu tượng trên đó đều mở ra một bảng nơi bạn thay đổi những thứ đó. Đó là phần duy nhất của desktop luôn hiện trên màn hình, nên rất đáng để biết tất cả những ký hiệu nhỏ bé đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, thông báo, các cửa sổ bật lên về âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó ăn khớp hoàn hảo về giao diện với mọi thứ khác và lý do một bảng mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Những gì có trên đó theo mặc định

Thanh trên cùng có ba phần:

- **Bên trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo workspace.
- **Ở giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy.
- **Bên phải:** khay hệ thống (các biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, các agent, bluetooth, âm thanh, mạng, hiển thị, và nguồn điện.

![Phía bên trái của thanh trên cùng: logo Omarchy và các số workspace](images/top-bar-left.webp)
![Phần giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới, và thời tiết](images/top-bar-center.webp)

![Phía bên phải của thanh trên cùng: khay, rồi agent, bluetooth, âm thanh, hiển thị, mạng, và nguồn điện](images/top-bar-right.webp)

Một vài thứ trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở bên phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản, và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở bên phải trong khi chiếc microphone đó được cắm vào.

## Nhấp chuột xung quanh

Gần như mọi widget đều làm điều gì đó khi nhấp trái, phải, và giữa, và một số còn phản hồi với thao tác cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi rất nhiều thứ hay ho ẩn giấu.

| Widget | Nhấp trái | Nhấp phải | Nhấp giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Tập trung vào workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước đó |
| Clock | Cửa sổ bật lên lịch | Chuyển vòng định dạng nhãn | Nhấp giữa: bộ chọn múi giờ |
| World clock | Bảng đồng hồ thế giới | Làm mới | Nhấp giữa: làm mới |
| Weather | Cửa sổ bật lên dự báo | Thời tiết đầy đủ dưới dạng thông báo | Nhấp giữa: làm mới |
| Audio | Bảng âm thanh | Tắt tiếng | Nhấp giữa: bảng · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Nhấp giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Network | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Display | Bảng hiển thị | — | Cuộn: độ sáng |
| Power | Bảng nguồn điện | Bật/tắt phần trăm pin | — |
| Media | Phát/tạm dừng | Cửa sổ bật lên ảnh bìa | Nhấp giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Bảng Agents | Khởi chạy agent của bạn | Nhấp giữa: làm mới mức sử dụng |
| Tray | Di chuột để lộ ngăn kéo | Nhấp phải vào dấu chevron để quản lý | — |
| Omarchy update | Chạy cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên cùng của bạn ngay từ đầu. Widget media (những gì đang phát hiện tại, với bản nhạc và nghệ sĩ đang cuộn) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Hãy thêm chúng nếu bạn muốn, như mô tả dưới mục [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng

Nhấp vào một biểu tượng trên thanh trên cùng sẽ mở một bảng, vốn là một cửa sổ bật lên đúng nghĩa với các thanh trượt, danh sách, và điều hướng bằng bàn phím chứ không phải một chú thích công cụ. Mỗi bảng cũng có một phím nóng, nên bạn không bao giờ phải nhắm vào một ký hiệu 16 pixel:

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

Bluetooth, Audio, Display, và Power cũng nằm trong menu Omarchy dưới _Setup > Hardware_, và Wi-Fi dưới _Setup > Network_, mỗi mục chừng nào biểu tượng của nó còn ở trên thanh.

Các bảng không phải là màn hình chỉ đọc. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng tổng, một bộ chọn thiết bị đầu ra, và một bộ trộn theo từng ứng dụng, nên bạn có thể giảm âm lượng của đúng tab trình duyệt đó mà không chạm vào mọi thứ còn lại.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được trình bày dưới mục [sound and Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị mức sạc, dung lượng, và tình trạng của pin, và lượng pin mà lần ngủ gần nhất đã dùng. Nó vẽ biểu đồ mức pin trong 24 giờ qua và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần sạc đầy lên 100% khi bạn đi du lịch), và chuyển đổi các hồ sơ nguồn điện (nó ghi nhớ lựa chọn riêng cho pin và AC).
- **Display** hiển thị từng màn hình một, với độ sáng, cỡ chữ, tỷ lệ, độ phân giải, và tần số làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng với kích thước tương đối: kéo một cái bên cạnh một cái khác để sắp xếp chúng, nhấp phải vào một cái để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [monitors](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với số tuần ISO và chuyển bước theo tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và diễn biến ngày của nó. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, nên Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và cho biết bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển tới đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp nút hình người để cho biết ai sống ở đó: tên thông thường, hoặc các handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng đều dùng được bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` bước sang bảng kề bên, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng riêng. Nên con số khớp với biểu tượng mà bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên cùng chỉ khi bạn cài dịch vụ tương ứng từ _Install > Service_, và cả hai đều làm được nhiều hơn là báo cáo trạng thái. Xem [commercial apps & services](22-commercial-apps-services.md) về bản thân các dịch vụ.

Bảng **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn đi ra qua đó (cả máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi các tệp tới nó qua Taildrop, tính năng truyền tệp của Tailscale, vốn là cách nhanh nhất để chuyển một tệp tới điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` tên của nó, và `d` tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp chuột hơn. Việc tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [networking](36-networking.md) để biết thêm.

Bảng **Dropbox** xử lý đăng nhập, hiển thị lượng lưu trữ bạn đã dùng, và liệt kê các tệp đã đồng bộ gần đây.

Gỡ bỏ bất kỳ dịch vụ nào cũng sẽ đưa widget của nó ra khỏi thanh trên cùng.

## Sound and Bluetooth

Hai bảng bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trong thanh trên cùng.

### Kết nối tai nghe, loa, chuột, và bàn phím Bluetooth

1. Đặt thiết bị ở chế độ ghép nối. Đó thường là nhấn giữ lâu nút nguồn hoặc nút Bluetooth của nó cho đến khi đèn nhấp nháy.
2. Mở bảng Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth đang tắt, hãy bật nó trong bảng trước.
3. Tìm thiết bị dưới _AVAILABLE_ và nhấn _Pair_.

Vậy là xong. Thiết bị di chuyển lên _CONNECTED_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó ở lại trong bảng dưới _PAIRED_ trong khi ở xa, nơi bạn có thể _Connect_ nó bằng tay, _Disconnect_ nó, hoặc _Forget_ nó để bắt đầu lại.

Nếu âm thanh vẫn tiếp tục phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong bảng Audio.

### Chọn nơi âm thanh phát ra và đi vào

Bảng Audio có ba phần:

- _OUTPUT_ có âm lượng, và mọi nơi âm thanh có thể đi tới: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một cái để gửi mọi thứ tới đó, kể cả những gì đang phát. AirPods có chống ồn cũng hiển thị pin của chúng và ba chế độ nghe ở đây: _Noiseless_ chặn thế giới bên ngoài, _Adaptive_ điều chỉnh theo nó, và _Transparent_ cho nó lọt vào.
- _INPUT_ làm điều tương tự cho microphone.
- _SOURCES_ liệt kê mỗi ứng dụng đang tạo ra âm thanh ngay lúc này với một âm lượng riêng, nên bạn có thể giảm âm lượng của một tab trình duyệt hoặc một trò chơi mà không chạm vào phần còn lại. Nó chỉ xuất hiện trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước mịn hơn. `Shift + Mute` nhảy tới đầu ra tiếp theo, vốn là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có bật hay không, và những gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị ở gần |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy, và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của bảng |
| `omarchy audio output switch` | Nhảy tới đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước mịn |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [troubleshooting](50-troubleshooting.md).

## Indicators

Cụm nhỏ ở giữa là widget indicators. Đây là các ký hiệu trạng thái cho các chế độ bạn đã bật: không làm phiền, ánh sáng ban đêm, một [reminder](13-reminders.md) đã xếp hàng, một bản ghi màn hình đang hoạt động, và giữ tỉnh, cộng với các cảnh báo đỏ trong khi sudo không cần mật khẩu hoặc [passwordless login](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không thì tránh đường. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ nằm, và những cái đó mờ hiện ra, nên bạn có thể nhấp vào một cái để bật nó mà không cần biết phím nóng của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó trở lại. Một cái nữa chỉ là trạng thái: một phiên từ xa sáng đỏ trong khi ai đó kết nối tới máy này qua gliff. Bản thân các chế độ được trình bày trong [toggles](16-toggles-idle-screensaver.md).

Trong khi [Omarchy Dictation](15-text-extraction-dictation.md) đang lắng nghe, một microphone xuất hiện trong thanh. Nhấp vào nó để dừng ghi và dán văn bản.

Nếu bạn muốn chúng luôn hiển thị, đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [the config file](#the-config-file). Và nếu bạn chỉ quan tâm đến một số trong chúng, hãy liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget indicators, nên các phần khác nhau có thể hiển thị các tập con khác nhau.

## Rearranging the bar

Bạn không cần phải mở một tệp cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Nắm lấy một khoảng trống của thanh quanh phần giữa và kéo nó về một cạnh màn hình khác, và thanh di chuyển tới đó. Trái, phải, trên, hoặc dưới đều được, và mọi widget đều thích ứng (các thanh dọc quay về dạng chỉ có biểu tượng nhỏ gọn). Nhấp và giữ bắt đầu cùng một thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp trái vào cùng khoảng trống đó để chuyển vòng nền thanh từ trong suốt sang mờ kính sang đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt ra để nhường chỗ nơi nó sẽ đáp xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở giữa như một nhóm, và các widget ở hai phía của nó treo vào các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ đáp vào hộp, hộp lớn ra để đón widget vào.

Một widget bạn muốn ở quanh nhưng không phải lúc nào cũng thấy có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để đón nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi bảng của nó đang mở. Kéo nó trở lại ra thanh để đặt nó trở lại.

Nếu bạn muốn chọn từ một menu, _Appearance > Menu Bar_ có vị trí, và _Background_ chọn cách thanh được vẽ: _Opaque_, _Glassy_ (trong suốt, với những gì phía sau nó được làm mờ), hoặc _Clear_.

Những thứ tương tự cũng có các lệnh, vốn là điều bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc loại bỏ một widget hoàn toàn, dùng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết cùng với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### A taskbar or a menu bar

Ba widget nữa được tích hợp sẵn và tắt theo mặc định, cho một thanh hoạt động giống như thanh trên chiếc máy tính bạn đã chuyển từ đó tới. Chúng hiển thị trên một thanh dọc theo trên cùng hoặc dưới cùng.

| Widget | What it is | Turn it on |
| --- | --- | --- |
| Window list | Các cửa sổ của workspace theo biểu tượng và tiêu đề. Nhấp vào một cái để tập trung vào nó, hoặc để thu nhỏ cái bạn đang ở trong; nhấp giữa đóng nó | `omarchy plugin enable omarchy.window-list` |
| Menu bar | Các menu cho ứng dụng bạn đang ở trong và các cửa sổ của nó, và một menu cho hệ thống khi menu Omarchy không ở trên thanh | `omarchy plugin enable omarchy.menu-bar` |
| Screen title | Phiên bản Omarchy và bộ nhớ còn trống | `omarchy plugin enable omarchy.screen-title` |

Danh sách cửa sổ và thanh menu cũng mang các cửa sổ đã thu nhỏ trở lại. Không có cái nào trong hai cái đó, một dock đang tắt sẽ hiện ra trong khi một cửa sổ bị thu nhỏ.

Menu Omarchy có thể mang một từ bên cạnh logo của nó, chẳng hạn như Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Hiding the bar

`Super + Shift + Space` bật/tắt thanh tắt và bật trở lại. Các bảng và phím nóng vẫn tiếp tục hoạt động, bạn chỉ lấy lại được các pixel. Nó cũng nằm trong menu dưới _Appearance > Menu Bar > Hide_.

## The config file

Tất cả được lưu trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản đã cắt gọn:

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

Mỗi widget là một mục trong một trong năm mảng layout, và các cài đặt của nó nằm ngay trên mục đó. Không có tệp cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` của đồng hồ (những gì nhấp phải chuyển vòng tới), và `verticalFormat` đều sống ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo vào hai phía của hộp, vốn là cách đồng hồ luôn ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget trong `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, đó là cái được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc tệp mặc định của Omarchy. Ngay khoảnh khắc bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa tệp, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào tệp của bạn, nên các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt layout được phát hành trở lại bất cứ khi nào bạn muốn một khởi đầu sạch sẽ.

Cùng tệp đó cũng giữ các thời gian idle của bạn ở cấp cao nhất, bên ngoài khóa `bar`. Xem [idle](16-toggles-idle-screensaver.md#idle).
