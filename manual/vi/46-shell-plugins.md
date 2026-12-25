# Các plugin của shell

Hầu như mọi thứ bạn thấy trên desktop Omarchy đều là một plugin: thanh trên cùng và từng widget trên đó, các panel thả xuống từ nó, các overlay toàn màn hình như bộ chọn emoji và trình quản lý clipboard, chính menu Omarchy, màn hình khóa, và các dịch vụ nền theo dõi pin của bạn và làm ấm màn hình của bạn vào ban đêm. Tất cả chúng đều chạy bên trong một chương trình sống lâu duy nhất có tên là `omarchy-shell`, được xây dựng trên Quickshell.

Điều đó quan trọng với bạn vì nó có nghĩa là bạn có thể tắt các phần của desktop, thay thế chúng, thêm những plugin do người khác làm, hoặc tự viết plugin của riêng mình, mà không cần chạm vào một dòng mã nguồn nào của Omarchy.

Có hai loại:

- **Plugin tích hợp sẵn** đi kèm với Omarchy và nằm trong `$OMARCHY_PATH/shell/plugins/`. Id của chúng đều bắt đầu bằng `omarchy.`, như `omarchy.clock`, `omarchy.network`, và `omarchy.notifications`. Tiền tố đó được dành riêng, vì vậy không plugin của ai khác có thể chiếm nó.
- **Plugin của bên thứ ba** là bất cứ thứ gì bạn tự thêm vào, các thử nghiệm của riêng bạn hoặc thứ gì đó bạn tìm thấy trên mạng. Chúng nằm trong `~/.config/omarchy/plugins/`, và có tầm nhìn hạn chế hơn về shell so với các plugin tích hợp sẵn.

## Xem những gì bạn có

```
omarchy plugin list
```

Lệnh đó in ra mọi plugin kèm id của nó, cho biết nó có đang được bật hay không, nó là plugin tích hợp sẵn hay của bên thứ ba, các loại của nó, và tên hiển thị của nó. Thêm `--json` nếu bạn đang đưa nó vào thứ khác.

## Bật và tắt chúng

Sử dụng _Setup > Plugins_ trong menu Omarchy (`Super + Space`), nơi có Enable, Disable, Add, Clone, và Remove, mỗi mục đều có một bộ chọn chỉ cung cấp những plugin phù hợp cho hành động đó. Hoặc từ terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Chính thanh đó là một plugin không có trạng thái tắt. Luôn luôn có đúng một thanh, vì vậy bạn thay thế nó bằng cách bật một thanh khác. Vị trí các widget nằm trên thanh được trình bày trong [thanh trên cùng](09-the-top-bar.md).

## Thêm một plugin do người khác làm

