# Ảnh chụp hệ thống

Chúng tôi tự động tạo ảnh chụp mỗi lần cập nhật Omarchy, nhưng nếu bạn muốn tự tạo, bạn có thể dùng `omarchy-snapshot create`.

Cách bạn khởi động và khôi phục một ảnh chụp phụ thuộc vào bộ tải khởi động mà máy của bạn bắt đầu cùng. Các cài đặt UEFI mới dùng systemd-boot; các cài đặt cũ hơn, các máy BIOS và Intel Mac dùng Limine. `omarchy-boot-backend` cho bạn biết bạn đang dùng cái nào. Một cài đặt cũ hơn sẽ chuyển sang systemd-boot khi bạn chạy _Setup > Security > Secure Boot_ (xem [Secure Boot](48-security.md#secure-boot)). Việc chuyển đổi đó không thể hoàn tác và sẽ xóa các ảnh chụp đã tạo trước đó, vì vậy trước tiên hãy chắc chắn rằng bạn không cần bất kỳ ảnh chụp nào trong số đó.

## Với systemd-boot

Chọn _System > Snapshots_ trong menu Omarchy và chọn ảnh chụp bạn muốn khởi động vào. Máy sẽ khởi động lại vào đó một lần. Hoặc giữ Space trong khi máy khởi động để xem menu khởi động, nơi mọi ảnh chụp đều được liệt kê theo thứ tự mới nhất trước cùng với phiên bản Omarchy và ngày của chúng.

Một ảnh chụp khởi động với một lớp tạm thời ở trên cùng, vì vậy bạn có thể dùng nó như bình thường, nhưng bất cứ thứ gì bạn thay đổi sẽ biến mất ở lần khởi động lại tiếp theo. Để giữ nó, hãy biến nó thành hệ thống của bạn: nhấp vào thông báo xuất hiện khi bạn đăng nhập, chọn _System > Snapshots > Restore This Snapshot_, hoặc chạy `omarchy-snapshot restore`. Việc khôi phục diễn ra trong khi máy khởi động lại. Hệ thống như trước đó vẫn nằm trong menu khởi động dưới tên _Before restore_, và `omarchy-snapshot restore backup` sẽ đưa nó trở lại.

Từ terminal:

- `omarchy-snapshot list` liệt kê các ảnh chụp bạn có thể khởi động;
- `omarchy-snapshot boot 12` khởi động lại vào ảnh chụp 12 một lần;
- `omarchy-snapshot restore 12` biến ảnh chụp 12 thành hệ thống ở lần khởi động lại tiếp theo, và `omarchy-snapshot restore --cancel` thay đổi quyết định của bạn trước lần khởi động lại đó.

## Với Limine

Để khởi động và khôi phục một ảnh chụp, bạn chọn nó từ bộ tải khởi động Limine. Menu khởi động vẫn bị ẩn theo mặc định, vì vậy hãy nhấn bất kỳ phím nào ngay khi Limine khởi động để hiển thị nó.

Từ màn hình đó, hãy chọn ảnh chụp bạn muốn khởi động vào dựa trên ngày và phiên bản. Phiên bản của Omarchy tại thời điểm của ảnh chụp có thể được nhìn thấy ở góc dưới bên trái.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Khi bạn vào được bên trong, một thông báo sẽ bật lên thông báo cho bạn rằng bạn đang ở trong một ảnh chụp có thể khởi động được và nếu bạn nhấp vào nó, quá trình khôi phục sẽ bắt đầu. Ngoài ra, bạn có thể sử dụng `omarchy-snapshot restore`.

 ![snapshots-restore](images/snapshots-restore.webp)

## Việc khôi phục bao gồm những gì

Một lần khôi phục sẽ mang hệ thống tệp gốc của bạn trở lại, nhưng không mang `/home` của bạn trở lại. Vì vậy nó hiệu quả để hoàn nguyên một bản cập nhật hệ thống bị hỏng, nhưng không hiệu quả để khôi phục các tệp cá nhân đã mất.

Điều này cũng có nghĩa là thư mục `~/.config` của bạn được giữ nguyên như vậy. Vì vậy nếu bạn đang quay lại một phiên bản cũ hơn của một thư viện hoặc ứng dụng lưu trữ các tệp cấu hình theo một định dạng mới, bạn sẽ phải tự giải quyết việc đó theo cách thủ công.

Điều tương tự cũng áp dụng cho bản ghi của chính Omarchy về những migration nào đã chạy rồi: nó nằm trong thư mục nhà của bạn, vì vậy nó vẫn tồn tại sau lần khôi phục. Các migration đã chạy sau khi ảnh chụp được tạo vẫn được đánh dấu là đã xong, mặc dù những thay đổi chúng đã thực hiện đối với hệ thống tệp gốc đã bị hoàn nguyên, và lần `omarchy update` tiếp theo sẽ không chạy chúng lại nữa. Vì vậy nếu bạn cập nhật lại sau một lần khôi phục và thứ gì đó mà một bản cập nhật trước đó đã thiết lập vẫn còn thiếu, đó có thể là lý do.
