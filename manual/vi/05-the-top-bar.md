# Thanh trên cùng

Dải nằm dọc phía trên cùng màn hình của bạn là thanh Omarchy. Nó không phải một thanh trạng thái gắn thêm vào mà là một phần của Omarchy shell, tiến trình Quickshell duy nhất chạy lâu dài, cũng là thứ vẽ menu, các thông báo, các popup OSD, và màn hình khóa. Đó là lý do nó khớp theme hoàn hảo với mọi thứ còn lại và lý do một panel mở ra tức thì thay vì phải khởi chạy một ứng dụng mới.

Nó cũng là phần duy nhất của desktop luôn hiện trên màn hình, nên rất đáng để biết tất cả những glyph nhỏ đó làm gì.

## Mặc định có những gì trên đó

Thanh có ba phần. Ở bên trái là logo Omarchy (trình khởi chạy menu) và các chỉ báo workspace. Ở giữa bạn có các chỉ báo trạng thái, đồng hồ, Elsewhen (một đồng hồ thế giới), thời tiết, và một huy hiệu cập nhật Omarchy. Ở bên phải: khay hệ thống, bố cục bàn phím (khi có nhiều hơn một bố cục hoặc phương thức nhập được cấu hình), agents, bluetooth, mạng, âm thanh, màn hình, và nguồn.

Một vài trong số đó chỉ xuất hiện khi chúng có điều gì đó để nói. Bố cục bàn phím chỉ xuất hiện nếu bạn đã cấu hình nhiều hơn một bố cục hoặc phương thức nhập. Huy hiệu cập nhật chỉ xuất hiện khi có một bản cập nhật Omarchy đang chờ.

## Nhấp chuột khắp nơi

Hầu như mọi widget đều làm một điều gì đó khi nhấp trái, phải và giữa, và một số còn phản hồi với thao tác cuộn. Đây là phần mọi người hay bỏ lỡ — nút phải và nút giữa là nơi ẩn giấu rất nhiều thứ hay ho.

| Widget | Nhấp trái | Nhấp phải | Nhấp giữa / cuộn |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Terminal mới | — |
| Workspaces | Chuyển tiêu điểm đến workspace đó trên màn hình này | — | Cuộn: workspace tiếp theo/trước |
| Đồng hồ | Popup lịch | Chuyển vòng qua các định dạng nhãn | Nhấp giữa: bộ chọn múi giờ |
| Đồng hồ thế giới | Panel đồng hồ thế giới | Làm mới | Nhấp giữa: làm mới |
| Thời tiết | Popup dự báo | Thời tiết đầy đủ dưới dạng một thông báo | Nhấp giữa: làm mới |
| Âm thanh | Panel âm thanh | Tắt tiếng | Nhấp giữa: panel · cuộn: âm lượng |
| Micrô | Tắt tiếng micrô | — | Nhấp giữa: panel âm thanh · cuộn: âm lượng đầu vào |
| Mạng | Panel mạng | — | — |
| Bluetooth | Panel Bluetooth | Bật/tắt radio | — |
| Màn hình | Panel màn hình | — | Cuộn: độ sáng |
| Nguồn | Panel nguồn | Bật/tắt phần trăm pin | — |
| Phương tiện | Phát/tạm dừng | Popup ảnh bìa | Nhấp giữa: tiếp theo · cuộn: trước/tiếp theo |
| Agents | Panel agents | Khởi chạy agent của bạn | Nhấp giữa: làm mới mức sử dụng |
| Khay | Di chuột để hiện ngăn kéo | Nhấp phải vào chevron để quản lý | — |
| Cập nhật Omarchy | Chạy cập nhật | — | — |

Không phải mọi thứ trong bảng đó đều có sẵn trên thanh của bạn ngay từ đầu. Widget phương tiện (MPRIS đang phát, với bài hát và nghệ sĩ cuộn) và widget micrô đều được tích hợp sẵn nhưng tắt theo mặc định — hãy thêm chúng nếu bạn muốn, như mô tả bên dưới.

## Các panel

Nhấp vào một biểu tượng trên thanh sẽ mở một panel, đó là một popup đúng nghĩa với các thanh trượt, danh sách và điều hướng bằng bàn phím chứ không phải một tooltip. Mỗi panel cũng có một phím tắt, nên bạn không bao giờ phải nhắm vào một glyph 16 pixel:

| Phím tắt | Panel |
| --- | --- |
| `Super + Ctrl + A` | Âm thanh |
| `Super + Ctrl + N` | Mạng |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Màn hình |
| `Super + Ctrl + P` | Nguồn |
| `Super + Ctrl + Alt + D` | Lịch |
| `Super + Ctrl + Alt + E` | Đồng hồ thế giới |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Bật/tắt panel thứ n trong phần bên phải |

Các panel không phải là nơi chỉ để xem thông tin. Chúng là nơi bạn thực sự làm việc đó:

