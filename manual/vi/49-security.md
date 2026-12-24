# Bảo mật

Omarchy coi trọng bảo mật cực kỳ nghiêm túc. Đây là một hệ điều hành được tạo ra để bạn có thể dùng để làm _Real Work_ trong _Real World_, nơi việc mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay khi mở hộp, bạn không cần thiết lập gì cả:

- **ISO Omarchy hiện tại mã hóa hệ thống và các tệp của bạn.** Nó sử dụng LUKS, phương pháp mã hóa đĩa tiêu chuẩn của Linux. Mật khẩu đĩa của bạn bảo vệ các tệp nếu máy tính của bạn bị mất hoặc bị đánh cắp. Các bản cài đặt cũ hơn có thể đã được thiết lập mà không có mã hóa.
- **Tường lửa đang bật.** Mọi lưu lượng đến đều bị chặn, ngoại trừ một phần nhỏ mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản sửa lỗi bảo mật đến nhanh chóng.** Arch, bản phân phối mà Omarchy được xây dựng trên đó, là một bản phân phối rolling, vì vậy bản sửa lỗi cho bất kỳ lỗ hổng nào cũng có sẵn ngay khi nó được đóng gói. Chạy `omarchy update` và bạn đã có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, thời điểm máy yêu cầu chúng, cách bàn giao một chiếc máy, và Secure Boot. Đối với đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Thay đổi mật khẩu của bạn

Một bản cài đặt đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa khi khởi động, mật khẩu còn lại dành cho đăng nhập và `sudo`. Quá trình thiết lập đặt chúng giống nhau, và _Cập nhật > Mật khẩu_ trong menu Omarchy (`Super + Space`) thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp.

- Trên một máy không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn.
- Nếu một thay đổi bị gián đoạn, hãy chạy lại _Cập nhật > Mật khẩu_. Nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy drive password` trong terminal.

## Sudo không mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang thực hiện một đoạn dài công việc hệ thống cho bạn. _Cài đặt > Bảo mật > Sudo không mật khẩu_ bật tính năng đó, và nó vẫn bật, cả qua các lần khởi động lại, cho đến khi bạn tắt nó. Một biểu tượng cảnh báo màu đỏ nằm bên cạnh các chỉ báo khác trên thanh trên cùng trong suốt thời gian đó. Nhấp vào nó, hoặc chạy lại lệnh, để tắt sudo không mật khẩu. Từ terminal, lệnh là `omarchy security passwordless sudo`.

Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết lỗi đó trước khi thử lại: một lỗi không có nghĩa là sudo không mật khẩu đã tắt.

Hãy nhìn thẳng vào điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới quyền người dùng của bạn đều có thể làm bất cứ điều gì dưới quyền root mà không cần được hỏi. Đó chính là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Cài đặt > Bảo mật > Đăng nhập không mật khẩu_ đặt một khóa mở khóa đĩa vào ảnh khởi động, vì vậy máy khởi động thẳng vào desktop của bạn. Việc thức dậy từ trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Nó vẫn bật, với một biểu tượng cảnh báo màu đỏ trên thanh trên cùng, cho đến khi bạn nhấp vào biểu tượng đó hoặc chạy lại nó để tắt nó, việc này sẽ xóa khóa khỏi đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy trước một người lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần. (Đối với việc cài đặt không cần giám sát các máy như vậy, xem [cài đặt không giám sát](06-unattended-installs.md).)

## Khóa SSH

Mọi máy tính có TPM, chip bảo mật được tích hợp trong hầu hết laptop kể từ năm 2016, đều có thể có một khóa SSH riêng, gắn với chip đó. Không có gì bí mật từng được sao chép giữa các máy tính của bạn, và việc mất một chiếc laptop có nghĩa là xóa một khóa. Chạy `omarchy security ssh key` để xem khóa công khai của máy tính này. Lần đầu tiên, nó sẽ tạo một khóa.

Khóa hoạt động mà không cần passphrase hoặc lời nhắc, và tệp của nó vô dụng trên bất kỳ máy nào khác, vì vậy nó không thể bị sao chép ra ngoài và sử dụng ở nơi khác. Một chương trình chạy dưới quyền của bạn trên máy tính này vẫn có thể sử dụng nó trong khi nó đang chạy. Khóa TPM là ECDSA, không phải Ed25519, mà cả GitHub và OpenSSH đều chấp nhận.

Một máy tính không có TPM, chẳng hạn như máy Mac Apple Silicon, không nhận được khóa từ Omarchy. Hãy mang khóa của riêng bạn, kèm passphrase.

Để sử dụng khóa giữa các máy tính của bạn, hãy đăng nhập bằng `gh auth login` để hiển thị Publish và Revoke trong menu SSH.

1. Chọn _Cài đặt > Bảo mật > SSH > Xuất bản khóa SSH lên GitHub_ trên mỗi máy tính, hoặc chạy `omarchy security ssh publish`. Nó tạo khóa nếu chưa có, sao chép nó, và mở trang GitHub để thêm nó. Đặt tiêu đề bằng tên của máy tính, để bạn có thể phân biệt chúng. Đó cũng là điều cho phép bạn `git push` qua SSH.
2. Trên một máy tính bạn muốn đăng nhập vào, chọn _Cài đặt > Bảo mật > SSH > Cho phép đăng nhập SSH_ và chọn lấy các khóa của bạn từ GitHub.
3. Khi bạn thêm hoặc loại bỏ một máy tính, chọn _Cài đặt > Bảo mật > SSH > Đồng bộ khóa SSH từ GitHub_ (hoặc chạy `omarchy security ssh sync`) trên những máy bạn đăng nhập vào. Nó thêm các khóa đã được xuất bản kể từ đó và xóa những khóa bạn đã xóa khỏi GitHub. Các khóa bạn thêm thủ công sẽ được giữ nguyên. Mỗi tài khoản được ghim vào ID tài khoản GitHub của nó, vì vậy nếu người khác từng chiếm lấy tên người dùng của bạn, việc đồng bộ sẽ từ chối thay vì để khóa của họ vào. Sau khi đổi tên tài khoản của chính bạn, hãy đồng bộ tên mới.

Để loại bỏ một máy tính, hoặc cắt quyền truy cập của một máy bạn đã mất, chọn _Cài đặt > Bảo mật > SSH > Thu hồi khóa SSH trên GitHub_ (hoặc chạy `omarchy security ssh revoke`). Nó mở trang GitHub chứa các khóa của bạn và hiển thị vân tay của máy tính này, để bạn có thể xóa đúng khóa, sau đó đồng bộ như ở bước 3. Nếu bạn xóa khóa cuối cùng trên tài khoản GitHub của mình, việc đồng bộ sẽ từ chối thay vì khóa bạn ở ngoài, vì vậy hãy xóa thủ công dòng `github:` của nó khỏi `~/.ssh/authorized_keys`.

Nếu mọi khóa trên một tài khoản đã đồng bộ đã có các hạn chế SSH cục bộ, việc đồng bộ sẽ ghi lại ID tài khoản GitHub của nó trong một bình luận `# omarchy-ssh-sync` trong `~/.ssh/authorized_keys`. Xóa bình luận đó để ngừng đồng bộ trong khi vẫn giữ các khóa bị hạn chế của bạn.

