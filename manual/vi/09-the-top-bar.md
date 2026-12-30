# Thanh trên cùng

Dải dọc theo cạnh trên màn hình của bạn là thanh trên cùng. Nó hiển thị các không gian làm việc, đồng hồ và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mọi biểu tượng trên đó đều mở một bảng nơi bạn thay đổi những thứ đó. Đây là phần duy nhất của màn hình nền luôn hiển thị trên màn hình, vì vậy bạn nên biết tất cả những ký hiệu nhỏ đó làm gì.

Thanh trên cùng là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, thông báo, các cửa sổ bật lên về âm lượng và độ sáng, cùng màn hình khóa. Đó là lý do nó khớp chủ đề hoàn hảo với mọi thứ khác và lý do một bảng mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Mặc định có gì trên đó

Thanh trên cùng có ba phần:

- **Trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo không gian làm việc.
- **Giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết và một huy hiệu cập nhật Omarchy.
- **Phải:** khay hệ thống (các biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, các agent, bluetooth, âm thanh, mạng, màn hình và nguồn điện.

![Phía trái của thanh trên cùng: logo Omarchy và các số không gian làm việc](images/top-bar-left.webp)
![Phía giữa của thanh trên cùng: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới và thời tiết](images/top-bar-center.webp)

![Phía phải của thanh trên cùng: khay, rồi các agent, bluetooth, âm thanh, màn hình, mạng và nguồn điện](images/top-bar-right.webp)

Một vài thứ trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở phía phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở phía phải trong khi microphone đó được cắm vào.

## Nhấp chuột xung quanh

Hầu như mọi widget đều làm gì đó khi nhấp trái, phải và giữa, và một số còn phản hồi khi cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi ẩn chứa nhiều thứ hay ho.

| Widget | Trái | Phải | Giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Không gian làm việc | Chuyển trọng tâm đến không gian làm việc đó trên màn hình này | — | Cuộn: không gian làm việc tiếp theo/trước đó |
| Đồng hồ | Popup lịch | Chuyển vòng định dạng nhãn | Giữa: bộ chọn múi giờ |
| Đồng hồ thế giới | Bảng đồng hồ thế giới | Làm mới | Giữa: làm mới |
| Thời tiết | Popup dự báo | Toàn bộ thời tiết dưới dạng thông báo | Giữa: làm mới |
| Âm thanh | Bảng âm thanh | Tắt tiếng | Giữa: bảng · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Mạng | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Màn hình | Bảng màn hình | — | Cuộn: độ sáng |
| Nguồn điện | Bảng nguồn điện | Bật/tắt phần trăm pin | — |
| Phương tiện | Phát/tạm dừng | Popup ảnh bìa | Giữa: tiếp theo · cuộn: trước/tiếp theo |
| Các agent | Bảng Agents | Khởi chạy agent của bạn | Giữa: làm mới mức sử dụng |
| Khay | Di chuột để hiện ngăn kéo | Nhấp phải vào chevron để quản lý | — |
| Cập nhật Omarchy | Chạy bản cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có sẵn trên thanh trên cùng của bạn ngay từ đầu. Widget phương tiện (thứ đang phát hiện tại, với một bài hát và nghệ sĩ cuộn qua) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Hãy thêm chúng nếu bạn muốn, như được mô tả trong phần [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng

Nhấp vào một biểu tượng trên thanh trên cùng sẽ mở một bảng, vốn là một popup đúng nghĩa với các thanh trượt, danh sách và điều hướng bằng bàn phím chứ không phải một tooltip. Mỗi bảng cũng có một phím tắt, vì vậy bạn không bao giờ phải nhắm vào một ký hiệu 16 pixel:

| Phím tắt | Bảng |
| --- | --- |
| `Super + Ctrl + A` | Âm thanh |
| `Super + Ctrl + N` | Mạng |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Màn hình |
| `Super + Ctrl + P` | Nguồn điện |
| `Super + Ctrl + Alt + D` | Lịch |
| `Super + Ctrl + Alt + E` | Đồng hồ thế giới |
| `Super + Ctrl + X` | Các agent |
| `Super + Ctrl + 1-9` | Bật/tắt bảng thứ n trong phần bên phải |

Bluetooth, Audio, Display và Power cũng nằm trong menu Omarchy dưới _Thiết lập > Phần cứng_, và Wi-Fi dưới _Thiết lập > Mạng_, mỗi mục tồn tại chừng nào biểu tượng của nó còn trên thanh.

Các bảng không phải là nơi chỉ để xem số liệu. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng tổng, một bộ chọn thiết bị đầu ra và một bộ trộn theo ứng dụng, vì vậy bạn có thể giảm âm lượng của đúng một tab trình duyệt đó mà không động đến mọi thứ khác.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được trình bày trong phần [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị mức sạc, dung lượng và tình trạng của pin, cùng lượng pin mà lần ngủ trước đã dùng. Nó vẽ biểu đồ mức pin trong 24 giờ qua và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần sạc đầy tới 100% cho khi bạn đi du lịch), và chuyển đổi các hồ sơ nguồn điện (nó ghi nhớ lựa chọn riêng cho pin và AC).
- **Display** hiển thị một màn hình tại một thời điểm, với độ sáng, kích thước chữ, tỷ lệ, độ phân giải và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng theo kích thước tương đối: kéo một màn hình đến cạnh một màn hình khác để sắp xếp chúng, nhấp phải vào một màn hình để xoay nó, hoặc chuyển toàn bộ thiết lập giữa Extend và Mirror. Xem [màn hình](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với các số tuần ISO và chuyển bước theo tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, vì vậy Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và cho biết bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển đến đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp nút hình người để cho biết ai sống ở đó: tên thông thường, hoặc các handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng đều nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` chuyển bước đến bảng bên cạnh, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng riêng. Vì vậy con số khớp với biểu tượng mà bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa chỉ xuất hiện trên thanh trên cùng khi bạn cài đặt dịch vụ tương ứng từ _Cài đặt > Dịch vụ_, và cả hai đều làm nhiều hơn việc báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết về chính các dịch vụ.

Bảng **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản và chọn một exit node, một máy mà lưu lượng internet của bạn rời đi qua đó (cả các máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi các tệp đến nó qua Taildrop, tính năng truyền tệp của Tailscale, vốn là cách nhanh nhất để chuyển một tệp đến điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` sao chép tên của nó, và `d` sao chép tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp chuột hơn. Điều tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [mạng](36-networking.md) để biết thêm.

Bảng **Dropbox** xử lý đăng nhập, hiển thị bạn đã dùng bao nhiêu dung lượng lưu trữ và liệt kê các tệp đã đồng bộ gần đây.

Việc xóa một trong hai dịch vụ sẽ đưa widget của nó ra khỏi thanh trên cùng.

## Âm thanh và Bluetooth

Hai bảng bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trên thanh trên cùng.

### Kết nối tai nghe, loa, chuột và bàn phím Bluetooth

1. Đặt thiết bị ở chế độ ghép nối. Việc đó thường là nhấn lâu nút nguồn hoặc nút Bluetooth của nó cho đến khi một đèn nhấp nháy.
2. Mở bảng Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth đang tắt, hãy bật nó trong bảng trước.
3. Tìm thiết bị dưới _CÓ SẴN_ và nhấn _Ghép nối_.

Chỉ vậy thôi. Thiết bị di chuyển lên _ĐÃ KẾT NỐI_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó ở trong bảng dưới _ĐÃ GHÉP NỐI_ trong khi ở xa, nơi bạn có thể _Kết nối_ nó bằng tay, _Ngắt kết nối_ nó, hoặc _Quên_ nó để bắt đầu lại.

Nếu âm thanh vẫn tiếp tục phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong bảng Audio.

### Chọn nơi âm thanh phát ra và đi vào

Bảng Audio có ba phần:

- _ĐẦU RA_ có âm lượng, và mọi nơi âm thanh có thể đến: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một nơi để gửi mọi thứ đến đó, bao gồm cả những gì đã đang phát. AirPods có chống ồn cũng hiển thị pin của chúng và ba chế độ nghe tại đây: _Noiseless_ chặn thế giới bên ngoài, _Adaptive_ điều chỉnh theo nó, và _Transparent_ cho nó lọt vào.
- _ĐẦU VÀO_ làm điều tương tự cho các microphone.
- _NGUỒN_ liệt kê mỗi ứng dụng đang phát âm thanh ngay lúc này với một âm lượng riêng, vì vậy bạn có thể giảm âm lượng một tab trình duyệt hoặc một trò chơi mà không động đến phần còn lại. Nó chỉ xuất hiện trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước nhỏ hơn. `Shift + Mute` nhảy đến đầu ra tiếp theo, vốn là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Lệnh | Nó làm gì |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth đang bật hay không, và những gì đang kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được ghi nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị ở gần |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của bảng |
| `omarchy audio output switch` | Nhảy đến đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước nhỏ |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [khắc phục sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các ký hiệu trạng thái cho các chế độ bạn đã bật: không làm phiền, ánh sáng đêm, một [lời nhắc](13-reminders.md) đang xếp hàng, một bản ghi màn hình đang hoạt động và giữ tỉnh táo, cộng với các cảnh báo, màu đỏ trong hầu hết các chủ đề, trong khi sudo không mật khẩu hoặc [đăng nhập không mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không thì tránh sang một bên. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ nằm, và những chỉ báo đó mờ hiện ra, vì vậy bạn có thể nhấp vào một cái để bật nó mà không cần biết phím tắt của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó trở lại. Một cái nữa chỉ là trạng thái: một phiên từ xa sáng đỏ trong khi ai đó đang kết nối đến máy này qua gliff. Bản thân các chế độ được trình bày trong [các nút bật/tắt](16-toggles-idle-screensaver.md).

Trong khi [Omarchy Dictation](15-text-extraction-dictation.md) đang nghe, một microphone xuất hiện trên thanh. Nhấp vào nó để dừng ghi và dán văn bản.

Nếu bạn muốn chúng luôn hiển thị, hãy đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [tệp cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm đến một số trong chúng, hãy liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, vì vậy các phần khác nhau có thể hiển thị các tập hợp con khác nhau.

## Sắp xếp lại thanh

Bạn không cần phải mở một tệp cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Lấy một mảng trống của thanh xung quanh phần giữa và kéo nó về một cạnh màn hình khác, và thanh sẽ di chuyển đến đó. Trái, phải, trên hoặc dưới đều hoạt động, và mọi widget đều thích ứng (các thanh dọc quay lại các dạng chỉ có biểu tượng nhỏ gọn). Nhấp và giữ bắt đầu cùng một thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp chuột trái vào cùng khoảng trống đó để chuyển vòng nền thanh từ trong suốt đến dạng kính đến mờ đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt ra để nhường chỗ nơi nó sẽ đáp xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở giữa như một nhóm, và các widget ở hai phía của nó treo ở các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ đáp vào hộp, hộp sẽ lớn ra để chứa widget vào.

Một widget bạn muốn ở quanh nhưng không phải lúc nào cũng trong tầm nhìn có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để đón nó. Nó nằm ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi bảng của nó đang bật. Kéo nó trở lại ra thanh để đặt nó trở lại.

Nếu bạn thích chọn từ một menu hơn, _Giao diện > Thanh menu_ có vị trí, và _Nền_ chọn cách thanh được vẽ: _Mờ đục_, _Dạng kính_ (trong suốt, với những gì phía sau nó bị làm mờ), hoặc _Trong suốt_.

Những điều tương tự có các lệnh, vốn là thứ bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc xóa một widget hoàn toàn, hãy dùng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết cùng với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Một thanh tác vụ hoặc một thanh menu

Ba widget nữa được tích hợp sẵn và tắt theo mặc định, dành cho một thanh hoạt động như thanh trên chiếc máy tính bạn đã chuyển đến từ đó. Chúng hiển thị trên một thanh dọc theo cạnh trên hoặc dưới.

| Widget | Nó là gì | Bật nó lên |
| --- | --- | --- |
| Danh sách cửa sổ | Các cửa sổ của không gian làm việc theo biểu tượng và tiêu đề. Nhấp vào một cửa sổ để chuyển trọng tâm đến nó, hoặc để thu nhỏ cửa sổ bạn đang ở; nhấp giữa đóng nó | `omarchy plugin enable omarchy.window-list` |
| Thanh menu | Các menu cho ứng dụng bạn đang ở và các cửa sổ của nó, và một menu cho hệ thống khi menu Omarchy không ở trên thanh | `omarchy plugin enable omarchy.menu-bar` |
| Tiêu đề màn hình | Phiên bản Omarchy và bộ nhớ còn trống | `omarchy plugin enable omarchy.screen-title` |

Danh sách cửa sổ và thanh menu cũng mang các cửa sổ đã thu nhỏ trở lại. Không có một trong hai, một dock đang tắt sẽ xuất hiện trong khi một cửa sổ bị thu nhỏ.

Menu Omarchy có thể mang một từ bên cạnh logo của nó, chẳng hạn như Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu mở ở giữa màn hình. Để nó mở sát nút của nó thay thế, như một menu Start vẫn làm:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh. Các bảng và phím tắt vẫn tiếp tục hoạt động, bạn chỉ lấy lại các pixel. Nó cũng nằm trong menu dưới _Giao diện > Thanh menu > Ẩn_.

## Tệp cấu hình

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

Mỗi widget là một mục trong một trong năm mảng bố cục, và các cài đặt của nó nằm nội tuyến trên mục đó. Không có tệp cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (định dạng mà nhấp phải chuyển vòng đến), và `verticalFormat` của đồng hồ đều nằm ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó đều được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo ở hai phía của hộp, đó là cách đồng hồ luôn ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến và đi. Đặt nhiều hơn một widget vào `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` cùng `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, nó là thứ được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc tệp mặc định của Omarchy. Ngay khi bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa tệp, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào tệp của bạn, vì vậy các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt lại bố cục đã đi kèm bất cứ khi nào bạn muốn một khởi đầu sạch.

Cùng tệp đó cũng giữ các thời gian chờ của bạn ở cấp trên cùng, bên ngoài khóa `bar`. Xem [thời gian chờ](16-toggles-idle-screensaver.md#idle).