- **Âm thanh** có một thanh trượt âm lượng chính, một bộ chọn thiết bị đầu ra, và một bộ trộn theo từng ứng dụng, nên bạn có thể giảm âm lượng của đúng tab trình duyệt đó mà không động đến mọi thứ khác.
- **Mạng** quét tìm Wi-Fi, hiển thị cường độ tín hiệu, kết nối, và cho phép bạn chọn một nhà cung cấp DNS.
- **Bluetooth** liệt kê các thiết bị của bạn cùng với kết nối/ngắt kết nối và mức pin.
- **Nguồn** hiển thị thống kê pin, vẽ biểu đồ mức pin trong 24 giờ qua và thời gian cắm điện (di chuột qua một giờ để xem nó đã dùng gì) cùng với thời gian màn hình bật của bạn, giới hạn sạc để bảo vệ pin, chuyển đổi các profile nguồn (nó ghi nhớ một lựa chọn riêng cho pin và AC), và in ra một số thông tin hệ thống.
- **Màn hình** có một thanh trượt độ sáng, kích thước văn bản, các preset tỉ lệ màn hình, và — khi bạn có nhiều hơn một màn hình — các điều khiển cho từng màn hình. Xem [màn hình](33-monitors.md) để biết câu chuyện sâu hơn.
- **Đồng hồ** mở một lưới tháng với số tuần ISO và bước nhảy theo tháng.
- **Đồng hồ thế giới** giữ một hàng cho mỗi thành phố, với thời tiết của nó và tình hình ngày của nó đang diễn ra như thế nào. Tìm kiếm tìm được các thị trấn cũng như các múi giờ, nên Fort Lauderdale là Fort Lauderdale chứ không phải New York. Nếu dòng ở trên cùng nêu sai thành phố, hãy nhấp vào nó và nói bạn đang ở đâu; chọn một nơi ở một múi giờ khác và đồng hồ hệ thống cũng di chuyển đến đó, điều này rất tiện khi bạn đi du lịch. Di chuột qua một thành phố và nhấp nút hình người để nói ai sống ở đó — tên thuần túy, hoặc handle GitHub `@` để mang theo khuôn mặt của họ.

Mọi panel đều nhận bàn phím cũng như chuột: các phím mũi tên di chuyển, Return kích hoạt, Tab bước sang panel bên cạnh, và Escape đóng.

`Super + Ctrl + 1-9` đếm các panel từ trái sang phải trong phần bên phải, bỏ qua khay vì nó không có panel riêng. Vì vậy con số khớp với biểu tượng bạn sẽ chỉ vào.

### Tailscale và Dropbox

Hai widget nữa xuất hiện trên thanh chỉ khi bạn cài đặt dịch vụ tương ứng từ **Install → Service**, và cả hai đều đáng biết vì chúng làm nhiều hơn là chỉ báo cáo trạng thái.

