# Màn hình

Gần như mọi thứ về màn hình của bạn được đặt ở một nơi: bảng hiển thị trên thanh trên cùng, bạn mở bằng cách nhấp vào biểu tượng màn hình hoặc nhấn `Super + Ctrl + D`. Nó đặt tỷ lệ, độ sáng, độ phân giải, tần số quét, hướng xoay và vị trí cho từng màn hình, cộng với cỡ chữ cho toàn bộ desktop. Chương này bao gồm bảng đó, các phím tắt đi kèm với nó, và tệp cấu hình cho vài thứ bảng đó không chạm tới.

![Bảng hiển thị với thanh trượt cỡ chữ, các nút tỷ lệ từ 1x đến 4x, và bố cục của hai màn hình](images/monitors-display-panel.webp)

### Tỷ lệ

Tỷ lệ là mức độ lớn của mọi thứ được vẽ. Omarchy để Hyprland chọn một tỷ lệ cho từng màn hình, vì vậy một màn hình có mật độ thấp hơn không bị ép phải dùng 2x. Nếu lựa chọn đó không hợp ý bạn, chẳng hạn trên màn hình 4K 27" hoặc 32", hãy thay đổi nó:

- Chọn một tỷ lệ trong bảng hiển thị (`Super + Ctrl + D`), hoặc
- Bước qua các tỷ lệ chính (1x, 1.25x, 1.6x, 2x, 3x, 4x) bằng `Super + /` để tăng lên và `Super + Alt + /` để giảm xuống.

Theo cách nào, thay đổi chỉ áp dụng cho màn hình bạn đang tập trung vào, vì vậy màn hình laptop và màn hình ngoài có thể có tỷ lệ riêng của mỗi cái.

Các lựa chọn của bạn trong bảng được lưu theo từng màn hình vật lý trong `~/.local/state/omarchy/monitors/settings`, vì vậy chúng tồn tại qua một lần khởi động lại và đi theo màn hình đến bất kỳ cổng hoặc dock nào nó được cắm vào tiếp theo.

#### Khi một số ứng dụng hiện ra quá lớn

Các ứng dụng GTK và X11 là ngoại lệ đối với tỷ lệ theo từng màn hình. Chúng dùng chung một tỷ lệ cho mọi màn hình, được đặt bởi một biến môi trường tên là `GDK_SCALE`, và chúng ban đầu được vẽ cho một màn hình 2x cho đến khi bạn chọn một tỷ lệ trong bảng hiển thị. Vì vậy trên màn hình 1080p hoặc 1440p chúng có thể hiện ra quá lớn.

Cách khắc phục là chọn 1x cho màn hình đó trong bảng, sau đó thoát và mở lại các ứng dụng quá lớn, vì thay đổi chỉ đến được với các ứng dụng được khởi động sau nó. (Bạn có thể đóng tất cả cửa sổ cùng lúc bằng `Ctrl + Alt + Del`!)

Khi bạn đã chọn một tỷ lệ, `GDK_SCALE` đi theo màn hình có tỷ lệ thấp nhất, vì vậy với hai màn hình khác nhau, các ứng dụng này hiện ra hơi nhỏ trên màn hình có mật độ cao hơn thay vì quá lớn trên màn hình còn lại.

### Làm chữ lớn hơn hoặc nhỏ hơn

Tỷ lệ màn hình thay đổi kích thước của mọi thứ. Nếu tất cả những gì bạn muốn là _chữ_ lớn hơn hoặc nhỏ hơn, hãy dùng thanh trượt cỡ chữ trong bảng hiển thị, hoặc lệnh đằng sau nó:

```
omarchy display text size 14
```

Lệnh đó nhận một cỡ tính bằng pixel từ 9 đến 20, và thay đổi shell của Omarchy, các ứng dụng GTK, và terminal của bạn cùng nhau, vì vậy toàn bộ desktop giữ được tỷ lệ cân đối. Chạy nó mà không có đối số để xem bạn đang ở mức nào, và `omarchy display text size reset` để quay lại mặc định. Foot là kẻ chậm chân duy nhất: nó không có cách nào để tải lại cấu hình của nó, vì vậy các terminal đang chạy giữ nguyên cỡ cũ cho đến khi bạn mở một terminal mới.

### Điều khiển độ sáng

Độ sáng màn hình được điều khiển bằng các phím chức năng chuyên dụng cho tăng/giảm độ sáng. Giữ `Shift` trong khi nhấn chúng để đi đến độ sáng tối đa hoặc tối thiểu. Các phím điều khiển màn hình bạn đang tập trung vào, vì vậy các màn hình ngoài hỗ trợ DDC/CI (tiêu chuẩn để điều khiển một màn hình qua cáp của nó) được điều chỉnh giống như màn hình laptop.

### Mở rộng và phản chiếu màn hình laptop

Khi bạn kết nối một màn hình ngoài với laptop của bạn, màn hình được tự động mở rộng. Bạn có thể thay đổi điều đó thành phản chiếu thay vào đó bằng _Extend_ | _Mirror_ trong bảng hiển thị, _Trigger > Hardware_ trong menu Omarchy, hoặc `Super + Ctrl + Alt + Delete`. Điều này đặc biệt hữu ích nếu màn hình ngoài đó là một máy chiếu, và bạn muốn trình chiếu thứ gì đó trong khi làm việc.

Khi bạn đang mở rộng, đóng nắp laptop sẽ tự động tắt màn hình trong, và mở nắp sẽ bật nó trở lại. Bạn cũng có thể điều khiển điều này thủ công bằng _Trigger > Hardware_ trong menu Omarchy hoặc `Super + Ctrl + Delete`.

