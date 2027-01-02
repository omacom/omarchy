# Thanh trên cùng

Dải dọc phía trên màn hình của bạn là thanh trên cùng. Nó hiển thị các workspace, đồng hồ và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mọi biểu tượng trên đó đều mở một bảng điều khiển nơi bạn thay đổi những thứ đó. Đây là phần duy nhất của desktop luôn hiển thị trên màn hình, vì vậy bạn nên biết tất cả những ký hiệu nhỏ đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, thông báo, các cửa sổ bật lên cho âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó có giao diện khớp hoàn hảo với mọi thứ còn lại và lý do một bảng điều khiển mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Mặc định có gì trên đó

Thanh trên cùng có ba phần:

- **Trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo workspace.
- **Giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết và huy hiệu cập nhật Omarchy.
- **Phải:** khay hệ thống (các biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, agents, bluetooth, âm thanh, mạng, màn hình và nguồn. Khi nhiều người [dùng chung máy tính](49-security.md#sharing-a-computer), sẽ có một biểu tượng để chuyển đổi giữa họ ở cuối.

![Phía trái của thanh trên cùng: logo Omarchy và các số workspace](images/top-bar-left.webp)
![Phần giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới và thời tiết](images/top-bar-center.webp)

![Phía phải của thanh trên cùng: khay, rồi agents, bluetooth, âm thanh, màn hình, mạng và nguồn](images/top-bar-right.webp)

Một vài trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở phía bên phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở phía bên phải trong khi microphone đó được cắm vào.

## Nhấp chuột khắp nơi

Gần như mọi widget đều làm gì đó khi nhấp chuột trái, phải và giữa, và một số widget phản hồi khi cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi nhiều thứ hay ho ẩn giấu.

| Widget | Nhấp trái | Nhấp phải | Nhấp giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Chuyển tiêu điểm đến workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước đó |
| Đồng hồ | Cửa sổ bật lên lịch | Chuyển đổi định dạng nhãn | Nhấp giữa: bộ chọn múi giờ |
| Đồng hồ thế giới | Bảng đồng hồ thế giới | Làm mới | Nhấp giữa: làm mới |
| Thời tiết | Cửa sổ bật lên dự báo | Thời tiết đầy đủ dưới dạng thông báo | Nhấp giữa: làm mới |
| Âm thanh | Bảng âm thanh | Tắt tiếng | Nhấp giữa: bảng điều khiển · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Nhấp giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Mạng | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Màn hình | Bảng màn hình | — | Cuộn: độ sáng |
| Nguồn | Bảng nguồn | Bật/tắt phần trăm pin | — |
| Phương tiện | Phát/tạm dừng | Cửa sổ bật lên ảnh bìa | Nhấp giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Bảng Agents | Khởi chạy agent của bạn | Nhấp giữa: làm mới mức sử dụng |
| Khay | Di chuột để lộ ngăn kéo | Nhấp phải vào dấu chevron để quản lý | — |
| Cập nhật Omarchy | Chạy bản cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên cùng của bạn ngay từ đầu. Widget phương tiện (những gì đang phát hiện tại, với một bản nhạc và nghệ sĩ đang cuộn) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Hãy thêm chúng nếu bạn muốn, như được mô tả trong [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng điều khiển

Nhấp vào một biểu tượng trên thanh trên cùng sẽ mở một bảng điều khiển, đây là một cửa sổ bật lên đúng nghĩa với các thanh trượt, danh sách và điều hướng bằng bàn phím thay vì một chú thích công cụ. Mỗi bảng cũng có một phím tắt, vì vậy bạn không bao giờ phải ngắm vào một ký hiệu 16 pixel:

| Phím tắt | Bảng điều khiển |
| --- | --- |
| `Super + Ctrl + A` | Âm thanh |
| `Super + Ctrl + N` | Mạng |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Màn hình |
| `Super + Ctrl + P` | Nguồn |
| `Super + Ctrl + Alt + D` | Lịch |
| `Super + Ctrl + Alt + E` | Đồng hồ thế giới |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Bật/tắt bảng điều khiển thứ n trong phần bên phải |

Bluetooth, Âm thanh, Màn hình và Nguồn cũng nằm trong menu Omarchy dưới _Setup > Hardware_, và Wi-Fi dưới _Setup > Network_, mỗi mục xuất hiện chừng nào biểu tượng của nó còn trên thanh.

Các bảng điều khiển không phải là màn hình hiển thị chỉ để xem. Chúng là nơi bạn thực sự làm việc đó:

- **Âm thanh** có một thanh trượt âm lượng chính, một bộ chọn thiết bị đầu ra và một bộ trộn theo từng ứng dụng, vì vậy bạn có thể giảm âm lượng của tab trình duyệt đó mà không động đến mọi thứ còn lại.
- **Mạng** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được trình bày trong [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Nguồn** hiển thị mức sạc, dung lượng và tình trạng pin của bạn, và giấc ngủ trước đã dùng bao nhiêu pin. Nó vẽ biểu đồ 24 giờ qua của mức pin và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần sạc đầy lên 100% cho những lúc bạn đi du lịch), và chuyển đổi các cấu hình nguồn (nó ghi nhớ một lựa chọn riêng cho pin và AC).
- **Màn hình** hiển thị từng màn hình một, với độ sáng, kích thước văn bản, tỷ lệ, độ phân giải và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng với kích thước tương đối của chúng: kéo một màn hình đến cạnh một màn hình khác để sắp xếp chúng, nhấp chuột phải vào một màn hình để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [màn hình](34-monitors.md) để biết thêm.
- **Đồng hồ** mở một lưới tháng với các số tuần ISO và chuyển đổi tháng.
- **Đồng hồ thế giới** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra như thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, vì vậy Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và cho biết bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển đến đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp vào nút hình người để cho biết ai sống ở đó: tên thông thường, hoặc các tên người dùng GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng điều khiển đều nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` chuyển sang bảng điều khiển kề bên, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng điều khiển từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng điều khiển riêng. Vì vậy con số khớp với biểu tượng mà bạn sẽ trỏ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên cùng chỉ khi bạn cài đặt dịch vụ tương ứng từ _Install > Service_, và cả hai đều làm nhiều hơn việc báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết về chính các dịch vụ.

Bảng điều khiển **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn đi ra qua đó (cả máy của bạn và các khu vực Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi các tệp đến nó qua Taildrop, tính năng truyền tệp của Tailscale, đây là cách nhanh nhất để chuyển một tệp đến điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` sao chép tên của nó, và `d` sao chép tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp chuột hơn. Việc tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [mạng](36-networking.md) để biết thêm.

Bảng điều khiển **Dropbox** xử lý đăng nhập, hiển thị bạn đã dùng bao nhiêu dung lượng lưu trữ, và liệt kê các tệp đã đồng bộ gần đây.

Việc gỡ bỏ một trong hai dịch vụ sẽ đưa widget của nó trở lại khỏi thanh trên cùng.

## Âm thanh và Bluetooth

Hai bảng điều khiển bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Âm thanh trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trên thanh trên cùng.

### Kết nối tai nghe, loa, chuột và bàn phím Bluetooth

1. Đặt thiết bị vào chế độ ghép nối. Đó thường là một lần nhấn lâu vào nút nguồn hoặc nút Bluetooth của nó cho đến khi một đèn nhấp nháy.
2. Mở bảng Bluetooth với `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth tắt, hãy bật nó trong bảng trước.
3. Tìm thiết bị dưới _AVAILABLE_ và nhấn _Pair_.

Vậy là xong. Thiết bị di chuyển lên _CONNECTED_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó vẫn ở trong bảng dưới _PAIRED_ khi nó ở xa, nơi bạn có thể _Connect_ nó bằng tay, _Disconnect_ nó, hoặc _Forget_ nó để bắt đầu lại.

Nếu âm thanh vẫn phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong bảng Âm thanh.

### Chọn nơi âm thanh phát ra và thu vào

Bảng Âm thanh có ba phần:

- _OUTPUT_ có âm lượng, và mọi nơi âm thanh có thể đi đến: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một nơi để gửi mọi thứ đến đó, bao gồm cả những gì đã đang phát. AirPods với chống ồn cũng hiển thị pin của chúng và ba chế độ nghe ở đây: _Noiseless_ chặn thế giới bên ngoài, _Adaptive_ điều chỉnh theo nó, và _Transparent_ cho nó lọt vào.
- _INPUT_ làm điều tương tự cho microphone.
- _SOURCES_ liệt kê mỗi ứng dụng đang tạo ra âm thanh ngay lúc này với một âm lượng riêng, vì vậy bạn có thể giảm âm lượng một tab trình duyệt hoặc một trò chơi mà không động đến phần còn lại. Nó chỉ xuất hiện trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước nhỏ hơn. `Shift + Mute` nhảy sang đầu ra tiếp theo, đây là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Lệnh | Nó làm gì |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có bật hay không, và những gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị ở gần |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của bảng điều khiển |
| `omarchy audio output switch` | Nhảy sang đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước nhỏ |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [khắc phục sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các ký hiệu trạng thái cho các chế độ bạn đã bật: không làm phiền, đèn đêm, một [lời nhắc](13-reminders.md) đã xếp hàng, một bản ghi màn hình đang hoạt động, và giữ máy thức, cộng với các cảnh báo, màu đỏ trong hầu hết các giao diện, trong khi sudo không cần mật khẩu hoặc [đăng nhập không cần mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không thì tránh đường. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ ngồi, và những chỉ báo đó mờ hiện ra, vì vậy bạn có thể nhấp vào một cái để bật nó mà không cần biết phím tắt của nó. Nhấp vào một chỉ báo đang hoạt động sẽ tắt nó trở lại. Một chỉ báo nữa chỉ để hiển thị trạng thái: một phiên từ xa sáng lên màu đỏ trong khi ai đó kết nối đến máy này qua gliff. Chính các chế độ được trình bày trong [các công tắc bật/tắt](16-toggles-idle-screensaver.md).

Trong khi [Omarchy Dictation](15-text-extraction-dictation.md) đang lắng nghe, một microphone xuất hiện trong thanh. Nhấp vào nó để dừng ghi và dán văn bản.

Nếu bạn muốn chúng luôn hiển thị, hãy đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [tệp cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm đến một số trong chúng, hãy liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, vì vậy các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Bạn không cần phải mở một tệp cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Nắm lấy một khoảng trống của thanh quanh phần giữa và kéo nó về phía một cạnh màn hình khác, và thanh sẽ di chuyển đến đó. Trái, phải, trên hoặc dưới đều hoạt động, và mọi widget đều thích ứng (các thanh dọc quay lại dạng chỉ biểu tượng nhỏ gọn). Một lần nhấp và giữ bắt đầu cùng một thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp chuột trái vào cùng khoảng trống đó để chuyển đổi nền thanh từ trong suốt sang mờ kính sang đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt ra để tạo chỗ nơi nó sẽ hạ xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở giữa như một nhóm, và các widget ở hai phía của nó treo vào các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ hạ xuống trong hộp, hộp sẽ lớn ra để đón widget vào.

Một widget bạn muốn ở quanh nhưng không phải lúc nào cũng trong tầm nhìn có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để đón nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi bảng điều khiển của nó đang bật. Kéo nó trở lại ra thanh để đặt nó trở lại.

Nếu bạn muốn chọn từ một menu hơn, _Appearance > Menu Bar_ có vị trí, và _Background_ chọn cách thanh được vẽ: _Opaque_, _Glassy_ (trong suốt, với những gì phía sau nó bị làm mờ), hoặc _Clear_.

Những điều tương tự cũng có các lệnh, đây là những gì bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc gỡ bỏ một widget hoàn toàn, hãy dùng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết cùng với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Một thanh tác vụ hoặc một thanh menu

Ba widget nữa được tích hợp sẵn và tắt theo mặc định, cho một thanh hoạt động giống như thanh trên máy tính bạn đã chuyển từ đó đến. Chúng hiển thị trên một thanh dọc phía trên hoặc phía dưới.

| Widget | Nó là gì | Bật nó |
| --- | --- | --- |
| Danh sách cửa sổ | Các cửa sổ của workspace theo biểu tượng và tiêu đề. Nhấp vào một cửa sổ để chuyển tiêu điểm đến nó, hoặc để thu nhỏ cửa sổ bạn đang ở; nhấp giữa đóng nó | `omarchy plugin enable omarchy.window-list` |
| Thanh menu | Các menu cho ứng dụng bạn đang ở và các cửa sổ của nó, và một menu cho hệ thống khi menu Omarchy không ở trên thanh | `omarchy plugin enable omarchy.menu-bar` |
| Tiêu đề màn hình | Phiên bản Omarchy và bộ nhớ còn trống | `omarchy plugin enable omarchy.screen-title` |

Danh sách cửa sổ và thanh menu cũng mang các cửa sổ đã thu nhỏ trở lại. Không có cả hai, một dock đang tắt sẽ xuất hiện trong khi một cửa sổ bị thu nhỏ.

Menu Omarchy có thể mang một từ bên cạnh logo của nó, chẳng hạn như Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu mở ở giữa màn hình. Để nó mở sát vào nút của nó thay vào đó, như một menu start làm:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh. Các bảng điều khiển và phím tắt vẫn hoạt động, bạn chỉ lấy lại các pixel. Nó cũng nằm trong menu dưới _Appearance > Menu Bar > Hide_.

## Tệp cấu hình

Tất cả đều được lưu trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản đã cắt gọn:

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

Mỗi widget là một mục trong một trong năm mảng bố cục, và các cài đặt của nó nằm ngay trên mục đó. Không có tệp cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (những gì nhấp chuột phải chuyển đổi đến) và `verticalFormat` của đồng hồ đều sống ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo vào hai phía của hộp, đây là cách đồng hồ luôn ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget trong `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, nó là cái được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc tệp mặc định của Omarchy. Ngay khoảnh khắc bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa tệp, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào tệp của bạn, vì vậy các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt lại bố cục được giao kèm bất cứ khi nào bạn muốn một khởi đầu sạch sẽ.

Cùng một tệp cũng chứa các thời gian chờ của bạn ở cấp trên cùng, bên ngoài khóa `bar`. Xem [chế độ chờ](16-toggles-idle-screensaver.md#idle).
