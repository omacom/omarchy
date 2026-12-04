# Cài đặt Dual Boot

Bạn có thể cài Omarchy vào một phân vùng duy nhất bên cạnh Windows hoặc các bản cài đặt khác.

Phương pháp cài đặt này theo mặc định vẫn đi kèm mã hóa LUKS cho phân vùng nên về cơ bản nó không khác gì cài trên toàn bộ ổ đĩa và chỉ đơn giản yêu cầu có dung lượng trống trên đĩa.

## Tạo dung lượng trống trên Windows

Để cài đặt bên cạnh Windows, nhập `disk management` trong menu Start và chọn tùy chọn **Tạo và định dạng phân vùng ổ cứng**.

 ![dual-boot-1](images/dual-boot-1.webp)

Nếu Windows sử dụng BitLocker, [hãy tắt nó](#bitlocker) trước. Sau đó nhấp chuột phải vào phân vùng và chọn **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Nhập dung lượng bạn muốn thu nhỏ volume. Lưu ý rằng đây sẽ là kích thước của bản cài đặt Omarchy trong tương lai của bạn, bao gồm cả phân vùng khởi động.

 ![dual-boot-3](images/dual-boot-3.webp)

Khi bạn hoàn tất, bạn sẽ thấy thứ gì đó tương tự như thế này, trong đó phần 50GB là nơi chúng ta sẽ cài đặt Omarchy trong ví dụ này.

 ![dual-boot-4](images/dual-boot-4.webp)

## Cài đặt Omarchy

Quá trình cài đặt Omarchy về cơ bản vẫn giống như bình thường. Sau khi bạn chọn ổ đĩa của mình, bạn sẽ được cung cấp tùy chọn **Cài đặt vào vùng trống**. Chọn tùy chọn đó để tránh xóa toàn bộ ổ đĩa.

 ![dual-boot-5](images/dual-boot-5.webp)

Xác nhận rằng mọi thứ trông ổn và chờ quá trình cài đặt hoàn tất như bình thường.
 ![dual-boot-6](images/dual-boot-6.webp)

## Chọn hệ điều hành của bạn khi khởi động

Chạy `omarchy-boot-backend` để xem bạn đang có menu khởi động nào:

- **`systemd-boot`:** Windows tự xuất hiện trong menu. Nếu menu không xuất hiện, giữ `Space` trong khi máy tính khởi động. Nếu Windows không được liệt kê, thay vào đó hãy chọn Windows Boot Manager từ menu khởi động riêng của máy tính của bạn.
- **`limine`:** Chạy `limine-scan` để thêm Windows vào menu. Nhấn phím bất kỳ ngay khi Limine khởi động để mở menu.

## BitLocker

Trình cài đặt sẽ dừng nếu đĩa vẫn sử dụng BitLocker. Trong Windows, tắt BitLocker cho mọi ổ đĩa trên đĩa đó trong **Control Panel > BitLocker Drive Encryption**, hoặc tắt **Settings > Privacy & security > Device encryption**. Chờ cho đến khi nó giải mã xong trước khi bạn thu nhỏ volume. Tạm đình chỉ BitLocker là không đủ.

 ![dual-boot-7](images/dual-boot-7.webp)

Nếu sau này bạn bật BitLocker trở lại, [hãy tạm đình chỉ nó](48-security.md#windows-and-bitlocker) trước khi thiết lập Secure Boot.

## Cài đặt lại Windows

Nếu máy tính này được bán kèm Windows, khóa sản phẩm của nó được lưu trữ trong firmware. Chạy `omarchy windows key` để in nó ra, để bạn có thể kích hoạt lại Windows nếu bạn cài đặt lại nó trên máy này.
