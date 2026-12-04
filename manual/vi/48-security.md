# Bảo mật

Omarchy cực kỳ nghiêm túc với vấn đề bảo mật. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Real Work_ trong _Real World_. Một hệ điều hành mà khi làm mất laptop, bạn sẽ không phải đối mặt với một tình huống khẩn cấp về bảo mật. Vì vậy, đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ đĩa luôn bật*: Đây là bước quan trọng nhất để bảo vệ dữ liệu của bạn về mặt vật lý. Nếu máy tính của bạn bị mất hoặc bị đánh cắp, dữ liệu sẽ được mã hóa hoàn toàn bằng LUKS (Linux Unified Key Setup) tiêu chuẩn.
2. *Tường lửa được bật mặc định*: Mọi lưu lượng đến đều bị chặn theo mặc định, với một vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS tới trình phân giải riêng của máy tính tại địa chỉ Docker bridge (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng mà Docker cấp cho các container của nó; và multicast DNS (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau, đồng thời cũng thông báo tên máy tính của bạn ở đó. Ngoài những trường hợp đó, tường lửa vẫn giữ các cho phép tiêu chuẩn của UFW cho ping, nhận địa chỉ từ router của bạn (DHCP) và khám phá UPnP. Ngay cả ssh cũng tắt cho đến khi bạn bật nó qua _Setup > Security > SSHD_, nơi sẽ cấp quyền cho SSH key của bạn, tắt đăng nhập bằng mật khẩu, và chỉ khi đó mới mở cổng 22 (được giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị lộ ra ngoài thế giới.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối rolling. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng sẽ nhanh chóng có sẵn để cài đặt bằng `omarchy-update`. Nhờ đó, bạn luôn chạy các phiên bản mới nhất, an toàn nhất của mọi thứ.
4. *Omarchy tự duy trì các gói và mirror của riêng mình*: Omarchy theo mặc định chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của riêng mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Cơ sở hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, Arch mirror — được bảo vệ sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại khả năng sẵn sàng tuyệt vời.

## Đổi mật khẩu của bạn

Trên một bản cài đặt có mã hóa, bạn có hai mật khẩu: mật khẩu để mở khóa ổ đĩa khi khởi động, và mật khẩu bạn dùng để đăng nhập và `sudo`. Setup thiết lập chúng giống nhau. _Update > Password_ trong menu Omarchy sẽ đổi cả hai cùng lúc, để chúng vẫn giống nhau: nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa rồi đặt mật khẩu đăng nhập của bạn cho khớp. Nếu không có mã hóa ổ đĩa, nó chỉ đổi mật khẩu đăng nhập của bạn. Nếu việc thay đổi bị gián đoạn, hãy chạy lại _Update > Password_: nó sẽ yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất việc thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong terminal.

## Bàn giao một máy bạn đã sử dụng

Nếu bạn đang giao máy của mình cho người khác, bạn không cần phải cài lại. Hãy chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được yêu cầu, rồi khởi động lại. Thao tác đó sẽ xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ tất cả các gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, đồng thời xóa sạch danh tính của máy — các kết nối mạng, host keys, và tất cả. Những gì khởi động trở lại sẽ là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ sở hữu mới nhập tên và mật khẩu của riêng họ, mật khẩu này cũng sẽ mở khóa ổ đĩa nếu nó được mã hóa.

Nó hoạt động bằng cách khôi phục snapshot nền tảng mà trình cài đặt đã tạo, vì vậy nó chỉ có sẵn trên các máy được cài đặt từ Omarchy ISO. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn đã cho phép, việc reset là xóa dữ liệu chứ không phải xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay vào đó.

## sudo không mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi mật khẩu, thường là khi một AI agent đang làm một khối lượng lớn công việc hệ thống cho bạn trong thời gian dài. _Setup > Security > Passwordless Sudo_ sẽ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 minutes**, **1 Hour**, **1 Day**, hoặc **Permanently**. Một biểu tượng cảnh báo màu đỏ sẽ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập theo thời gian sẽ tự động hết hạn, bao gồm ngay sau khi tiếp tục từ trạng thái suspend đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn vẫn tồn tại qua các lần khởi động lại và vẫn được bật cho đến khi bạn vô hiệu hóa nó.

Việc cập nhật hoặc gỡ bỏ gói cài đặt của Omarchy sẽ kết thúc mọi cấp phép tạm thời trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi ủy quyền hoặc dọn dẹp, hãy giải quyết nó trước khi cố gắng bật một cấp phép khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy tỉnh táo về điều này: khi nó đang bật, bất cứ thứ gì chạy dưới quyền người dùng của bạn đều có thể làm bất cứ điều gì dưới quyền root mà không cần hỏi. Đó là toàn bộ mục đích, và cũng là toàn bộ rủi ro.

## Đăng nhập không mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ sẽ đặt một khóa mở khóa đĩa vào boot image, để máy khởi động thẳng tới màn hình desktop của bạn, cho **Next boot**, cho **Next 3 boots**, hoặc **Always**. Việc đánh thức khỏi trạng thái sleep cũng sẽ ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, thao tác này sẽ loại bỏ khóa khỏi đĩa.

Khi nó đang bật, mã hóa không còn bảo vệ máy khỏi người lấy được nó: khóa đi kèm với máy. Chỉ bật nó trong thời gian bạn cần.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra xem bootloader và kernel đã được ký hay chưa trước khi khởi động chúng. Một số trò chơi cần nó, như [Fortnite](26-gaming.md#fortnite). Nó hoạt động trên hầu hết PC Intel và AMD. Các máy Mac, Steam Deck và HP ZBook Ultra G3a 16 bị loại trừ. ZBook cần một giải pháp tạm thời cho sleep xung đột với Secure Boot.

### Trước khi bắt đầu

- Nếu bạn cũng dùng Windows với BitLocker, hãy [tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- Chạy `omarchy update` và khởi động lại nếu nó yêu cầu.
- Trong cài đặt UEFI của bạn, bật **TPM 2.0** (thường được gọi là Intel PTT hoặc AMD fTPM) và **IOMMU** (Intel VT-d hoặc AMD-Vi).
- Chạy `omarchy-boot-backend`. Nếu nó thông báo `limine`, hãy chuyển sang systemd-boot trước bằng _Update > Secure Bootloader_ trong menu Omarchy (`Super + Space`), và khởi động lại hai lần khi được yêu cầu. Việc chuyển đổi sẽ xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi menu khởi động (bạn vẫn có thể khởi động nó từ menu khởi động riêng của máy tính). Nếu mục menu đó không có ở đó, Secure Boot không khả dụng trên bản cài đặt này.
- Cài đặt UEFI của bạn phải cho phép bạn xóa các khóa Secure Boot. Một số laptop, như nhiều Razer Blades, không cho phép, và chưa thể dùng Secure Boot.
- Hibernation không hoạt động khi Secure Boot đang bật, và một số snapshot cũ hơn không thể khôi phục được.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo cáo một sự cố, hãy khắc phục (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua tới bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng lại ở đây và kiểm tra với người quản lý các khóa đó. Việc xóa chúng có thể ngăn một hệ điều hành khác khởi động. Nếu không, hãy khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup`, xóa tất cả các khóa Secure Boot như được hiển thị trong bảng bên dưới, sau đó lưu và thoát.

3. Quay lại Omarchy, bật Secure Boot và khởi động lại:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Hầu hết máy tính sẽ tự bật Secure Boot sau bước này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

5. Kiểm tra xem nó có hoạt động không. Mọi dòng đều phải ghi `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **all** khóa. Không chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu máy, vì vậy hãy kiểm tra hướng dẫn sử dụng máy tính của bạn nếu bạn không tìm thấy.

| Hãng | Tìm ở đâu |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Giữ nguyên Custom Mode. Nếu sau đó màn hình vẫn đen khi khởi động trên một máy desktop có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa hết tất cả. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Giữ **Enforce Secure Boot** bật. |

### Windows and BitLocker

Nếu bạn cũng dùng Windows với BitLocker, hãy lưu recovery key gồm 48 chữ số của bạn ở nơi nào đó khác với máy tính này. Trước khi thay đổi bất kỳ cài đặt UEFI nào, hãy mở terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn đã sẵn sàng bật lại BitLocker, hãy khởi động Windows từ menu khởi động riêng của máy tính và chạy lệnh này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn dùng Windows với BitLocker, hãy [tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Quay lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Khắc phục sự cố

| Sự cố | Cách khắc phục |
|---|---|
| Kiểm tra đề cập đến các modules DKMS | Secure Boot không thể tải các driver mà máy tính của bạn tự xây dựng. Hãy gỡ bỏ gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox controllers, hãy chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| TPM 2.0 bị thiếu | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy-boot-rebuild` và khởi động lại. |
| Lỗi khóa `immutable` trong quá trình đăng ký | Firmware của bạn có thể chỉ xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **all** khóa Secure Boot. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Lỗi `extra signature` | Một công cụ khác, như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, hãy cài lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, hãy chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy-boot-rebuild`. Không dùng `sbctl sign` trên các tệp của Omarchy. |
| Factory reset hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |

## Khóa ký

Public key cho tất cả các chữ ký ISO và gói của kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai mọi bản cập nhật tiềm năng một cách liền mạch.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` hoặc `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
