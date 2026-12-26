# Plugin Shell

Hầu như mọi thứ bạn thấy trên desktop Omarchy đều là một plugin: thanh trên cùng và mỗi widget trên đó, các panel thả xuống từ nó, các lớp phủ toàn màn hình như bộ chọn emoji và trình quản lý clipboard, chính menu Omarchy, màn hình khóa, và các dịch vụ nền theo dõi pin của bạn và làm ấm màn hình của bạn vào ban đêm. Tất cả chúng đều chạy bên trong một chương trình sống lâu dài duy nhất có tên là `omarchy-shell`, được xây dựng trên Quickshell.

Điều đó quan trọng với bạn vì nó có nghĩa là bạn có thể tắt các phần của desktop, thay thế chúng, thêm những plugin do người khác tạo ra, hoặc tự viết plugin của riêng mình, mà không cần chạm vào một dòng mã nguồn nào của Omarchy.

Có hai loại:

- **Plugin tích hợp sẵn** đi kèm với Omarchy và nằm trong `$OMARCHY_PATH/shell/plugins/`. Id của chúng đều bắt đầu bằng `omarchy.`, như `omarchy.clock`, `omarchy.network`, và `omarchy.notifications`. Tiền tố đó được dành riêng, vì vậy plugin của bất kỳ ai khác cũng không thể nhận nó.
- **Plugin của bên thứ ba** là bất cứ thứ gì bạn tự thêm vào, các thử nghiệm của riêng bạn hoặc thứ gì đó bạn tìm thấy trên mạng. Chúng nằm trong `~/.config/omarchy/plugins/`, và có tầm nhìn hạn chế hơn về shell so với các plugin tích hợp sẵn.

## Xem những gì bạn đang có

```
omarchy plugin list
```

Lệnh đó in ra mọi plugin kèm theo id của nó, liệu nó có đang được bật hay không, nó là plugin tích hợp sẵn hay của bên thứ ba, các loại của nó, và tên hiển thị của nó. Thêm `--json` nếu bạn đang đưa nó vào một thứ khác.

## Bật và tắt chúng

Dùng _Setup > Plugins_ trong menu Omarchy (`Super + Space`), nơi có Enable, Disable, Add, Clone, và Remove, mỗi mục đều có một bộ chọn chỉ cung cấp các plugin phù hợp với hành động đó. Hoặc từ terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bản thân thanh này là một plugin không có trạng thái tắt. Luôn luôn có đúng một thanh, vì vậy bạn thay thế nó bằng cách bật một thanh khác. Vị trí các widget nằm trên thanh được trình bày trong [thanh trên cùng](09-the-top-bar.md).

Các lời nhắc ủy quyền trên desktop của Omarchy (Polkit) cần màn hình khóa để xác nhận rằng bạn đã mở khóa. Nếu bạn tắt `omarchy.lock` mà không có một bản thay thế hoạt động được, desktop sẽ từ chối các yêu cầu mà không hiển thị lời nhắc, ngay cả khi bạn đang dùng desktop. Hãy chạy `omarchy plugin enable omarchy.lock` và thử lại hành động đó. Điều này không thay đổi cách `sudo` hoạt động trong terminal.

## Thêm một plugin do người khác tạo ra

