# Bảo mật

Omarchy coi trọng bảo mật cực kỳ nghiêm túc. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Việc Thật_ trong _Thế Giới Thật_. Nơi việc mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Vì vậy đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ ổ đĩa luôn được bật*: Đây là bước quan trọng nhất để bảo mật việc bảo vệ vật lý đối với dữ liệu của bạn. Nếu máy tính của bạn bị mất hoặc bị đánh cắp, dữ liệu được mã hóa hoàn toàn bằng LUKS (Linux Unified Key Setup) tiêu chuẩn.
2. *Tường lửa được bật theo mặc định*: Tất cả lưu lượng đến đều bị chặn theo mặc định, với một vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS đến trình phân giải riêng của máy tính tại địa chỉ Docker bridge (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng mà Docker cấp cho các container của nó; và multicast DNS (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau và cũng thông báo tên máy tính của bạn ở đó. Ngoài những ngoại lệ đó, tường lửa giữ các cho phép tiêu chuẩn của UFW cho ping, lấy địa chỉ từ router của bạn (DHCP), và khám phá UPnP. Ngay cả ssh cũng tắt cho đến khi bạn bật nó qua _Setup > Security > SSHD_, nơi ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (được giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị lộ ra thế giới bên ngoài.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối rolling. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng nhanh chóng có sẵn để cài đặt bằng `omarchy-update`. Bằng cách đó, bạn luôn chạy các phiên bản mới nhất, an toàn nhất của mọi thứ.
4. *Omarchy duy trì các gói và mirror riêng của mình*: Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository riêng của mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, Arch mirror — được bảo vệ phía sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại khả năng sẵn sàng tuyệt vời.

## Thay đổi mật khẩu của bạn

Bạn có hai mật khẩu trên một bản cài đặt đã mã hóa: mật khẩu mở khóa ổ đĩa khi khởi động, và mật khẩu bạn dùng để đăng nhập và `sudo`. Quá trình thiết lập đặt chúng giống nhau. _Update > Password_ trong menu Omarchy thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau: nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa rồi đặt mật khẩu đăng nhập của bạn cho khớp. Nếu không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn. Nếu việc thay đổi bị gián đoạn, hãy chạy lại _Update > Password_: nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất việc thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong một terminal.

## Chuyển giao một máy bạn đã dùng

Nếu bạn đang giao máy của mình cho người khác, bạn không cần phải cài đặt lại. Hãy chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa nếu được hỏi, và khởi động lại. Thao tác đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ tất cả các gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy — các kết nối mạng, host keys, và tất cả. Thứ quay trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ sở hữu mới nhập tên và mật khẩu của riêng họ, mật khẩu này cũng mở khóa ổ đĩa nếu nó đã được mã hóa.

Nó hoạt động bằng cách khôi phục snapshot nền tảng mà trình cài đặt tạo ra, vì vậy nó chỉ có sẵn trên các máy được cài đặt từ Omarchy ISO. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn đã cho phép, việc reset là xóa bỏ chứ không phải xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay vào đó.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang thay bạn làm một đoạn dài công việc hệ thống. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 Giờ**, **1 Ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng mình (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập có thời hạn tự động hết hạn, bao gồm ngay sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn vẫn tồn tại qua các lần khởi động lại và vẫn được bật cho đến khi bạn tắt nó.

Việc cập nhật hoặc gỡ bỏ gói settings của Omarchy sẽ kết thúc mọi lượt cấp quyền tạm thời trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết lỗi đó trước khi cố gắng bật một lượt cấp quyền khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy nhìn thẳng vào điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới tài khoản người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không cần được hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu ổ đĩa: một máy ở xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa ổ đĩa vào boot image, vì vậy máy khởi động thẳng vào desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc thức dậy từ trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Hãy chạy lại nó để tắt, thao tác này sẽ loại bỏ khóa khỏi ổ đĩa.

Trong khi nó đang bật, việc mã hóa không còn bảo vệ máy khỏi người lấy mất nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader và kernel đã được ký trước khi khởi động chúng. Một số trò chơi cần nó, như [Fortnite](26-gaming.md#fortnite). Nó hoạt động trên hầu hết các PC Intel và AMD. Macs, Steam Deck, và HP ZBook Ultra G3a 16 bị loại trừ. ZBook cần một giải pháp tạm thời cho chế độ ngủ xung đột với Secure Boot.

### Trước khi bạn bắt đầu

- Nếu bạn cũng dùng Windows với BitLocker, hãy [tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn làm vậy.
- Trong cài đặt UEFI của bạn, bật **TPM 2.0** (thường được gọi là Intel PTT hoặc AMD fTPM) và **IOMMU** (Intel VT-d hoặc AMD-Vi).
- Cài đặt UEFI của bạn phải cho phép bạn xóa các khóa Secure Boot. Một số laptop, như nhiều Razer Blades, không cho phép, và chưa thể dùng Secure Boot.
- Chạy `omarchy-boot-backend`. Nếu nó nói `limine`, hãy dùng _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`) thay vì các bước dưới đây. Nó trước tiên chuyển máy tính của bạn sang systemd-boot, boot loader mà Secure Boot cần, việc này mất hai lần khởi động lại và không thể hoàn tác, sau đó hướng dẫn bạn bật Secure Boot. Việc chuyển đổi này xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi boot menu, vì vậy hãy chắc chắn rằng boot menu riêng của máy tính bạn có thể khởi động Windows trước khi bạn bắt đầu. Nếu mục menu đó không có ở đó, Secure Boot không có sẵn trên bản cài đặt này.
- Chế độ ngủ đông không hoạt động trong khi Secure Boot đang bật, và một số snapshot cũ hơn không thể được khôi phục.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy khắc phục nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua sang bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với bất cứ ai quản lý các khóa đó. Việc xóa chúng có thể ngăn một hệ điều hành khác khởi động. Nếu không, hãy khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup`, xóa tất cả các khóa Secure Boot như được hiển thị trong bảng dưới đây, sau đó lưu và thoát.

3. Quay lại Omarchy, bật Secure Boot và khởi động lại:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Hầu hết các máy tính tự chuyển Secure Boot sang bật sau bước này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

5. Kiểm tra rằng nó đang hoạt động. Mỗi dòng đều nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** các khóa. Đừng chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu máy, vì vậy hãy kiểm tra sách hướng dẫn của máy tính nếu bạn không tìm thấy nó.

| Thương hiệu | Nơi tìm |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Giữ Custom Mode bật. Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa hết tất cả chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Hãy trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Giữ **Enforce Secure Boot** bật. |

### Windows và BitLocker

Nếu bạn cũng dùng Windows với BitLocker, hãy lưu khóa khôi phục 48 chữ số của bạn ở nơi khác ngoài máy tính này. Trước khi thay đổi bất kỳ cài đặt UEFI nào, hãy mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, hãy khởi động Windows từ boot menu riêng của máy tính và chạy lệnh này trong một terminal administrator.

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

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách khắc phục |
|---|---|
| Kiểm tra đề cập đến các mô-đun DKMS | Secure Boot không thể tải các driver mà máy tính của bạn tự xây dựng. Hãy loại bỏ gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, hãy chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| TPM 2.0 bị thiếu | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có một cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không có sẵn | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy-boot-rebuild` và khởi động lại. |
| Một lỗi khóa `immutable` trong quá trình đăng ký | Firmware của bạn có thể chỉ đã xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **tất cả** các khóa Secure Boot. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Một lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Hãy chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, hãy cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, hãy chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy-boot-rebuild`. Đừng dùng `sbctl sign` trên các tệp của Omarchy. |
| Factory reset hoặc khôi phục snapshot từ chối chạy | Hãy [tắt Secure Boot](#turn-off-secure-boot) trước. |

## Khóa ký

Khóa công khai cho tất cả các chữ ký ISO và gói Omarchy repo là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kiểm tra tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai bất kỳ bản cập nhật tiềm năng nào một cách liền mạch.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` hoặc `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
