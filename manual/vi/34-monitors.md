# Màn hình

Gần như mọi thứ về màn hình của bạn đều được thiết lập tại một nơi: bảng hiển thị trên thanh trên cùng, mà bạn mở bằng cách nhấp vào biểu tượng hiển thị hoặc nhấn `Super + Ctrl + D`. Nó thiết lập tỷ lệ, độ sáng, độ phân giải, tần số quét, hướng xoay và vị trí của từng màn hình, cộng với kích thước chữ cho toàn bộ desktop. Chương này trình bày bảng đó, các phím tắt đi kèm với nó, và tệp cấu hình cho một số ít thứ mà bảng không chạm tới được.

![Bảng hiển thị với thanh trượt kích thước chữ, các nút tỷ lệ từ 1x đến 4x, và bố cục của hai màn hình](images/monitors-display-panel.webp)

### Tỷ lệ

Tỷ lệ là mức độ lớn mà mọi thứ được vẽ. Omarchy để Hyprland chọn một tỷ lệ cho từng màn hình, vì vậy một màn hình có mật độ thấp hơn không bị ép phải dùng 2x. Nếu lựa chọn đó không hợp ý bạn, chẳng hạn trên một màn hình 4K 27" hoặc 32", hãy thay đổi nó:

- Chọn một tỷ lệ trong bảng hiển thị (`Super + Ctrl + D`), hoặc
- Bước qua các tỷ lệ chính (1x, 1.25x, 1.5x, 2x, 3x, 4x) bằng `Super + /` để tăng lên và `Super + Alt + /` để giảm xuống.

Dù bằng cách nào, thay đổi chỉ áp dụng cho màn hình bạn đang tập trung vào, vì vậy một màn hình laptop và một màn hình ngoài có thể mỗi cái có tỷ lệ riêng của chúng.

Các lựa chọn của bạn trong bảng được lưu theo từng màn hình vật lý trong `~/.local/state/omarchy/monitors/settings`, vì vậy chúng tồn tại qua lần khởi động lại và đi theo màn hình tới bất kỳ cổng hoặc dock nào nó được cắm vào tiếp theo.

#### Khi một số ứng dụng hiện ra quá lớn

Các ứng dụng GTK và X11 dùng chung một tỷ lệ cho mọi màn hình. Omarchy thiết lập `GDK_SCALE` từ tỷ lệ của màn hình đã kết nối thấp nhất, làm tròn thành một số nguyên, ngay cả trước khi bạn mở bảng hiển thị. Trên hai màn hình khác nhau, những ứng dụng đó có thể trông hơi nhỏ trên màn hình dày đặc hơn.

Nếu tỷ lệ tự động sai đối với màn hình của bạn, hãy chọn một tỷ lệ trong bảng và khởi động lại các ứng dụng trông sai. Nếu các ứng dụng được mở từ launcher vẫn dùng tỷ lệ trước đó, hãy đăng xuất rồi đăng nhập lại. Bạn cũng có thể thiết lập `GDK_SCALE` bằng một dòng như `hl.env("GDK_SCALE", "1")` trong `~/.config/hypr/monitors.lua`. Một tỷ lệ đã lưu trong bảng cho một màn hình đã kết nối sẽ được ưu tiên.

### Làm chữ lớn hơn hoặc nhỏ hơn

Tỷ lệ màn hình thay đổi kích thước của mọi thứ. Nếu tất cả những gì bạn muốn là chữ _lớn hơn hoặc nhỏ hơn_, hãy dùng thanh trượt kích thước chữ trong bảng hiển thị, hoặc lệnh đằng sau nó:

```
omarchy display text size 14
```

Lệnh đó nhận một kích thước pixel từ 9 đến 20, và thay đổi shell của Omarchy, các ứng dụng GTK, và terminal của bạn cùng nhau, vì vậy toàn bộ desktop giữ đúng tỷ lệ. Chạy nó mà không có đối số để xem bạn đang ở đâu, và `omarchy display text size reset` để quay lại mặc định. Foot là kẻ chậm chạp duy nhất: nó không có cách nào để tải lại cấu hình của nó, vì vậy các terminal đang chạy giữ kích thước cũ của chúng cho đến khi bạn mở một terminal mới.

### Kiểm soát độ sáng

Độ sáng màn hình được kiểm soát bởi các phím chức năng chuyên dụng cho tăng độ sáng/giảm độ sáng. Giữ `Shift` trong khi nhấn chúng để đi tới độ sáng tối đa hoặc tối thiểu. Các phím kiểm soát màn hình bạn đang tập trung vào, vì vậy các màn hình ngoài được điều chỉnh giống như màn hình laptop, hoặc thông qua một đèn nền kernel mà màn hình cung cấp hoặc qua DDC/CI (chuẩn để điều khiển một màn hình qua cáp của nó).

### Mở rộng và phản chiếu màn hình laptop

Khi bạn kết nối một màn hình ngoài với laptop của bạn, màn hình được tự động mở rộng. Bạn có thể thay đổi điều đó thành phản chiếu thay thế bằng _Extend_ | _Mirror_ trong bảng hiển thị, _Trigger > Hardware_ trong menu Omarchy, hoặc `Super + Ctrl + Alt + Delete`. Điều này đặc biệt hữu ích nếu màn hình ngoài đó là một máy chiếu, và bạn muốn trình chiếu thứ gì đó trong khi làm việc.

Khi bạn đang mở rộng, việc đóng nắp trên laptop tự động tắt màn hình trong, và mở nắp sẽ bật nó lại. Bạn cũng có thể kiểm soát điều này thủ công bằng _Trigger > Hardware_ trong menu Omarchy hoặc `Super + Ctrl + Delete`.