Bắt đầu tại [plugins.omarchy.org](https://plugins.omarchy.org), chợ dành cho các plugin shell của Omarchy. Một plugin của bên thứ ba chỉ là một git repo với một `manifest.json` ở thư mục gốc của nó, vì vậy bạn thêm một plugin bằng URL của nó, từ _Setup > Plugins > Add_ hoặc terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Trước khi làm bất cứ điều gì, nó sẽ cho bạn xem URL và yêu cầu bạn xác nhận. Hãy xem xét điều đó một cách nghiêm túc: một plugin là mã không được sandbox chạy bên trong desktop của bạn, với mọi thứ mà tài khoản người dùng của bạn có thể truy cập. Omarchy giữ các dịch vụ xác thực của nó ngoài tầm với của một plugin của bên thứ ba, nhưng đó là bức tường duy nhất. Chỉ thêm các repo mà bạn sẵn sàng chạy, và hãy đọc chúng trước khi bạn bật chúng.

Việc thêm một plugin chỉ sao chép các tệp. Nó tải repo xuống, kiểm tra xem đó có phải là một plugin hợp lệ hay không, từ chối nếu một plugin khác đã nhận cùng một id, và di chuyển nó vào `~/.config/omarchy/plugins/<id>/`. Nó không bao giờ chạy bất cứ thứ gì từ plugin, không bao giờ thực thi một install hook, và không bao giờ yêu cầu sudo. Nếu không có `--enable`, nó sẽ hỏi liệu bạn có muốn bật nó ngay bây giờ hay không, và bạn có thể nói không và đi đọc mã trước.

Để cho biết một widget trên thanh sẽ đi đến đâu, hãy cung cấp cho nó một vị trí: `--section tray`, `--index 2`, hoặc `--before`/`--after` một widget khác. Điều đó sẽ bật nó ngay tại đó, mà không cần hỏi.

### Cập nhật

```
omarchy plugin update acme.weather
omarchy plugin update
```

Khi không có id, nó sẽ cập nhật mọi plugin bạn đã thêm từ git. Nó cho bạn xem diff trước khi áp dụng, từ chối cập nhật nếu bạn có các thay đổi cục bộ mà nó không thể fast-forward qua được, và khôi phục lại nếu phiên bản mới không vượt qua được quá trình kiểm tra tính hợp lệ.

### Xóa bỏ

```
omarchy plugin remove acme.weather
```

Việc xóa sẽ tắt plugin trước, sau đó xóa nó nếu nó đến từ git (repo vẫn còn trên mạng), hoặc hủy liên kết nó nếu nó là một symlink. Một thư mục plugin làm thủ công không có git repo sẽ được di chuyển vào một bản sao lưu có dấu thời gian bên trong thư mục plugins thay vì bị xóa hoàn toàn.

## Nhân bản một plugin tích hợp sẵn để sửa đổi nó

Đây là phần tôi thích nhất. Nếu bạn muốn thay đổi cách một widget tích hợp sẵn hoạt động, đừng chỉnh sửa các tệp dưới `$OMARCHY_PATH`. Những tệp đó thuộc về gói và bản cập nhật tiếp theo sẽ ghi đè lên chúng. Thay vào đó, hãy nhân bản nó:

```
omarchy plugin clone omarchy.clock
```

Lệnh đó sao chép toàn bộ plugin vào `~/.config/omarchy/plugins/dhh.clock` (tên người dùng của bạn, không phải của tôi), đổi tên nó thành "My Clock", bật nó, và chuyển shell từ bản tích hợp sẵn sang bản sao của bạn, giữ nguyên vị trí và cài đặt của một widget trên thanh hiện có. Thêm `--edit` để mở thư mục mới trong `$EDITOR` của bạn ngay lập tức, đó là điều mà mục _Setup > Plugins > Clone_ của menu làm cho bạn.

Tiền tố tên người dùng giữ cho id của bản sao của bạn là của riêng bạn, vì vậy việc chia sẻ nó không va chạm với bất kỳ ai khác. Bất cứ thứ gì tham chiếu đến `omarchy.clock` đều được định tuyến đến bản sao của bạn, vì vậy không có gì khác cần cập nhật. Và nếu bạn làm rối tung nó lên, `omarchy plugin remove dhh.clock` sẽ đưa bản tích hợp sẵn trở lại.

Việc lưu một tệp ở bất cứ đâu dưới `~/.config/omarchy/plugins/` sẽ tự động tải lại plugin, vì vậy bạn có thể để trình soạn thảo mở và xem các thay đổi của mình xuất hiện.

## Viết plugin của riêng bạn

Một plugin là một thư mục với một `manifest.json` và một số QML, ngôn ngữ mà các giao diện Quickshell được viết bằng. Manifest khai báo `schemaVersion: 1`, một `id`, `name`, `version`, một hoặc nhiều `kinds`, và một đối tượng `entryPoints` trỏ đến tệp QML cho mỗi loại:

| Kind | Nó là gì |
|------|------------|
| `bar-widget` | Một thành phần mà thanh đang hoạt động có thể thả vào một khu vực |
| `panel` | Một cửa sổ nổi cố định hoặc được triệu hồi |
| `overlay` | Một lớp phủ toàn màn hình |
| `menu` | Một bề mặt menu được triệu hồi |
| `service` | Một singleton không giao diện, chạy nền |
| `bar` | Một thanh đầy đủ thay thế thanh tích hợp sẵn |

Một plugin có thể khai báo nhiều loại cùng lúc: plugin media vừa là một `service` vừa là một `bar-widget`. Các bar widget nhận thêm một khối `barWidget` với một tên hiển thị, một danh mục, một `defaultSection` tùy chọn, và `allowMultiple`, cho biết liệu việc có nhiều hơn một cái như vậy trên thanh có hợp lý hay không. Hầu hết các widget đặt nó thành `false`; các spacer và indicator đặt nó thành `true`.

Trước khi bạn xuất bản bất cứ thứ gì, hãy kiểm tra nó:

```
omarchy plugin validate ./my-plugin
```

Lệnh đó chạy các kiểm tra tương tự như shell thực hiện vào lúc tải: phiên bản schema, các trường bắt buộc, một id không bị dành riêng, các entry point là các đường dẫn tương đối an toàn và thực sự tồn tại, một entry point cho mọi loại bạn đã khai báo, và không có symlink ở bất cứ đâu bên trong thư mục.

Để phát triển plugin, hãy xem [tài liệu tham khảo shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) và [danh mục plugin của bên thứ nhất](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Plugin của bên thứ ba có thể và không thể làm gì

- Một plugin của bên thứ ba nhận được một giao diện được giới hạn trong phạm vi dịch vụ và vòng đời của chính nó, mà không có quyền truy cập trực tiếp vào các dịch vụ xác thực. Các plugin trực quan vẫn chia sẻ cảnh QML của shell, và mọi mã plugin đều chạy với mọi thứ mà tài khoản người dùng của bạn có thể truy cập.
- Một bản sao của một plugin tích hợp sẵn chỉ giữ lại cấu hình và các lời gọi UI mà bản gốc của nó cần.
- Một thanh thay thế có thể hiển thị các widget đã cài đặt, nhưng một widget của bên thứ ba phụ thuộc vào dịch vụ nền của chính nó có thể bị giảm chức năng ở đó, vì thanh không được phép yêu cầu dịch vụ đang hoạt động của một plugin khác. Hãy chuyển trở lại `omarchy.bar` tích hợp sẵn nếu một widget như vậy cần dịch vụ đồng hành của nó.

### Trạng thái bật được lưu trữ như thế nào

Trạng thái bật nằm trong `~/.config/omarchy/shell.json`. Một plugin của bên thứ ba được bật chính xác khi id của nó xuất hiện ở đâu đó trong tệp đó: dưới dạng một mục bố cục thanh, dưới dạng một mục trong `plugins[]`, hoặc dưới dạng `bar.id`. Các plugin tích hợp sẵn không phải là bar widget thì ngược lại: chúng được bật theo mặc định và chỉ tắt bằng cách được liệt kê trong `disabledPlugins[]`.

## Chia sẻ plugin của bạn với thế giới

Một khi bạn đã tạo ra thứ gì đó mà bạn thích, hãy đưa nó vào một git repo công khai. Đó là toàn bộ cơ chế phân phối: bất kỳ ai cũng có thể sau đó chạy `omarchy plugin add` đối với URL của bạn và cho nó chạy trong vài giây.

Để giúp mọi người thực sự tìm thấy nó, hãy liệt kê nó tại [plugins.omarchy.org](https://plugins.omarchy.org). Đó cũng là nơi đầu tiên cần tìm khi bạn đang tự hỏi liệu ai đó đã xây dựng widget mà bạn sắp viết hay chưa. Hãy duyệt nó trước khi bạn bắt đầu!
