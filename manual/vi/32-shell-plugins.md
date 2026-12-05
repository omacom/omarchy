# Các plugin shell

Desktop Omarchy chạy dưới dạng một tiến trình Quickshell duy nhất tồn tại lâu dài có tên là `omarchy-shell`, và hầu như mọi thứ bạn thấy trên màn hình đều là một plugin bên trong nó. Thanh bar là một plugin. Các panel thả xuống từ nó cũng vậy, các lớp phủ toàn màn hình như bộ chọn emoji và trình quản lý clipboard, chính menu Omarchy, màn hình khóa, hộp thoại polkit, và các dịch vụ headless theo dõi pin của bạn và làm cho màn hình ấm hơn vào ban đêm cũng vậy.

Đó không chỉ là một chi tiết triển khai. Điều đó có nghĩa là bạn có thể tắt các phần của desktop, thay thế chúng, hoặc tự viết plugin của riêng mình mà không cần chạm vào một dòng mã nguồn nào của Omarchy.

Các plugin first-party được đi kèm với Omarchy và nằm trong `$OMARCHY_PATH/shell/plugins/`. Bất cứ thứ gì bạn tự thêm vào — các thử nghiệm của riêng bạn, hoặc thứ gì đó bạn tìm thấy trên GitHub — đều nằm trong `~/.config/omarchy/plugins/`. Cả hai đều được phát hiện theo cùng một cách khi khởi động, nhưng các plugin tích hợp sẵn nhận được các giao diện shell đáng tin cậy trong khi các plugin của bên thứ ba nhận được một giao diện giới hạn được giới hạn trong phạm vi dịch vụ và vòng đời của chính chúng. Các bản clone của plugin tích hợp sẵn chỉ giữ lại cấu hình theo nguồn cụ thể và các lệnh gọi UI cần thiết cho hành vi gốc.

## Xem những gì bạn đang có

```
omarchy plugin list
```

Lệnh đó in ra mọi plugin đã được phát hiện cùng với id của nó, nó có đang được bật hay không, nó là plugin first-party hay của bên thứ ba, các loại của nó, và tên hiển thị của nó. Thêm `--json` nếu bạn đang đưa kết quả vào một thứ khác.