GitHub xóa các khóa chưa được sử dụng với nó trong một năm. Một máy tính chỉ từng đăng nhập vào các máy tính khác của bạn sẽ bị rơi ra theo cách đó, và lần đồng bộ tiếp theo sẽ xóa quyền truy cập của nó.

## SSH agent

Trên một máy tính có TPM, Omarchy chạy một SSH agent ngay từ đầu: TPM agent, thứ giữ khóa của máy tính này. Các khóa khác bạn thêm bằng `ssh-add` sẽ tiếp tục đến agent riêng của OpenSSH phía sau nó, vì vậy một agent phục vụ cả hai, và bạn nhập passphrase của một khóa một lần cho mỗi lần đăng nhập.

Nếu trước đây bạn đã thiết lập gcr agent cũ hơn, Omarchy đã giữ nguyên nó. Chọn _Cài đặt > Bảo mật > SSH > Chuyển SSH sang TPM_ để chuyển sang, sau đó đăng xuất và đăng nhập lại. Nó tạo khóa của máy tính này, và nếu `~/.ssh/config` gửi ssh đến gcr, nó sẽ trỏ dòng đó đến TPM agent và giữ tệp cũ dưới dạng `~/.ssh/config.bak`. Chạy `ssh-add path/to/private-key` sau mỗi lần đăng nhập để mở khóa một khóa mà gcr từng mở khóa từ keyring của bạn.

