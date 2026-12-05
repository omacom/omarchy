# Chế độ ngủ của hệ thống

Omarchy bật chế độ tạm dừng theo mặc định, và chế độ ngủ đông sau khi đã thiết lập, nhưng nếu bạn gặp sự cố với một trong hai chế độ trên máy của mình, bạn có thể tắt chúng.

Trên các máy NVIDIA GB10, chẳng hạn như DGX Spark và ASUS Ascent GX10, chế độ tạm dừng và ngủ đông bị tắt, giống như trong DGX OS của NVIDIA, vì chế độ ngủ vẫn chưa được chứng minh là hoạt động trên phần cứng đó. Nút chuyển đổi tạm dừng và thiết lập ngủ đông không áp dụng ở đó. Để bật lại chế độ ngủ, hãy xóa `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` bằng `sudo rm`; Suspend sau đó sẽ quay lại menu, và ngủ đông có thể được thiết lập như trên các máy khác. Chạy `sudo omarchy apply hardware --install-user "$USER"` sẽ đặt lại tệp.

### Cấu hình điện năng

Trên laptop, Omarchy ghi nhớ cấu hình điện năng của bạn riêng biệt cho lúc cắm điện và lúc chạy bằng pin, và chuyển đổi giữa hai trạng thái khi bạn cắm và rút phích cắm. Mặc định, điều đó có nghĩa là hiệu năng khi dùng nguồn AC và cân bằng khi dùng pin.

Cách nhanh nhất để thay đổi là bảng điện năng ở thanh trên cùng (`Super + Ctrl + P`), nơi liệt kê các cấu hình mà máy của bạn cung cấp. Trên các laptop được hỗ trợ, nó cũng đặt giới hạn sạc, với tùy chọn nạp đầy lên 100% cho những lúc bạn đi du lịch.

Bạn có thể xem máy của mình cung cấp những gì bằng `omarchy powerprofiles list`, và đặt cấu hình bạn muốn cho trạng thái hiện tại của mình bằng `omarchy powerprofiles set autodetect power-saver`. Để đặt trạng thái còn lại mà không cần rút phích cắm bất cứ thứ gì, hãy nêu tên trực tiếp: `omarchy powerprofiles set battery power-saver`. Bất cứ thứ gì bạn chọn sẽ là thứ bạn nhận lại vào lần tiếp theo bạn ở trạng thái đó.

### Bật/tắt tạm dừng

Bạn bật/tắt tạm dừng bằng cách chạy `omarchy toggle suspend` từ terminal. Lệnh đó chỉ hiện/ẩn tùy chọn trong _System_ (hoặc `Super + Esc`), và sau đó bạn có thể xem liệu nó có hoạt động ổn định trên hệ thống của mình không. Nếu không, bạn có thể ẩn lại bằng cùng một lệnh.

### Bật/tắt ngủ đông

Bạn thiết lập ngủ đông bằng cách chạy `omarchy hibernation setup` từ terminal (tính năng này không khả dụng trên các máy Mac Apple Silicon). Ngủ đông tạo một subvolume /swap trên ổ đĩa khởi động của bạn có kích thước bằng dung lượng RAM vật lý được cấp phát, vì vậy hãy đảm bảo bạn còn nhiều dung lượng trống dự phòng. Trên máy 32GB, bạn sẽ luôn cần trống 32GB+ cho volume này. Ngủ đông hoạt động với cả systemd-boot và Limine, nhưng không hoạt động khi [Secure Boot](48-security.md#secure-boot) đang bật.

Khi đã thiết lập, bạn sẽ thấy tùy chọn ngủ đông trong _System_ (hoặc `Super + Esc`), và sau đó bạn có thể xem liệu nó có hoạt động ổn định trên hệ thống của mình không. Nếu không, bạn có thể gỡ bỏ lại bằng cách chạy `omarchy hibernation remove`.
