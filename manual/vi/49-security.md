# Bảo mật

Omarchy cực kỳ coi trọng bảo mật. Đây là một hệ điều hành mà bạn có thể dùng để làm _Real Work_ trong _Real World_, nơi việc mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay từ đầu, mà bạn không cần thiết lập gì:

- **ISO Omarchy hiện tại mã hóa hệ thống và các tệp của bạn.** Nó dùng LUKS, mã hóa ổ đĩa Linux tiêu chuẩn. Mật khẩu ổ đĩa của bạn bảo vệ các tệp của bạn nếu máy tính của bạn bị mất hoặc bị đánh cắp. Các bản cài đặt cũ hơn có thể đã được thiết lập mà không có mã hóa.
- **Tường lửa đang bật.** Mọi lưu lượng đến đều bị chặn ngoại trừ một ít mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản sửa lỗi bảo mật đến nhanh chóng.** Arch, bản phân phối mà Omarchy được xây dựng trên đó, là một bản phân phối rolling, vì vậy một bản sửa cho bất kỳ lỗ hổng nào cũng có sẵn ngay khi nó được đóng gói. Chạy `omarchy update` và bạn sẽ có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, khi nào máy yêu cầu chúng, cách bàn giao một máy, và Secure Boot. Đối với đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Đổi mật khẩu của bạn

Một bản cài đặt đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa khi khởi động, mật khẩu còn lại dùng để đăng nhập và `sudo`. Quá trình thiết lập đặt chúng giống nhau, và _Update > Password_ trong menu Omarchy (`Super + Space`) thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp.

