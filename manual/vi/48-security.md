# Bảo mật

Omarchy cực kỳ coi trọng bảo mật. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Việc Thật_ trong _Thế Giới Thật_. Nơi đánh mất một chiếc laptop không thể dẫn tới một sự cố bảo mật khẩn cấp. Vậy đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ ổ đĩa luôn bật*: Đây là bước quan trọng nhất để bảo vệ dữ liệu của bạn về mặt vật lý. Nếu máy tính của bạn bị mất hoặc bị đánh cắp, dữ liệu được mã hóa hoàn toàn bằng LUKS tiêu chuẩn (Linux Unified Key Setup).
2. *Tường lửa được bật theo mặc định*: Mọi lưu lượng đến đều bị chặn theo mặc định, với một vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS tới trình phân giải riêng của máy tính tại địa chỉ Docker bridge (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng mà Docker cấp cho các container của nó; và multicast DNS (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau và cũng thông báo tên máy tính của bạn ở đó. Ngoài những trường hợp đó, tường lửa vẫn giữ các cho phép tiêu chuẩn của UFW cho ping, lấy địa chỉ từ router của bạn (DHCP), và khám phá UPnP. Ngay cả ssh cũng tắt cho đến khi bạn bật nó qua _Setup > Security > SSHD_, nơi cấp quyền cho SSH key của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (được giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị phơi ra ngoài thế giới.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối rolling. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng nhanh chóng sẵn sàng để cài đặt bằng `omarchy-update`. Bằng cách đó, bạn luôn chạy các phiên bản mới nhất, an toàn nhất của mọi thứ.
4. *Omarchy duy trì các gói và mirror của riêng mình*: Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của riêng mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, Arch mirror — được bảo vệ sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại khả năng sẵn sàng tuyệt vời.

## Đổi mật khẩu của bạn

Trên một bản cài đặt đã mã hóa, bạn có hai mật khẩu: mật khẩu mở khóa ổ đĩa lúc khởi động, và mật khẩu bạn dùng để đăng nhập và `sudo`. Trình thiết lập đặt chúng giống nhau. _Update > Password_ trong menu Omarchy thay đổi cả hai cùng lúc, để chúng vẫn giống nhau: nó hỏi mật khẩu ổ đĩa hiện tại, rồi mật khẩu mới, thay đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp. Nếu không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn. Nếu một thay đổi bị gián đoạn, hãy chạy lại _Update > Password_: nó sẽ hỏi mật khẩu đang mở khóa ổ đĩa hiện tại, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong một terminal.

## Chuyển giao một chiếc máy bạn đã dùng

Nếu bạn đang trao máy của mình cho người khác, bạn không cần phải cài lại. Hãy chạy _Remove > Factory Reset_ trong menu Omarchy, gõ `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, rồi khởi động lại. Việc đó sẽ xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy — các kết nối mạng, host keys, và tất cả. Thứ khởi động lại sẽ là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ mới nhập tên và mật khẩu của riêng họ, mật khẩu này cũng mở khóa ổ đĩa nếu nó đã được mã hóa.

Nó hoạt động bằng cách khôi phục ảnh chụp cơ sở mà trình cài đặt tạo ra, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ Omarchy ISO. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn từng cho phép, việc đặt lại là xóa chứ không phải xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay vào đó.

## sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một chặng dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 giờ**, **1 ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập có thời hạn tự động hết hạn, bao gồm ngay lập tức sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn tồn tại qua các lần khởi động lại và vẫn được bật cho đến khi bạn tắt nó.

Việc cập nhật hoặc gỡ bỏ gói cài đặt của Omarchy sẽ kết thúc bất kỳ quyền cấp tạm thời nào trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi về ủy quyền hoặc dọn dẹp, hãy giải quyết lỗi đó trước khi cố bật một quyền cấp khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy tỉnh táo về việc này: trong khi nó đang bật, bất cứ thứ gì chạy dưới người dùng của bạn đều có thể làm bất cứ thứ gì với quyền root mà không bị hỏi. Đó là toàn bộ mục đích, và cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để gõ mật khẩu ổ đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa ổ đĩa vào ảnh khởi động, để máy khởi động thẳng tới màn hình desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc thức dậy từ trạng thái ngủ cũng ngừng hỏi mật khẩu của bạn. Chạy lại nó để tắt, việc này sẽ gỡ khóa khỏi ổ đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy chống lại kẻ lấy nó: khóa đi cùng với máy. Chỉ bật nó trong thời gian bạn cần.

## Secure Boot

Omarchy cung cấp UEFI Secure Boot tùy chọn bật trên x86_64 với các bootloader và kernel được Omarchy ký. Bạn không tạo, lưu trữ, hay luân chuyển các khóa ký kernel trên máy của mình: Omarchy ký bootloader và kernel một cách tập trung, và `omarchy-boot-secure` ghi danh Root CA công khai của Omarchy cùng với các khóa của Microsoft.

Trước khi bật Secure Boot, hãy xác nhận máy của bạn đáp ứng các yêu cầu sau:

- **Firmware UEFI x86_64** với **TPM 2.0** và **IOMMU phần cứng** (Intel VT-d hoặc AMD-Vi) được bật trong cài đặt UEFI. BIOS/khởi động legacy, các máy Mac Intel và T2, Steam Deck, HP ZBook Ultra G3a 16, và ARM (`aarch64`) hiện chưa được hỗ trợ.
- **`systemd-boot` đang hoạt động:** kiểm tra bằng `omarchy-boot-backend`. Nếu máy của bạn dùng Limine, hãy chuyển trước bằng _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), việc này cần hai lần khởi động thành công để hoàn tất, và xác nhận `Switch: active` bằng `omarchy-boot-switch status`. Việc chuyển đổi sẽ gỡ các ảnh chụp Limine và có thể loại bỏ các mục OS khác khỏi menu khởi động.
- **Không có module DKMS nào đang hoạt động:** dưới kernel lockdown, các module DKMS không được ký được xây dựng cục bộ không thể tải. Hãy gỡ mọi gói `*-dkms` và các cây thư mục còn sót lại dưới `/var/lib/dkms`, hoặc chuyển sang các gói driver Omarchy được xây dựng sẵn (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (hoặc các khóa `sbctl` hiện có):** firmware của bạn phải cho phép bạn xóa các khóa Secure Boot để vào Setup Mode, để `omarchy-boot-secure` có thể ghi danh Root CA của Omarchy. Các laptop mà firmware ẩn tính năng quản lý khóa Secure Boot (như nhiều mẫu Razer Blade) không thể ghi danh CA tùy chỉnh cho đến khi Omarchy phát hành một shim được Microsoft ký.
- **Đánh đổi về ngủ đông:** kernel lockdown chặn việc tiếp tục từ các ảnh ngủ đông chưa được xác minh, vì vậy ngủ đông không khả dụng trong khi Secure Boot đang bật.

### Bật Secure Boot

1. Chạy `omarchy update` và khởi động lại nếu một kernel mới đã được cài đặt.

2. Cài đặt công cụ thiết lập và kiểm tra máy của bạn trước khi chạm vào cài đặt UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Nếu bạn khởi động kép Windows với **BitLocker**, hãy tạm dừng BitLocker trong Windows PowerShell với quyền nâng cao **trước khi** thay đổi bất kỳ khóa hoặc cài đặt Secure Boot nào (bao gồm cả các cập nhật khóa User Mode), và giữ sẵn khóa khôi phục BitLocker gồm 48 chữ số của bạn:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Vào UEFI Setup Mode (bước BIOS một lần).** Bỏ qua bước này nếu bạn đã quản lý các khóa bằng `sbctl` trong User Mode hoặc nếu Root CA của Omarchy đã được ghi danh. Sao lưu mọi khóa tùy chỉnh bạn muốn giữ, khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup`, và xóa **tất cả** các khóa Secure Boot (không chọn _Restore Factory Keys_, _Reset All Keys_ của Dell, hay _Reset BIOS Defaults_):

   | Firmware / Hãng | Nơi vào Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (giữ _Enforce Secure Boot_ được bật). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Để _Custom Mode_ được bật và tránh _Reset All Keys_. Trên các desktop Dell XPS với GPU rời (như XPS 8950/8960), hãy chuyển màn hình sang đầu ra màn hình tích hợp nếu POST bị trống sau khi xóa khóa. |
   | **ThinkPad / Lenovo** | Dùng tùy chọn dành riêng cho mẫu máy dưới _Security > Secure Boot_ để xóa **tất cả** các khóa Secure Boot. Chỉ xóa `PK` có thể khiến `KEK` và `db` không thể thay đổi. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktops)** | _Security_ hoặc _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (hoặc _Delete all Secure Boot variables_). |

5. Khởi động lại vào Omarchy và bật Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Khởi động lại. Nhiều bo mạch tự động bật Secure Boot sau khi ghi danh; nếu bo mạch của bạn để nó tắt, hãy mở cài đặt UEFI và đặt **Secure Boot** thành **Enabled**. Sau khi khởi động lại vào Omarchy, hãy xác minh cả 14 kiểm tra đều đạt:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Nếu bạn khởi động kép Windows, hãy khởi động Windows qua menu khởi động của firmware để xác nhận nó khởi động sạch sẽ. Nếu BitLocker đã bị tạm dừng ở bước 3, hãy xác minh `Confirm-SecureBootUEFI` trả về `True` trong PowerShell với quyền nâng cao và tiếp tục BitLocker để nó niêm phong lại theo cơ sở dữ liệu Secure Boot đã cập nhật:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Không bao giờ chạy `sbctl sign` trên kernel của Omarchy hoặc `systemd-boot` — cả hai đều đến đã được Omarchy ký sẵn, và `omarchy-boot-secure` từ chối các bản sao được ký lại cục bộ.

### Tắt Secure Boot

1. Nếu bạn khởi động kép Windows với BitLocker, hãy tạm dừng BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) trước khi thay đổi cài đặt UEFI Secure Boot hoặc khôi phục các khóa nhà máy.
2. Khởi động lại vào cài đặt firmware UEFI và đặt **Secure Boot** thành **Disabled**.
3. Khởi động lại vào Omarchy và chạy:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` từ chối trong khi firmware vẫn báo Secure Boot đang bật, để bạn không thể vô tình khiến máy của mình không thể khởi động. Sau khi đã tắt, bạn có thể tùy chọn khôi phục các khóa nhà máy trong BIOS, rồi khởi động Windows để tiếp tục BitLocker.

### Khắc phục sự cố

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Gỡ gói `*-dkms` đã liệt kê và thư mục còn sót lại dưới `/var/lib/dkms`, hoặc chuyển sang một gói đã ký được xây dựng sẵn như `linux-omarchy-nvidia-open` hoặc `linux-omarchy-nvidia-580xx`, rồi chạy lại `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` hoặc `db-...`:** Chỉ `PK` đã bị xóa. Hãy dùng tùy chọn firmware xóa **tất cả** các khóa Secure Boot, khởi động lại, và thử lại `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` hoặc `Signed systemd-boot loader has an extra signature`:** Bỏ theo dõi đường dẫn đã báo bằng `sudo sbctl remove-file <path>`, cài lại `linux-omarchy` hoặc `systemd-boot-omarchy-signed`, chạy `sudo omarchy-boot-rebuild`, và thử lại.
- **`Omarchy Secure Boot is enabled` trong khi khôi phục nhà máy hoặc khôi phục ảnh chụp cũ:** Tắt Secure Boot trong firmware và chạy `sudo omarchy-boot-secure disable` trước.

## Khóa ký

Khóa công khai cho mọi chữ ký ISO và gói của kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kiểm chứng tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai liền mạch bất kỳ bản cập nhật tiềm năng nào.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` hoặc `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
