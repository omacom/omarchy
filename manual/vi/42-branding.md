# Thương hiệu

Cả trình bảo vệ màn hình và màn hình About đều hiển thị logo Omarchy, được vẽ bằng các ký tự văn bản. Bạn có thể thay nó bằng logo công ty của mình, tác phẩm của riêng mình, hoặc vài chữ. Cả hai đều được thay đổi tại _Appearance > Branding_ trong menu Omarchy (`Super + Space`).

### Trình bảo vệ màn hình

Thay đổi logo của trình bảo vệ màn hình tại _Appearance > Branding > Screensaver_. Đó là một logo ASCII, nên bạn có thể chỉnh sửa văn bản trực tiếp, nhưng bạn cũng có thể đưa cho nó một hình ảnh png hoặc svg, và Omarchy sẽ chuyển đổi hình ảnh đó thành ASCII. Trông khá ngầu.

![Trình bảo vệ màn hình đang tạo hiệu ứng động cho logo Omarchy bằng các ký tự văn bản](images/branding-screensaver.webp)

Có ba mục trong menu đó:

- **Edit Text** mở `~/.config/omarchy/branding/screensaver.txt` trong trình soạn thảo của bạn. Gõ hoặc dán bất cứ thứ gì bạn thích: nghệ thuật ASCII, tên của bạn, một từ thô tục. Lưu và thoát, và trình bảo vệ màn hình sẽ khởi động ngay lập tức để bạn có thể nhìn thấy nó.
- **Set From Image** mở trình chọn tệp cho một tệp png hoặc svg, chuyển đổi nó thành ASCII, và hiển thị kết quả cho bạn. Các logo có hình bóng rõ ràng hoạt động tốt hơn nhiều so với ảnh chụp.
- **Restore Default** đưa logo Omarchy trở lại.

### Màn hình About

Ba tùy chọn tương tự nằm tại _Appearance > Branding > About_ dành cho màn hình _About_ mà bạn mở từ menu Omarchy, và chúng hoạt động giống hệt nhau. Tệp đó là `~/.config/omarchy/branding/about.txt`, và cửa sổ About sẽ bật lên sau mỗi lần thay đổi. Tác phẩm About được chuyển đổi với kích thước nhỏ hơn so với của trình bảo vệ màn hình, vì nó phải vừa trong một cửa sổ thay vì lấp đầy màn hình của bạn.

Trong khi cửa sổ đang mở, một dải ánh sáng trắng sáng sẽ quét qua tác phẩm cứ sau vài giây. Tác phẩm của riêng bạn cũng có hiệu ứng đó, miễn là mọi ký tự trong đó đều rộng một cột, mà bất cứ thứ gì _Set From Image_ tạo ra đều như vậy. Tác phẩm được tạo từ emoji hoặc các ký tự có độ rộng gấp đôi sẽ đứng yên, và màn hình cũng vậy nếu bạn giữ một cấu hình fastfetch của riêng mình. Đó là cố ý, không phải lỗi.

![Màn hình About với logo Omarchy bên cạnh các chi tiết phần cứng và phần mềm](images/branding-about.webp)

### Tự chuyển đổi hình ảnh

Cả hai tùy chọn _Set From Image_ đều chỉ đang gọi `omarchy transcode ascii`, mà bạn có thể chạy trực tiếp nếu muốn kiểm soát quá trình chuyển đổi:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Nó nhận `--width` và `--height` theo số cột và số hàng của terminal, một `--mode` là `braille` (mặc định, và mịn hơn nhiều) hoặc `block`, một tỷ lệ phần trăm `--threshold` để quyết định pixel nào được tính là một phần của logo, và `--invert` dành cho trường hợp logo của bạn sáng trên nền tối. Nếu kết quả chuyển đổi trông như một khối nhòe, threshold thường là núm cần vặn.

### Chữ thay vì logo

`omarchy ascii` vẽ văn bản bằng Delta Corps Priest 1, phông chữ FIGlet mà chính wordmark Omarchy được vẽ bằng nó, nên một trình bảo vệ màn hình có thể nói điều gì đó thay vì hiển thị một hình ảnh:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Nó nhận văn bản dưới dạng các đối số, hoặc đọc văn bản từ một pipe khi không được cung cấp đối số nào. Phông chữ chỉ có các chữ cái và dấu cách, không có chữ số hay dấu câu, nên bất cứ thứ gì khác đều bị loại bỏ, và lệnh sẽ cho bạn biết nó đã bỏ những ký tự nào.
