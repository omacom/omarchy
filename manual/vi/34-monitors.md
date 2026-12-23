# Màn hình

Hầu như mọi thứ liên quan đến màn hình của bạn đều được thiết lập tại một nơi: bảng điều khiển màn hình trên thanh trên cùng, bạn mở bằng cách nhấp vào biểu tượng màn hình hoặc nhấn `Super + Ctrl + D`. Nó thiết lập tỷ lệ, độ sáng, độ phân giải, tần số quét, độ xoay và vị trí của từng màn hình, cộng với kích thước chữ cho toàn bộ desktop. Chương này trình bày về bảng điều khiển, các phím tắt đi kèm và tệp cấu hình cho vài thứ mà bảng điều khiển không chạm tới.

![Bảng điều khiển màn hình với thanh trượt kích thước chữ, các nút tỷ lệ từ 1x đến 4x và bố cục của hai màn hình](images/monitors-display-panel.webp)

### Tỷ lệ

Tỷ lệ là mức độ lớn mà mọi thứ được vẽ. Omarchy để Hyprland chọn tỷ lệ cho từng màn hình, vì vậy màn hình có mật độ thấp hơn sẽ không bị ép lên 2x. Nếu lựa chọn đó không vừa ý bạn, chẳng hạn trên màn hình 4K 27" hoặc 32", hãy thay đổi:

- Chọn một tỷ lệ trong bảng điều khiển màn hình (`Super + Ctrl + D`), hoặc
- Lần lượt chuyển qua các tỷ lệ chính (1x, 1.25x, 1.6x, 2x, 3x, 4x) bằng `Super + /` để tăng lên và `Super + Alt + /` để giảm xuống.

Dù theo cách nào, thay đổi cũng chỉ áp dụng cho màn hình bạn đang focus, vì vậy màn hình laptop và màn hình ngoài có thể có tỷ lệ riêng của chúng.

Các lựa chọn của bạn trong bảng điều khiển được lưu theo từng màn hình vật lý trong `~/.local/state/omarchy/monitors/settings`, vì vậy chúng tồn tại qua lần khởi động lại và đi theo màn hình đến bất kỳ cổng hoặc dock nào nó được cắm vào tiếp theo.

#### Khi một số ứng dụng hiện ra quá lớn

Ứng dụng GTK và X11 là ngoại lệ đối với việc chia tỷ lệ theo từng màn hình. Chúng dùng chung một tỷ lệ cho mọi màn hình, được thiết lập bằng một biến môi trường có tên `GDK_SCALE`, và chúng bắt đầu được vẽ cho màn hình 2x cho đến khi bạn chọn một tỷ lệ trong bảng điều khiển màn hình. Vì vậy trên màn hình 1080p hoặc 1440p, chúng có thể hiện ra quá lớn.

Cách khắc phục là chọn 1x cho màn hình đó trong bảng điều khiển, rồi thoát và mở lại các ứng dụng bị quá lớn, vì thay đổi chỉ đến được các ứng dụng khởi động sau đó. (Bạn có thể đóng tất cả cửa sổ cùng lúc bằng `Ctrl + Alt + Del`!)

Sau khi bạn đã chọn một tỷ lệ, `GDK_SCALE` sẽ đi theo màn hình có tỷ lệ thấp nhất, vì vậy với hai màn hình khác nhau, các ứng dụng này sẽ hiện hơi nhỏ trên màn hình dày đặc hơn thay vì quá lớn trên màn hình còn lại.

### Làm chữ lớn hơn hoặc nhỏ hơn

Chia tỷ lệ màn hình thay đổi kích thước của mọi thứ. Nếu tất cả những gì bạn muốn là chữ lớn hơn hoặc nhỏ hơn, hãy dùng thanh trượt kích thước chữ trong bảng điều khiển màn hình, hoặc lệnh đứng sau nó:

```
omarchy display text size 14
```

Lệnh đó nhận một kích thước pixel từ 9 đến 20, và di chuyển shell của Omarchy, các ứng dụng GTK và terminal của bạn cùng nhau, vì vậy toàn bộ desktop vẫn giữ đúng tỷ lệ. Chạy nó mà không có đối số để xem bạn đang ở mức nào, và `omarchy display text size reset` để quay lại mặc định. Foot là kẻ chậm chân duy nhất: nó không có cách nào để tải lại cấu hình, vì vậy các terminal đang chạy sẽ giữ nguyên kích thước cũ cho đến khi bạn mở một terminal mới.

### Điều chỉnh độ sáng

Độ sáng màn hình được điều khiển bằng các phím chức năng chuyên dụng để tăng/giảm độ sáng. Giữ `Shift` trong khi nhấn chúng để đi đến độ sáng tối đa hoặc tối thiểu. Các phím điều khiển màn hình bạn đang focus, vì vậy các màn hình ngoài được điều chỉnh giống như màn hình laptop, hoặc thông qua đèn nền kernel mà màn hình cung cấp, hoặc qua DDC/CI (tiêu chuẩn để điều khiển một màn hình qua cáp của nó).

### Mở rộng và phản chiếu màn hình laptop

Khi bạn kết nối một màn hình ngoài với laptop, màn hình sẽ được tự động mở rộng. Bạn có thể thay đổi điều đó thành phản chiếu thay vào đó bằng _Extend_ | _Mirror_ trong bảng điều khiển màn hình, _Trigger > Hardware_ trong menu Omarchy, hoặc `Super + Ctrl + Alt + Delete`. Điều này đặc biệt hữu ích nếu màn hình ngoài đó là máy chiếu, và bạn muốn hiển thị thứ gì đó trong khi làm việc.