Việc đóng nắp làm gì phụ thuộc vào nguồn điện và màn hình:

| Tình huống | Đóng nắp |
| --- | --- |
| Đang cắm điện, có màn hình ngoài gắn kèm | Laptop vẫn thức, ngay cả khi màn hình ngoài ngắt kết nối trong chốc lát |
| Đang cắm điện, không có màn hình ngoài | Laptop khóa, nhưng không ngủ |
| Đang dùng pin | Laptop tạm dừng như bình thường |

### Sắp xếp nhiều màn hình

Bảng hiển thị vẽ các màn hình của bạn ở nơi chúng nằm: kéo một màn hình vào cạnh của một màn hình khác để di chuyển nó đến đó, và sự sắp xếp được lưu cùng với các cài đặt khác của từng màn hình.

Đối với bất cứ thứ gì bảng không bao gồm, hãy thêm các mục `hl.monitor` vào `~/.config/hypr/monitors.lua`. Tệp này đi kèm với các ví dụ được chú thích để giữ một màn hình tắt, các chế độ mà bảng không cung cấp, màu 10-bit, và tần số quét biến thiên, và [tài liệu về màn hình của Hyprland](https://wiki.hypr.land/Configuring/Basics/Monitors/) có phần còn lại. Bạn cũng có thể xem [Hyprmon](https://github.com/erans/hyprmon/), nếu bạn muốn một TUI giúp bạn định vị nhiều màn hình.

Omarchy không bao giờ chỉnh sửa `monitors.lua`, và các lựa chọn được thực hiện trong bảng được ưu tiên hơn bất kỳ quy tắc nào cho cùng một màn hình trong đó. Nếu bạn muốn đặt màn hình của mình hoàn toàn trong tệp đó, hãy thêm `omarchy_monitor_panel_settings = false` vào đó, và các thay đổi của bảng sẽ chỉ kéo dài cho đến khi Hyprland tải lại.

### Di chuyển giữa các màn hình

Các phím mũi tên hoạt động qua các màn hình có chung một cạnh trong bố cục của bạn. Các màn hình chỉ chạm nhau ở một góc, hoặc có một khoảng trống giữa chúng, không phải là màn hình kề nhau, vì vậy hãy dùng `Ctrl + Alt + Tab` để đi giữa chúng.

| Phím tắt | Qua các màn hình |
| --- | --- |
| `Super + Arrow` | Di chuyển tiêu điểm đến màn hình ở phía đó khi không còn cửa sổ nào theo hướng đó nữa |
| `Super + Shift + Arrow` | Hoán đổi với một cửa sổ trên màn hình ở phía đó |
| `Super + Alt + Arrow` | Di chuyển cửa sổ vào một nhóm trên màn hình ở phía đó |
| `Super + Shift + Ctrl + Arrow` | Di chuyển cửa sổ đến màn hình ở phía đó, vào workspace nó đang hiển thị |
| `Super + Shift + Alt + Arrow` | Di chuyển workspace đến màn hình ở phía đó, giữ nguyên số của nó nếu nó đang trống |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Di chuyển tiêu điểm đến màn hình tiếp theo hoặc trước đó, bất kể bố cục |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Ở lại màn hình bạn đang ở |

### Workspace trên từng màn hình

Mỗi màn hình có các workspace 1 đến 10 của riêng nó, vì vậy `Super + 1` luôn có nghĩa là workspace đầu tiên của màn hình bạn đang ở.

Bạn chỉ cần phần còn lại của mục này nếu bạn viết [quy tắc workspace](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) của Hyprland hoặc quy tắc cửa sổ cho một màn hình cụ thể. Đằng sau hậu trường, Hyprland vẫn đánh số workspace trên tất cả các màn hình: màn hình laptop của bạn (hoặc màn hình đầu tiên) nhận 1–10, màn hình tiếp theo 11–20, và cứ thế, và mỗi màn hình giữ khối của nó mỗi lần bạn cắm nó vào. Hãy dùng những số đó trong các quy tắc của bạn, vì vậy workspace 12 là workspace thứ hai của màn hình thứ hai của bạn. `~/.local/state/omarchy/monitors/workspaces` liệt kê mỗi màn hình có khối nào.

### Màn hình Apple

Nếu bạn đang dùng một màn hình Apple, các phím độ sáng bàn phím thông thường cũng hoạt động tự động khi bạn đang tập trung vào nó. Điều này được thực hiện thông qua lệnh `asdcontrol`.

Trên các máy Intel, hãy kết nối với màn hình Apple bằng một cáp Thunderbolt thông thường. Trên các máy khác không có Thunderbolt, bạn thường sẽ phải dùng một [cáp DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) để làm cho nó hoạt động. Cáp đó cũng là thứ giúp loa và webcam của một Studio Display hoạt động đáng tin cậy.

Nếu bạn đang dùng một màn hình Apple 6K XDR, bạn có thể thấy một màn hình ma trong danh sách `hyprctl monitors` của bạn. Bạn có thể tắt điều này bằng một cái gì đó như `hl.monitor({ output = "DP-2", disabled = true })` trong `~/.config/hypr/monitors.lua`.

### Nên mua màn hình nào

Omarchy phát huy tốt nhất trên một màn hình thuộc lớp retina có khả năng 2x. Đây là thứ bạn cần để có được những font lập trình đẹp, sắc nét đó, và đó là thứ mà gần như tất cả laptop cao cấp mới với màn hình độ phân giải cao được tối ưu cho. Trên desktop, điều đó có nghĩa là một màn hình 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) hoặc một màn hình 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