Nếu bạn sử dụng 1Password cho SSH, dòng `IdentityAgent` của nó trong `~/.ssh/config` sẽ gửi ssh vượt qua khóa của máy tính này, và `omarchy security ssh key` sẽ nói vậy. Xóa dòng đó để sử dụng khóa TPM, hoặc giữ cả hai: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` cho thấy cách cho phép TPM agent cũng đến được các khóa của 1Password.

## Tường lửa

Tường lửa bật theo mặc định và chặn mọi lưu lượng đến, với một vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Port 53317 | Chia sẻ tệp [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và UPnP discovery | Các cho phép tiêu chuẩn của UFW, bao gồm việc nhận một địa chỉ từ router của bạn |
| Các truy vấn DNS từ các container Docker | Chỉ được chấp nhận tại địa chỉ cầu Docker (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho các container của nó |

Hai điều nữa bị khóa mà bạn có thể mong đợi là mở:

- **SSH đang tắt** cho đến khi bạn bật nó qua _Cài đặt > Bảo mật > SSH > Cho phép đăng nhập SSH_, việc này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở port 22 (giới hạn tốc độ chống brute force). _Ngừng đăng nhập SSH_ trong cùng menu sẽ tắt nó lại.
- **Docker không thể vô tình mở các port ra thế giới.** Omarchy sử dụng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ các container của bạn không bị lộ.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib riêng của Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository riêng của nó. Bạn có thể cài đặt phần mềm từ AUR, nhưng bản cài đặt cơ sở không làm vậy. Chỉ một vài cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.

Cơ sở hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror Arch) được lưu trữ trên CDN của Cloudflare, phía sau lớp bảo vệ DDoS của nó, giúp nó luôn khả dụng. Mọi thứ đều được ký, xem [khóa ký](#signing-keys).

## Bàn giao một máy bạn đã sử dụng

Nếu bạn đang bàn giao máy của mình cho người khác, bạn không cần phải cài đặt lại nó. Chạy _Loại bỏ > Khôi phục cài đặt gốc_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được yêu cầu, và khởi động lại.

Việc đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: các kết nối mạng, host keys, và tất cả. Những gì trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng cho chủ sở hữu mới của nó nhập tên của họ và một mật khẩu, mật khẩu này cũng mở khóa ổ đĩa nếu nó được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [ảnh chụp](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO Omarchy.
- Khôi phục cài đặt gốc không phải là xóa an toàn. Trên một ổ đĩa chưa mã hóa, nó xóa các tệp của bạn, và trên một ổ đĩa đã mã hóa, nó thay đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy sử dụng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài đặt lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, [hãy tắt nó](#turn-off-secure-boot) trước khi đặt lại. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, vì vậy chủ sở hữu tiếp theo của nó sẽ thiết lập Secure Boot từ đầu.

## Khóa ký

Mọi ISO và gói Omarchy đều được ký, vì vậy bạn có thể kiểm tra rằng những gì bạn đã tải xuống là những gì Omarchy đã xuất bản. Khóa công khai cho mọi chữ ký ISO và các gói repo Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách bất kỳ thay đổi khóa nào trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của phiên bản Trung Quốc bắt đầu bằng `omarchy-cn` thay vào đó, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel đã được ký trước khi nó khởi động chúng, vì vậy không có gì bị can thiệp có thể tải khi khởi động. Bạn không cần nó cho sử dụng hàng ngày, nhưng một số trò chơi cần nó, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết PC Intel và AMD, và trên các máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như các laptop Snapdragon được hỗ trợ). Nó không khả dụng trên máy Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, hoặc các máy ARM không có TPM 2.0 hoặc quản lý khóa Secure Boot UEFI. ZBook cần một giải pháp tạm thời cho chế độ ngủ xung đột với Secure Boot.

Cách dễ nhất để thiết lập nó là _Cài đặt > Bảo mật > Secure Boot_ trong menu Omarchy (`Super + Space`), thứ hướng dẫn bạn qua quá trình thiết lập và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không có ở đó, Secure Boot không khả dụng trên bản cài đặt này. Các bước dưới đây là cùng một việc được thực hiện thủ công. Trên các bo mạch MSI, cũng hãy kiểm tra cài đặt sẵn firmware ở bước 4 của [Bật Secure Boot](#turn-on-secure-boot).

Một vài bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết lập firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào đó.

### Trước khi bạn bắt đầu

Hãy biết bạn từ bỏ điều gì:

- Chế độ ngủ đông không hoạt động trong khi Secure Boot đang bật.
- Một số snapshot cũ hơn không thể được khôi phục.

Sau đó kiểm tra từng điều sau:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đang bật?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, thứ rào chắn những gì các thiết bị có thể tiếp cận trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép điều đó. Một số laptop, như nhiều Razer Blades, không cho phép, và chưa thể sử dụng Secure Boot.
- **Vẫn đang dùng Limine với một đĩa MBR?** Trước khi Omarchy có thể chuyển sang systemd-boot cho Secure Boot, đĩa chứa phân vùng hệ thống EFI của bạn phải sử dụng GPT. Quá trình chuyển đổi dừng lại trước khi thực hiện thay đổi nếu nó tìm thấy MBR (`dos`).
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải sử dụng menu thay vì các bước dưới đây, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Việc đó cần hai lần khởi động lại và không thể hoàn tác. Việc di chuyển xóa các snapshot cũ hơn của bạn, và Windows có thể rơi khỏi menu khởi động, vì vậy hãy đảm bảo menu khởi động riêng của máy tính của bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy sửa nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy chuyển sang bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với người quản lý các khóa đó. Việc xóa chúng có thể ngăn một hệ điều hành khác khởi động. Ngược lại, hãy khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup`, xóa mọi khóa Secure Boot như hiển thị trong bảng dưới đây, sau đó lưu và thoát.

