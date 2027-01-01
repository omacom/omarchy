# Phần cứng được hỗ trợ & Máy ảo

Trên PC có bộ xử lý Intel hoặc AMD, bạn cài đặt Omarchy bằng ISO x86 như mô tả trong [Cài đặt Omarchy](02-getting-started.md). Chương này bao gồm mọi thứ còn lại: các máy ARM và Mac mà Omarchy hỗ trợ, và cách dùng thử nó trong máy ảo.

## Các máy được hỗ trợ

| Máy | Cách cài đặt | Ghi chú |
| --- | --- | --- |
| Các Mac Apple Silicon (M1, M2, M3, và MacBook Neo) | Từ macOS, bên cạnh macOS | Xem [Omarchy cho Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Các Mac Intel | ISO x86 | Thay thế macOS. Xem [Các Mac Intel](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Xem [bên dưới](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Xem [bên dưới](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Xem [bên dưới](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth và màn hình lên tới 1440p |

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 và Dell XPS 16 Creator Edition được hỗ trợ đầy đủ. Cài đặt bằng ISO ARM, như trong [Cài đặt Omarchy](02-getting-started.md). Chúng tôi cũng đang nỗ lực để sớm chứng nhận các máy RTX Spark từ MSI, Lenovo và HP nữa.

Hãy cập nhật firmware của laptop trước: trên firmware tiền phát hành, GPU NVIDIA không thể khởi động, và desktop sẽ do bộ xử lý vẽ thay thế.

### NVIDIA DGX Spark

DGX Spark chạy toàn bộ desktop Omarchy, nên nó có thể là máy tính hằng ngày của bạn cũng như một cỗ máy cho [các mô hình cục bộ](32-ai.md#local-models). Cài đặt bằng ISO ARM. Tính năng tạm dừng và ngủ đông bị tắt trên máy này, xem [nguồn, chế độ ngủ và ngủ đông](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Cài đặt bằng ISO Snapdragon. Omarchy cài đặt firmware âm thanh, pin và đồ họa cho mẫu máy của bạn, nên nó hoạt động ngay cả trên máy chưa từng có Windows trên đó.

Các lựa chọn hàng đầu là **ASUS Zenbook A14** và **Zenbook A16**, và **Lenovo Yoga Slim 7x**. Tất cả các mẫu máy đã được xác minh:

| Thế hệ | Mẫu máy |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) và Zenbook A16; HP OmniBook Ultra 14 và OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), và IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" và 15") và Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, và S 16, và ProArt PZ13; Dell XPS 13 9345 (bao gồm Googlebook) và Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, và OmniBook 3 (14-hz0 và 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, và IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" và 15"), Surface Pro 11, và Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" và 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Xem [Are We ARM Yet?](https://arewearmyet.com/) để biết thêm.

### Raspberry Pi 4

Raspberry Pi 4 Model B chạy Omarchy từ ISO ARM, với Bluetooth và màn hình lên tới 1440p.

## Máy ảo

Máy ảo (VM) cho phép bạn dùng thử Omarchy bên trong hệ điều hành bạn đã chạy, mà không cần cài đặt bất cứ thứ gì vào ổ đĩa của bạn.

| Ở đâu | Cách thực hiện |
| --- | --- |
| Mac Apple Silicon | [Dùng thử Omarchy](https://github.com/omacom/try-omarchy) chạy Omarchy trong máy ảo trên bất kỳ Mac Apple Silicon nào có macOS 15 trở lên, mà không cần phân vùng hay cài đặt gì bên cạnh macOS |
| VirtualBox | [Bạn cũng có thể chạy Omarchy bên trong nó](https://github.com/omacom/omarchy/discussions/176), nhưng hiệu năng có lẽ sẽ không tốt lắm |
| VMware Workstation on Windows 11 | [Omarchy cũng đã được thiết lập bên trong đó](https://github.com/omacom/omarchy/discussions/572) |

Bạn đã dùng Omarchy rồi? Omamox chạy thêm các máy Omarchy bên trong nó, rất tiện để dùng thử thứ gì đó hoặc cho một agent một máy tính riêng. Cài đặt nó bằng `omarchy pkg add omamox`, rồi chạy `omarchy vm open`.

Bạn cũng có thể dùng thử Omarchy trên PC thật mà không cần cài đặt: nhấn `Space` trên màn hình chào mừng của trình cài đặt, như mô tả trong [Cài đặt Omarchy](02-getting-started.md).

## Thứ gì khác!

Nếu bạn đang cố gắng chạy Omarchy trên một cấu hình không được đề cập ở đây, hãy tham gia kênh #omarchy-on-other trên [Discord cộng đồng](https://discord.gg/tXFUdasqhY).
