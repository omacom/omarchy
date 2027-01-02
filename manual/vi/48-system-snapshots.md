# Các bản chụp hệ thống

Một bản chụp là một bản sao đã lưu của hệ thống mà bạn có thể khởi động trở lại khi có sự cố. Omarchy tự động tạo một bản chụp trước mỗi lần cập nhật, vì vậy một bản cập nhật lỗi không bao giờ cách việc được hoàn tác quá một lần khởi động lại. Bạn có thể tự tạo bản chụp bất cứ lúc nào bằng `omarchy snapshot create`.

Một bản chụp bao phủ hệ thống, không phải các tệp của riêng bạn. Nó khôi phục lại hệ thống tệp gốc, nơi hệ điều hành và các gói của nó nằm, nhưng không khôi phục `/home`. Vì vậy nó là cách khắc phục cho một bản cập nhật hệ thống bị hỏng, chứ không phải cách để khôi phục các tệp cá nhân đã mất. Đối với những tệp đó, bạn cần một bản sao lưu của riêng mình: xem [bản chụp không phải là bản sao lưu](#snapshots-are-not-backups).

## Bạn đang dùng bootloader nào?

Bootloader là chương trình nhỏ khởi động Omarchy khi máy bật, và đó cũng là nơi các bản chụp được liệt kê khi khởi động. Omarchy dùng một trong hai loại, và các bước sẽ khác nhau. Chạy `omarchy boot backend` để xem bạn đang dùng loại nào:

| Nó in ra | Bạn đang dùng | Có trên |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Các cài đặt UEFI mới |
| `limine` | Limine | Các cài đặt cũ hơn, máy BIOS và máy Mac Intel |

## Với systemd-boot

1. **Khởi động vào bản chụp.** Chọn _System > Snapshots_ trong menu Omarchy (`Super + Space`) và chọn bản chụp bạn muốn khởi động vào. Máy sẽ khởi động lại vào bản chụp đó một lần. Nếu hệ thống không khởi động đủ xa để làm được việc đó, hãy giữ `Space` trong khi máy khởi động để xem menu khởi động, nơi mọi bản chụp đều được liệt kê với bản mới nhất ở đầu cùng với phiên bản Omarchy và ngày của nó.
2. **Dùng thử.** Một bản chụp khởi động với một lớp tạm thời ở phía trên, vì vậy bạn có thể dùng nó như bình thường, nhưng bất cứ thứ gì bạn thay đổi sẽ biến mất ở lần khởi động lại tiếp theo.
3. **Biến nó thành hệ thống của bạn.** Nhấp vào thông báo xuất hiện khi bạn đăng nhập, chọn _System > Snapshots > Restore This Snapshot_, hoặc chạy `omarchy snapshot restore`. Việc khôi phục diễn ra trong khi máy khởi động lại.

Hệ thống như trước khi khôi phục vẫn ở trong menu khởi động dưới tên _Before restore_, và `omarchy snapshot restore backup` sẽ đưa nó trở lại.

Từ terminal:

| Lệnh | Nó làm gì |
| --- | --- |
| `omarchy snapshot list` | Liệt kê các bản chụp bạn có thể khởi động |
| `omarchy snapshot boot 12` | Khởi động lại vào bản chụp 12 một lần |
| `omarchy snapshot restore 12` | Biến bản chụp 12 thành hệ thống ở lần khởi động lại tiếp theo |
| `omarchy snapshot restore --cancel` | Đổi ý trước lần khởi động lại đó |

## Với Limine

1. **Mở menu khởi động.** Nó ẩn theo mặc định, vì vậy hãy nhấn bất kỳ phím nào ngay khi Limine khởi động để mở nó lên.
2. **Khởi động vào bản chụp.** Chọn bản chụp bạn muốn khởi động vào dựa trên ngày và phiên bản. Phiên bản của Omarchy tại thời điểm bản chụp được hiển thị ở góc dưới bên trái.

   ![Menu khởi động Limine với danh sách các bản chụp theo ngày dưới Omarchy](images/snapshots-bootloader.webp)

3. **Biến nó thành hệ thống của bạn.** Khi bạn đã đăng nhập, một thông báo sẽ bật lên cho bạn biết rằng bạn đang ở trong một bản chụp có thể khởi động được. Nhấp vào nó để bắt đầu khôi phục, hoặc chạy `omarchy snapshot restore`.

   ![Một thông báo cho biết bạn đang ở trong một bản chụp và nên khôi phục nó trước khi khởi động lại](images/snapshots-restore.webp)

Một cài đặt Limine sẽ chuyển sang systemd-boot khi bạn chạy _Setup > Security > Secure Boot_ (xem [Secure Boot](49-security.md#secure-boot)). Việc chuyển đổi đó không thể hoàn tác và sẽ xóa các bản chụp được tạo trước đó, vì vậy hãy đảm bảo trước rằng bạn không cần bất kỳ bản chụp nào trong số chúng.

## Những gì thao tác khôi phục không đụng tới

Vì `/home` không được khôi phục lại, hai điều có thể khiến bạn bất ngờ sau khi khôi phục:

- **Thư mục `~/.config` của bạn được giữ nguyên như vậy.** Nếu bạn đang quay lại một phiên bản cũ hơn của một thư viện hoặc ứng dụng lưu trữ các tệp cấu hình của nó ở một định dạng mới hơn, bạn sẽ phải tự xử lý việc đó.
- **Bản ghi của Omarchy về những migration nào đã chạy cũng được giữ lại.** Nó nằm trong thư mục home của bạn, vì vậy các migration đã chạy sau khi bản chụp được tạo vẫn được đánh dấu là đã xong, mặc dù những thay đổi chúng đã thực hiện đối với hệ thống tệp gốc đã bị khôi phục lại, và lần `omarchy update` tiếp theo sẽ không chạy chúng nữa. Vì vậy nếu bạn cập nhật lại sau khi khôi phục và thứ gì đó mà một bản cập nhật trước đó đã thiết lập vẫn còn thiếu, đó có thể là lý do.

## Bản chụp không phải là bản sao lưu

Bản chụp bảo vệ hệ thống, không phải công việc của bạn. Chúng không bao gồm thư mục home của bạn, và chúng nằm trên cùng một ổ đĩa với mọi thứ khác, vì vậy chúng không thể khôi phục lại một tệp bạn đã xóa, và chúng sẽ biến mất nếu ổ đĩa hỏng hoặc laptop bị đánh cắp. Omarchy không sao lưu các tệp cho bạn. Bạn phải chọn một cách và tự thiết lập nó.

Những thứ đáng giữ đều nằm trong thư mục home của bạn: tài liệu, hình ảnh và dự án của bạn, các cài đặt của bạn trong `~/.config`, và các khóa của bạn trong `~/.ssh`. Ba cách dễ dàng để giữ một bản sao thứ hai:

- **Đồng bộ lên đám mây.** Cài đặt Dropbox bằng _Install > Service > Dropbox_ và giữ tài liệu của bạn trong thư mục của nó. Xem [ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md).
- **Sao chép sang ổ đĩa ngoài.** Cắm nó vào và kiểm tra nơi nó xuất hiện trong Files. Nếu nó gắn tại `/run/media/$USER/Backup`, hãy chạy `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Các lần chạy sau sẽ sao chép các tệp đã thay đổi và giữ lại các tệp bạn đã xóa khỏi laptop. Hãy dùng một ổ đĩa đã mã hóa nếu bạn đang sao chép các tệp nhạy cảm như khóa SSH.
- **Sao chép sang máy khác.** Cùng một `rsync` đó hoạt động qua SSH: `rsync -a ~/Work/ nas:Work/`. Đối với một thư mục bạn muốn được sao chép liên tục khi bạn làm việc, hãy xem `rsw` trong [các hàm shell](28-shell-functions.md).

Code an toàn nhất khi được đẩy lên một git remote. Để biết những tệp cài đặt nào là của bạn cần giữ, hãy xem [dotfiles](44-dotfiles.md).

Dù bạn chọn cách nào, một bản sao lưu nằm trong cùng chiếc túi với laptop chỉ bao phủ được một nửa những gì có thể xảy ra sự cố.
