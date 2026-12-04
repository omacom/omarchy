# Hỗ trợ Mac

## Omarchy for Apple Silicon

Omarchy for Apple Silicon là giải pháp chính thức của Omacom, lần đầu ra mắt cùng Omarchy 4.5. Nó cài đặt song song với macOS, và bạn chọn giữa hai hệ điều hành khi Mac khởi động.

Nhận được thông báo về Omarchy Mac? Đi tới [Chuyển từ Omarchy Mac](#coming-from-omarchy-mac).

Nó chạy trên các máy Mac sau:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Các máy Mac M4 và mới hơn chưa được hỗ trợ. Hỗ trợ M4 đang được thử nghiệm trên kênh edge và sẽ đến tiếp theo. Trình cài đặt kiểm tra máy Mac của bạn trước khi thay đổi bất cứ thứ gì.

Trên bất kỳ máy Mac Apple Silicon nào, bao gồm M4 và mới hơn, bạn có thể chạy Omarchy trong một máy ảo với [Try Omarchy](https://github.com/omacom/try-omarchy).

### Những gì bạn cần

- macOS 15 Sequoia trở lên, và một tài khoản quản trị viên
- Dung lượng đĩa trống cho Omarchy. Trình cài đặt đề xuất một kích thước và cho phép bạn thay đổi nó.
- Một bản sao lưu của máy Mac của bạn, nguồn điện, và một kết nối internet. Quá trình cài đặt tải xuống vài gigabyte.

### Cài đặt

Bạn cài đặt từ macOS. Cài đặt Omarchy Installer bằng [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Hoặc tải Omarchy Installer từ [omarchy.org](https://omarchy.org/#install) và mở nó.

Trình cài đặt kiểm tra máy Mac của bạn, cho bạn xem kế hoạch, và tạo chỗ cho Omarchy bằng cách thu nhỏ phân vùng macOS. macOS vẫn ở trên đĩa và không cần ổ USB. Khi giai đoạn đầu tiên hoàn tất, nó hướng dẫn bạn hoàn thành việc cài đặt trong macOS Recovery: tắt máy, giữ nút nguồn cho đến khi "Loading startup options" xuất hiện, chọn Omarchy, và làm theo các bước.

Trong lần khởi động đầu tiên, Omarchy yêu cầu một mật khẩu để mã hóa đĩa của nó. Không có khóa khôi phục: nếu bạn quên mật khẩu, các tệp Omarchy của bạn không thể khôi phục được.

Để chuyển đổi giữa Omarchy và macOS sau này, hãy tắt máy, sau đó giữ nút nguồn cho đến khi các tùy chọn khởi động xuất hiện và chọn một.

### Chuyển từ Omarchy Mac

Omarchy Mac giờ là một phần của Omarchy for Apple Silicon, và mọi máy Mac từng chạy nó đều được hỗ trợ. Bản cài đặt hiện tại của bạn vẫn tiếp tục chạy, và các gói hệ thống của nó vẫn cập nhật, nhưng nó không nhận thêm bản cập nhật Omarchy nào nữa. Không có thời hạn và không có nâng cấp tại chỗ: bạn sao lưu, gỡ bỏ bản cài đặt cũ, cài mới, và khôi phục. Các bước 2 đến 5 diễn ra trong macOS, vì vậy hãy mở trang này trên điện thoại của bạn trước khi bạn khởi động lại.

1. **Sao lưu từ Omarchy, ra khỏi máy Mac.** Việc gỡ bỏ bản cài đặt cũ sẽ xóa nó, và macOS không thể đọc đĩa Omarchy. Sao chép thư mục home của bạn vào một ổ đĩa ngoài hoặc một máy tính khác, bao gồm các khóa SSH và GPG, hồ sơ trình duyệt và công việc chưa push. Lưu danh sách gói của bạn bằng `pacman -Qqe > ~/packages.txt`. Sao lưu macOS nữa, vì cả việc gỡ bỏ và cài đặt đều thay đổi kích thước đĩa của nó.
2. **Khởi động máy Mac của bạn trong macOS.** Tắt máy, giữ nút nguồn cho đến khi các tùy chọn khởi động xuất hiện, và chọn macOS.
3. **Cài đặt Omarchy Installer** như được hiển thị trong [Cài đặt](#installing).
4. **Gỡ bỏ bản cài đặt cũ.** Mở Omarchy Installer và chọn Installation > Remove Omarchy. Nó cho bạn xem những gì nó sẽ xóa và trả lại dung lượng cho macOS. Nếu nó không nhận ra bản cài đặt của bạn, nó dừng lại mà không thay đổi đĩa. Hãy nhờ trợ giúp trong [Discord](https://discord.gg/tXFUdasqhY) thay vì tự tay xóa các phân vùng, điều này có thể xóa mất macOS.
5. **Cài đặt Omarchy for Apple Silicon** bằng trình cài đặt.
6. **Khôi phục các tệp của bạn.** Mang các cài đặt của bạn trở lại từng phần một thay vì sao chép toàn bộ `~/.config` đè lên các mặc định mới, vì các cài đặt cũ có thể ghi đè chúng.

### Điều cần biết

- Trên MacBook M1 và M2, đánh thức khỏi chế độ ngủ bằng cách mở nắp hoặc nhấn nút nguồn.
- Omarchy for Apple Silicon có một kênh stable như mọi máy Omarchy khác. Chuyển đổi trong _Update > Channel_ trong menu Omarchy.
- Câu hỏi hoặc vấn đề: hãy hỏi trong [Discord](https://discord.gg/tXFUdasqhY) của chúng tôi.

[README của trình cài đặt](https://github.com/omacom/omarchy-mac-installer#readme) bao gồm các kênh phát hành, việc cập nhật trình cài đặt và gỡ bỏ Omarchy.

## Intel Macs

Trong một bài kiểm tra đơn giản, chúng tôi đã đạt được mức tăng hiệu năng 36% trên một MacBook Pro 2019 chỉ bằng cách cài đặt Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Cài đặt Omarchy trên Mac

Omarchy hiện chỉ hỗ trợ là hệ điều hành **duy nhất** được cài đặt. Trong quá trình cài đặt, ổ đĩa sẽ bị xóa sạch và MacOS sẽ không còn khởi động được nữa.

Bạn vẫn có thể khôi phục nó sau này qua Internet Recovery nếu bạn muốn.

Đối với phần này, chúng tôi sẽ giả định bạn đã xem [Bắt đầu](02-getting-started.md) và đã sẵn sàng ổ USB của bạn. Nếu bạn chưa, hãy làm điều đó ngay bây giờ.

#### Tắt Secure Boot

Cần phải tắt Secure Boot của Apple để khởi động USB có thể khởi động, cũng như hệ điều hành. Để tắt nó, thực hiện như sau:

1. Tắt máy Mac của bạn
2. Bật nó lên và _ngay lập tức_ nhấn và giữ Command-R cho đến khi bạn thấy màn hình tải xuất hiện
3. Chọn người dùng của bạn và nhập mật khẩu nếu được yêu cầu
4. Khi đã vào màn hình khôi phục, chọn **Utilities > Startup Security Utility** từ thanh menu
5. Nhập mật khẩu của bạn khi được yêu cầu xác thực
6. Chọn "No Security" từ các tùy chọn Secure Boot
7. Chọn "Allow booting from external or removable media" từ các tùy chọn External Boot

#### Bắt đầu cài đặt

1. Cắm ổ USB
2. Khởi động lại máy Mac của bạn và _ngay lập tức_ nhấn và giữ Option cho đến khi bạn thấy một màn hình các thiết bị khởi động
3. Chọn thiết bị EFI Boot màu cam
4. Tiến hành [cài đặt như bình thường](02-getting-started.md)

Trình cài đặt phát hiện phần cứng Mac và tự động áp dụng các sửa chữa cần thiết: driver và firmware Wi-Fi Broadcom, driver camera FaceTime HD trên các máy có Broadcom 1570 (firmware của nó được tải xuống từ Apple một khi Mac đã trực tuyến, vì trình cài đặt hoạt động ngoại tuyến), driver bàn phím SPI trên các mẫu MacBook cần nó, và một bản sửa lỗi tạm dừng NVMe cho chính các mẫu đó.

### Hạn chế đã biết

Các thành viên của cộng đồng liên tục làm việc để tìm giải pháp cho những thách thức này, vì vậy nếu chúng gây vấn đề cho bạn, hãy tham gia #omarchy-on-other trong [Discord](https://discord.gg/tXFUdasqhY) của chúng tôi và xem có phương pháp cập nhật nào để giải quyết chúng không.

#### FaceTime HD Camera

Driver camera làm treo máy nếu nó được nạp khi Mac ngủ đông, vì vậy nó được gỡ trước. Nó không thể được gỡ trong khi một ứng dụng đang mở camera, vì vậy việc ngủ đông bị hủy kèm một thông báo nêu tên ứng dụng: đóng nó và ngủ đông lại. Điều đó bao gồm việc ngủ đông tự động khi pin yếu nghiêm trọng, và suspend-then-hibernate, bị từ chối trước khi nó tạm dừng. Việc tạm dừng thông thường bị chính driver từ chối trong khi camera đang mở, mà không có thông báo.

Firmware của camera được tải xuống từ Apple, vì vậy camera chỉ hoạt động một khi Mac đã trực tuyến. Quá trình tải xuống bắt đầu lúc khởi động và được thử lại mỗi 15 phút trong khi mạng là vấn đề; nếu tệp của Apple đã thay đổi, nó dừng lại và chờ một bản cập nhật Omarchy. Nếu camera không xuất hiện, `journalctl -u facetimehd-firmware-fetcher` sẽ nói lý do, `sudo systemctl restart facetimehd-firmware-fetcher` thử lại, và một lần khởi động lại sẽ nạp driver nếu quá trình tải xuống đã hoàn tất nhưng camera vẫn chưa ở đó.

#### Thiết bị với chip T1

Chip Apple T1 được giới thiệu vào cuối năm 2016 và được sử dụng độc quyền trong các mẫu MacBook Pro thế hệ đầu tiên có Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### Vấn đề đã biết

- Touch Bar không hoạt động
- Âm thanh không hoạt động

#### Thiết bị với chip T2

Chip Apple T2 Security Chip được giới thiệu vào năm 2017. Chip T2 đã bị ngừng với quá trình chuyển đổi sang Apple silicon (các chip dòng M) bắt đầu từ năm 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

Trên các mẫu này, trình cài đặt tự động thiết lập kernel `linux-t2` đã vá, cấu hình âm thanh T2, firmware Wi-Fi/Bluetooth Broadcom của Apple, và điều khiển quạt qua `t2fanrd`. Touch Bar chạy trên hỗ trợ kiểu Boot Camp tích hợp sẵn của kernel.

#### iMac Retina 5K (2017)

Chiếc iMac 27-inch 2017 không có chip T2, vì vậy trình cài đặt thiết lập nó như các máy Mac Intel khác.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### Vấn đề đã biết

- Màn hình không chạy ở độ phân giải gốc 5120×2880: tấm nền gồm hai tile, và driver mặc định chỉ sáng một
- Âm thanh không hoạt động
- Điều khiển độ sáng không có tác dụng
- Chế độ ngủ làm treo máy; chỉ tắt và bật lại nguồn mới khôi phục được nó

Một bản vá cộng đồng cho mẫu này sửa màn hình, âm thanh và độ sáng: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
