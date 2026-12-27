# Ảnh chụp hệ thống

Ảnh chụp là một bản sao đã lưu của hệ thống mà bạn có thể khởi động trở lại khi có sự cố. Omarchy tự động tạo một ảnh chụp trước mỗi lần cập nhật, nên một bản cập nhật lỗi không bao giờ cách việc được hoàn tác quá một lần khởi động lại. Bạn có thể tự tạo ảnh chụp bất cứ lúc nào bằng `omarchy snapshot create`.

Ảnh chụp bao phủ hệ thống, không phải các tệp của riêng bạn. Nó khôi phục hệ thống tệp gốc, nơi hệ điều hành và các gói của nó cư trú, nhưng không khôi phục `/home`. Vì vậy, nó là cách khắc phục cho một bản cập nhật hệ thống bị hỏng, chứ không phải cách để khôi phục các tệp cá nhân đã mất. Đối với những tệp đó, bạn cần bản sao lưu của riêng mình: xem [ảnh chụp không phải là bản sao lưu](#snapshots-are-not-backups).

## Bạn đang dùng bộ nạp khởi động nào?

Bộ nạp khởi động là chương trình nhỏ khởi động Omarchy khi máy bật, và đó cũng là nơi các ảnh chụp được liệt kê lúc khởi động. Omarchy dùng một trong hai bộ nạp, và các bước thực hiện khác nhau. Chạy `omarchy boot backend` để xem bạn đang dùng bộ nạp nào:

| Nó in ra | Bạn đang dùng | Có trên |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Các bản cài đặt UEFI mới |
| `limine` | Limine | Các bản cài đặt cũ hơn, máy BIOS và máy Mac Intel |

## Với systemd-boot

1. **Khởi động vào ảnh chụp.** Chọn _System > Snapshots_ trong menu Omarchy (`Super + Space`) và chọn ảnh chụp bạn muốn khởi động vào. Máy sẽ khởi động lại vào ảnh chụp đó một lần. Nếu hệ thống không khởi động đủ xa để làm được điều đó, hãy giữ `Space` trong khi máy khởi động để xem menu khởi động, nơi mọi ảnh chụp đều được liệt kê theo thứ tự mới nhất trước, kèm phiên bản Omarchy và ngày tháng.
2. **Dùng thử.** Một ảnh chụp khởi động với một lớp tạm thời ở trên cùng, nên bạn có thể dùng nó như bình thường, nhưng bất cứ thứ gì bạn thay đổi sẽ biến mất ở lần khởi động lại tiếp theo.
3. **Biến nó thành hệ thống của bạn.** Nhấp vào thông báo xuất hiện khi bạn đăng nhập, chọn _System > Snapshots > Restore This Snapshot_, hoặc chạy `omarchy snapshot restore`. Việc khôi phục diễn ra trong khi máy khởi động lại.

Hệ thống ở trạng thái trước khi khôi phục vẫn nằm trong menu khởi động dưới tên _Before restore_, và `omarchy snapshot restore backup` sẽ đưa nó trở lại.

Từ terminal:

| Lệnh | Tác dụng |
| --- | --- |
| `omarchy snapshot list` | Liệt kê các ảnh chụp bạn có thể khởi động |
| `omarchy snapshot boot 12` | Khởi động lại vào ảnh chụp 12 một lần |
| `omarchy snapshot restore 12` | Biến ảnh chụp 12 thành hệ thống ở lần khởi động lại tiếp theo |
| `omarchy snapshot restore --cancel` | Đổi ý trước lần khởi động lại đó |

## Với Limine

1. **Mở menu khởi động.** Theo mặc định, nó vẫn ẩn, nên hãy nhấn bất kỳ phím nào ngay khi Limine khởi động để hiển thị nó.
2. **Khởi động vào ảnh chụp.** Chọn ảnh chụp bạn muốn khởi động vào dựa trên ngày tháng và phiên bản. Phiên bản Omarchy tại thời điểm tạo ảnh chụp được hiển thị ở góc dưới bên trái.

![Menu khởi động Limine với danh sách các ảnh chụp có ngày tháng bên dưới Omarchy](images/snapshots-bootloader.webp)

3. **Biến nó thành hệ thống của bạn.** Khi bạn đã đăng nhập, một thông báo sẽ bật lên cho bạn biết rằng bạn đang ở trong một ảnh chụp có thể khởi động. Nhấp vào nó để bắt đầu khôi phục, hoặc chạy `omarchy snapshot restore`.

![Một thông báo nói rằng bạn đang ở trong một ảnh chụp và nên khôi phục nó trước khi khởi động lại](images/snapshots-restore.webp)

Một bản cài đặt Limine sẽ chuyển sang systemd-boot khi bạn chạy _Setup > Security > Secure Boot_ (xem [Secure Boot](49-security.md#secure-boot)). Việc chuyển đổi đó không thể hoàn tác và sẽ xóa các ảnh chụp được tạo trước đó, vì vậy hãy chắc chắn trước rằng bạn không cần bất kỳ ảnh chụp nào trong số đó.

## Những gì một lần khôi phục không đụng tới

Vì `/home` không được khôi phục về trạng thái trước, có hai điều có thể khiến bạn bất ngờ sau một lần khôi phục:

- **Thư mục `~/.config` của bạn được giữ nguyên như cũ.** Nếu bạn đang quay lại một phiên bản cũ hơn của một thư viện hoặc ứng dụng lưu trữ các tệp cấu hình của nó ở định dạng mới hơn, bạn sẽ phải tự mình xử lý chuyện đó.
- **Bản ghi của Omarchy về những migration nào đã chạy cũng được giữ lại.** Nó nằm trong thư mục nhà của bạn, nên các migration đã chạy sau khi ảnh chụp được tạo vẫn được đánh dấu là đã hoàn thành, ngay cả khi những thay đổi mà chúng thực hiện đối với hệ thống tệp gốc đã bị khôi phục về trạng thái trước, và lần `omarchy update` tiếp theo sẽ không chạy lại chúng. Vì vậy, nếu bạn cập nhật lại sau một lần khôi phục và thứ gì đó mà một bản cập nhật trước đó đã thiết lập vẫn còn thiếu, thì đó có thể là lý do.

## Ảnh chụp không phải là bản sao lưu

Ảnh chụp bảo vệ hệ thống, không phải công việc của bạn. Chúng không bao gồm thư mục nhà của bạn, và chúng nằm trên cùng một ổ đĩa với mọi thứ khác, nên chúng không thể khôi phục lại một tệp bạn đã xóa, và chúng sẽ biến mất nếu ổ đĩa hỏng hoặc laptop bị đánh cắp. Omarchy không sao lưu các tệp của bạn thay cho bạn. Bạn phải tự chọn một cách và thiết lập nó.

Những thứ đáng giữ đều nằm trong thư mục nhà của bạn: tài liệu, hình ảnh và dự án của bạn, cài đặt của bạn trong `~/.config`, và các khóa của bạn trong `~/.ssh`. Ba cách dễ dàng để giữ một bản sao thứ hai:

- **Đồng bộ lên đám mây.** Cài đặt Dropbox bằng _Install > Service > Dropbox_ và giữ tài liệu của bạn trong thư mục của nó. Xem [ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md).
- **Sao chép sang ổ đĩa ngoài.** Cắm nó vào và kiểm tra xem nó xuất hiện ở đâu trong Files. Nếu nó được gắn tại `/run/media/$USER/Backup`, hãy chạy `rsync -a ~/ "/run/media/$USER/Backup/home/"`. Các lần chạy sau sẽ sao chép các tệp đã thay đổi và giữ lại các tệp bạn đã xóa khỏi laptop. Hãy dùng ổ đĩa đã mã hóa nếu bạn đang sao chép các tệp nhạy cảm như khóa SSH.
- **Sao chép sang một máy khác.** Cùng một lệnh `rsync` đó cũng hoạt động qua SSH: `rsync -a ~/Work/ nas:Work/`. Đối với một thư mục bạn muốn được phản chiếu liên tục trong khi làm việc, xem `rsw` trong [các hàm shell](28-shell-functions.md).

Mã nguồn an toàn nhất khi được đẩy lên một git remote. Để biết những tệp cài đặt nào là của bạn và cần giữ, xem [dotfiles](44-dotfiles.md).

Dù bạn chọn cách nào, một bản sao lưu nằm trong cùng chiếc túi với laptop cũng chỉ giải quyết được một nửa những gì có thể xảy ra.
