# Bảo mật

Omarchy cực kỳ nghiêm túc về bảo mật. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Công Việc Thực Sự_ trong _Thế Giới Thực_, nơi việc mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay khi cài xong, bạn không cần thiết lập gì cả:

- **ISO Omarchy hiện tại mã hóa hệ thống và các tệp của bạn.** Nó dùng LUKS, chuẩn mã hóa đĩa của Linux. Mật khẩu đĩa của bạn bảo vệ các tệp của bạn nếu máy tính của bạn bị mất hoặc bị đánh cắp. Các bản cài đặt cũ hơn có thể đã được thiết lập mà không có mã hóa.
- **Tường lửa đang bật.** Mọi lưu lượng đến đều bị chặn ngoại trừ một ít mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản sửa lỗi bảo mật đến nhanh chóng.** Arch, bản phân phối mà Omarchy được xây dựng trên đó, là một bản phân phối rolling, vì vậy bản sửa cho bất kỳ lỗ hổng nào cũng có sẵn ngay khi nó được đóng gói. Chạy `omarchy update` và bạn sẽ có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, khi nào máy yêu cầu chúng, cách bàn giao một máy, và Secure Boot. Đối với đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Thay đổi mật khẩu của bạn

Một bản cài đặt đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa khi khởi động, mật khẩu còn lại dùng cho đăng nhập và `sudo`. Trình thiết lập đặt chúng giống nhau, và _Update > Password_ trong menu Omarchy (`Super + Space`) thay đổi cả hai cùng nhau, vì vậy chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp.