Việc đóng nắp làm gì tùy thuộc vào nguồn điện và các màn hình:

| Tình huống | Đóng nắp |
| --- | --- |
| Đang cắm điện, có màn hình ngoài gắn kèm | Laptop vẫn thức, ngay cả khi màn hình ngoài ngắt kết nối trong chốc lát |
| Đang cắm điện, không có màn hình ngoài | Laptop khóa, nhưng không ngủ |
| Đang dùng pin | Laptop tạm dừng như thường lệ |

### Sắp xếp nhiều màn hình

Bảng hiển thị vẽ các màn hình của bạn tại nơi chúng nằm: kéo một màn hình sát vào cạnh của một màn hình khác để di chuyển nó tới đó, và cách sắp xếp được lưu cùng với các thiết lập khác của từng màn hình.

Đối với bất cứ thứ gì bảng không bao quát, hãy thêm các mục `hl.monitor` vào `~/.config/hypr/monitors.lua`. Tệp này đi kèm với các ví dụ đã chú thích cho việc giữ một màn hình tắt, các chế độ mà bảng không cung cấp, màu 10-bit, và tần số quét biến thiên, và [tài liệu về màn hình của Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) có phần còn lại. Bạn cũng có thể xem [Hyprmon](https://github.com/erans/hyprmon/), nếu bạn muốn một TUI giúp bạn định vị nhiều màn hình.

Omarchy không bao giờ chỉnh sửa `monitors.lua`, và các lựa chọn được thực hiện trong bảng được ưu tiên hơn bất kỳ quy tắc nào cho cùng một màn hình trong đó. Nếu bạn muốn thiết lập các màn hình của mình hoàn toàn trong tệp đó, hãy thêm `omarchy_monitor_panel_settings = false` vào nó, và các thay đổi của bảng sẽ chỉ kéo dài cho đến khi Hyprland tải lại.

### Di chuyển giữa các màn hình

Các phím mũi tên hoạt động qua các màn hình có chung một cạnh trong bố cục của bạn. Các màn hình chỉ chạm nhau tại một góc, hoặc có một khoảng trống giữa chúng, không phải là hàng xóm, vì vậy hãy dùng `Ctrl + Alt + Tab` để đi giữa chúng.

| Phím tắt | Qua các màn hình |
| --- | --- |
| `Super + Arrow` | Di chuyển tiêu điểm tới màn hình ở phía đó khi không còn cửa sổ nào theo hướng đó nữa |
| `Super + Shift + Arrow` | Hoán đổi với một cửa sổ trên màn hình ở phía đó |
| `Super + Alt + Arrow` | Di chuyển cửa sổ vào một nhóm trên màn hình ở phía đó |
| `Super + Shift + Ctrl + Arrow` | Di chuyển cửa sổ tới màn hình ở phía đó, vào workspace mà nó đang hiển thị |
| `Super + Shift + Alt + Arrow` | Di chuyển workspace tới màn hình ở phía đó, giữ số của nó nếu nó còn trống |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Di chuyển tiêu điểm tới màn hình tiếp theo hoặc trước đó, bất kể bố cục |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ở lại trên màn hình bạn đang ở |

### Các workspace trên từng màn hình

Mỗi màn hình có các workspace 1 đến 10 của riêng nó, vì vậy `Super + 1` luôn có nghĩa là workspace đầu tiên của màn hình bạn đang ở.

Bạn chỉ cần phần còn lại của mục này nếu bạn viết [quy tắc workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) của Hyprland hoặc quy tắc cửa sổ cho một màn hình cụ thể. Đằng sau hậu trường, Hyprland vẫn đánh số các workspace qua tất cả các màn hình: màn hình laptop của bạn (hoặc màn hình đầu tiên) nhận 1–10, màn hình tiếp theo 11–20, và cứ thế, và mỗi màn hình giữ khối của nó mỗi khi bạn cắm nó vào. Hãy dùng những số đó trong các quy tắc của bạn, vì vậy workspace 12 là workspace thứ hai của màn hình thứ hai của bạn. `~/.local/state/omarchy/monitors/workspaces` liệt kê khối nào mỗi màn hình có.

### Màn hình Apple

Nếu bạn đang dùng một màn hình Apple, các phím độ sáng bàn phím thông thường cũng hoạt động tự động khi bạn đang tập trung vào nó. Điều này được thực hiện thông qua đèn nền kernel khi màn hình cung cấp một cái, và thông qua lệnh `asdcontrol` trong trường hợp khác.

Trên các máy Intel, hãy kết nối với các màn hình Apple bằng một cáp Thunderbolt thông thường. Trên các máy khác không có Thunderbolt, bạn thường sẽ phải dùng một [DP + USB-A -> USB-C cable](https://www.amazon.com/dp/B0BNX7MS6N) để làm cho nó hoạt động. Cáp đó cũng là thứ giúp loa và webcam của một Studio Display hoạt động đáng tin cậy.

Nếu bạn đang dùng một màn hình Apple 6K XDR, bạn có thể thấy một màn hình ma trong danh sách `hyprctl monitors` của bạn. Bạn có thể tắt điều này bằng thứ gì đó như `hl.monitor({ output = "DP-2", disabled = true })` trong `~/.config/hypr/monitors.lua`.

### Nên mua màn hình nào

Omarchy ở trạng thái tốt nhất trên một màn hình hạng retina có khả năng 2x. Đây là thứ bạn cần để có được những phông chữ lập trình đẹp, sắc nét đó, và đó là thứ mà gần như tất cả các laptop cao cấp mới với màn hình độ phân giải cao đều được tối ưu cho. Trên desktop, điều đó có nghĩa là một màn hình 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) hoặc một màn hình 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
