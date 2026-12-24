# Khởi động kép cùng Windows

Bạn có thể cài Omarchy bên cạnh Windows (hoặc một hệ điều hành khác) trên cùng một ổ đĩa, và chọn giữa chúng khi máy tính khởi động. Omarchy chỉ cần không gian chưa được cấp phát, mà bạn tạo ra bằng cách thu nhỏ Windows. Phần Omarchy được mã hóa y hệt như khi cài trên toàn bộ ổ đĩa, bằng LUKS, chuẩn mã hóa ổ đĩa của Linux.

Toàn bộ quá trình gồm bốn bước:

1. Tắt [BitLocker](#bitlocker) trong Windows, nếu nó đang bật.
2. [Tạo không gian](#making-space-on-windows) bằng cách thu nhỏ phân vùng Windows.
3. [Cài Omarchy](#installing-omarchy) vào không gian trống đó.
4. [Chọn hệ điều hành của bạn](#choosing-your-os-at-boot) khi khởi động.

Sao lưu mọi thứ bạn không thể để mất trước khi bắt đầu. Thay đổi kích thước phân vùng là việc thường làm, nhưng dù sao đó vẫn là phẫu thuật trên ổ đĩa của bạn.

## BitLocker

BitLocker là tính năng mã hóa ổ đĩa của Windows, và trình cài đặt Omarchy sẽ dừng lại nếu ổ đĩa vẫn đang dùng nó. Vì vậy hãy tắt nó trước:

1. Trong Windows, tắt BitLocker cho mọi ổ đĩa trên ổ đĩa đó tại **Control Panel > BitLocker Drive Encryption**, hoặc tắt **Settings > Privacy & security > Device encryption**.
2. Đợi cho đến khi nó giải mã xong rồi mới thu nhỏ ổ đĩa đó.

Chỉ tạm dừng BitLocker là chưa đủ ở đây. (Tạm dừng là việc bạn làm trước khi [thiết lập Secure Boot](49-security.md#windows-and-bitlocker), đó là một việc khác.)

![Cài đặt Windows với Device encryption đã tắt](images/dual-boot-7.webp)

## Tạo không gian trên Windows

1. Gõ `disk management` trong menu Start và chọn tùy chọn **Create and format hard disk partitions**.

![Đang tìm kiếm "disk management" trong menu Start của Windows](images/dual-boot-1.webp)

2. Nhấp chuột phải vào phân vùng Windows và chọn **Shrink Volume**.

![Đang nhấp chuột phải vào phân vùng C: trong Disk Management và chọn Shrink Volume](images/dual-boot-2.webp)

3. Nhập dung lượng bạn muốn thu nhỏ ổ đĩa. Đây sẽ là kích thước của bản cài Omarchy sắp tới của bạn, bao gồm cả phân vùng khởi động của nó.

![Hộp thoại Shrink với 51200 MB được nhập làm dung lượng cần thu nhỏ](images/dual-boot-3.webp)

Khi xong, bạn sẽ thấy thứ gì đó như thế này, trong đó phần 50GB là nơi Omarchy sẽ được cài trong ví dụ này.

![Disk Management hiển thị 50 GB không gian chưa được cấp phát sau phân vùng C:](images/dual-boot-4.webp)

## Cài Omarchy

Khởi động bằng USB Omarchy và thực hiện trình cài đặt như trong [Cài Omarchy](02-getting-started.md). Khác biệt duy nhất xuất hiện sau khi bạn chọn ổ đĩa của mình: bạn sẽ được cung cấp tùy chọn **Free space install**. Chọn nó để trình cài đặt không xóa toàn bộ ổ đĩa.

![Trình cài đặt với "Free space install (alongside existing data)" đã được chọn](images/dual-boot-5.webp)

Xác nhận mọi thứ trông ổn và chờ cài đặt hoàn tất như bình thường.

![Trình cài đặt yêu cầu xác nhận cài Omarchy vào 50 GB không gian trống](images/dual-boot-6.webp)

## Chọn hệ điều hành của bạn khi khởi động

Việc bạn chọn giữa Omarchy và Windows như thế nào phụ thuộc vào bootloader của bạn, chương trình nhỏ khởi động hệ điều hành. Chạy `omarchy boot backend` để xem bạn đang dùng cái nào:

| Nó in ra | Cách vào Windows |
| --- | --- |
| `systemd-boot` | Windows tự xuất hiện trong menu khởi động. Nếu menu không xuất hiện, giữ `Space` trong khi máy tính khởi động. Nếu Windows không được liệt kê, hãy chọn Windows Boot Manager từ menu khởi động riêng của máy tính của bạn thay vào đó. |
| `limine` | Chạy `limine-scan` để thêm Windows vào menu. Nhấn phím bất kỳ ngay khi Limine khởi động để mở menu. |

## Bật lại BitLocker

Nếu sau này bạn bật lại BitLocker, hãy khởi động Windows từ menu khởi động riêng của máy tính của bạn thay vì menu của Omarchy. Khi khởi động từ menu của Omarchy, Windows sẽ yêu cầu khóa khôi phục BitLocker của nó.

Và nếu sau đó bạn thiết lập Secure Boot, hãy [tạm dừng BitLocker](49-security.md#windows-and-bitlocker) trước khi làm.

## Cài lại Windows

Nếu máy tính này được bán kèm Windows, khóa sản phẩm của nó được lưu trong firmware. Chạy `omarchy windows key` để in ra, để bạn có thể kích hoạt lại Windows nếu có lúc nào đó bạn cài lại nó trên máy này.