- Trên một máy không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn.
- Nếu một thay đổi bị gián đoạn, hãy chạy lại _Update > Password_. Nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy drive password` trong một terminal.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một chặng dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ bật tính năng đó, và nó vẫn bật, cả qua các lần khởi động lại, cho đến khi bạn tắt nó. Một biểu tượng cảnh báo, màu đỏ trong hầu hết các theme, nằm bên cạnh các chỉ báo khác trên thanh trên cùng trong suốt thời gian đó. Nhấp vào nó, hoặc chạy lại lệnh, để tắt sudo không cần mật khẩu. Từ một terminal, đó là `omarchy security passwordless sudo`.

Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy xử lý nó trước khi thử lại: một lỗi không có nghĩa là sudo không cần mật khẩu đã tắt.

Hãy tỉnh táo về điều này: khi nó đang bật, bất cứ thứ gì chạy dưới quyền người dùng của bạn đều có thể làm bất cứ điều gì dưới quyền root mà không cần được hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Khóa đĩa

Trên một máy tính có chip bảo mật TPM 2.0, _Setup > Security > Disk Lock_ gắn ổ đĩa đã mã hóa của bạn với máy tính này. Bạn vẫn nhập cùng một mật khẩu đĩa khi khởi động, nhưng nó chỉ hoạt động cùng với chip, vì vậy ai đó lấy ổ đĩa ra, hoặc sao chép nó, không thể mở nó chỉ bằng mật khẩu. Một bản cài đặt mới thường tự bật tính năng này khi máy tính hỗ trợ nó, nhưng để nó tắt trên một ổ đĩa đã mã hóa mà bạn tự chuẩn bị.

Bật nó sẽ cho bạn một khóa khôi phục, trừ khi ổ đĩa đã có một khóa. Hãy lưu nó trong trình quản lý mật khẩu của bạn: nó mở ổ đĩa nếu chip bao giờ bị đặt lại hoặc bị thay thế. Chọn lại Disk Lock để tắt nó, điều bạn nên làm trước khi chuyển ổ đĩa sang một máy tính khác hoặc thay thế bo mạch chủ. Trong một terminal, `omarchy security tpm` làm điều tương tự.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy ở xa, một máy chủ gia đình, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đưa một khóa mở khóa ổ đĩa vào image khởi động, vì vậy máy khởi động thẳng vào desktop của bạn. Thức dậy từ chế độ ngủ cũng ngừng yêu cầu mật khẩu của bạn. Nó vẫn bật, với một biểu tượng cảnh báo trên thanh trên cùng, cho đến khi bạn nhấp vào biểu tượng đó hoặc chạy lại nó để tắt nó, điều này sẽ loại bỏ khóa khỏi ổ đĩa.

Khi nó đang bật, mã hóa không còn bảo vệ máy chống lại ai đó lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần nó. (Đối với việc cài đặt không cần can thiệp các máy như vậy, xem [cài đặt không giám sát](06-unattended-installs.md).)

## Khóa SSH

Mọi máy tính có TPM, chip bảo mật được tích hợp trong hầu hết các laptop từ năm 2016, đều có thể có một khóa SSH của riêng nó, gắn với chip đó. Không có gì bí mật bao giờ được sao chép giữa các máy tính của bạn, và việc mất một chiếc laptop có nghĩa là loại bỏ một khóa. Chạy `omarchy security ssh key` để xem khóa công khai của máy tính này. Lần đầu tiên, nó tạo một khóa.

Khóa hoạt động mà không cần passphrase hoặc lời nhắc, và tệp của nó vô dụng trên bất kỳ máy nào khác, vì vậy nó không thể bị sao chép ra và dùng ở nơi khác. Một chương trình chạy dưới quyền của bạn trên máy tính này vẫn có thể dùng nó trong khi nó chạy. Các khóa TPM là ECDSA, không phải Ed25519, điều mà cả GitHub và OpenSSH đều chấp nhận.

Một máy tính không có TPM, chẳng hạn như một máy Mac Apple Silicon, không nhận được khóa từ Omarchy. Hãy mang khóa của riêng bạn, kèm theo một passphrase.

Để dùng khóa giữa các máy tính của bạn, hãy đăng nhập bằng `gh auth login` để hiển thị Publish và Revoke trong menu SSH.

1. Chọn _Setup > Security > SSH > Publish Key to GitHub_ trên mỗi máy tính, hoặc chạy `omarchy security ssh publish`. Nó tạo khóa nếu chưa có, sao chép nó, và mở trang GitHub để thêm nó. Đặt tiêu đề cho nó bằng tên của máy tính, để bạn có thể phân biệt chúng. Đó cũng là điều cho phép bạn `git push` qua SSH.
2. Trên một máy tính bạn muốn đăng nhập vào, chọn _Setup > Security > SSH > Allow Logins_ và chọn lấy các khóa của bạn từ GitHub.
3. Khi bạn thêm hoặc loại bỏ một máy tính, chọn _Setup > Security > SSH > Sync Keys from GitHub_ (hoặc chạy `omarchy security ssh sync`) trên các máy bạn đăng nhập vào. Nó thêm các khóa đã được công bố kể từ đó và loại bỏ các khóa bạn đã xóa khỏi GitHub. Các khóa bạn tự thêm bằng tay được để nguyên. Mỗi tài khoản được ghim vào GitHub account ID của nó, vì vậy nếu ai khác bao giờ chiếm tên người dùng của bạn, việc đồng bộ sẽ từ chối thay vì để khóa của họ vào. Sau khi đổi tên tài khoản của chính bạn, hãy đồng bộ tên mới.

Để loại bỏ một máy tính, hoặc cắt quyền của một máy bạn đã mất, chọn _Setup > Security > SSH > Revoke Key on GitHub_ (hoặc chạy `omarchy security ssh revoke`). Nó mở trang GitHub chứa các khóa của bạn và hiển thị dấu vân tay của máy tính này, để bạn có thể xóa đúng khóa, sau đó đồng bộ như ở bước 3. Nếu bạn xóa khóa cuối cùng trên tài khoản GitHub của mình, việc đồng bộ sẽ từ chối thay vì khóa bạn ở ngoài, vì vậy hãy tự loại bỏ dòng `github:` của nó khỏi `~/.ssh/authorized_keys` bằng tay.

Nếu mọi khóa trên một tài khoản đã đồng bộ đều đã có các hạn chế SSH cục bộ, việc đồng bộ ghi lại GitHub account ID của nó trong một bình luận `# omarchy-ssh-sync` trong `~/.ssh/authorized_keys`. Hãy loại bỏ bình luận đó để ngừng đồng bộ trong khi vẫn giữ các khóa đã bị hạn chế của bạn.

