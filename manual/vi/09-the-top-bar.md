# Thanh trên

Dải dọc theo phía trên màn hình của bạn là thanh trên. Nó hiển thị các không gian làm việc, đồng hồ, và trạng thái của âm thanh, mạng, pin và những thứ còn lại, và mỗi biểu tượng trên đó mở một bảng nơi bạn thay đổi những thứ đó. Đó là phần duy nhất của màn hình nền luôn hiển thị trên màn hình, vì vậy đáng để biết tất cả những biểu tượng nhỏ đó làm gì.

Thanh trên là một phần của Omarchy shell, chương trình duy nhất cũng vẽ menu, thông báo, các cửa sổ bật lên cho âm lượng và độ sáng, và màn hình khóa. Đó là lý do nó khớp chủ đề hoàn hảo với mọi thứ khác và lý do một bảng mở ra ngay lập tức thay vì khởi động một ứng dụng mới.

## Những gì có trên đó theo mặc định

Thanh trên có ba phần:

- **Trái:** logo Omarchy (mở menu Omarchy) và các chỉ báo không gian làm việc.
- **Giữa:** các [chỉ báo](#indicators) trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy.
- **Phải:** khay hệ thống (biểu tượng từ các ứng dụng đang chạy), bố cục bàn phím, agents, bluetooth, âm thanh, mạng, màn hình, và nguồn điện.

![Phía trái của thanh trên: logo Omarchy và các số không gian làm việc](images/top-bar-left.webp)
![Phần giữa của thanh trên: các chỉ báo trạng thái, đồng hồ, đồng hồ thế giới, và thời tiết](images/top-bar-center.webp)

![Phía phải của thanh trên: khay, sau đó là agents, bluetooth, âm thanh, màn hình, mạng, và nguồn điện](images/top-bar-right.webp)

Một vài thứ trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói:

- Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập liệu.
- Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.
- Một widget camera xuất hiện ở phía phải trong khi webcam của bạn đang được sử dụng, với gamma, độ tương phản, và độ bão hòa cho hình ảnh của nó.
- Một widget Shure MV7+ xuất hiện ở phía phải trong khi microphone đó được cắm vào.

## Nhấp chuột xung quanh

Gần như mọi widget đều làm điều gì đó khi nhấp trái, phải, và giữa, và nhiều widget phản hồi với việc cuộn. Đây là phần mọi người bỏ lỡ: nút phải và nút giữa là nơi rất nhiều thứ hay ho ẩn giấu.

| Widget | Trái | Phải | Giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Tập trung vào không gian làm việc đó trên màn hình này | — | Cuộn: không gian làm việc tiếp theo/trước đó |
| Clock | Cửa sổ bật lên lịch | Chuyển vòng định dạng nhãn | Giữa: bộ chọn múi giờ |
| World clock | Bảng đồng hồ thế giới | Làm mới | Giữa: làm mới |
| Weather | Cửa sổ bật lên dự báo | Thời tiết đầy đủ dưới dạng thông báo | Giữa: làm mới |
| Audio | Bảng âm thanh | Tắt tiếng | Giữa: bảng · cuộn: âm lượng |
| Microphone | Tắt tiếng mic | — | Giữa: bảng âm thanh · cuộn: âm lượng đầu vào |
| Network | Bảng mạng | — | — |
| Bluetooth | Bảng Bluetooth | Bật/tắt radio | — |
| Display | Bảng màn hình | — | Cuộn: độ sáng |
| Power | Bảng nguồn điện | Bật/tắt phần trăm pin | — |
| Media | Phát/tạm dừng | Cửa sổ bật lên ảnh bìa | Giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Bảng Agents | Khởi chạy agent của bạn | Giữa: làm mới mức sử dụng |
| Tray | Di chuột để hiện ngăn kéo | Nhấp phải vào chevron để quản lý | — |
| Omarchy update | Chạy bản cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có trên thanh trên của bạn ngay từ đầu. Widget media (những gì đang phát ngay bây giờ, với bản nhạc và nghệ sĩ cuộn) và widget microphone đều được tích hợp sẵn nhưng tắt theo mặc định. Thêm chúng nếu bạn muốn chúng, như được mô tả dưới [sắp xếp lại thanh](#rearranging-the-bar).

## Các bảng

Nhấp vào một biểu tượng trên thanh trên sẽ mở một bảng, đó là một cửa sổ bật lên đúng nghĩa với các thanh trượt, danh sách, và điều hướng bằng bàn phím thay vì một chú thích công cụ. Mỗi bảng cũng có một phím nóng, vì vậy bạn không bao giờ phải ngắm vào một biểu tượng 16 pixel:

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

Các bảng không phải là các bản đọc chỉ số. Chúng là nơi bạn thực sự làm việc đó:

- **Audio** có một thanh trượt âm lượng chính, một bộ chọn thiết bị đầu ra, và một bộ trộn theo ứng dụng, vì vậy bạn có thể giảm âm lượng của tab trình duyệt đó mà không chạm vào mọi thứ khác.
- **Network** quét Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn với kết nối/ngắt kết nối và mức pin. Ghép nối một thiết bị mới được đề cập dưới [âm thanh và Bluetooth](#sound-and-bluetooth).
- **Power** hiển thị lượng pin, kích thước, và tình trạng sức khỏe của pin của bạn, và lượng pin mà lần ngủ trước đã sử dụng. Nó biểu đồ 24 giờ qua của mức pin và thời gian dùng nguồn điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn. Nó cũng giới hạn sạc để bảo vệ pin (với một lần nạp đầy lên 100% cho khi bạn đi du lịch), và chuyển đổi các hồ sơ năng lượng (nó nhớ một lựa chọn riêng cho pin và AC).
- **Display** hiển thị một màn hình tại một thời điểm, với độ sáng, kích thước văn bản, tỷ lệ, độ phân giải, và tốc độ làm mới của nó. Với nhiều hơn một màn hình, một bản đồ bên dưới hiển thị tất cả chúng với kích thước tương đối: kéo một cái bên cạnh một cái khác để sắp xếp chúng, nhấp phải vào một cái để xoay nó, hoặc chuyển đổi toàn bộ thiết lập giữa Extend và Mirror. Xem [màn hình](34-monitors.md) để biết thêm.
- **Clock** mở một lưới tháng với số tuần ISO và bước nhảy tháng.
- **World clock** giữ một hàng cho mỗi thành phố, với thời tiết của nó và ngày của nó đang diễn ra như thế nào. Tìm kiếm tìm thấy các thị trấn cũng như các múi giờ, vì vậy Fort Lauderdale là Fort Lauderdale và không phải New York. Nếu dòng ở phía trên nêu sai thành phố, hãy nhấp vào nó và nói bạn đang ở đâu. Chọn một nơi ở múi giờ khác và đồng hồ hệ thống cũng di chuyển đến đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp vào nút hình người để nói ai sống ở đó: tên plain, hoặc các handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi bảng đều nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, `Return` kích hoạt, `Tab` bước tới bảng kề bên, và `Esc` đóng.

`Super + Ctrl + 1-9` đếm các bảng từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có bảng riêng. Vì vậy con số khớp với biểu tượng mà bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh trên chỉ khi bạn cài đặt dịch vụ tương ứng từ _Cài đặt > Dịch vụ_, và cả hai đều làm nhiều hơn là báo cáo trạng thái. Xem [ứng dụng & dịch vụ thương mại](22-commercial-apps-services.md) để biết bản thân các dịch vụ.

Bảng **Tailscale** kết nối và ngắt kết nối tailnet của bạn (mạng riêng mà Tailscale tạo ra từ các máy của bạn), chuyển đổi giữa các tài khoản, và chọn một exit node, một máy mà lưu lượng internet của bạn đi ra qua đó (cả máy của bạn và các khu vực Mullvad đều xuất hiện trong danh sách đó).

Nó cũng duyệt các máy của bạn. Với một máy được chọn, `s` gửi tệp tới nó qua Taildrop, tính năng truyền tệp của Tailscale, đó là cách nhanh nhất để di chuyển một tệp tới điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` tên của nó, và `d` tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn muốn nhấp hơn. Điều tương tự từ terminal là `omarchy tailscale send <machine> [file...]`. Xem [mạng](36-networking.md) để biết thêm.

Bảng **Dropbox** xử lý đăng nhập, hiển thị lượng lưu trữ bạn đã sử dụng, và liệt kê các tệp đã đồng bộ gần đây.

Xóa một trong hai dịch vụ sẽ đưa widget của nó ra khỏi thanh trên.

## Âm thanh và Bluetooth

Hai bảng bao quát mọi thứ về những gì bạn nghe và những gì nghe bạn: Audio trên `Super + Ctrl + A` và Bluetooth trên `Super + Ctrl + B`. Cả hai cũng mở từ các biểu tượng của chúng trong thanh trên.

### Kết nối tai nghe, loa, chuột, và bàn phím Bluetooth

1. Đặt thiết bị ở chế độ ghép nối. Đó thường là nhấn lâu vào nút nguồn hoặc nút Bluetooth của nó cho đến khi đèn nhấp nháy.
2. Mở bảng Bluetooth bằng `Super + Ctrl + B`. Nó quét ngay khi mở. Nếu Bluetooth tắt, hãy bật nó trong bảng trước.
3. Tìm thiết bị dưới _CÓ SẴN_ và nhấn _Ghép nối_.

Vậy là xong. Thiết bị di chuyển lên _ĐÃ KẾT NỐI_, và từ đó trở đi nó tự kết nối lại khi được bật ở gần. Nó vẫn ở trong bảng dưới _ĐÃ GHÉP NỐI_ trong khi nó ở xa, nơi bạn có thể _Kết nối_ nó bằng tay, _Ngắt kết nối_ nó, hoặc _Quên_ nó để bắt đầu lại.

Nếu âm thanh vẫn tiếp tục phát ra từ laptop sau khi tai nghe kết nối, hãy chọn chúng làm đầu ra trong bảng Audio.

### Chọn nơi âm thanh phát ra và đi vào

Bảng Audio có ba phần:

- _ĐẦU RA_ có âm lượng, và mọi nơi âm thanh có thể đi tới: loa laptop, tai nghe, một màn hình qua HDMI, một loa Bluetooth. Nhấp vào một cái để gửi mọi thứ tới đó, bao gồm cả những gì đang phát.
- _ĐẦU VÀO_ làm điều tương tự cho microphone.
- _NGUỒN_ liệt kê mỗi ứng dụng đang tạo âm thanh ngay bây giờ với âm lượng riêng của nó, vì vậy bạn có thể giảm âm lượng một tab trình duyệt hoặc một trò chơi mà không chạm vào phần còn lại. Nó chỉ xuất hiện trong khi có thứ gì đó đang phát.

Trên bàn phím, các phím âm lượng và tắt tiếng làm những gì bạn mong đợi, và `Alt` với tăng hoặc giảm âm lượng di chuyển theo các bước nhỏ hơn. `Shift + Mute` nhảy tới đầu ra tiếp theo, đó là cách nhanh để chuyển đổi giữa loa và tai nghe. Phím tắt tiếng microphone tắt tiếng mic.

### Từ terminal

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth có bật hay không, và những gì đã kết nối |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, được nhớ qua các lần khởi động lại |
| `omarchy bluetooth scan` | Tìm các thiết bị gần đó |
| `omarchy bluetooth pair "AirPods Pro"` | Ghép nối, tin cậy, và kết nối một thiết bị, theo tên hoặc địa chỉ |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Tương tự như các nút của bảng |
| `omarchy audio output switch` | Nhảy tới đầu ra tiếp theo |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Âm lượng, hoặc `+1` và `-1` cho các bước nhỏ |
| `omarchy audio input mute` | Tắt tiếng hoặc bật tiếng microphone |

Nếu âm thanh hoặc Bluetooth ngừng hoạt động hoàn toàn, xem [khắc phục sự cố](50-troubleshooting.md).

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các biểu tượng trạng thái cho các chế độ bạn đã bật: không làm phiền, ánh sáng đêm, một [lời nhắc](13-reminders.md) đang xếp hàng, một bản ghi màn hình đang hoạt động, và giữ tỉnh, cộng với các cảnh báo đỏ trong khi sudo không cần mật khẩu hoặc [đăng nhập không cần mật khẩu](49-security.md#passwordless-login) đang bật. Chúng sáng lên khi chế độ đang hoạt động và nếu không sẽ tránh đường. Di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ ngồi, và những cái đó mờ hiện ra, vì vậy bạn có thể nhấp vào một cái để bật nó mà không cần biết phím nóng của nó. Nhấp vào một cái đang hoạt động sẽ tắt nó trở lại. Một cái nữa chỉ là trạng thái: một phiên từ xa sáng đỏ trong khi ai đó kết nối tới máy này qua gliff. Bản thân các chế độ được đề cập trong [các nút bật/tắt](16-toggles-idle-screensaver.md).

Nếu bạn muốn chúng luôn hiển thị, đặt `alwaysShow` thành `true` trên mục `omarchy.indicators` trong [tệp cấu hình](#the-config-file). Và nếu bạn chỉ quan tâm đến một số trong chúng, liệt kê những cái bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, vì vậy các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Bạn không cần phải mở một tệp cấu hình để di chuyển mọi thứ. Bạn làm điều đó bằng chuột:

- **Di chuyển thanh.** Lấy một mảng trống của thanh xung quanh phần giữa và kéo nó về phía một cạnh màn hình khác, và thanh di chuyển tới đó. Trái, phải, trên, hoặc dưới đều hoạt động, và mọi widget đều thích nghi (các thanh dọc quay lại dạng chỉ biểu tượng nhỏ gọn). Nhấp và giữ bắt đầu cùng một thao tác kéo.
- **Thay đổi nền của nó.** Nhấp đúp trái vào cùng không gian trống đó để chuyển vòng nền thanh từ trong suốt tới trong như kính tới mờ đục.
- **Di chuyển một widget.** Kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác. Các widget khác trượt ra để tạo chỗ ở nơi nó sẽ hạ cánh.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở giữa như một nhóm, và các widget ở hai bên của nó treo ra khỏi các cạnh của nó. Trong khi bạn kéo một widget, hộp hiển thị dưới dạng một đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ hạ cánh trong hộp, hộp sẽ lớn ra để tiếp nhận widget vào.

Một widget bạn muốn ở xung quanh nhưng không phải luôn trong tầm nhìn có thể đi vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để tiếp nhận nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi bảng của nó đang lên. Kéo nó trở lại ra thanh để đặt nó trở lại.

Nếu bạn muốn chọn từ một menu hơn, _Giao diện > Thanh menu_ có vị trí, và _Nền thanh_ chọn cách thanh được vẽ: _Thanh đục_, _Thanh trong như kính_ (nhìn xuyên qua, với những gì đằng sau nó bị làm mờ), hoặc _Thanh trong suốt_.

Những điều tương tự có các lệnh, đó là những gì bạn muốn cho một thiết lập [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc loại bỏ một widget hoàn toàn, sử dụng các lệnh plugin. `omarchy plugin list` in mọi widget mà shell biết với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh tắt và bật trở lại. Các bảng và phím nóng vẫn hoạt động, bạn chỉ lấy lại các pixel. Nó cũng ở trong menu dưới _Giao diện > Thanh menu > Ẩn thanh_.

## Tệp cấu hình

Tất cả đều được lưu trữ trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản đã cắt gọn:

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

Mỗi widget là một mục trong một trong năm mảng bố cục, và các cài đặt của nó nằm nội tuyến trên mục đó. Không có tệp cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (những gì nhấp phải chuyển vòng tới), và `verticalFormat` của đồng hồ đều sống ngay tại đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo ra khỏi hai phía của hộp, đó là cách đồng hồ luôn ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến và đi. Đặt nhiều hơn một widget vào `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, đó là cái được tính**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc tệp mặc định của Omarchy. Ngay khi bạn kéo một widget, chạy `omarchy bar`, hoặc tự chỉnh sửa tệp, bạn sở hữu nó. Omarchy không hợp nhất các mặc định của nó vào tệp của bạn, vì vậy các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt lại bố cục được giao bất cứ khi nào bạn muốn một khởi đầu sạch.

Cùng một tệp đó cũng giữ các thời gian chờ của bạn ở cấp trên cùng, bên ngoài khóa `bar`. Xem [thời gian chờ](16-toggles-idle-screensaver.md#idle).