3. Quay lại Omarchy, ghi danh các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới ghi danh một lần (ngay cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiển thị **Platform Key: Not Enrolled**, hãy thoát mà không lưu, ghi danh lại một lần nữa, sau đó bật **Secure Boot** trong UEFI. Trên các model khác, hãy khởi động lại bình thường.

4. Hầu hết máy tính tự bật Secure Boot sau bước này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

   Trên các bo mạch MSI, nếu cài đặt UEFI của bạn có tùy chọn **Secure Boot Preset**, hãy đảm bảo nó được đặt thành **Maximum Security**, ngay cả khi Secure Boot đã tự động bật. Làm điều này trước khi tiếp tục BitLocker nếu bạn đã tạm dừng nó. Cài đặt sẵn **Hardware/OS Compatibility** có thể cho phép các thành phần khởi động không vượt qua kiểm tra chữ ký.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **mọi** khóa. Đừng chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các model, vì vậy hãy kiểm tra hướng dẫn sử dụng máy tính của bạn nếu bạn không tìm thấy nó.

| Thương hiệu | Nơi tìm nó |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Giữ Custom Mode bật. Trên các model có menu _Security_ InsydeH2O (chẳng hạn như XPS 13 DX13260), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ bật **Custom Mode** và đặt **Delete all Keys** thành **YES**; chấp nhận bất kỳ mã xác nhận nào hiển thị khi khởi động lại. Xem [Khắc phục sự cố](#troubleshooting). Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số model, **Reset to Setup Mode** không xóa hết chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Giữ **Enforce Secure Boot** bật. |

### Windows và BitLocker

BitLocker là mã hóa đĩa của Windows, và nó có thể yêu cầu khóa khôi phục của nó khi thiết lập khởi động thay đổi. Vì vậy nếu bạn cũng sử dụng Windows với BitLocker, hãy tạm dừng nó trong khi bạn thiết lập Secure Boot. (Tạm dừng là đủ ở đây. Cài đặt Omarchy bên cạnh Windows thì khác: đối với việc đó, BitLocker phải được [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Đầu tiên, hãy lưu khóa khôi phục 48 chữ số của bạn ở nơi khác ngoài máy tính này. Sau đó, trước khi thay đổi bất kỳ cài đặt UEFI nào, mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, hãy khởi động Windows từ menu khởi động riêng của máy tính của bạn và chạy điều này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn sử dụng Windows với BitLocker, [hãy tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Quay lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Khắc phục sự cố

| Sự cố | Cách sửa |
|---|---|
| Việc kiểm tra đề cập đến các module DKMS | Các module DKMS là các driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải chúng. Xóa gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| Thiếu TPM 2.0 | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Lỗi khóa `immutable` trong quá trình ghi danh | Firmware của bạn có thể đã chỉ xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy sử dụng tùy chọn xóa **mọi** khóa Secure Boot. |
| Thiết lập liên tục yêu cầu bạn xóa các khóa, hoặc UEFI chỉ cung cấp **Audit Mode** | Trên firmware Dell bị ảnh hưởng, xóa mọi khóa Secure Boot và chọn **Audit Mode** trong UEFI. Trên firmware XPS 13 DX13260 InsydeH2O (tab _Security_), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ đặt **Custom Mode** thành **Enabled** và **Delete all Keys** thành **YES**, và chấp nhận mã xác nhận hiển thị khi khởi động lại. Việc thực thi Secure Boot vẫn tắt trong khi firmware ở Audit Mode. Khởi động Omarchy và mở _Cài đặt > Bảo mật > Secure Boot_. Chọn **Re-enroll Secure Boot keys** nếu được cung cấp, sau đó xác nhận **Enable Secure Boot now?** và làm theo hướng dẫn khởi động lại của trình hướng dẫn. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và sử dụng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy boot rebuild`. Đừng sử dụng `sbctl sign` trên các tệp của Omarchy. |
| Việc khôi phục cài đặt gốc hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |
