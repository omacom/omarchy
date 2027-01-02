# Điện năng, Ngủ & Ngủ đông

Chương này trình bày cách máy của bạn tiết kiệm điện: hồ sơ điện năng mà máy đang chạy, suspend (ngủ, với phiên làm việc của bạn được giữ trong bộ nhớ), và ngủ đông (phiên làm việc của bạn được lưu vào đĩa và máy tắt hẳn). Suspend được bật theo mặc định. Ngủ đông chỉ cần một lệnh để thiết lập. Nếu một trong hai tính năng hoạt động không đúng trên phần cứng của bạn, bạn có thể tắt nó đi.

### Hồ sơ điện năng

Một hồ sơ điện năng đánh đổi hiệu năng lấy thời lượng pin. Trên laptop, Omarchy ghi nhớ hồ sơ của bạn riêng cho trường hợp cắm điện và chạy bằng pin, và chuyển đổi giữa hai trường hợp khi bạn cắm và rút sạc. Mặc định, điều đó có nghĩa là hiệu năng khi dùng nguồn AC và cân bằng khi dùng pin.

Cách nhanh nhất để thay đổi là bảng điện năng trên thanh trên cùng (`Super + Ctrl + P`), nơi liệt kê các hồ sơ mà máy của bạn cung cấp. Nếu laptop của bạn có phím hiệu năng, nó sẽ chuyển lần lượt qua các hồ sơ đó. Trên các laptop được hỗ trợ, nó cũng đặt giới hạn sạc, kèm tính năng nạp đầy lên 100% cho những khi bạn đi xa.

![Bảng điện năng hiển thị mức sạc pin, tình trạng pin, lịch sử pin trong một ngày và ba hồ sơ điện năng](images/power-panel.webp)

Từ terminal:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Hiển thị các hồ sơ mà máy của bạn cung cấp |
| `omarchy powerprofiles set autodetect power-saver` | Đặt hồ sơ cho trạng thái bạn đang ở hiện tại |
| `omarchy powerprofiles set battery power-saver` | Đặt hồ sơ cho một trạng thái theo tên, mà không cần rút sạc bất cứ thứ gì |

Dù bạn chọn gì, đó cũng là thứ bạn sẽ nhận lại vào lần tiếp theo bạn ở trong trạng thái đó.

Trên một máy có rất ít bộ nhớ, hoặc một máy nên dành mọi thứ nó có cho một công việc duy nhất, bạn có thể chạy Omarchy mà không cần thanh trên cùng, các bảng và hoạt ảnh gì cả. Xem [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Bật/tắt suspend

Suspend nằm trong menu hệ thống, dưới mục _System_ trong menu Omarchy hoặc trên `Super + Esc`. Đóng nắp laptop khi đang dùng pin cũng suspend (xem [màn hình](34-monitors.md#extending-and-mirroring-laptop-displays) để biết nắp làm gì khi bạn đang cắm điện).

Nếu suspend không hoạt động ổn định trên máy của bạn, hãy chạy `omarchy toggle suspend` trong terminal để ẩn tùy chọn đó khỏi menu hệ thống. Lệnh tương tự sẽ đưa nó trở lại.

### Bật/tắt ngủ đông

Ngủ đông chưa được thiết lập cho đến khi bạn yêu cầu:

1. Hãy chắc chắn bạn có đủ dung lượng đĩa. Ngủ đông tạo một volume `/swap` trên ổ khởi động của bạn với kích thước bằng RAM của bạn, vì vậy trên máy 32GB, bạn sẽ luôn cần trống 32GB+ cho nó.
2. Chạy `omarchy hibernation setup` trong terminal.
3. Tìm tùy chọn ngủ đông trong menu hệ thống (_System_ hoặc `Super + Esc`), và xem nó có hoạt động ổn định trên hệ thống của bạn không.

Nếu không, hãy gỡ bỏ nó lại bằng `omarchy hibernation remove`.

Ngủ đông hoạt động với cả hai bootloader (systemd-boot hoặc Limine), nhưng không hoạt động khi [Secure Boot](49-security.md#secure-boot) đang bật, và nó không khả dụng trên các máy Mac Apple Silicon.

### NVIDIA DGX Spark và các máy GB10 khác

Trên các máy NVIDIA GB10, chẳng hạn như DGX Spark và ASUS Ascent GX10, suspend và ngủ đông bị tắt, giống như trong DGX OS của NVIDIA, vì tính năng ngủ chưa được chứng minh là hoạt động trên phần cứng đó. Tính năng bật/tắt suspend và thiết lập ngủ đông không áp dụng ở đó.

Để vẫn bật lại tính năng ngủ, hãy xóa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` bằng `sudo rm`. Suspend sau đó sẽ trở lại menu, và ngủ đông có thể được thiết lập như trên các máy khác. Chạy `sudo omarchy apply hardware --install-user "$USER"` sẽ đặt lại tập tin đó.