GitHub loại bỏ các khóa chưa được dùng với nó trong một năm. Một máy tính chỉ bao giờ đăng nhập vào các máy tính khác của bạn sẽ bị loại bỏ theo cách đó, và lần đồng bộ tiếp theo sẽ loại bỏ quyền truy cập của nó.

## SSH agent

Trên một máy tính có TPM, Omarchy chạy một SSH agent ngay khi cài xong: TPM agent, thứ giữ khóa của máy tính này. Các khóa khác bạn thêm bằng `ssh-add` sẽ đi tiếp đến agent riêng của OpenSSH phía sau nó, vì vậy một agent phục vụ cả hai, và bạn nhập passphrase của một khóa một lần cho mỗi lần đăng nhập.

Nếu bạn đã thiết lập gcr agent cũ hơn trước đây, Omarchy để nó nguyên. Chọn _Setup > Security > SSH > Switch to TPM_ để chuyển sang, sau đó đăng xuất và đăng nhập lại. Nó tạo khóa của máy tính này, và nếu `~/.ssh/config` gửi ssh đến gcr, nó chỉ dòng đó đến TPM agent và giữ tệp cũ dưới dạng `~/.ssh/config.bak`. Chạy `ssh-add path/to/private-key` sau mỗi lần đăng nhập để mở khóa một khóa mà gcr từng mở khóa từ keyring của bạn.

