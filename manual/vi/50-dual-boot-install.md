# Cài đặt Dual Boot

Bạn có thể cài Omarchy vào một phân vùng duy nhất cùng với Windows hoặc các bản cài đặt khác.

Phương pháp cài đặt này vẫn đi kèm mã hóa LUKS cho phân vùng theo mặc định, nên về cơ bản không khác gì cài đặt trên toàn bộ ổ đĩa và chỉ đơn giản yêu cầu có dung lượng trống trên đĩa.

## Tạo Dung Lượng Trống trên Windows

Để cài đặt cùng với Windows, nhập `disk management` trong menu Start và chọn tùy chọn **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Tìm phân vùng phù hợp, nhấp chuột phải và chọn **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Nhập dung lượng bạn muốn thu nhỏ ổ đĩa. Lưu ý rằng đây sẽ là kích thước của bản cài đặt Omarchy trong tương lai của bạn, bao gồm cả phân vùng khởi động.

 ![dual-boot-3](images/dual-boot-3.webp)

Khi hoàn tất, bạn sẽ thấy gì đó tương tự như thế này, trong đó phần 50GB là nơi chúng ta sẽ cài Omarchy trong ví dụ này.

 ![dual-boot-4](images/dual-boot-4.webp)

## Cài đặt Omarchy

Quy trình cài đặt Omarchy về cơ bản giống như bình thường. Sau khi bạn chọn đĩa, bạn sẽ được cung cấp tùy chọn **Free space install**. Chọn tùy chọn đó để tránh xóa toàn bộ đĩa.

 ![dual-boot-5](images/dual-boot-5.webp)

Xác nhận mọi thứ trông ổn và chờ cài đặt hoàn tất như bình thường.
 ![dual-boot-6](images/dual-boot-6.webp)

## Thêm Các Bản Cài Đặt Khác vào Bootloader

Khi hoàn tất cài đặt Omarchy, bạn sẽ thấy bootloader Limine giờ là mặc định. Với bootloader này, bạn cũng có thể thêm các tùy chọn vào Limine cho các bản cài đặt khác của mình, chẳng hạn như Windows.

Để thêm các hệ điều hành khác, chạy `limine-scan` và làm theo các hướng dẫn để thêm các mục bạn muốn vào cấu hình Limine của bạn. Menu khởi động vẫn ẩn theo mặc định và khởi động Omarchy sau một giây. Để chọn Windows hoặc một mục khác, nhấn phím bất kỳ ngay khi Limine khởi động; khi menu xuất hiện, dùng các phím mũi tên để chọn một mục và nhấn Enter. Nếu Omarchy khởi động trước khi bạn nhấn phím, hãy khởi động lại và thử lại.

## Bitlocker

Điều quan trọng cần lưu ý là phương pháp cài đặt này không tương thích với Bitlocker vì nó mã hóa toàn bộ ổ đĩa, không chỉ phân vùng. Nếu bạn gặp lỗi cho biết Bitlocker đang bật, hãy khởi động vào Windows, vào **Settings -> Privacy & Security -> Device encryption** và tắt Bitlocker. Có thể mất một thời gian để giải mã ổ đĩa.

 ![dual-boot-7](images/dual-boot-7.webp)

## Cài lại Windows

Nếu máy tính này được bán kèm Windows, khóa sản phẩm của nó được lưu trữ trong firmware. Chạy `omarchy windows key` để in ra, để bạn có thể kích hoạt lại Windows nếu bạn từng cài lại nó trên máy này.