Khi bạn đang mở rộng, việc đóng nắp trên laptop sẽ tự động tắt màn hình trong, và mở nắp sẽ bật nó lại. Bạn cũng có thể điều khiển việc này thủ công bằng _Trigger > Hardware_ trong menu Omarchy hoặc `Super + Ctrl + Delete`.

Việc đóng nắp sẽ làm gì tùy thuộc vào nguồn điện và màn hình:

| Tình huống | Đóng nắp |
| --- | --- |
| Đang cắm điện, có gắn màn hình ngoài | Laptop vẫn thức, ngay cả khi màn hình ngoài ngắt kết nối trong thời gian ngắn |
| Đang cắm điện, không có màn hình ngoài | Laptop khóa, nhưng không ngủ |
| Đang dùng pin | Laptop tạm dừng như thông thường |

### Sắp xếp nhiều màn hình

Bảng điều khiển màn hình vẽ các màn hình của bạn ở nơi chúng đang ngồi: kéo một màn hình áp vào cạnh của màn hình khác để di chuyển nó đến đó, và cách sắp xếp được lưu cùng với các cài đặt khác của từng màn hình.

Đối với bất kỳ thứ gì bảng điều khiển không bao quát, hãy thêm các mục `hl.monitor` vào `~/.config/hypr/monitors.lua`. Tệp này đi kèm với các ví dụ đã được chú thích để giữ một màn hình tắt, các chế độ mà bảng điều khiển không cung cấp, màu 10-bit và tần số quét thay đổi, và [tài liệu về màn hình của Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) có phần còn lại. Bạn cũng có thể xem [Hyprmon](https://github.com/erans/hyprmon/), nếu bạn muốn một TUI giúp bạn định vị nhiều màn hình.

Omarchy không bao giờ chỉnh sửa `monitors.lua`, và các lựa chọn được thực hiện trong bảng điều khiển sẽ được ưu tiên hơn bất kỳ quy tắc nào cho cùng một màn hình trong đó. Nếu bạn muốn thiết lập màn hình của mình hoàn toàn trong tệp đó, hãy thêm `omarchy_monitor_panel_settings = false` vào nó, và các thay đổi của bảng điều khiển sẽ chỉ tồn tại cho đến khi Hyprland tải lại.

### Di chuyển giữa các màn hình

Các phím mũi tên hoạt động qua các màn hình có chung một cạnh trong bố cục của bạn. Các màn hình chỉ chạm nhau ở một góc, hoặc có một khoảng trống giữa chúng, không phải là hàng xóm, vì vậy hãy dùng `Ctrl + Alt + Tab` để đi giữa chúng.

| Phím tắt | Qua các màn hình |
| --- | --- |
| `Super + Arrow` | Di chuyển focus đến màn hình ở phía đó một khi không còn cửa sổ nào theo hướng đó |
| `Super + Shift + Arrow` | Hoán đổi với một cửa sổ trên màn hình ở phía đó |
| `Super + Alt + Arrow` | Di chuyển cửa sổ vào một nhóm trên màn hình ở phía đó |
| `Super + Shift + Ctrl + Arrow` | Di chuyển cửa sổ đến màn hình ở phía đó, vào workspace nó đang hiển thị |
| `Super + Shift + Alt + Arrow` | Di chuyển workspace đến màn hình ở phía đó, giữ số của nó nếu nó còn trống |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Di chuyển focus đến màn hình tiếp theo hoặc trước đó, bất kể bố cục |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ở trên màn hình bạn đang dùng |

### Workspace trên từng màn hình

Mỗi màn hình có các workspace 1 đến 10 của riêng nó, vì vậy `Super + 1` luôn có nghĩa là workspace đầu tiên của màn hình bạn đang dùng.

Bạn chỉ cần phần còn lại này nếu bạn viết [quy tắc workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) của Hyprland hoặc quy tắc cửa sổ cho một màn hình cụ thể. Đằng sau hậu trường, Hyprland vẫn đánh số các workspace trên tất cả các màn hình: màn hình laptop của bạn (hoặc màn hình đầu tiên) nhận 1–10, màn hình tiếp theo 11–20, và cứ thế, và mỗi màn hình giữ khối của nó mỗi lần bạn cắm nó vào. Hãy dùng các số đó trong các quy tắc của bạn, vì vậy workspace 12 là workspace thứ hai của màn hình thứ hai của bạn. `~/.local/state/omarchy/monitors/workspaces` liệt kê mỗi màn hình có khối nào.

### Màn hình Apple

Nếu bạn đang dùng một màn hình Apple, các phím độ sáng bàn phím thông thường cũng tự động hoạt động khi bạn focus vào nó. Việc này được thực hiện thông qua đèn nền kernel khi màn hình cung cấp một cái, và thông qua lệnh `asdcontrol` trong trường hợp còn lại.

Trên các máy Intel, hãy kết nối với các màn hình Apple bằng cáp Thunderbolt thông thường. Trên các máy khác không có Thunderbolt, bạn thường sẽ phải dùng một [cáp DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) để làm cho nó hoạt động. Cáp đó cũng là thứ giúp loa và webcam của Studio Display hoạt động đáng tin cậy.

Nếu bạn đang dùng một màn hình Apple 6K XDR, bạn có thể thấy một màn hình ma trong danh sách `hyprctl monitors`. Bạn có thể tắt nó bằng thứ gì đó như `hl.monitor({ output = "DP-2", disabled = true })` trong `~/.config/hypr/monitors.lua`.

### Nên mua màn hình nào

Omarchy phát huy tốt nhất trên một màn hình lớp retina có khả năng 2x. Đây là thứ bạn cần để có được các font lập trình viên đẹp, sắc nét đó, và đó là thứ mà hầu hết tất cả các laptop cao cấp mới với màn hình độ phân giải cao đều được tối ưu cho. Trên desktop, điều đó có nghĩa là một màn hình 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) hoặc một màn hình 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
