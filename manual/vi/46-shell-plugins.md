# Các plugin của shell

Hầu như mọi thứ bạn thấy trên desktop Omarchy đều là một plugin: thanh trên cùng và từng widget trên đó, các panel xổ xuống từ nó, các overlay toàn màn hình như bộ chọn emoji và trình quản lý clipboard, chính menu Omarchy, màn hình khóa, và các dịch vụ nền theo dõi pin của bạn và làm ấm màn hình của bạn vào ban đêm. Tất cả chúng đều chạy bên trong một chương trình duy nhất tồn tại lâu dài có tên là `omarchy-shell`, được xây dựng trên Quickshell.

Điều đó quan trọng đối với bạn vì nó có nghĩa là bạn có thể tắt các phần của desktop, thay thế chúng, thêm những phần do người khác làm, hoặc tự viết phần của riêng mình, mà không cần chạm vào một dòng nào trong mã nguồn của Omarchy.

Có hai loại:

- **Plugin tích hợp sẵn** đi kèm với Omarchy và nằm trong `$OMARCHY_PATH/shell/plugins/`. Id của chúng đều bắt đầu bằng `omarchy.`, như `omarchy.clock`, `omarchy.network`, và `omarchy.notifications`. Tiền tố đó được dành riêng, vì vậy plugin của bất kỳ ai khác cũng không thể chiếm nó.
- **Plugin của bên thứ ba** là bất cứ thứ gì bạn tự thêm vào, các thử nghiệm của riêng bạn hoặc thứ gì đó bạn tìm thấy trên mạng. Chúng nằm trong `~/.config/omarchy/plugins/`, và được thấy shell ở mức hạn chế hơn so với các plugin tích hợp sẵn.

## Xem bạn đang có những gì

```
omarchy plugin list
```

Lệnh đó in ra mọi plugin kèm theo id của nó, liệu nó có đang được bật hay không, liệu nó là plugin tích hợp sẵn hay của bên thứ ba, các loại của nó, và tên hiển thị của nó. Thêm `--json` nếu bạn đang đưa kết quả đó cho một thứ khác.

## Bật và tắt chúng

Dùng _Setup > Plugins_ trong menu Omarchy (`Super + Space`), nơi có Enable, Disable, Add, Clone, và Remove, mỗi mục đều có một bộ chọn chỉ đưa ra những plugin hợp lý cho hành động đó. Hoặc từ terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Bản thân thanh là một plugin không có trạng thái tắt. Luôn luôn có đúng một thanh, vì vậy bạn thay thế nó bằng cách bật một thanh khác. Vị trí các widget nằm trên thanh được trình bày trong [thanh trên cùng](09-the-top-bar.md).

## Thêm một plugin do người khác làm