Id plugin được đặt trong namespace. Tất cả các plugin tích hợp sẵn đều bắt đầu bằng `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — và namespace đó được giữ riêng, vì vậy một plugin của bên thứ ba không bao giờ có thể chiếm lấy nó.

## Bật và tắt chúng

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Hoặc dùng menu: _Setup > Plugins_ có Enable, Disable, Add, Clone, và Remove, mỗi mục đều có một bộ chọn chỉ cung cấp các plugin phù hợp với hành động đó.

Trạng thái đã bật được lưu trong `~/.config/omarchy/shell.json`, và quy tắc hơi khác nhau đối với hai loại plugin. Một plugin của bên thứ ba được bật chính xác khi id của nó xuất hiện ở đâu đó trong file đó — dưới dạng một mục bố cục thanh bar, dưới dạng một mục trong `plugins[]`, hoặc dưới dạng `bar.id`. Các plugin first-party không phải là widget thanh bar thì ngược lại: chúng được bật theo mặc định và chỉ tắt khi được liệt kê trong `disabledPlugins[]`.

Một plugin thanh bar đầy đủ hoàn toàn không có trạng thái tắt. Luôn luôn có đúng một thanh bar, vì vậy bạn thay thế nó bằng cách bật một thanh bar khác. Vị trí đặt widget trên thanh bar được trình bày trong [thanh trên cùng](05-the-top-bar.md).

## Thêm một plugin từ git

Một plugin của bên thứ ba chỉ đơn giản là một repo git với một `manifest.json` ở thư mục gốc của nó.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Trước khi làm bất cứ điều gì, nó nói rõ với bạn rằng các plugin chạy dưới dạng mã tùy ý, không được sandbox bên trong tiến trình shell tồn tại lâu dài của bạn, cho bạn xem URL, và yêu cầu bạn xác nhận. Hãy coi trọng điều đó. Giao diện plugin của bên thứ ba không trực tiếp để lộ các dịch vụ xác thực, và một thanh bar thay thế chỉ nhận được các khả năng giới hạn cho UI không liên quan đến xác thực đã được cấu hình. Các plugin trực quan vẫn chia sẻ cảnh QML của shell và có thể duyệt qua các đối tượng cha thông thường, trong khi tất cả mã plugin đều chạy với mọi thứ mà tài khoản người dùng của bạn có thể truy cập. Trạng thái xác thực được bảo vệ riêng bằng cách giữ các dịch vụ đó nằm ngoài đồ thị đối tượng host có thể truy cập được. Chỉ thêm các repo mà bạn sẵn sàng chạy, và hãy đọc chúng trước khi bật chúng.

Một thanh bar thay thế có thể hiển thị các widget đã cài đặt, nhưng các widget của bên thứ ba dựa trên dịch vụ có thể bị giảm chức năng ở đó vì thanh bar không được phép yêu cầu đối tượng dịch vụ trực tiếp của một plugin khác. Hãy chuyển lại về `omarchy.bar` tích hợp sẵn nếu một widget như vậy cần dịch vụ đi kèm của nó.

Sau đó nó clone repo vào một thư mục staging, xác thực manifest, từ chối cài đặt nếu một plugin khác đã chiếm id đó, và di chuyển nó vào `~/.config/omarchy/plugins/<id>/`. Nếu không có `--enable`, nó sẽ hỏi bạn có muốn bật nó ngay bây giờ hay không, và bạn có thể nói không và đi đọc mã trước. Để chỉ định vị trí của một widget thanh bar, hãy đưa cho nó một vị trí đặt — `--section tray`, `--index 2`, hoặc `--before`/`--after` một widget khác — điều này sẽ bật nó ngay tại đó, không cần hỏi thêm. Nó không bao giờ chạy bất cứ thứ gì từ plugin, không bao giờ thực thi hook cài đặt, và không bao giờ yêu cầu sudo — nó clone các file, kiểm tra manifest, và lật một bit qua IPC.

Việc cập nhật là một lần pull fast-forward của cùng checkout đó:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Khi không có id, nó cập nhật mọi plugin được quản lý bằng git mà bạn có. Nó cho bạn xem diff trước khi áp dụng, từ chối cập nhật nếu bạn có các thay đổi cục bộ mà nó không thể fast-forward qua, và khôi phục lại nếu phiên bản mới không vượt qua được quá trình xác thực.

```
omarchy plugin remove acme.weather
```

Việc gỡ bỏ đầu tiên sẽ vô hiệu hóa plugin, sau đó xóa nó nếu đó là một checkout git (repo vẫn còn ở upstream) hoặc hủy liên kết nó nếu đó là một symlink. Một thư mục plugin làm thủ công không có repo git sẽ được di chuyển vào một bản sao lưu có dấu thời gian bên trong thư mục plugins thay vì bị xóa hoàn toàn.

## Clone một plugin tích hợp sẵn để sửa đổi nó

Đây là phần tôi thích nhất. Nếu bạn muốn thay đổi cách một widget tích hợp sẵn hoạt động, đừng sửa các file nằm dưới `$OMARCHY_PATH` — chúng thuộc về gói và bản cập nhật tiếp theo sẽ ghi đè lên chúng. Thay vào đó hãy clone nó:

```
omarchy plugin clone omarchy.clock
```

Lệnh đó sao chép toàn bộ plugin vào `~/.config/omarchy/plugins/dhh.clock` (tên người dùng của bạn, không phải của tôi), đổi tên nó thành "My Clock", bật nó, và chuyển shell từ plugin tích hợp sẵn sang bản sao của bạn — giữ nguyên vị trí và cài đặt của một widget thanh bar hiện có. Thêm `--edit` để mở thư mục mới trong `$EDITOR` của bạn ngay lập tức, đó là điều mà mục _Setup > Plugins > Clone Plugin_ trong menu làm cho bạn.

Tiền tố tên người dùng giữ cho id của bản clone là của riêng bạn, vì vậy việc chia sẻ nó sẽ không xung đột với bản của bất kỳ ai khác. Các lệnh gọi được thực hiện tới id tích hợp sẵn gốc sẽ được chuyển tới bản clone của bạn, vì vậy không có thứ gì từng tham chiếu tới `omarchy.clock` cần phải cập nhật. Và nếu bạn làm rối tung nó lên, `omarchy plugin remove dhh.clock` sẽ đưa plugin tích hợp sẵn trở lại.

Việc lưu một file ở bất cứ đâu dưới `~/.config/omarchy/plugins/` sẽ tự động tải lại mã plugin, vì vậy bạn có thể cứ để trình soạn thảo mở và xem các thay đổi của mình xuất hiện.

## Tự viết plugin của riêng bạn

Một plugin là một thư mục với một `manifest.json` và một ít QML. Manifest khai báo `schemaVersion: 1`, một `id`, `name`, `version`, một hoặc nhiều `kinds`, và một đối tượng `entryPoints` trỏ tới file QML cho mỗi loại:

| Kind | Nó là gì |
|------|------------|
| `bar-widget` | Một thành phần mà thanh bar đang hoạt động có thể thả vào một section |
| `panel` | Một cửa sổ nổi cố định hoặc được triệu hồi |
| `overlay` | Một lớp phủ toàn màn hình |
| `menu` | Một bề mặt menu được triệu hồi |
| `service` | Một singleton headless không có UI |
| `bar` | Một thanh bar đầy đủ thay thế thanh bar tích hợp sẵn |

Một plugin có thể khai báo nhiều loại cùng lúc — plugin media vừa là một `service` vừa là một `bar-widget`. Các widget thanh bar nhận được một khối `barWidget` bổ sung với tên hiển thị, một category, một `defaultSection` tùy chọn, và `allowMultiple`, cho biết việc có nhiều hơn một widget đó trên thanh bar có hợp lý hay không. Hầu hết các widget đặt nó thành `false`; các spacer và indicator đặt nó thành `true`.

Trước khi bạn xuất bản bất cứ thứ gì, hãy kiểm tra nó:

```
omarchy plugin validate ./my-plugin
```

Lệnh đó chạy cùng các kiểm tra mà shell thực hiện vào thời điểm tải: phiên bản schema, các trường bắt buộc, một id không bị giữ riêng, các entry point là đường dẫn tương đối an toàn và thực sự tồn tại, một entry point cho mọi loại bạn đã khai báo, và không có symlink ở bất cứ đâu bên trong thư mục.

Để phát triển plugin, hãy xem [tài liệu tham khảo shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) và [danh mục plugin first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Chia sẻ plugin của bạn với thế giới

Khi bạn đã làm ra thứ gì đó mình thích, hãy đưa nó vào một repo git công khai. Đó là toàn bộ cơ chế phân phối — bất kỳ ai sau đó cũng có thể chạy `omarchy plugin add` với URL của bạn và có nó chạy trong vài giây.

Để giúp mọi người thực sự tìm thấy nó, hãy liệt kê nó tại [plugins.omarchy.org](https://plugins.omarchy.org). Đó là marketplace cho các plugin shell Omarchy, và đó là nơi đầu tiên nên tìm khi bạn tự hỏi liệu ai đó đã xây dựng widget mà bạn sắp viết hay chưa. Hãy duyệt qua nó trước khi bạn bắt đầu!
