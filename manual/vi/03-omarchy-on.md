# Phần cứng được hỗ trợ & Máy ảo

Trên PC có bộ xử lý Intel hoặc AMD, bạn cài Omarchy bằng ISO x86 như mô tả trong [Cài đặt Omarchy](02-getting-started.md). Chương này bao gồm mọi thứ còn lại: các máy ARM và máy Mac mà Omarchy hỗ trợ, cách dùng thử trong máy ảo, và các dự án cộng đồng đưa nó đi xa hơn.

## Các máy được hỗ trợ

| Máy | Cách cài đặt | Ghi chú |
| --- | --- | --- |
| Máy Mac Apple Silicon (M1, M2, M3, và MacBook Neo) | Từ macOS, song song với macOS | Xem [Omarchy cho Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Máy Mac Intel | ISO x86 | Thay thế macOS. Xem [Máy Mac Intel](05-mac-support.md#intel-macs) |
| Laptop NVIDIA RTX Spark | ISO ARM | Xem [bên dưới](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Xem [bên dưới](#nvidia-dgx-spark) |
| Laptop Snapdragon | ISO Snapdragon | Xem [bên dưới](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth và màn hình lên tới 1440p |

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 và Dell XPS 16 Creator Edition được hỗ trợ đầy đủ. Cài đặt bằng ISO ARM, như trong [Cài đặt Omarchy](02-getting-started.md).

Hãy cập nhật firmware của laptop trước: trên firmware tiền phát hành, GPU NVIDIA không thể khởi động, và màn hình desktop được vẽ bởi bộ xử lý thay vào đó.

### NVIDIA DGX Spark

DGX Spark chạy desktop Omarchy đầy đủ, vì vậy nó có thể là máy tính dùng hằng ngày của bạn cũng như một cỗ máy cho [các mô hình cục bộ](32-ai.md#local-models). Cài đặt bằng ISO ARM. Chế độ tạm dừng và ngủ đông bị tắt trên máy này, xem [điện năng, chế độ ngủ và ngủ đông](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop Snapdragon

Cài đặt bằng ISO Snapdragon. Omarchy cài đặt firmware âm thanh, pin và đồ họa cho mẫu máy của bạn, vì vậy nó hoạt động ngay cả trên máy chưa từng có Windows trên đó.

| Mức hỗ trợ | Mẫu máy |
| --- | --- |
| Được hỗ trợ tốt nhất | ASUS Zenbook A14 và Zenbook A16 |
| Ngay phía sau | Lenovo Yoga Slim 7x |
| Cũng dùng được | ASUS Zenbook 14, Vivobook S 15 và S 16, và ProArt PZ13; Lenovo IdeaPad Slim 5x và IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, và Surface Pro 11; HP OmniBook X 14 và OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Xem [Are We ARM Yet?](https://arewearmyet.com/) để biết thêm.

### Raspberry Pi 4

Raspberry Pi 4 Model B chạy Omarchy từ ISO ARM, với Bluetooth và màn hình lên tới 1440p.

## Máy ảo

Máy ảo (VM) cho phép bạn dùng thử Omarchy bên trong hệ điều hành bạn đang chạy, mà không cần cài đặt bất cứ thứ gì vào ổ đĩa của bạn.

| Ở đâu | Cách thực hiện |
| --- | --- |
| Máy Mac Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) chạy Omarchy trong máy ảo trên bất kỳ máy Mac Apple Silicon nào chạy macOS 15 trở lên, mà không cần phân vùng hay cài đặt gì bên cạnh macOS |
| VirtualBox | [Bạn cũng có thể chạy Omarchy bên trong đó](https://github.com/omacom/omarchy/discussions/176), nhưng hiệu năng có lẽ sẽ không tuyệt vời lắm |
| VMware Workstation trên Windows 11 | [Omarchy cũng đã được thiết lập bên trong đó](https://github.com/omacom/omarchy/discussions/572) |

Bạn cũng có thể dùng thử Omarchy trên PC thật mà không cần cài đặt: nhấn `Space` trên màn hình chào mừng của trình cài đặt, như mô tả trong [Cài đặt Omarchy](02-getting-started.md).

## Các dự án cộng đồng

Những dự án này do các thành viên cộng đồng tạo ra, không phải do chính Omarchy.

### Steam Deck

Steam Deck chạy trên Arch, nghĩa là bạn có thể chạy Omarchy trên Steam Deck của mình. Altynbek Orumbayev có [một script thiết lập đầy đủ và phần giải thích cách thực hiện](https://github.com/aorumbayev/deckarchy). Ngầu chưa kìa!

### NixOS

Về bản chất Omarchy thực sự là Arch + Hyprland, nhưng Henry Sipp đã [chuyển phần cốt lõi của bản thiết lập sang NixOS](https://github.com/henrysipp/omarchy-nix). Vậy nếu bạn đã bị nix-pilled, đây là một điểm khởi đầu tốt. Nó có thể theo kịp hoặc không theo kịp những thay đổi mới nhất của Omarchy, nhưng dù sao cũng khá ngầu!

## Thứ gì khác!

Nếu bạn đang cố chạy Omarchy trên một cấu hình không được đề cập ở đây, hãy tham gia kênh #omarchy-on-other trên [Discord cộng đồng](https://discord.gg/tXFUdasqhY).
