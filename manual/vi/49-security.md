# Bảo mật

Omarchy coi trọng bảo mật cực kỳ nghiêm túc. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Real Work_ trong _Real World_, nơi việc làm mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay khi cài xong, bạn không cần thiết lập gì cả:

- **ISO Omarchy hiện tại mã hóa hệ thống và tệp của bạn.** Nó sử dụng LUKS, mã hóa đĩa chuẩn của Linux. Mật khẩu đĩa của bạn bảo vệ các tệp nếu máy tính của bạn bị mất hoặc bị đánh cắp. Các bản cài đặt cũ hơn có thể đã được thiết lập mà không có mã hóa.
- **Tường lửa đang bật.** Mọi lưu lượng đến đều bị chặn ngoại trừ một ít mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản sửa lỗi bảo mật đến nhanh chóng.** Arch, bản phân phối mà Omarchy được xây dựng trên đó, là một bản phân phối rolling, vì vậy một bản sửa lỗi cho bất kỳ lỗ hổng nào cũng có sẵn ngay khi nó được đóng gói. Chạy `omarchy update` và bạn sẽ có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, khi nào máy yêu cầu chúng, cách bàn giao một máy cho người khác, và Secure Boot. Về đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Thay đổi mật khẩu của bạn

Một bản cài đặt đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa khi khởi động, mật khẩu còn lại dùng để đăng nhập và `sudo`. Quá trình thiết lập làm cho chúng giống nhau, và _Update > Password_ trong Omarchy menu (`Super + Space`) thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa, và sau đó đặt mật khẩu đăng nhập của bạn khớp với nó.

- Trên một máy không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn.
- Nếu một thay đổi bị gián đoạn, hãy chạy lại _Update > Password_. Nó yêu cầu mật khẩu mở khóa ổ đĩa hiện tại, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy drive password` trong terminal.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một đoạn dài công việc hệ thống thay cho bạn. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 Giờ**, **1 Ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh trên cùng trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy security passwordless sudo 30`, hoặc dùng `omarchy security passwordless sudo permanent`.

Quyền truy cập có thời hạn sẽ tự động hết hạn, kể cả ngay sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn vẫn còn sau khi khởi động lại và vẫn được bật cho đến khi bạn vô hiệu hóa nó.

Một bản cập nhật Omarchy có thể kết thúc quyền truy cập có thời hạn sớm. Và nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết nó trước khi thử lại: một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đã tắt.

Hãy tỉnh táo về điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới quyền người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không bị hỏi. Đó chính là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy ở xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa đĩa vào ảnh khởi động, vì vậy máy khởi động thẳng vào desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc đánh thức khỏi trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, việc này sẽ xóa khóa khỏi đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy chống lại người lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần. (Về các bản cài đặt không cần người trông coi cho những máy như vậy, xem [cài đặt không cần giám sát](06-unattended-installs.md).)

## SSH agent

Nếu khóa SSH của bạn có passphrase, bạn sẽ bị hỏi nó mỗi khi bạn `ssh` hoặc `git push`. Một SSH agent giữ khóa đã mở khóa thay cho bạn, vì vậy bạn chỉ nhập passphrase một lần. Omarchy không chạy một cái ngay khi cài xong, nhưng chỉ cần một bước để bật:

1. Chọn _Setup > Security > SSH Agent_ trong Omarchy menu.
2. Đăng xuất và đăng nhập lại, để mọi ứng dụng đều biết về nó.

Lần đầu tiên bạn dùng một khóa có passphrase, một hộp thoại sẽ hỏi nó, với tùy chọn ghi nhớ nó trong keyring của bạn để bạn không bị hỏi lại.

Để tắt nó, chọn _Remove > Services > SSH Agent_, và đăng xuất rồi đăng nhập lại.

Nếu bạn dùng 1Password cho các khóa SSH của mình, bạn không cần cái này. 1Password có agent riêng của nó.

## Tường lửa

