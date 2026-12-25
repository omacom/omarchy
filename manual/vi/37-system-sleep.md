# Điện năng, Ngủ & Ngủ đông

Chương này trình bày cách máy của bạn tiết kiệm điện: cấu hình điện năng mà máy đang chạy, tạm dừng (ngủ, với phiên làm việc của bạn được giữ trong bộ nhớ), và ngủ đông (phiên làm việc của bạn được lưu vào đĩa và máy tắt hẳn). Tạm dừng được bật theo mặc định. Ngủ đông chỉ cần một lệnh để thiết lập. Nếu một trong hai tính năng hoạt động không ổn trên phần cứng của bạn, bạn có thể tắt nó đi.

### Cấu hình điện năng

Một cấu hình điện năng đánh đổi hiệu năng lấy thời lượng pin. Trên laptop, Omarchy ghi nhớ cấu hình của bạn riêng cho lúc cắm sạc và lúc chạy bằng pin, và chuyển đổi giữa hai trạng thái khi bạn cắm và rút sạc. Ngay từ đầu, điều đó có nghĩa là hiệu năng khi dùng nguồn AC và cân bằng khi dùng pin.

Cách nhanh nhất để thay đổi là bảng điện năng trên thanh trên cùng (`Super + Ctrl + P`), nơi liệt kê các cấu hình mà máy của bạn cung cấp. Trên các laptop được hỗ trợ, bảng này còn đặt giới hạn sạc, với tùy chọn nạp đầy lên 100% cho những khi bạn đi xa.

![Bảng điện năng hiển thị mức sạc pin, tình trạng pin, lịch sử pin trong một ngày và ba cấu hình điện năng](images/power-panel.webp)

Từ terminal:

| Lệnh | Tác dụng |
| --- | --- |
| `omarchy powerprofiles list` | Hiển thị các cấu hình mà máy của bạn cung cấp |
| `omarchy powerprofiles set autodetect power-saver` | Đặt cấu hình cho trạng thái bạn đang ở hiện tại |
| `omarchy powerprofiles set battery power-saver` | Đặt cấu hình cho một trạng thái theo tên, mà không cần rút sạc gì cả |

Bất cứ cấu hình nào bạn chọn cũng sẽ là cấu hình bạn nhận lại vào lần tới khi ở trạng thái đó.

Trên một máy có rất ít bộ nhớ, hoặc một máy nên dồn mọi thứ nó có cho một công việc duy nhất, bạn có thể chạy Omarchy mà không cần thanh trên cùng, các bảng và hoạt ảnh gì cả. Xem [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Bật/tắt tạm dừng

Tạm dừng nằm trong menu hệ thống, dưới mục _System_ trong menu Omarchy hoặc bằng `Super + Esc`. Đóng nắp laptop khi đang dùng pin cũng sẽ tạm dừng máy (xem [màn hình](34-monitors.md#extending-and-mirroring-laptop-displays) để biết nắp máy làm gì khi bạn đang cắm sạc).

Nếu tạm dừng không hoạt động ổn định trên máy của bạn, hãy chạy `omarchy toggle suspend` trong terminal để ẩn tùy chọn này khỏi menu hệ thống. Lệnh tương tự sẽ đưa nó trở lại.

### Bật/tắt ngủ đông

Ngủ đông sẽ không được thiết lập cho đến khi bạn yêu cầu:

1. Hãy đảm bảo bạn có đủ dung lượng đĩa. Ngủ đông tạo một phân vùng `/swap` trên ổ khởi động của bạn có kích thước bằng RAM của bạn, vì vậy trên một máy 32GB, bạn sẽ luôn cần trống 32GB+ cho việc này.
2. Chạy `omarchy hibernation setup` trong terminal.
3. Tìm tùy chọn ngủ đông trong menu hệ thống (_System_ hoặc `Super + Esc`), và xem nó có hoạt động ổn định trên hệ thống của bạn không.

Nếu không, hãy gỡ bỏ nó một lần nữa bằng `omarchy hibernation remove`.

Ngủ đông hoạt động với cả hai bootloader (systemd-boot hoặc Limine), nhưng không hoạt động khi [Secure Boot](49-security.md#secure-boot) đang bật, và không khả dụng trên các máy Mac Apple Silicon.

### NVIDIA DGX Spark và các máy GB10 khác

Trên các máy NVIDIA GB10, chẳng hạn như DGX Spark và ASUS Ascent GX10, tạm dừng và ngủ đông bị tắt, giống như trong DGX OS của NVIDIA, vì chế độ ngủ chưa được chứng minh là hoạt động trên phần cứng đó. Công tắc bật/tắt tạm dừng và thiết lập ngủ đông không áp dụng ở đó.

Dù vậy, để bật lại chế độ ngủ, hãy xóa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` bằng `sudo rm`. Sau đó tạm dừng sẽ trở lại menu, và ngủ đông có thể được thiết lập như trên các máy khác. Chạy `sudo omarchy apply hardware --install-user "$USER"` sẽ đặt lại tập tin đó.
