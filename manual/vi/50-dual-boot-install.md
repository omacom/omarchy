# Cài đặt Dual Boot

Bạn có thể cài đặt Omarchy vào một phân vùng duy nhất cùng với Windows hoặc các bản cài đặt khác.

Phương pháp cài đặt này vẫn mã hóa phân vùng bằng LUKS, vì vậy về cơ bản nó không khác gì cài đặt lên toàn bộ ổ đĩa và chỉ đơn giản là yêu cầu có dung lượng trống trên đĩa.

## Tạo dung lượng trống trên Windows

Để cài đặt cùng với Windows, hãy nhập `disk management` trong menu start và chọn tùy chọn **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Nếu Windows sử dụng BitLocker, hãy [tắt nó](#bitlocker) trước. Sau đó nhấp chuột phải vào phân vùng và chọn **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Nhập dung lượng bạn muốn thu nhỏ phân vùng. Lưu ý rằng đây sẽ là kích thước của bản cài đặt Omarchy sắp tới của bạn, bao gồm cả phân vùng boot.

 ![dual-boot-3](images/dual-boot-3.webp)

Khi hoàn tất, bạn sẽ thấy một giao diện tương tự như thế này, trong đó phần 50GB là nơi chúng ta sẽ cài đặt Omarchy trong ví dụ này.

 ![dual-boot-4](images/dual-boot-4.webp)

## Cài đặt Omarchy

Quy trình cài đặt Omarchy về cơ bản vẫn giống như bình thường. Sau khi bạn chọn ổ đĩa, bạn sẽ được cung cấp tùy chọn **Free space install**. Hãy chọn tùy chọn đó để tránh xóa toàn bộ ổ đĩa.

 ![dual-boot-5](images/dual-boot-5.webp)

Hãy xác nhận mọi thứ trông ổn thỏa và chờ quá trình cài đặt hoàn tất như bình thường.
 ![dual-boot-6](images/dual-boot-6.webp)

## Chọn hệ điều hành khi khởi động

Chạy `omarchy-boot-backend` để xem bạn đang dùng menu boot nào:

- **`systemd-boot`:** Windows tự xuất hiện trong menu. Nếu menu không xuất hiện, hãy giữ `Space` trong khi máy tính khởi động. Nếu Windows không được liệt kê, thay vào đó hãy chọn Windows Boot Manager từ menu boot riêng của máy tính.
- **`limine`:** Chạy `limine-scan` để thêm Windows vào menu. Nhấn bất kỳ phím nào ngay khi Limine khởi động để mở menu.

## BitLocker

Trình cài đặt sẽ dừng lại nếu ổ đĩa vẫn sử dụng BitLocker. Trong Windows, hãy tắt BitLocker cho mọi ổ đĩa trên đĩa đó trong **Control Panel > BitLocker Drive Encryption**, hoặc tắt **Settings > Privacy & security > Device encryption**. Hãy chờ cho đến khi quá trình giải mã hoàn tất trước khi thu nhỏ phân vùng. Chỉ tạm dừng BitLocker là không đủ.

 ![dual-boot-7](images/dual-boot-7.webp)

Nếu sau này bạn bật lại BitLocker, hãy khởi động Windows từ menu boot riêng của máy tính thay vì từ menu boot của Omarchy. Khi khởi động từ menu của Omarchy, Windows sẽ yêu cầu khóa khôi phục BitLocker của nó. Và hãy [tạm dừng BitLocker](48-security.md#windows-and-bitlocker) trước khi thiết lập Secure Boot.

## Cài đặt lại Windows

Nếu máy tính này được bán kèm Windows, khóa sản phẩm của nó được lưu trong firmware. Chạy `omarchy windows key` để in khóa đó ra, để bạn có thể kích hoạt lại Windows nếu sau này bạn cài đặt lại nó trên máy này.