Nếu bạn dùng 1Password cho SSH, dòng `IdentityAgent` của nó trong `~/.ssh/config` gửi ssh vượt qua khóa của máy tính này, và `omarchy security ssh key` sẽ nói vậy. Hãy loại bỏ dòng đó để dùng khóa TPM, hoặc giữ cả hai: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` cho thấy cách để TPM agent cũng đến được các khóa của 1Password.

## Tường lửa

Tường lửa bật theo mặc định và chặn mọi lưu lượng đến, với một vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Cổng 53317 | Chia sẻ tệp bằng [LocalSend](https://localsend.org/) |
| Multicast DNS (cổng 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và khám phá UPnP | Các cho phép tiêu chuẩn của UFW, bao gồm việc nhận một địa chỉ từ router của bạn |
| Các truy vấn DNS từ các container Docker | Chỉ được chấp nhận tại địa chỉ bridge Docker (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho các container của nó |

Hai điều nữa bị khóa mà bạn có thể mong đợi là mở:

- **SSH đang tắt** cho đến khi bạn bật nó qua _Setup > Security > SSH > Allow Logins_, thứ ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (bị giới hạn tốc độ để chống brute force). _Stop Logins_ trong cùng menu tắt nó lại.
- **Docker không thể vô tình mở cổng ra thế giới.** Omarchy dùng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ các container của bạn không bị lộ ra.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib riêng của Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của riêng nó. Bạn có thể cài đặt phần mềm từ AUR, nhưng bản cài đặt cơ bản không làm vậy. Chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, lấy từ AUR.

Cơ sở hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror của Arch) được lưu trữ trên CDN của Cloudflare, phía sau lớp bảo vệ DDoS của nó, thứ giữ nó luôn khả dụng. Mọi thứ đều được ký, xem [các khóa ký](#signing-keys).

## Bàn giao một máy bạn đã sử dụng

Nếu bạn đang bàn giao máy của mình cho người khác, bạn không phải cài đặt lại nó. Chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại.

Điều đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, vứt bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: các kết nối mạng, host keys, và tất cả. Thứ quay trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng cho chủ mới của nó nhập tên riêng của họ và một mật khẩu, thứ cũng mở khóa ổ đĩa nếu nó đã được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [ảnh chụp hệ thống](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO Omarchy.
- Factory reset không phải là xóa an toàn. Trên một ổ đĩa chưa mã hóa nó xóa các tệp của bạn, và trên một ổ đĩa đã mã hóa nó thay đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy dùng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài đặt lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, [tắt nó](#turn-off-secure-boot) trước khi đặt lại. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, vì vậy chủ tiếp theo của nó thiết lập Secure Boot từ đầu.

## Khóa ký

Mọi ISO và gói Omarchy đều được ký, vì vậy bạn có thể kiểm tra rằng thứ bạn đã tải xuống là thứ Omarchy đã công bố. Khóa công khai cho mọi chữ ký ISO và các gói kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách mọi thay đổi khóa trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của phiên bản Trung Quốc bắt đầu bằng `omarchy-cn` thay vào đó, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel được ký trước khi nó khởi động chúng, vì vậy không thứ gì bị can thiệp có thể tải khi khởi động. Bạn không cần nó cho việc sử dụng hàng ngày, nhưng một số trò chơi cần, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết các PC Intel và AMD, và trên các máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như các laptop Snapdragon được hỗ trợ). Nó không khả dụng trên các máy Mac, Raspberry Pi, Steam Deck, hoặc các máy ARM không có TPM 2.0 hoặc không có quản lý khóa UEFI Secure Boot.

Cách dễ nhất để thiết lập nó là _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`), thứ hướng dẫn bạn qua quá trình thiết lập và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không ở đó, Secure Boot không khả dụng trên bản cài đặt này. Các bước dưới đây là cùng một việc được làm bằng tay. Trên các bo mạch MSI, cũng hãy kiểm tra preset firmware ở bước 4 của [Bật Secure Boot](#turn-on-secure-boot).

Một số bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết lập firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào đó.

### Trước khi bạn bắt đầu

Hãy biết bạn từ bỏ những gì:

- Chế độ ngủ đông không hoạt động khi Secure Boot đang bật.
- Một số ảnh chụp hệ thống cũ hơn không thể được khôi phục.

Sau đó kiểm tra từng điều này:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật chưa?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đang bật?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường được gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, thứ rào chắn những gì các thiết bị có thể đến được trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép bạn. Một số laptop, như nhiều Razer Blades, không cho phép, và chưa thể dùng Secure Boot.
- **Vẫn đang ở trên Limine với một ổ đĩa MBR?** Trước khi Omarchy có thể chuyển sang systemd-boot cho Secure Boot, ổ đĩa chứa phân vùng hệ thống EFI của bạn phải dùng GPT. Việc chuyển đổi dừng lại trước khi thực hiện thay đổi nếu nó tìm thấy MBR (`dos`).
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải dùng menu thay vì các bước dưới đây, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Điều đó mất hai lần khởi động lại và không thể hoàn tác. Việc chuyển đổi xóa các ảnh chụp hệ thống cũ hơn của bạn, và Windows có thể biến mất khỏi menu khởi động, vì vậy hãy chắc chắn menu khởi động riêng của máy tính của bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy khắc phục nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua đến bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với bất cứ ai quản lý các khóa đó. Xóa chúng có thể ngăn một hệ điều hành khác khởi động. Nếu không, hãy khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup`, xóa mọi khóa Secure Boot như được hiển thị trong bảng dưới đây, sau đó lưu và thoát.

3. Quay lại Omarchy, đăng ký các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, hãy khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới đăng ký một lần (ngay cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiển thị **Platform Key: Not Enrolled**, hãy thoát mà không lưu, đăng ký lại một lần nữa, sau đó bật **Secure Boot** trong UEFI. Trên các mẫu khác, hãy khởi động lại bình thường.

4. Hầu hết các máy tính tự bật Secure Boot sau việc này. Nếu máy của bạn không, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng hãy đặt **OS Type** thành **Windows UEFI Mode**.

   Trên các bo mạch MSI, nếu cài đặt UEFI của bạn có tùy chọn **Secure Boot Preset**, hãy chắc chắn nó được đặt thành **Maximum Security**, ngay cả khi Secure Boot đã tự bật. Hãy làm điều này trước khi tiếp tục lại BitLocker nếu bạn đã tạm dừng nó. Preset **Hardware/OS Compatibility** có thể cho phép các thành phần khởi động không đạt kiểm tra chữ ký.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật nó lại](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** các khóa. Đừng chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu, vì vậy hãy kiểm tra sách hướng dẫn của máy tính bạn nếu bạn không tìm thấy nó.

| Hãng | Tìm ở đâu |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, sau đó **Delete All Keys**. Để Custom Mode bật. Trên các mẫu có menu _Security_ của InsydeH2O (chẳng hạn như XPS 13 DX13260), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ bật **Custom Mode** và đặt **Delete all Keys** thành **YES**; chấp nhận bất kỳ mã xác nhận nào hiển thị khi khởi động lại. Xem [Khắc phục sự cố](#troubleshooting). Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa hết chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, sau đó _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, sau đó _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, sau đó xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Để **Enforce Secure Boot** bật. |

### Windows và BitLocker

BitLocker là mã hóa đĩa của Windows, và nó có thể đòi khóa khôi phục của nó khi thiết lập khởi động thay đổi. Vì vậy nếu bạn cũng dùng Windows với BitLocker, hãy tạm dừng nó trong khi bạn thiết lập Secure Boot. (Tạm dừng là đủ ở đây. Cài đặt Omarchy bên cạnh Windows thì khác: đối với việc đó, BitLocker phải được [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Đầu tiên, hãy lưu khóa khôi phục 48 chữ số của bạn ở nơi nào đó khác ngoài máy tính này. Sau đó, trước khi thay đổi bất kỳ cài đặt UEFI nào, hãy mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, hãy khởi động Windows từ menu khởi động riêng của máy tính bạn và chạy điều này trong một terminal administrator.

```powershell
manage-bde -protectors -enable C:
```

### Tắt Secure Boot

1. Nếu bạn dùng Windows với BitLocker, [tạm dừng nó](#windows-and-bitlocker) trước.
2. Khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Disabled**.
3. Quay lại Omarchy, chạy:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Nếu bạn đã tạm dừng BitLocker, hãy khởi động vào Windows và [bật nó lại](#windows-and-bitlocker).

### Khắc phục sự cố

| Sự cố | Cách khắc phục |
|---|---|
| Kiểm tra đề cập đến các module DKMS | Các module DKMS là các driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải những thứ đó. Hãy loại bỏ gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| TPM 2.0 bị thiếu | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, hãy chọn **SHA-256**. |
| IOMMU không khả dụng | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Một lỗi khóa `immutable` trong khi đăng ký | Firmware của bạn có thể chỉ đã xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **tất cả** các khóa Secure Boot. |
| Trình thiết lập cứ yêu cầu bạn xóa các khóa, hoặc UEFI chỉ cung cấp **Audit Mode** | Trên firmware Dell bị ảnh hưởng, hãy xóa mọi khóa Secure Boot và chọn **Audit Mode** trong UEFI. Trên firmware InsydeH2O của XPS 13 DX13260 (tab _Security_), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, sau đó dưới _Expert Key Management_ đặt **Custom Mode** thành **Enabled** và **Delete all Keys** thành **YES**, và chấp nhận mã xác nhận hiển thị khi khởi động lại. Việc thực thi Secure Boot vẫn tắt trong khi firmware đang ở Audit Mode. Khởi động Omarchy và mở _Setup > Security > Secure Boot_. Chọn **Re-enroll Secure Boot keys** nếu được cung cấp, sau đó xác nhận **Enable Secure Boot now?** và làm theo hướng dẫn khởi động lại của trình hướng dẫn. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng hãy đặt **OS Type** thành **Windows UEFI Mode**. |
| Một lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, hãy cài đặt lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, hãy chạy `sudo pacman -S systemd-boot-omarchy-signed`. Sau đó chạy `sudo omarchy boot rebuild`. Đừng dùng `sbctl sign` trên các tệp của Omarchy. |
| Factory reset hoặc khôi phục ảnh chụp hệ thống từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |
