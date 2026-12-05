# Omarchy trên...

### Các máy Mac Apple Silicon

Omarchy cho Apple Silicon chạy trên các máy Mac M1, M2 và M3 và MacBook Neo, và cài đặt bên cạnh macOS. Xem [Omarchy cho Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) trong chương về hỗ trợ Mac.

### Dùng thử Omarchy trên máy Mac

[Try Omarchy](https://github.com/omacom/try-omarchy) chạy Omarchy trong một máy ảo trên bất kỳ máy Mac Apple Silicon nào dùng macOS 15 trở lên, mà không cần phân vùng hay cài đặt gì bên cạnh macOS.

### Laptop NVIDIA RTX Spark

ASUS ProArt P14 và Dell XPS 16 Creator Edition được hỗ trợ đầy đủ. Hãy cài bằng ARM ISO, như trong [Bắt đầu](02-getting-started.md). Cập nhật firmware của laptop trước: trên firmware tiền phát hành, NVIDIA GPU không khởi động được, và desktop được vẽ bằng bộ xử lý thay vào đó.

### NVIDIA DGX Spark

DGX Spark chạy toàn bộ desktop Omarchy, nên nó có thể là máy tính dùng hằng ngày của bạn cũng như một cỗ máy cho [các mô hình cục bộ](17-ai.md#local-models). Hãy cài bằng ARM ISO.

### Laptop Snapdragon

Hãy cài bằng Snapdragon ISO. ASUS Zenbook A14 và Zenbook A16 được hỗ trợ tốt nhất, với Lenovo Yoga Slim 7x bám sát ngay sau. Những máy này cũng chạy được: ASUS Zenbook 14, Vivobook S 15 và S 16, và ProArt PZ13; Lenovo IdeaPad Slim 5x và IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, và Surface Pro 11; HP OmniBook X 14 và OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; và Anduril BlueChip. Xem [Are We ARM Yet?](https://arewearmyet.com/) để biết thêm.

Omarchy cài firmware âm thanh, pin và đồ họa cho mẫu máy của bạn, nên nó hoạt động ngay cả trên một máy chưa từng có Windows trên đó.

### Raspberry Pi 4

Raspberry Pi 4 Model B chạy Omarchy từ ARM ISO, với Bluetooth và màn hình lên tới 1440p.

### VirtualBox

VirtualBox là một trình chạy VM phổ biến. [Bạn cũng có thể chạy Omarchy bên trong đó](https://github.com/omacom/omarchy/discussions/176). Nhưng hiệu năng có lẽ sẽ không tuyệt đâu.

### VMware Workstation trên Windows 11

Một trình chạy VM phổ biến khác cho Windows. [Omarchy cũng đã được thiết lập bên trong đó](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck chạy trên Arch, nghĩa là bạn có thể chạy Omarchy trên Steam Deck của mình. Altynbek Orumbayev có [một script thiết lập đầy đủ và phần giải thích cách thực hiện](https://github.com/aorumbayev/deckarchy). Ngầu đến thế cơ mà!

### NixOS

Omarchy thực ra là Arch + Hyprland, nhưng Henry Sipp đã [chuyển phần tinh túy của thiết lập này sang NixOS](https://github.com/henrysipp/omarchy-nix). Vậy nên nếu bạn đã bị nix-pilled, đây là một điểm khởi đầu tốt. Nó có thể theo kịp hoặc không theo kịp những thay đổi mới nhất của Omarchy, nhưng dù sao cũng khá ngầu!

### Thứ gì khác!

Nếu bạn đang cố chạy Omarchy trên một cấu hình không phải mặc định, bạn nên tham gia kênh #omarchy-on-other trên [Discord cộng đồng của chúng tôi](https://discord.gg/tXFUdasqhY).