Panel **Tailscale** kết nối và ngắt kết nối tailnet, chuyển đổi giữa các tài khoản, và chọn một exit node (cả máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó). Nó cũng duyệt các máy của bạn — và khi một máy được chọn, `s` gửi tệp đến nó qua Taildrop, đó là cách nhanh nhất để chuyển một tệp đến điện thoại hoặc một laptop khác của bạn. `c` sao chép IP của máy, `n` tên của nó, và `d` tên DNS đầy đủ của nó. Cũng có một nút gửi trên mỗi hàng máy, nếu bạn thích nhấp chuột hơn. Điều tương tự từ terminal là `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** xử lý đăng nhập, hiển thị lượng lưu trữ bạn đã dùng, và liệt kê các tệp đã đồng bộ gần đây.

Việc gỡ bỏ một trong hai dịch vụ sẽ đưa widget của nó ra khỏi thanh trở lại.

## Các chỉ báo

Cụm nhỏ ở giữa là widget chỉ báo. Đây là các glyph trạng thái cho các chế độ bạn đã bật: không làm phiền, ánh sáng đêm, một [lời nhắc](09-reminders.md) đang xếp hàng, một bản ghi màn hình đang hoạt động, và giữ máy thức, cộng với các cảnh báo trong khi sudo không cần mật khẩu đang bật hoặc ai đó đang kết nối đến một phiên từ xa. Chúng sáng lên khi chế độ đang hoạt động và nếu không thì tránh sang một bên — di chuột ngay bên cạnh chúng, nơi các chỉ báo không hoạt động sẽ nằm, để xem trộm chúng. Nhấp vào một chỉ báo sẽ bật/tắt chế độ đó. Một chỉ báo nữa chỉ để hiển thị trạng thái: một phiên từ xa sáng đỏ trong khi ai đó đang kết nối đến máy này qua gliff.

Nếu bạn muốn chúng luôn hiển thị, hãy đặt `alwaysShow` thành `true` trên widget. Và nếu bạn chỉ quan tâm đến một số trong chúng, hãy liệt kê những thứ bạn muốn trong `items`: `["Dnd", "Reminder", "NightLight"]`. Bạn có thể có nhiều hơn một widget chỉ báo, nên các phần khác nhau có thể hiển thị các tập con khác nhau.

## Sắp xếp lại thanh

Thanh tự cấu hình. Bạn không phải mở một tệp cấu hình để di chuyển mọi thứ.

Nắm lấy một khoảng trống trên thanh quanh trung tâm và kéo nó về phía một cạnh màn hình khác, và thanh sẽ di chuyển đến đó — trái, phải, trên hoặc dưới đều hoạt động, và mọi widget đều thích ứng (các thanh dọc sẽ quay lại dạng chỉ biểu tượng thu gọn). Nhấp-và-giữ cũng bắt đầu cùng một thao tác kéo. Nhấp đúp chuột trái vào cùng khoảng trống đó để chuyển vòng nền thanh từ trong suốt sang dạng kính sang mờ đục. Và kéo bất kỳ widget nào để sắp xếp lại nó hoặc ném nó vào một phần khác; các widget khác sẽ trượt ra để tạo chỗ tại nơi nó sẽ hạ xuống.

Phần giữa của thanh là một hộp: bất cứ thứ gì trong đó đều ở trung tâm như một nhóm, và các widget ở hai phía của nó treo vào các cạnh của nó. Trong khi bạn kéo một widget hộp hiển thị dưới dạng đường viền, hoặc một đường ngang qua thanh khi nó trống, và bạn có thể thả vào trong nó hoặc bên cạnh nó. Khi một lần thả sẽ rơi vào hộp, hộp sẽ lớn ra để tiếp nhận widget.

Một widget bạn muốn giữ quanh đó nhưng không phải lúc nào cũng trong tầm nhìn có thể vào ngăn kéo của khay: kéo nó lên khay, và ngăn kéo mở ra để tiếp nhận nó. Nó ngồi ở đó sau các biểu tượng ứng dụng, xuất hiện bất cứ khi nào ngăn kéo xuất hiện, và giữ ngăn kéo của nó mở trong khi panel của nó đang bật. Kéo nó trở lại thanh để đặt nó trở lại.

Nếu bạn thích chọn từ một menu hơn, **Appearance → Menu Bar** có vị trí, và **Bar Background** chọn cách thanh được vẽ: **Opaque Bar**, **Glassy Bar** (trong suốt, với những gì phía sau bị làm mờ), hoặc **Clear Bar**.

Những thứ tương tự cũng có các lệnh, đó là điều bạn muốn cho một thiết lập [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Để thêm hoặc xóa hoàn toàn một widget, hãy dùng các lệnh plugin. `omarchy plugin list` in ra mọi widget shell biết cùng với id của nó, và sau đó:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ẩn thanh

`Super + Shift + Space` bật/tắt thanh mà không giết shell — các panel và phím tắt vẫn hoạt động, bạn chỉ lấy lại được các pixel. Nó cũng nằm trong menu dưới **Appearance → Menu Bar → Hide Bar**.

## Tệp cấu hình

Tất cả được lưu trữ trong `~/.config/omarchy/shell.json`, dưới khóa `bar`. Đây là một phiên bản rút gọn:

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

Mỗi widget là một mục trong một trong năm mảng layout, và các cài đặt của nó nằm ngay trên mục đó — không có tệp cài đặt riêng và không có đối tượng con `config`. `format`, `formatAlt` (thứ mà nhấp phải chuyển vòng đến), và `verticalFormat` của đồng hồ đều nằm ngay ở đó trên `{ "id": "omarchy.clock" }`.

`center` là hộp ở giữa thanh: mọi thứ trong đó được căn giữa trên màn hình như một nhóm. `centerBegin` và `centerEnd` treo vào hai phía của hộp, đó là cách đồng hồ giữ đúng ở chính giữa ngay cả khi thời tiết và huy hiệu cập nhật đến rồi đi. Đặt nhiều hơn một widget trong `center` và chúng được căn giữa cùng nhau; để nó trống và `centerBegin` và `centerEnd` gặp nhau ở giữa thanh.

Một quy tắc đáng ghi nhớ: **một khi bạn có `shell.json` của riêng mình, nó là chuẩn gốc**. Cho đến khi bạn tùy chỉnh bất cứ thứ gì, shell đọc tệp mặc định của Omarchy. Ngay khoảnh khắc bạn kéo một widget, chạy `omarchy bar`, hoặc tự sửa tệp, bạn sở hữu nó — không có hợp nhất sâu nào cả, nên các widget mặc định mới trong các bản phát hành Omarchy tương lai sẽ không tự động xuất hiện trên thanh của bạn. `omarchy bar defaults` đặt lại layout gốc bất cứ khi nào bạn muốn một khởi đầu sạch.

Cùng tệp đó cũng giữ các thời gian chờ của bạn ở cấp trên cùng, ngoài khóa `bar`: `idle.screensaver` và `idle.lock`, cả hai đều tính bằng giây kể từ khi bạn chuyển sang trạng thái chờ. Vì vậy trình bảo vệ màn hình mặc định khởi động ở 150 giây và khóa ở 300 giây.
