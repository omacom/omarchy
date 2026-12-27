# Hỗ trợ Mac

Omarchy chạy trên cả hai loại Mac, nhưng hai bản cài đặt này có rất ít điểm chung:

- **[Mac Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 và MacBook Neo) cài đặt từ macOS, và Omarchy ở cạnh macOS.
- **[Mac Intel](#intel-macs)** cài đặt từ một USB như một PC, và Omarchy thay thế macOS.

Bạn nhận được thông báo về Omarchy Mac? Hãy đến [Chuyển từ Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy cho Apple Silicon

Omarchy cho Apple Silicon là một giải pháp chính thức của Omacom. Nó cài đặt cạnh macOS, và bạn chọn giữa hai hệ điều hành khi Mac khởi động.

Nó chạy trên các Mac sau:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Các Mac M4 và mới hơn chưa được hỗ trợ. Hỗ trợ M4 đang được thử nghiệm trên kênh edge và sẽ đến tiếp theo. Trình cài đặt kiểm tra Mac của bạn trước khi nó thay đổi bất cứ điều gì.

Trên bất kỳ Mac Apple Silicon nào, kể cả M4 và mới hơn, bạn có thể chạy Omarchy trong một máy ảo với [Try Omarchy](https://github.com/omacom/try-omarchy).

### Những gì bạn cần

- macOS 15 Sequoia trở lên, và một tài khoản quản trị viên
- Dung lượng đĩa trống cho Omarchy. Trình cài đặt gợi ý một kích thước và cho phép bạn thay đổi nó.
- Một bản sao lưu của Mac, nguồn điện, và một kết nối internet. Quá trình cài đặt tải xuống vài gigabyte.

### Cài đặt

Bạn cài đặt từ macOS. macOS vẫn ở trên đĩa và không cần ổ USB.

1. Lấy Omarchy Installer. Hoặc cài đặt nó bằng [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Hoặc tải nó từ [omarchy.org](https://omarchy.org/#install) và mở nó.

2. Chạy trình cài đặt. Nó kiểm tra Mac của bạn, cho bạn xem kế hoạch, và tạo chỗ cho Omarchy bằng cách thu nhỏ phân vùng macOS.
3. Khi giai đoạn đầu tiên hoàn tất, hãy hoàn tất thiết lập trong macOS Recovery, theo hướng dẫn của trình cài đặt: tắt máy, giữ nút nguồn cho đến khi "Loading startup options" xuất hiện, chọn Omarchy, và làm theo các bước.
4. Ở lần khởi động đầu tiên, hãy chọn mật khẩu mã hoá đĩa của Omarchy. Không có khoá khôi phục: nếu bạn quên mật khẩu, các tệp Omarchy của bạn không thể khôi phục được.

### Chuyển đổi giữa Omarchy và macOS

Tắt máy, sau đó giữ nút nguồn cho đến khi các tuỳ chọn khởi động xuất hiện và chọn một tuỳ chọn.

### Điều cần biết

- Trên MacBook M1 và M2, hãy đánh thức máy khỏi chế độ ngủ bằng cách mở nắp hoặc nhấn nút nguồn.
- Các bản cài đặt mới bắt đầu trên [kênh](47-updates.md#four-channels) edge. Có một kênh stable như trên mọi máy Omarchy khác: chuyển đổi tại _Update > Channel_ trong menu Omarchy.
- Chế độ ngủ đông và Secure Boot không khả dụng trên Mac Apple Silicon.
- Câu hỏi hoặc vấn đề: hãy hỏi trong [Discord](https://discord.gg/tXFUdasqhY).

[README của trình cài đặt](https://github.com/omacom/omarchy-mac-installer#readme) bao gồm các kênh phát hành, việc cập nhật trình cài đặt và gỡ bỏ Omarchy.

## Mac Intel

Trong một bài kiểm tra đơn giản, một chiếc MacBook Pro 2019 đã tăng 36% hiệu năng chỉ bằng cách cài đặt Omarchy.

![Cùng một bộ kiểm tra hoàn thành trong 396 giây trên macOS và 253 giây trên Omarchy](images/macbook-omarchy.webp)

Trên một Mac Intel, Omarchy phải là hệ điều hành **duy nhất** được cài đặt. Trong quá trình cài đặt, ổ đĩa sẽ bị xoá sạch và macOS sẽ không còn khởi động được nữa. Bạn vẫn có thể khôi phục macOS sau này qua Internet Recovery nếu muốn.

### Cài đặt trên Mac Intel

Hãy đọc [Cài đặt Omarchy](02-getting-started.md) trước và chuẩn bị sẵn USB chứa ISO x86. Sau đó có hai phần riêng cho Mac: cho phép Mac khởi động từ USB, và khởi động từ USB đó.

#### 1. Tắt Secure Boot

Secure Boot của Apple phải tắt để khởi động cả USB lẫn chính Omarchy:

1. Tắt Mac của bạn.
2. Bật máy và _ngay lập tức_ nhấn giữ `Cmd + R` cho đến khi bạn thấy màn hình tải xuất hiện.
3. Chọn người dùng của bạn và nhập mật khẩu nếu được yêu cầu.
4. Khi đã vào màn hình khôi phục, hãy chọn _Utilities > Startup Security Utility_ từ thanh menu.
5. Nhập mật khẩu khi được yêu cầu xác thực.
6. Chọn **No Security** từ các tuỳ chọn Secure Boot.
7. Chọn **Allow booting from external or removable media** từ các tuỳ chọn External Boot.

#### 2. Bắt đầu cài đặt

1. Cắm USB vào.
2. Khởi động lại Mac và _ngay lập tức_ nhấn giữ `Option` cho đến khi bạn thấy một màn hình các thiết bị khởi động.
3. Chọn thiết bị EFI Boot màu cam.
4. Tiếp tục [cài đặt như bình thường](02-getting-started.md).

Trình cài đặt phát hiện phần cứng Mac và tự động áp dụng các bản sửa cần thiết:

- Trình điều khiển và firmware Wi-Fi Broadcom.
- Trình điều khiển camera FaceTime HD trên các máy có Broadcom 1570. Firmware của nó được tải từ Apple khi Mac đã trực tuyến, vì trình cài đặt hoạt động ngoại tuyến.
- Trình điều khiển bàn phím SPI trên các mẫu MacBook cần nó, và một bản sửa lỗi suspend NVMe cho chính các mẫu đó.

### Mac Intel nào hoạt động, và hoạt động tốt đến đâu

Những gì hoạt động chủ yếu phụ thuộc vào chip bảo mật Apple mà Mac có.

| Mac | Mẫu | Chip | Điều có thể mong đợi |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, hai cổng Thunderbolt 3) | A1706 | T1 | Touch Bar và âm thanh không hoạt động |
| MacBook Pro 13-inch (2016, bốn cổng Thunderbolt 3) | A1708 | T1 | Touch Bar và âm thanh không hoạt động |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar và âm thanh không hoạt động |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Không có | Xem [bên dưới](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Tự động thiết lập |
| MacBook Pro 13-inch (2018, bốn cổng Thunderbolt 3) | A1989 | T2 | Tự động thiết lập |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Tự động thiết lập |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Tự động thiết lập |
| Mac mini (2018) | A1998 | T2 | Tự động thiết lập |
| MacBook Pro 13-inch (2019, hai cổng Thunderbolt 3) | A2159 | T2 | Tự động thiết lập |
| MacBook Pro 13-inch (2019, bốn cổng Thunderbolt 3) | A2178 | T2 | Tự động thiết lập |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Tự động thiết lập |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Tự động thiết lập |
| MacBook Pro 13-inch (2020, hai cổng Thunderbolt 3) | A2265 | T2 | Tự động thiết lập |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Tự động thiết lập |

Chip T1 chỉ được dùng trong các mẫu MacBook Pro thế hệ đầu tiên có Touch Bar, từ cuối năm 2016. Chip T2 tiếp nối vào năm 2017 và tồn tại cho đến khi chuyển sang Apple Silicon vào năm 2020.

Trên các mẫu T2, trình cài đặt tự động thiết lập kernel `linux-t2` đã được vá, cấu hình âm thanh T2, firmware Wi-Fi/Bluetooth Broadcom của Apple, và điều khiển quạt qua `t2fanrd`. Touch Bar chạy trên hỗ trợ kiểu Boot Camp tích hợp sẵn của kernel.

Cộng đồng liên tục làm việc để khắc phục những thiếu sót còn lại, vì vậy nếu một thiếu sót gây vấn đề cho bạn, hãy tham gia #omarchy-on-other trong [Discord](https://discord.gg/tXFUdasqhY) và xem có một bản sửa cập nhật nào không.

#### iMac Retina 5K (2017)

Chiếc iMac 27-inch năm 2017 không có chip T2, vì vậy trình cài đặt thiết lập nó như các Mac Intel khác. Nó có những vấn đề đã biết sau:

- Màn hình không chạy ở độ phân giải gốc 5120×2880: tấm nền gồm hai ô, và trình điều khiển mặc định chỉ bật một ô.
- Âm thanh không hoạt động.
- Điều khiển độ sáng không có tác dụng.
- Chế độ ngủ làm treo máy, và chỉ một chu kỳ nguồn mới khôi phục được nó.

Một công cụ vá của cộng đồng cho mẫu này sửa màn hình, âm thanh và độ sáng: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Camera FaceTime HD

Hai điều cần biết về camera tích hợp trên Mac Intel:

**Nó chỉ hoạt động khi Mac đã trực tuyến.** Firmware của camera được tải từ Apple. Quá trình tải bắt đầu khi khởi động và được thử lại mỗi 15 phút trong khi mạng là vấn đề; nếu tệp của Apple đã thay đổi, nó dừng lại và chờ một bản cập nhật Omarchy. Nếu camera không xuất hiện:

| Lệnh | Tác dụng của nó |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Cho biết lý do quá trình tải thất bại |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Thử tải lại |

Nếu quá trình tải đã hoàn tất nhưng camera vẫn không có, hãy khởi động lại để nạp trình điều khiển.

**Đóng các ứng dụng camera trước khi bạn ngủ đông.** Trình điều khiển camera làm treo máy nếu nó được nạp khi Mac ngủ đông, vì vậy Omarchy gỡ nó trước, và nó không thể được gỡ trong khi một ứng dụng đang mở camera. Trong trường hợp đó, việc ngủ đông bị huỷ với một thông báo nêu tên ứng dụng: hãy đóng nó và ngủ đông lại. Điều đó bao gồm ngủ đông tự động khi pin ở mức nguy cấp, và suspend-then-hibernate, vốn bị từ chối trước khi nó tạm dừng. Suspend thông thường bị chính trình điều khiển từ chối trong khi camera đang mở, mà không có thông báo.

## Chuyển từ Omarchy Mac

Omarchy Mac, Omarchy trước đây cho Mac Apple Silicon, giờ là một phần của Omarchy cho Apple Silicon, và mọi Mac từng chạy nó đều được hỗ trợ. Bản cài đặt hiện tại của bạn tiếp tục chạy, và các gói hệ thống của nó vẫn cập nhật, nhưng nó không còn nhận các bản cập nhật Omarchy nữa.

Không có hạn chót và không có nâng cấp tại chỗ: bạn sao lưu, gỡ bản cài đặt cũ, cài đặt mới, và khôi phục. Các bước 2 đến 5 diễn ra trong macOS, vì vậy hãy mở trang này trên điện thoại của bạn trước khi khởi động lại.

1. **Sao lưu từ Omarchy, ra ngoài Mac.** Việc gỡ bản cài đặt cũ sẽ xoá nó, và macOS không thể đọc đĩa Omarchy. Hãy sao chép thư mục home của bạn vào một ổ đĩa ngoài hoặc một máy tính khác, bao gồm các khoá SSH và GPG, hồ sơ trình duyệt và công việc chưa được đẩy lên. Lưu danh sách gói của bạn bằng `pacman -Qqe > ~/packages.txt`. Hãy sao lưu macOS nữa, vì cả việc gỡ và cài đặt đều thay đổi kích thước đĩa của nó.
2. **Khởi động Mac của bạn vào macOS.** Tắt máy, giữ nút nguồn cho đến khi các tuỳ chọn khởi động xuất hiện, và chọn macOS.
3. **Cài đặt Omarchy Installer** như được hướng dẫn trong [Cài đặt](#installing).
4. **Gỡ bản cài đặt cũ.** Mở Omarchy Installer và chọn _Installation > Remove Omarchy_. Nó cho bạn thấy những gì nó sẽ xoá và trả lại dung lượng cho macOS. Nếu nó không nhận ra bản cài đặt của bạn, nó dừng lại mà không thay đổi đĩa. Hãy nhờ trợ giúp trong [Discord](https://discord.gg/tXFUdasqhY) thay vì tự tay xoá các phân vùng, điều có thể xoá macOS.
5. **Cài đặt Omarchy cho Apple Silicon** bằng trình cài đặt.
6. **Khôi phục các tệp của bạn.** Khôi phục các cài đặt của bạn từng phần một thay vì sao chép toàn bộ `~/.config` ghi đè lên các mặc định mới, vì các cài đặt cũ có thể ghi đè chúng.