Hãy bắt đầu tại [plugins.omarchy.org](https://plugins.omarchy.org), chợ dành cho các plugin shell của Omarchy. Một plugin của bên thứ ba chỉ là một repo git với một `manifest.json` ở thư mục gốc của nó, vì vậy bạn thêm một plugin bằng URL của nó, từ _Setup > Plugins > Add Plugin_ hoặc từ terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Trước khi làm bất cứ điều gì, nó sẽ hiển thị URL cho bạn và yêu cầu bạn xác nhận. Hãy coi trọng điều đó: một plugin là mã không được sandbox, chạy bên trong desktop của bạn, với mọi thứ mà tài khoản người dùng của bạn có thể chạm tới. Omarchy giữ các dịch vụ xác thực của mình ngoài tầm với của một plugin của bên thứ ba, nhưng đó là bức tường duy nhất. Chỉ thêm những repo mà bạn sẵn sàng chạy, và hãy đọc chúng trước khi bạn bật chúng.

Việc thêm một plugin chỉ sao chép các tệp. Nó tải repo xuống, kiểm tra xem đó có phải là một plugin hợp lệ hay không, từ chối nếu một plugin khác đã chiếm cùng một id, và di chuyển nó vào `~/.config/omarchy/plugins/<id>/`. Nó không bao giờ chạy bất cứ thứ gì từ plugin, không bao giờ thực thi một hook cài đặt, và không bao giờ yêu cầu sudo. Nếu không có `--enable`, nó sẽ hỏi bạn có muốn bật nó ngay bây giờ không, và bạn có thể nói không rồi đi đọc mã trước.

Để chỉ định một widget trên thanh sẽ đi đâu, hãy cấp cho nó một vị trí: `--section tray`, `--index 2`, hoặc `--before`/`--after` một widget khác. Điều đó sẽ bật nó ngay tại đó, mà không cần hỏi.

### Cập nhật

```
omarchy plugin update acme.weather
omarchy plugin update
```

Khi không có id, nó cập nhật mọi plugin bạn đã thêm từ git. Nó hiển thị diff cho bạn trước khi áp dụng, từ chối cập nhật nếu bạn có các thay đổi cục bộ mà nó không thể fast-forward qua được, và khôi phục lại nếu phiên bản mới không qua được quá trình kiểm tra hợp lệ.

### Gỡ bỏ

```
omarchy plugin remove acme.weather
```

Việc gỡ bỏ sẽ tắt plugin trước, sau đó xóa nó nếu nó đến từ git (repo vẫn còn trên mạng), hoặc hủy liên kết nếu nó là một symlink. Một thư mục plugin làm thủ công không có repo git sẽ được di chuyển vào một bản sao lưu có đánh dấu thời gian bên trong thư mục plugins thay vì bị xóa thẳng.

## Clone một plugin tích hợp sẵn để sửa đổi nó

Đây là phần tôi thích nhất. Nếu bạn muốn thay đổi cách một widget tích hợp sẵn hoạt động, đừng sửa các tệp dưới `$OMARCHY_PATH`. Chúng thuộc về gói và bản cập nhật tiếp theo sẽ ghi đè lên chúng. Thay vào đó hãy clone nó:

```
omarchy plugin clone omarchy.clock
```

Thao tác đó sao chép toàn bộ plugin vào `~/.config/omarchy/plugins/dhh.clock` (tên người dùng của bạn, không phải của tôi), đổi tên nó thành "My Clock", bật nó lên, và chuyển shell từ bản tích hợp sẵn sang bản sao của bạn, đồng thời giữ nguyên vị trí và cài đặt của một widget trên thanh hiện có. Thêm `--edit` để mở thư mục mới trong `$EDITOR` của bạn ngay lập tức, đó là điều mà mục _Setup > Plugins > Clone Plugin_ trong menu làm cho bạn.

Tiền tố tên người dùng giữ cho id của bản clone thuộc về bạn, vì vậy việc chia sẻ nó sẽ không va chạm với của bất kỳ ai khác. Bất cứ thứ gì từng tham chiếu tới `omarchy.clock` đều được định tuyến tới bản clone của bạn, vì vậy không cần cập nhật thêm gì khác. Và nếu bạn làm rối tung nó lên, `omarchy plugin remove dhh.clock` sẽ đưa bản tích hợp sẵn trở lại.

Việc lưu một tệp ở bất kỳ đâu dưới `~/.config/omarchy/plugins/` sẽ tự động tải lại plugin, vì vậy bạn có thể cứ để trình soạn thảo mở và xem các thay đổi của mình xuất hiện.

## Tự viết plugin của riêng bạn

Một plugin là một thư mục với một `manifest.json` và một ít QML, ngôn ngữ mà các giao diện Quickshell được viết bằng. Manifest khai báo `schemaVersion: 1`, một `id`, `name`, `version`, một hoặc nhiều `kinds`, và một đối tượng `entryPoints` trỏ tới tệp QML cho mỗi loại:

| Loại | Nó là gì |
|------|------------|
| `bar-widget` | Một thành phần mà thanh đang hoạt động có thể thả vào một khu vực |
| `panel` | Một cửa sổ nổi tồn tại lâu dài hoặc được triệu hồi |
| `overlay` | Một overlay toàn màn hình |
| `menu` | Một bề mặt menu được triệu hồi |
| `service` | Một singleton không có giao diện và không có UI |
| `bar` | Một thanh đầy đủ thay thế thanh tích hợp sẵn |

Một plugin có thể khai báo nhiều loại cùng lúc: plugin media vừa là một `service` vừa là một `bar-widget`. Các bar widget nhận thêm một khối `barWidget` với một tên hiển thị, một danh mục, một `defaultSection` tùy chọn, và `allowMultiple`, cho biết liệu việc có nhiều hơn một widget như vậy trên thanh có hợp lý hay không. Hầu hết các widget đặt nó thành `false`; các spacer và indicator đặt nó thành `true`.

Trước khi bạn xuất bản bất cứ thứ gì, hãy kiểm tra nó:

```
omarchy plugin validate ./my-plugin
```

Lệnh đó chạy cùng những kiểm tra mà shell thực hiện vào thời điểm tải: phiên bản schema, các trường bắt buộc, một id không thuộc loại dành riêng, các entry point là đường dẫn tương đối an toàn và thực sự tồn tại, một entry point cho mỗi loại bạn đã khai báo, và không có symlink nào ở bất kỳ đâu bên trong thư mục.

Để phát triển plugin, hãy xem [tài liệu tham khảo shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) và [danh mục plugin của bên thứ nhất](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Plugin của bên thứ ba có thể và không thể làm gì

- Một plugin của bên thứ ba nhận được một giao diện được giới hạn trong phạm vi dịch vụ và vòng đời của chính nó, mà không có quyền truy cập trực tiếp vào các dịch vụ xác thực. Các plugin trực quan vẫn chia sẻ cảnh QML của shell, và tất cả mã plugin đều chạy với mọi thứ mà tài khoản người dùng của bạn có thể chạm tới.
- Một bản clone của một plugin tích hợp sẵn chỉ giữ lại cấu hình và các lệnh gọi UI mà bản gốc của nó cần.
- Một thanh thay thế có thể hiển thị các widget đã cài đặt, nhưng một widget của bên thứ ba phụ thuộc vào dịch vụ nền của chính nó có thể bị giảm chức năng ở đó, vì thanh không được phép yêu cầu dịch vụ đang chạy của một plugin khác. Hãy chuyển trở lại `omarchy.bar` tích hợp sẵn nếu một widget như vậy cần dịch vụ đồng hành của nó.

### Trạng thái bật được lưu như thế nào

Trạng thái bật nằm trong `~/.config/omarchy/shell.json`. Một plugin của bên thứ ba được bật chính xác khi id của nó xuất hiện ở đâu đó trong tệp đó: dưới dạng một mục trong bố cục thanh, dưới dạng một mục trong `plugins[]`, hoặc dưới dạng `bar.id`. Các plugin tích hợp sẵn không phải là bar widget thì ngược lại: chúng được bật theo mặc định và chỉ tắt khi được liệt kê trong `disabledPlugins[]`.

## Chia sẻ plugin của bạn với thế giới

Khi bạn đã làm được thứ gì đó mà bạn thích, hãy đặt nó vào một repo git công khai. Đó là toàn bộ cơ chế phân phối: bất kỳ ai sau đó cũng có thể chạy `omarchy plugin add` với URL của bạn và có nó chạy trong vài giây.

Để giúp mọi người thực sự tìm thấy nó, hãy liệt kê nó tại [plugins.omarchy.org](https://plugins.omarchy.org). Đó cũng là nơi đầu tiên nên tìm khi bạn đang tự hỏi liệu ai đó đã xây dựng widget mà bạn sắp viết hay chưa. Hãy duyệt nó trước khi bạn bắt đầu!