Tường lửa được bật theo mặc định và chặn mọi lưu lượng đến, với một vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Port 53317 | Chia sẻ tệp [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và khám phá UPnP | Các cho phép tiêu chuẩn của UFW, bao gồm việc nhận một địa chỉ từ router của bạn |
| Các truy vấn DNS từ các container Docker | Chỉ được chấp nhận tại địa chỉ bridge của Docker (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho các container của nó |

Còn hai thứ nữa bị khóa mà bạn có thể mong đợi là sẽ mở:

- **SSH đang tắt** cho đến khi bạn bật nó qua _Setup > Security > SSHD_, việc này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ khi đó mới mở port 22 (giới hạn tốc độ để chống brute force).
- **Docker không thể vô tình mở port ra thế giới bên ngoài.** Omarchy sử dụng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ các container của bạn không bị lộ ra ngoài.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của chính nó. Bạn có thể cài đặt phần mềm từ AUR, nhưng bản cài đặt cơ bản không làm vậy. Chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.

Cơ sở hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror Arch) được lưu trữ trên CDN của Cloudflare, đằng sau lớp bảo vệ DDoS của nó, giúp nó luôn khả dụng. Mọi thứ đều được ký, xem [khóa ký](#signing-keys).

## Bàn giao một máy bạn đã sử dụng

Nếu bạn đang bàn giao máy của mình cho người khác, bạn không phải cài đặt lại nó. Chạy _Remove > Factory Reset_ trong Omarchy menu, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại.

Việc đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: các kết nối mạng, khóa host, và tất cả. Thứ hiện lên trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng cho chủ mới của nó nhập tên riêng của họ và một mật khẩu, mật khẩu này cũng mở khóa ổ đĩa nếu nó được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [snapshot](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO Omarchy.
- Khôi phục cài đặt gốc không phải là xóa an toàn. Trên một ổ đĩa chưa mã hóa nó xóa các tệp của bạn, và trên một ổ đĩa đã mã hóa nó thay đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy sử dụng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài đặt lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, [tắt nó](#turn-off-secure-boot) trước khi khôi phục. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, vì vậy chủ tiếp theo của nó sẽ thiết lập Secure Boot từ đầu.

## Khóa ký

Mọi ISO và gói Omarchy đều được ký, vì vậy bạn có thể kiểm tra rằng thứ bạn đã tải xuống là thứ Omarchy đã phát hành. Khóa công khai cho mọi chữ ký ISO và các gói kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kiểm chứng tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách bất kỳ thay đổi khóa nào trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của phiên bản Trung Quốc bắt đầu bằng `omarchy-cn` thay vào đó, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel được ký trước khi nó khởi động chúng, vì vậy không thứ gì bị can thiệp có thể tải khi khởi động. Bạn không cần nó cho việc sử dụng hằng ngày, nhưng một số trò chơi cần, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết các PC Intel và AMD, và trên các máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như các laptop Snapdragon được hỗ trợ). Nó không khả dụng trên Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, hoặc các máy ARM không có TPM 2.0 hoặc quản lý khóa UEFI Secure Boot. ZBook cần một cách xử lý cho chế độ ngủ xung đột với Secure Boot.

Cách dễ nhất để thiết lập nó là _Setup > Security > Secure Boot_ trong Omarchy menu (`Super + Space`), nó hướng dẫn bạn qua mọi thứ bên dưới và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không có ở đó, Secure Boot không khả dụng trên bản cài đặt này. Các bước bên dưới là cùng một việc được làm bằng tay.

Một số bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết lập firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào đó.

### Trước khi bạn bắt đầu

Hãy biết bạn từ bỏ những gì:

- Chế độ ngủ đông không hoạt động trong khi Secure Boot đang bật.
- Một số snapshot cũ hơn không thể được khôi phục.

Sau đó kiểm tra từng điều sau:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật chưa?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đã bật chưa?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường được gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, thứ ngăn cách những gì các thiết bị có thể tiếp cận trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép bạn. Một số laptop, như nhiều Razer Blade, không cho phép, và chưa thể dùng Secure Boot.
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải dùng menu thay vì các bước bên dưới, vì trước tiên nó chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Việc đó mất hai lần khởi động lại và không thể hoàn tác. Việc chuyển đổi xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi menu khởi động, vì vậy hãy đảm bảo menu khởi động riêng của máy tính của bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy khắc phục nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua đến bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với bất cứ ai quản lý những khóa đó. Việc xóa chúng có thể ngăn một hệ điều hành khác khởi động. Nếu không, hãy khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup`, xóa mọi khóa Secure Boot như được hiển thị trong bảng bên dưới, sau đó lưu và thoát.

3. Quay lại Omarchy, đăng ký các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới đăng ký một lần (kể cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiển thị **Platform Key: Not Enrolled**, hãy thoát mà không lưu, đăng ký lại một lần nữa, sau đó bật **Secure Boot** trong UEFI. Trên các mẫu khác, khởi động lại bình thường.

4. Hầu hết các máy tính tự bật Secure Boot sau việc này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng đều nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** các khóa. Đừng chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu, vì vậy hãy kiểm tra sách hướng dẫn của máy tính của bạn nếu bạn không tìm thấy nó.

| Thương hiệu | Nơi tìm |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Để Custom Mode bật. Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa hết tất cả chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Để **Enforce Secure Boot** bật. |

### Windows và BitLocker

BitLocker là mã hóa đĩa của Windows, và nó có thể yêu cầu khóa khôi phục của nó khi thiết lập khởi động thay đổi. Vì vậy nếu bạn cũng dùng Windows với BitLocker, hãy tạm dừng nó trong khi bạn thiết lập Secure Boot. (Tạm dừng là đủ ở đây. Cài đặt Omarchy bên cạnh Windows thì khác: đối với việc đó, BitLocker phải được [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Đầu tiên, lưu khóa khôi phục 48 chữ số của bạn ở nơi nào đó không phải máy tính này. Sau đó, trước khi thay đổi bất kỳ cài đặt UEFI nào, hãy mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, hãy khởi động Windows từ menu khởi động riêng của máy tính của bạn và chạy lệnh này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn dùng Windows với BitLocker, [tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Quay lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách khắc phục |
|---|---|
| Bản kiểm tra nhắc đến các mô-đun DKMS | Các mô-đun DKMS là các driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải những thứ đó. Xóa gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| Thiếu TPM 2.0 | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Lỗi khóa `immutable` trong khi đăng ký | Firmware của bạn có thể chỉ đã xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **tất cả** các khóa Secure Boot. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, hãy cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, hãy chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy boot rebuild`. Đừng dùng `sbctl sign` trên các tệp của Omarchy. |
| Khôi phục cài đặt gốc hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |
