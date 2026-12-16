# Cài đặt và Gỡ bỏ Phần mềm

Omarchy được xây dựng trên Arch, vốn có một kho phần mềm phong phú đáng kinh ngạc đã được đóng gói và sẵn sàng để cài đặt. Có hai nguồn: các kho chính thức của Arch, và Arch User Repository (AUR), nơi cộng đồng đóng gói gần như mọi thứ còn lại.

Mọi thứ đều đi qua menu Omarchy (`Super + Space`):

| Bạn muốn | Menu | Terminal |
| --- | --- | --- |
| Cài đặt một gói chính thức | _Install > Package_ | `omarchy pkg add [package]` |
| Cài đặt từ AUR | _Install > AUR_ | |
| Gỡ bỏ một gói | _Remove > Package_ | `omarchy pkg drop [package]` |

Mỗi mục trong menu sẽ mở ra một danh sách các gói và lọc mờ theo những gì bạn gõ. Để gỡ bỏ một ứng dụng bạn có thể nhìn thấy trong lưới ứng dụng, có một cách nhanh hơn: xem [gỡ cài đặt một ứng dụng](#uninstalling-an-app). Việc gỡ bỏ một gói cũng sẽ gỡ bỏ các tệp cấu hình trên toàn hệ thống mà nó đã cài đặt và bất kỳ gói phụ thuộc nào được cài đặt tự động mà không còn gói nào khác cần đến nữa. Các cài đặt của riêng bạn cho nó, trong thư mục home của bạn, vẫn được giữ nguyên.

Chỉ cần nhớ rằng AUR không được đội ngũ Arch kiểm duyệt. Nó giống như RubyGems hay npm. Bất kỳ ai cũng có thể tải lên.

Menu _Install_ cũng có các trình cài đặt một cú nhấp chuột cho những lựa chọn phổ biến, được thiết lập để phù hợp với Omarchy: xem [trình duyệt](18-browsers.md), [công cụ phát triển](31-development-tools.md), [AI](32-ai.md), [ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md), [ứng dụng web](19-web-apps.md), và [chơi game](23-gaming.md). Để dọn sạch phần mềm đi kèm với Omarchy, xem [Câu hỏi thường gặp](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy không thiết lập Flatpak ngay từ đầu, vì gần như mọi thứ đều đã có sẵn dưới dạng gói Arch hoặc AUR, và chúng được giữ cập nhật bằng cùng một bản cập nhật như phần còn lại của hệ thống. Nhưng một số ứng dụng chỉ có dưới dạng Flatpak, và việc thêm nó chỉ cần một lệnh:

```
omarchy install flatpak
```

Sau đó, `flatpak install` hoạt động như ở bất kỳ nơi nào khác, và các ứng dụng sẽ xuất hiện trong menu Omarchy và lưới ứng dụng bên cạnh mọi thứ khác. Chúng không bị động đến bởi các bản cập nhật của chính Omarchy, vì vậy thỉnh thoảng hãy tự chạy `flatpak update`. NVIDIA GeForce NOW, trong _Install > Gaming_, có sẵn dưới dạng Flatpak và sẽ thiết lập việc này cho bạn.

## AppImages

Một AppImage là một tệp duy nhất chứa toàn bộ ứng dụng. Không có gì để cài đặt: hãy cấp quyền thực thi cho nó và chạy nó.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Nếu nó phàn nàn về FUSE, hãy chạy nó với `--appimage-extract-and-run` được thêm vào, hoặc cài đặt thành phần còn thiếu bằng `omarchy pkg add fuse2`.

Nó sẽ không có trong menu Omarchy hay lưới ứng dụng, và nó tự cập nhật hoặc không cập nhật chút nào. Nếu cùng một ứng dụng đó có trong AUR, đó thường là lựa chọn tốt hơn.

## Gỡ cài đặt một ứng dụng

Cách nhanh nhất để gỡ bỏ một ứng dụng là từ lưới ứng dụng (`Super + Alt + Space`): nhấp chuột phải vào ứng dụng, hoặc chọn nó và nhấn `Delete`. Cách này hoạt động bất kể nó đến từ một gói, một Flatpak, hay là một trong các [ứng dụng web](19-web-apps.md) của bạn.

Hầu hết những gì bạn cài đặt qua menu _Install_ đều có một mục tương ứng trong _Remove_, và _Remove > Package_ sẽ xử lý mọi thứ còn lại.
