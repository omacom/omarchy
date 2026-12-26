# Cài đặt và gỡ bỏ phần mềm

Omarchy được xây dựng trên Arch, vốn có kho phần mềm vô cùng phong phú đã được đóng gói và sẵn sàng cài đặt. Có hai nguồn: các kho chính thức của Arch, và Arch User Repository (AUR), nơi cộng đồng đóng gói gần như mọi thứ còn lại.

Mọi thao tác đều đi qua menu của Omarchy (`Super + Space`):

| Bạn muốn | Menu | Terminal |
| --- | --- | --- |
| Cài một gói chính thức | _Install > Package_ | `omarchy pkg add [package]` |
| Cài từ AUR | _Install > AUR_ | |
| Gỡ một gói | _Remove > Package_ | `omarchy pkg drop [package]` |

Mỗi mục trong menu đều mở một danh sách gói và lọc mờ khi bạn nhập. Để gỡ một ứng dụng mà bạn nhìn thấy trong lưới ứng dụng, còn có một cách nhanh hơn: xem [gỡ cài đặt một ứng dụng](#uninstalling-an-app). Việc gỡ một gói cũng sẽ gỡ các tệp cấu hình trên toàn hệ thống mà nó đã cài đặt và bất kỳ gói phụ thuộc nào được cài tự động mà không còn gói nào khác cần đến. Các cài đặt riêng của bạn cho ứng dụng đó, trong thư mục home của bạn, vẫn được giữ nguyên.

Chỉ cần nhớ rằng AUR không được đội ngũ Arch kiểm duyệt. Nó giống như RubyGems hoặc npm. Bất kỳ ai cũng có thể tải lên.

Menu _Install_ cũng có trình cài đặt một cú nhấp cho những lựa chọn phổ biến, được thiết lập để phù hợp với Omarchy: xem [trình duyệt](18-browsers.md), [công cụ phát triển](31-development-tools.md), [AI](32-ai.md), [ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md), [ứng dụng web](19-web-apps.md) và [chơi game](23-gaming.md). Để dọn dẹp phần mềm đi kèm với Omarchy, xem [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy không thiết lập sẵn Flatpak, vì gần như mọi thứ đều đã có dưới dạng gói Arch hoặc AUR, và chúng được giữ cập nhật bằng cùng một đợt cập nhật như phần còn lại của hệ thống. Nhưng một số ứng dụng chỉ có dưới dạng Flatpak, và việc thêm nó chỉ cần một lệnh:

```
omarchy install flatpak
```

Sau đó, `flatpak install` hoạt động giống như ở bất kỳ đâu khác, và các ứng dụng sẽ xuất hiện trong menu của Omarchy và trong lưới ứng dụng bên cạnh mọi thứ khác. Chúng không bị ảnh hưởng bởi các bản cập nhật của chính Omarchy, vì vậy thỉnh thoảng hãy tự chạy `flatpak update`. NVIDIA GeForce NOW, nằm trong _Install > Gaming_, có dưới dạng Flatpak và sẽ thiết lập việc này cho bạn.

## AppImages

Một AppImage là một tệp duy nhất chứa toàn bộ ứng dụng. Không có gì cần cài đặt: chỉ cần cấp quyền thực thi cho nó và chạy.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Nếu nó phàn nàn về FUSE, hãy chạy nó với `--appimage-extract-and-run` được thêm vào, hoặc cài thành phần còn thiếu bằng `omarchy pkg add fuse2`.

Nó sẽ không xuất hiện trong menu của Omarchy hay lưới ứng dụng, và nó hoặc tự cập nhật hoặc không cập nhật chút nào. Nếu cùng ứng dụng đó có trong AUR, đó thường là lựa chọn tốt hơn.

## Gỡ cài đặt một ứng dụng

Cách nhanh nhất để gỡ một ứng dụng là từ lưới ứng dụng (`Super + Alt + Space`): nhấp chuột phải vào ứng dụng, hoặc chọn nó và nhấn `Delete`. Cách này hoạt động dù ứng dụng đó đến từ một gói, một Flatpak, hay là một trong các [ứng dụng web](19-web-apps.md) của bạn.

Hầu hết những gì bạn cài đặt thông qua menu _Install_ đều có một mục tương ứng trong _Remove_, và _Remove > Package_ xử lý mọi thứ còn lại. Gỡ cài đặt một ứng dụng sẽ yêu cầu mật khẩu của bạn và cho bạn biết khi nó đã biến mất.