- Trên một máy không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn.
- Nếu một thay đổi bị gián đoạn, hãy chạy lại _Update > Password_. Nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy drive password` trong terminal.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một agent AI đang làm một đoạn dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ bật tính năng đó, và nó vẫn bật, kể cả qua các lần khởi động lại, cho đến khi bạn tắt nó. Một biểu tượng cảnh báo màu đỏ nằm bên cạnh các chỉ báo khác trên thanh trên cùng trong suốt thời gian đó. Nhấp vào nó, hoặc chạy lại lệnh, để tắt sudo không cần mật khẩu. Từ terminal, đó là `omarchy security passwordless sudo`.

Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết nó trước khi thử lại: một lỗi không có nghĩa là sudo không cần mật khẩu đã tắt.

Hãy tỉnh táo về điều này: khi nó đang bật, bất cứ thứ gì chạy dưới người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không cần hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Khóa đĩa

Trên một máy tính có chip bảo mật TPM 2.0, _Setup > Security > Disk Lock_ gắn ổ đĩa đã mã hóa của bạn với máy tính này. Bạn vẫn nhập cùng một mật khẩu đĩa khi khởi động, nhưng nó chỉ hoạt động cùng với chip, vì vậy ai đó lấy ổ đĩa ra, hoặc sao chép nó, không thể mở nó chỉ bằng mật khẩu. Một bản cài đặt mới thường tự bật tính năng này khi máy tính hỗ trợ nó, nhưng để nó tắt trên một ổ đĩa đã mã hóa mà bạn tự chuẩn bị.

Bật nó lên sẽ cho bạn một khóa khôi phục, trừ khi ổ đĩa đã có một khóa. Hãy lưu nó trong trình quản lý mật khẩu của bạn: nó mở ổ đĩa nếu chip bao giờ bị đặt lại hoặc thay thế. Chọn lại Disk Lock để tắt nó, điều bạn nên làm trước khi chuyển ổ đĩa sang một máy tính khác hoặc thay bo mạch chủ. Trong terminal, `omarchy security tpm` làm điều tương tự.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa ổ đĩa vào ảnh khởi động, vì vậy máy khởi động thẳng đến màn hình desktop của bạn. Thức dậy từ chế độ ngủ cũng ngừng yêu cầu mật khẩu của bạn. Nó vẫn bật, với một biểu tượng cảnh báo màu đỏ trên thanh trên cùng, cho đến khi bạn nhấp vào biểu tượng đó hoặc chạy lại nó để tắt nó, việc này sẽ loại bỏ khóa khỏi ổ đĩa.

Khi nó đang bật, mã hóa không còn bảo vệ máy chống lại ai đó lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần nó. (Đối với cài đặt không cần giám sát của các máy như vậy, xem [cài đặt không giám sát](06-unattended-installs.md).)

## Khóa SSH

Mọi máy tính có TPM, chip bảo mật được tích hợp trong hầu hết laptop từ năm 2016, đều có thể có một khóa SSH riêng, gắn với chip đó. Không có bí mật nào bao giờ được sao chép giữa các máy tính của bạn, và mất một laptop có nghĩa là loại bỏ một khóa. Chạy `omarchy security ssh key` để xem khóa công khai của máy tính này. Lần đầu tiên, nó tạo một khóa.

Khóa hoạt động mà không cần passphrase hoặc lời nhắc, và tệp của nó vô dụng trên bất kỳ máy nào khác, vì vậy nó không thể bị sao chép ra và dùng ở nơi khác. Một chương trình chạy dưới người dùng của bạn trên máy tính này vẫn có thể dùng nó trong khi nó chạy. Khóa TPM là ECDSA, không phải Ed25519, điều mà cả GitHub và OpenSSH đều chấp nhận.

Một máy tính không có TPM, chẳng hạn như Mac Apple Silicon, sẽ không nhận được khóa từ Omarchy. Hãy mang khóa của riêng bạn, với một passphrase.

Để dùng khóa giữa các máy tính của bạn, hãy đăng nhập bằng `gh auth login` để hiển thị Publish và Revoke trong menu SSH.

1. Chọn _Setup > Security > SSH > Publish Key to GitHub_ trên mỗi máy tính, hoặc chạy `omarchy security ssh publish`. Nó tạo khóa nếu chưa có, sao chép nó, và mở trang GitHub để thêm nó. Đặt tiêu đề bằng tên của máy tính, để bạn có thể phân biệt chúng. Đó cũng là điều cho phép bạn `git push` qua SSH.
2. Trên một máy tính bạn muốn đăng nhập vào, chọn _Setup > Security > SSH > Allow Logins_ và chọn lấy khóa của bạn từ GitHub.
3. Khi bạn thêm hoặc loại bỏ một máy tính, chọn _Setup > Security > SSH > Sync Keys from GitHub_ (hoặc chạy `omarchy security ssh sync`) trên những máy bạn đăng nhập vào. Nó thêm các khóa đã xuất bản kể từ đó và loại bỏ các khóa bạn đã xóa khỏi GitHub. Các khóa bạn thêm bằng tay sẽ được để yên. Mỗi tài khoản được ghim vào ID tài khoản GitHub của nó, vì vậy nếu ai đó khác bao giờ chiếm tên người dùng của bạn, sync sẽ từ chối thay vì để khóa của họ vào. Sau khi đổi tên tài khoản của chính bạn, hãy đồng bộ tên mới.

Để loại bỏ một máy tính, hoặc cắt đứt một máy bạn đã mất, chọn _Setup > Security > SSH > Revoke Key on GitHub_ (hoặc chạy `omarchy security ssh revoke`). Nó mở trang GitHub chứa khóa của bạn và hiển thị vân tay của máy tính này, để bạn có thể xóa đúng khóa, sau đó đồng bộ như ở bước 3. Nếu bạn xóa khóa cuối cùng trên tài khoản GitHub của mình, sync sẽ từ chối thay vì khóa bạn ở ngoài, vì vậy hãy loại bỏ dòng `github:` của nó khỏi `~/.ssh/authorized_keys` bằng tay.

Nếu mọi khóa trên một tài khoản đã đồng bộ đã có các hạn chế SSH cục bộ, sync ghi lại ID tài khoản GitHub của nó trong một bình luận `# omarchy-ssh-sync` trong `~/.ssh/authorized_keys`. Loại bỏ bình luận đó để ngừng đồng bộ trong khi vẫn giữ các khóa bị hạn chế của bạn.

GitHub loại bỏ các khóa chưa được dùng với nó trong một năm. Một máy tính chỉ bao giờ đăng nhập vào các máy tính khác của bạn sẽ bị rơi ra theo cách đó, và lần đồng bộ tiếp theo sẽ loại bỏ quyền truy cập của nó.

## SSH agent

Trên một máy tính có TPM, Omarchy chạy một SSH agent ngay từ đầu: TPM agent, giữ khóa của máy tính này. Các khóa khác bạn thêm bằng `ssh-add` sẽ tiếp tục đến agent riêng của OpenSSH phía sau nó, vì vậy một agent phục vụ cả hai, và bạn nhập passphrase của một khóa một lần cho mỗi lần đăng nhập.

Nếu bạn đã thiết lập gcr agent cũ trước đây, Omarchy đã để yên nó. Chọn _Setup > Security > SSH > Switch to TPM_ để chuyển sang, sau đó đăng xuất và đăng nhập lại. Nó tạo khóa của máy tính này, và nếu `~/.ssh/config` gửi ssh đến gcr, nó trỏ dòng đó đến TPM agent và giữ tệp cũ dưới dạng `~/.ssh/config.bak`. Chạy `ssh-add path/to/private-key` sau mỗi lần đăng nhập để mở khóa một khóa mà gcr từng mở khóa từ keyring của bạn.

