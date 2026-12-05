# Bảo mật

Omarchy cực kỳ nghiêm túc về bảo mật. Đây là một hệ điều hành được tạo ra để bạn có thể dùng để làm _Real Work_ trong _Real World_. Nơi việc đánh mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Vì vậy đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ ổ đĩa luôn được bật*: Đây là bước quan trọng nhất để bảo vệ dữ liệu của bạn về mặt vật lý. Nếu máy tính của bạn bị mất hoặc bị đánh cắp, dữ liệu sẽ được mã hóa hoàn toàn bằng LUKS (Linux Unified Key Setup) tiêu chuẩn.
2. *Tường lửa được bật mặc định*: Mọi lưu lượng đến đều bị chặn theo mặc định, với một vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS tới trình phân giải của chính máy tính tại địa chỉ Docker bridge (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng tư mà Docker cấp cho các container của nó; và multicast DNS (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau và cũng thông báo tên máy tính của bạn ở đó. Ngoài những ngoại lệ đó, tường lửa vẫn giữ các cho phép tiêu chuẩn của UFW cho ping, việc lấy địa chỉ từ router của bạn (DHCP), và khám phá UPnP. Ngay cả ssh cũng tắt cho đến khi bạn bật nó qua _Setup > Security > SSHD_, nơi cấp quyền cho SSH key của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (được giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị lộ ra ngoài thế giới.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối rolling. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng nhanh chóng có sẵn để cài đặt bằng `omarchy-update`. Nhờ vậy bạn luôn chạy các phiên bản mới nhất, an toàn nhất của mọi thứ.
4. *Omarchy duy trì các gói và mirror của riêng mình*: Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của riêng mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Cơ sở hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, Arch mirror — được bảo vệ sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại khả năng sẵn sàng tuyệt vời.

## Thay đổi mật khẩu của bạn

Bạn có hai mật khẩu trên một bản cài đặt đã mã hóa: mật khẩu mở khóa ổ đĩa khi khởi động, và mật khẩu bạn dùng để đăng nhập và `sudo`. Setup thiết lập chúng giống nhau. _Update > Password_ trong menu Omarchy thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau: nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa rồi đặt mật khẩu đăng nhập của bạn khớp với nó. Không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn. Nếu một thay đổi bị gián đoạn, hãy chạy lại _Update > Password_: nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong một terminal.

## Chuyển giao một chiếc máy bạn đã dùng

Nếu bạn đang trao máy của mình cho người khác, bạn không cần phải cài đặt lại. Hãy chạy _Remove > Factory Reset_ trong menu Omarchy, gõ `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại. Thao tác đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy — các kết nối mạng, host keys, và tất cả. Thứ hiện lên lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ sở hữu mới nhập tên của họ và một mật khẩu, mật khẩu này cũng mở khóa ổ đĩa nếu nó được mã hóa.

Nó hoạt động bằng cách khôi phục snapshot baseline mà trình cài đặt tạo ra, vì vậy nó chỉ có sẵn trên các máy được cài đặt từ Omarchy ISO. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn từng cho phép, việc reset là xóa bỏ chứ không phải là xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay thế. Nếu bạn đã bật Secure Boot, hãy [tắt nó đi](#turn-off-secure-boot) trước khi reset. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại boot loader gốc của nó, vì vậy chủ sở hữu tiếp theo sẽ thiết lập Secure Boot từ đầu.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một chặng dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 giờ**, **1 ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập có thời hạn tự động hết hạn, bao gồm ngay lập tức sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn tồn tại qua các lần khởi động lại và vẫn được bật cho đến khi bạn tắt nó.

Việc cập nhật hoặc gỡ bỏ gói cài đặt của Omarchy sẽ kết thúc mọi cấp phép tạm thời trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết nó trước khi cố bật một cấp phép khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy tỉnh táo về điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới tài khoản người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không cần được hỏi. Đó chính là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để gõ mật khẩu ổ đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã trao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa ổ đĩa vào boot image, vì vậy máy khởi động thẳng tới màn hình desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc thức dậy từ trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, thao tác này sẽ gỡ khóa khỏi ổ đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy chống lại người lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng boot loader và kernel đã được ký trước khi khởi động chúng. Một số trò chơi cần nó, như [Fortnite](26-gaming.md#fortnite). Nó hoạt động trên hầu hết các máy tính Intel và AMD. Nó không có sẵn trên các máy ARM (các laptop RTX Spark, DGX Spark, các laptop Snapdragon, Raspberry Pi), các máy Mac, Steam Deck, hoặc HP ZBook Ultra G3a 16. ZBook cần một giải pháp tạm thời cho chế độ ngủ xung đột với Secure Boot.

### Trước khi bắt đầu

- Nếu bạn cũng dùng Windows với BitLocker, hãy [tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn làm vậy.
- Trong cài đặt UEFI của bạn, bật **TPM 2.0** (thường được gọi là Intel PTT hoặc AMD fTPM) và **IOMMU** (Intel VT-d hoặc AMD-Vi).
- Cài đặt UEFI của bạn phải cho phép bạn xóa các khóa Secure Boot. Một số laptop, như nhiều Razer Blades, không cho phép, và chưa thể dùng Secure Boot.
- Cách dễ nhất là _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`), nó hướng dẫn bạn qua mọi thứ bên dưới và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không có ở đó, Secure Boot không có sẵn trên bản cài đặt này.
- Chạy `omarchy-boot-backend` trước. Nếu nó nói `limine`, bạn phải dùng menu, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, boot loader mà Secure Boot cần. Việc đó mất hai lần khởi động lại và không thể hoàn tác. Việc di chuyển xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi boot menu, vì vậy hãy đảm bảo boot menu của chính máy tính của bạn có thể khởi động Windows trước khi bạn bắt đầu.
- Chế độ ngủ đông không hoạt động trong khi Secure Boot đang bật, và một số snapshot cũ hơn không thể được khôi phục.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo cáo một vấn đề, hãy sửa nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại việc kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua tới bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với bất cứ ai quản lý những khóa đó. Việc xóa chúng có thể khiến một hệ điều hành khác không thể khởi động. Nếu không, hãy khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup`, xóa mọi khóa Secure Boot như được hiển thị trong bảng bên dưới, rồi lưu và thoát.

3. Quay lại Omarchy, bật Secure Boot và khởi động lại:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Hầu hết các máy tính tự bật Secure Boot sau bước này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng đều nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** các khóa. Đừng chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu máy, vì vậy hãy kiểm tra hướng dẫn sử dụng máy tính của bạn nếu bạn không tìm thấy nó.

| Thương hiệu | Tìm ở đâu |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, rồi **Delete All Keys**. Để nguyên Custom Mode ở trạng thái bật. Nếu sau đó màn hình vẫn đen khi khởi động trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay thế. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu máy, **Reset to Setup Mode** không xóa hết tất cả. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, rồi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, rồi xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Để nguyên **Enforce Secure Boot** ở trạng thái bật. |

### Windows và BitLocker

Nếu bạn cũng dùng Windows với BitLocker, hãy lưu khóa khôi phục 48 chữ số của bạn ở nơi nào đó không phải máy tính này. Trước khi thay đổi bất kỳ cài đặt UEFI nào, hãy mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, hãy khởi động Windows từ boot menu của chính máy tính của bạn và chạy lệnh này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn dùng Windows với BitLocker, hãy [tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Quay lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách khắc phục |
|---|---|
| Bài kiểm tra nhắc đến các mô-đun DKMS | Secure Boot không thể tải các driver mà máy tính của bạn tự xây dựng. Gỡ gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với các tay cầm Xbox, hãy chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại không cho cập nhật. |
| TPM 2.0 bị thiếu | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy-boot-rebuild` và khởi động lại. |
| Một lỗi khóa `immutable` trong quá trình ghi danh | Firmware của bạn có thể chỉ xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **tất cả** các khóa Secure Boot. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Một lỗi `extra signature` | Một công cụ khác, chẳng hạn `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, hãy cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, hãy chạy `sudo pacman -S systemd-boot-omarchy-signed`. Rồi chạy `sudo omarchy-boot-rebuild`. Đừng dùng `sbctl sign` trên các tệp của Omarchy. |
| Việc reset về trạng thái nhà máy hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |

## Khóa ký

Khóa công khai cho mọi chữ ký ISO và gói của kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai mọi bản cập nhật tiềm năng một cách liền mạch.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của ấn bản Trung Quốc thay vào đó bắt đầu bằng `omarchy-cn`, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