Hãy bắt đầu tại [plugins.omarchy.org](https://plugins.omarchy.org), chợ cho các plugin shell của Omarchy. Một plugin của bên thứ ba chỉ là một repo git với một `manifest.json` ở thư mục gốc của nó, vì vậy bạn thêm một plugin bằng URL của nó, từ _Setup > Plugins > Add_ hoặc terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Trước khi làm bất cứ điều gì, nó hiển thị URL cho bạn và yêu cầu bạn xác nhận. Hãy coi trọng điều đó: một plugin là mã không được sandbox chạy bên trong desktop của bạn, với mọi thứ tài khoản người dùng của bạn có thể truy cập. Omarchy giữ các dịch vụ xác thực của nó ngoài tầm với của một plugin của bên thứ ba, nhưng đó là bức tường duy nhất. Chỉ thêm những repo bạn sẵn sàng chạy, và đọc chúng trước khi bạn bật chúng.

Việc thêm một plugin chỉ sao chép các file. Nó tải repo xuống, kiểm tra đó là một plugin hợp lệ, từ chối nếu một plugin khác đã chiếm cùng id, và di chuyển nó vào `~/.config/omarchy/plugins/<id>/`. Nó không bao giờ chạy bất cứ thứ gì từ plugin, không bao giờ thực thi một hook cài đặt, và không bao giờ yêu cầu sudo. Nếu không có `--enable` nó sẽ hỏi bạn có muốn bật nó ngay bây giờ không, và bạn có thể nói không và đi đọc mã trước.

Để chỉ định vị trí một widget trên thanh sẽ đến, hãy cung cấp một vị trí cho nó: `--section tray`, `--index 2`, hoặc `--before`/`--after` một widget khác. Điều đó bật nó ngay tại đó, mà không hỏi.

### Cập nhật

```
omarchy plugin update acme.weather
omarchy plugin update
```

Khi không có id, nó cập nhật mọi plugin bạn đã thêm từ git. Nó hiển thị diff cho bạn trước khi áp dụng, từ chối cập nhật nếu bạn có các thay đổi cục bộ mà nó không thể fast-forward qua, và khôi phục lại nếu phiên bản mới không qua được kiểm tra hợp lệ.

### Gỡ bỏ

```
omarchy plugin remove acme.weather
```

Việc gỡ bỏ sẽ tắt plugin trước, sau đó xóa nó nếu nó đến từ git (repo vẫn còn trên mạng), hoặc hủy liên kết nó nếu nó là một symlink. Một thư mục plugin tự làm không có repo git sẽ được di chuyển vào một bản sao lưu có dấu thời gian bên trong thư mục plugins thay vì bị xóa hoàn toàn.

## Clone một plugin tích hợp sẵn để chỉnh sửa nó

Đây là phần tôi thích nhất. Nếu bạn muốn thay đổi cách một widget tích hợp sẵn hoạt động, đừng chỉnh sửa các file dưới `$OMARCHY_PATH`. Những file đó thuộc về gói và bản cập nhật tiếp theo sẽ ghi đè lên chúng. Thay vào đó hãy clone nó:

```
omarchy plugin clone omarchy.clock
```

Điều đó sao chép toàn bộ plugin vào `~/.config/omarchy/plugins/dhh.clock` (tên người dùng của bạn, không phải của tôi), đổi tên nó thành "My Clock", bật nó, và chuyển shell từ bản tích hợp sẵn sang bản sao của bạn, giữ nguyên vị trí và cài đặt của một widget trên thanh hiện có. Thêm `--edit` để mở thư mục mới trong `$EDITOR` của bạn ngay lập tức, đó là điều mục _Setup > Plugins > Clone_ trong menu làm cho bạn.

Tiền tố tên người dùng giữ id của bản clone là của riêng bạn, vì vậy việc chia sẻ nó không xung đột với bất kỳ ai khác. Bất cứ thứ gì tham chiếu đến `omarchy.clock` đều được chuyển đến bản clone của bạn, vì vậy không thứ gì khác cần cập nhật. Và nếu bạn làm rối tung nó lên, `omarchy plugin remove dhh.clock` sẽ đưa bản tích hợp sẵn trở lại.

Việc lưu một file ở bất cứ đâu dưới `~/.config/omarchy/plugins/` sẽ tự động tải lại plugin, vì vậy bạn có thể để trình chỉnh sửa mở và xem các thay đổi của mình có hiệu lực.

## Tự viết plugin của riêng bạn

Một plugin là một thư mục với một `manifest.json` và một ít QML, ngôn ngữ mà các giao diện Quickshell được viết bằng. Manifest khai báo `schemaVersion: 1`, một `id`, `name`, `version`, một hoặc nhiều `kinds`, và một đối tượng `entryPoints` trỏ đến file QML cho mỗi loại:

| Loại | Nó là gì |
|------|------------|
| `bar-widget` | Một thành phần mà thanh đang hoạt động có thể thả vào một phần |
| `panel` | Một cửa sổ nổi cố định hoặc được triệu hồi |
| `overlay` | Một overlay toàn màn hình |
| `menu` | Một bề mặt menu được triệu hồi |
| `service` | Một singleton headless không có UI |
| `bar` | Một thanh đầy đủ thay thế thanh tích hợp sẵn |

Một plugin có thể khai báo nhiều loại cùng lúc: plugin media vừa là một `service` vừa là một `bar-widget`. Các widget trên thanh nhận thêm một khối `barWidget` với một tên hiển thị, một danh mục, một `defaultSection` tùy chọn, và `allowMultiple`, cho biết liệu việc có nhiều hơn một widget trên thanh có hợp lý hay không. Hầu hết các widget đặt nó thành `false`; các spacer và indicator đặt nó thành `true`.

Trước khi bạn xuất bản bất cứ thứ gì, hãy kiểm tra nó:

```
omarchy plugin validate ./my-plugin
```

Điều đó chạy các kiểm tra giống như shell thực hiện tại thời điểm tải: phiên bản schema, các trường bắt buộc, một id không bị dành riêng, các entry point là đường dẫn tương đối an toàn và thực sự tồn tại, một entry point cho mọi loại bạn đã khai báo, và không có symlink ở bất cứ đâu bên trong thư mục.

Để phát triển plugin, hãy xem [tài liệu tham khảo shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) và [danh mục plugin của bên thứ nhất](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Plugin của bên thứ ba có thể và không thể làm gì

- Một plugin của bên thứ ba nhận một giao diện được giới hạn trong dịch vụ và vòng đời của chính nó, mà không có quyền truy cập trực tiếp vào các dịch vụ xác thực. Các plugin trực quan vẫn chia sẻ scene QML của shell, và tất cả mã plugin chạy với mọi thứ tài khoản người dùng của bạn có thể truy cập.
- Một bản clone của một plugin tích hợp sẵn chỉ giữ các lệnh gọi cấu hình và UI mà bản gốc của nó cần.
- Một thanh thay thế có thể hiển thị các widget đã cài đặt, nhưng một widget của bên thứ ba phụ thuộc vào dịch vụ nền của chính nó có thể bị giảm chức năng ở đó, vì thanh không được phép yêu cầu dịch vụ đang hoạt động của một plugin khác. Hãy chuyển về `omarchy.bar` tích hợp sẵn nếu một widget như vậy cần dịch vụ đồng hành của nó.

### Trạng thái bật được lưu trữ như thế nào

Trạng thái bật nằm trong `~/.config/omarchy/shell.json`. Một plugin của bên thứ ba được bật chính xác khi id của nó xuất hiện ở đâu đó trong file đó: dưới dạng một mục bố cục thanh, dưới dạng một mục trong `plugins[]`, hoặc dưới dạng `bar.id`. Các plugin tích hợp sẵn không phải là widget trên thanh thì ngược lại: chúng bật theo mặc định và chỉ tắt khi được liệt kê trong `disabledPlugins[]`.

## Chia sẻ plugin của bạn với thế giới

Khi bạn đã làm ra thứ gì đó mà bạn thích, hãy đưa nó vào một repo git công khai. Đó là toàn bộ cơ chế phân phối: sau đó bất kỳ ai cũng có thể chạy `omarchy plugin add` với URL của bạn và có nó chạy trong vài giây.

Để giúp mọi người thực sự tìm thấy nó, hãy liệt kê nó tại [plugins.omarchy.org](https://plugins.omarchy.org). Đó cũng là nơi đầu tiên nên xem khi bạn tự hỏi liệu ai đó đã xây dựng widget mà bạn sắp viết chưa. Hãy duyệt nó trước khi bạn bắt đầu!