Nếu bạn dùng 1Password cho SSH, dòng `IdentityAgent` của nó trong `~/.ssh/config` gửi ssh vượt qua khóa của máy tính này, và `omarchy security ssh key` sẽ nói như vậy. Loại bỏ dòng đó để dùng khóa TPM, hoặc giữ cả hai: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` cho thấy cách để TPM agent cũng tiếp cận được khóa của 1Password.

## Tường lửa

Tường lửa bật theo mặc định và chặn mọi lưu lượng đến, với vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Cổng 53317 | Chia sẻ tệp [LocalSend](https://localsend.org/) |
| Multicast DNS (cổng 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và khám phá UPnP | Các cho phép tiêu chuẩn của UFW, bao gồm nhận một địa chỉ từ router của bạn |
| Truy vấn DNS từ container Docker | Chỉ được chấp nhận tại địa chỉ bridge Docker (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho container của nó |

Hai thứ nữa bị khóa mà bạn có thể mong đợi là mở:

- **SSH đang tắt** cho đến khi bạn bật nó qua _Setup > Security > SSH > Allow Logins_, việc này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mở cổng 22 (giới hạn tốc độ chống brute force). _Stop Logins_ trong cùng menu tắt nó lại.
- **Docker không thể vô tình mở cổng ra thế giới.** Omarchy dùng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ container của bạn không bị lộ.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib riêng của Arch (của Arch Linux ARM trên máy ARM) và Kho Gói Omarchy riêng của nó. Bạn có thể cài đặt phần mềm từ AUR, nhưng bản cài đặt cơ sở không làm vậy. Chỉ vài cài đặt tùy chọn, như các trình duyệt bên thứ ba, kéo từ AUR.

Hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror Arch) được lưu trữ trên CDN của Cloudflare, phía sau bảo vệ DDoS của nó, điều giữ nó khả dụng. Mọi thứ đều được ký, xem [khóa ký](#signing-keys).

## Bàn giao một máy bạn đã dùng

Nếu bạn đang bàn giao máy của mình cho người khác, bạn không phải cài đặt lại nó. Chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại.

Điều đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, vứt bỏ tất cả các gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: kết nối mạng, host key, và tất cả. Những gì quay lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng cho chủ mới của nó nhập tên của họ và một mật khẩu, điều cũng mở khóa ổ đĩa nếu nó đã được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [snapshot](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO Omarchy.
- Đặt lại về trạng thái nhà máy không phải là xóa an toàn. Trên một ổ đĩa chưa mã hóa nó xóa tệp của bạn, và trên một ổ đĩa đã mã hóa nó thay đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy dùng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài đặt lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, [tắt nó](#turn-off-secure-boot) trước khi đặt lại. Một máy đã chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, vì vậy chủ tiếp theo của nó thiết lập Secure Boot từ đầu.

## Các khóa ký

Mọi ISO và gói Omarchy đều được ký, vì vậy bạn có thể kiểm tra rằng những gì bạn tải xuống là những gì Omarchy đã xuất bản. Khóa công khai cho mọi chữ ký ISO và các gói kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách bất kỳ thay đổi khóa nào trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của ấn bản Trung Quốc bắt đầu bằng `omarchy-cn` thay vào đó, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel được ký trước khi nó khởi động chúng, vì vậy không thứ gì bị giả mạo có thể tải khi khởi động. Bạn không cần nó cho sử dụng hàng ngày, nhưng một số trò chơi cần, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết PC Intel và AMD, và trên máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như laptop Snapdragon được hỗ trợ). Nó không khả dụng trên Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, hoặc máy ARM không có TPM 2.0 hoặc quản lý khóa UEFI Secure Boot. ZBook cần một cách giải quyết cho chế độ ngủ xung đột với Secure Boot.

Cách dễ nhất để thiết lập nó là _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`), nó hướng dẫn bạn qua thiết lập và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không ở đó, Secure Boot không khả dụng trên bản cài đặt này. Các bước dưới đây là cùng một việc được thực hiện bằng tay. Trên bo mạch MSI, cũng kiểm tra preset firmware ở bước 4 của [Bật Secure Boot](#turn-on-secure-boot).

Một số bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết lập firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào nó.

### Trước khi bạn bắt đầu

Biết những gì bạn từ bỏ:

- Chế độ ngủ đông không hoạt động khi Secure Boot đang bật.
- Một số snapshot cũ hơn không thể khôi phục.

Sau đó kiểm tra từng điều sau:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đang bật?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, nó rào chắn những gì thiết bị có thể tiếp cận trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép bạn. Một số laptop, như nhiều Razer Blade, không, và chưa thể dùng Secure Boot.
- **Vẫn đang dùng Limine với ổ đĩa MBR?** Trước khi Omarchy có thể chuyển sang systemd-boot cho Secure Boot, ổ đĩa chứa phân vùng hệ thống EFI của bạn phải dùng GPT. Việc chuyển đổi dừng lại trước khi thực hiện thay đổi nếu nó tìm thấy MBR (`dos`).
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải dùng menu thay vì các bước dưới đây, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Điều đó mất hai lần khởi động lại và không thể hoàn tác. Việc chuyển xóa các snapshot cũ hơn của bạn, và Windows có thể rơi khỏi menu khởi động, vì vậy hãy đảm bảo menu khởi động riêng của máy tính bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, sửa nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ khóa của nó, hoặc bạn quản lý khóa của mình bằng `sbctl`, bỏ qua đến bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, dừng ở đây và kiểm tra với bất cứ ai quản lý những khóa đó. Xóa chúng có thể ngăn một hệ điều hành khác khởi động. Nếu không, khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup`, xóa tất cả khóa Secure Boot như hiển thị trong bảng dưới đây, sau đó lưu và thoát.

3. Trở lại Omarchy, ghi danh các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới ghi danh một lần (ngay cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiển thị **Platform Key: Not Enrolled**, thoát mà không lưu, ghi danh lại một lần nữa, sau đó bật **Secure Boot** trong UEFI. Trên các mẫu khác, khởi động lại bình thường.

4. Hầu hết máy tính tự bật Secure Boot sau điều này. Nếu máy của bạn không, bật nó trong cài đặt UEFI của bạn. Trên bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

   Trên bo mạch MSI, nếu cài đặt UEFI của bạn có tùy chọn **Secure Boot Preset**, đảm bảo nó được đặt thành **Maximum Security**, ngay cả khi Secure Boot tự bật. Làm điều này trước khi tiếp tục BitLocker nếu bạn đã tạm dừng nó. Preset **Hardware/OS Compatibility** có thể cho phép các thành phần khởi động không đạt kiểm tra chữ ký.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật nó lại](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** khóa. Không chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu, vì vậy kiểm tra hướng dẫn của máy tính bạn nếu bạn không tìm thấy nó.

| Thương hiệu | Nơi tìm nó |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Để Custom Mode bật. Trên các mẫu có menu _Security_ InsydeH2O (chẳng hạn như XPS 13 DX13260), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ bật **Custom Mode** và đặt **Delete all Keys** thành **YES**; chấp nhận bất kỳ mã xác nhận nào hiển thị khi khởi động lại. Xem [Khắc phục sự cố](#troubleshooting). Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa tất cả chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Để **Enforce Secure Boot** bật. |

### Windows và BitLocker

BitLocker là mã hóa ổ đĩa của Windows, và nó có thể yêu cầu khóa khôi phục của nó khi thiết lập khởi động thay đổi. Vì vậy nếu bạn cũng dùng Windows với BitLocker, tạm dừng nó trong khi bạn thiết lập Secure Boot. (Tạm dừng là đủ ở đây. Cài đặt Omarchy bên cạnh Windows khác: đối với điều đó, BitLocker phải [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Đầu tiên, lưu khóa khôi phục 48 chữ số của bạn ở nơi khác ngoài máy tính này. Sau đó, trước khi thay đổi bất kỳ cài đặt UEFI nào, mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, khởi động Windows từ menu khởi động riêng của máy tính bạn và chạy điều này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn dùng Windows với BitLocker, [tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Trở lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật nó lại](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách sửa |
|---|---|
| Kiểm tra đề cập đến module DKMS | Module DKMS là driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải chúng. Loại bỏ gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| Thiếu TPM 2.0 | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Lỗi khóa `immutable` trong khi ghi danh | Firmware của bạn có thể chỉ đã xóa một khóa. Nếu bạn đang thiết lập với khóa mới, dùng tùy chọn xóa **tất cả** khóa Secure Boot. |
| Cài đặt cứ yêu cầu bạn xóa khóa, hoặc UEFI chỉ cung cấp **Audit Mode** | Trên firmware Dell bị ảnh hưởng, xóa tất cả khóa Secure Boot và chọn **Audit Mode** trong UEFI. Trên firmware XPS 13 DX13260 InsydeH2O (tab _Security_), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ đặt **Custom Mode** thành **Enabled** và **Delete all Keys** thành **YES**, và chấp nhận mã xác nhận hiển thị khi khởi động lại. Việc thực thi Secure Boot vẫn tắt trong khi firmware ở Audit Mode. Khởi động Omarchy và mở _Setup > Security > Secure Boot_. Chọn **Re-enroll Secure Boot keys** nếu được cung cấp, sau đó xác nhận **Enable Secure Boot now?** và làm theo hướng dẫn khởi động lại của trình hướng dẫn. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy boot rebuild`. Không dùng `sbctl sign` trên các tệp của Omarchy. |
| Đặt lại về trạng thái nhà máy hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |
