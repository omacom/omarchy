# Bảo mật

Omarchy cực kỳ coi trọng bảo mật. Đây phải là một hệ điều hành bạn có thể dùng để làm _Công Việc Thực_ trong _Thế Giới Thực_, nơi làm mất một chiếc máy tính xách tay không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay khi cài xong, bạn không cần thiết lập gì cả:

- **ISO Omarchy hiện tại mã hóa hệ thống và các tệp của bạn.** Nó dùng LUKS, công nghệ mã hóa đĩa tiêu chuẩn của Linux. Mật khẩu đĩa của bạn bảo vệ các tệp nếu máy tính bị mất hoặc bị đánh cắp. Các bản cài đặt cũ hơn có thể đã được thiết lập mà không có mã hóa.
- **Tường lửa đã được bật.** Mọi lưu lượng đến đều bị chặn, trừ một ít mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản sửa lỗi bảo mật đến nhanh.** Arch, bản phân phối mà Omarchy được xây dựng trên đó, là một bản phân phối rolling, nên một bản sửa lỗi cho bất kỳ lỗ hổng nào cũng có sẵn ngay khi nó được đóng gói. Chạy `omarchy update` là bạn có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, khi nào máy yêu cầu chúng, cách bàn giao một chiếc máy, và Secure Boot. Về đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Đổi mật khẩu của bạn

Một bản cài đặt đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa khi khởi động, mật khẩu còn lại dùng để đăng nhập và `sudo`. Quá trình thiết lập đặt chúng giống nhau, và _Update > Password_ trong menu Omarchy (`Super + Space`) đổi cả hai cùng lúc, nên chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, rồi mật khẩu mới, đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp.

- Trên một máy không có mã hóa ổ đĩa, nó chỉ đổi mật khẩu đăng nhập của bạn.
- Nếu một lần đổi bị gián đoạn, hãy chạy lại _Update > Password_. Nó yêu cầu mật khẩu mở khóa ổ đĩa hiện tại, hoàn tất việc đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để đổi mật khẩu của một ổ đĩa đã mã hóa khác, chạy `omarchy drive password` trong một terminal.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một đoạn dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 Giờ**, **1 Ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh trên cùng trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy security passwordless sudo 30`, hoặc dùng `omarchy security passwordless sudo permanent`.

Quyền truy cập có thời hạn tự động hết hạn, kể cả ngay sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn vẫn còn sau khi khởi động lại và vẫn được bật cho đến khi bạn tắt nó.

Một bản cập nhật Omarchy có thể kết thúc quyền truy cập có thời hạn sớm. Và nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết nó trước khi thử lại: một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đã tắt.

Hãy tỉnh táo về điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới người dùng của bạn đều có thể làm bất cứ điều gì dưới quyền root mà không bị hỏi. Đó chính là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy ở xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa đĩa vào ảnh khởi động, nên máy khởi động thẳng vào màn hình desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc thức dậy từ trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, việc này sẽ xóa khóa khỏi đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy trước một người lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần. (Về việc cài đặt không cần trông coi cho những máy như vậy, xem [cài đặt không cần trông coi](06-unattended-installs.md).)

## Khóa SSH

Mọi máy tính có TPM, chip bảo mật được tích hợp trong hầu hết máy tính xách tay kể từ năm 2016, đều có thể có một khóa SSH của riêng nó, được gắn với chip đó. Không có bí mật nào từng được sao chép giữa các máy tính của bạn, và việc mất một chiếc máy tính xách tay có nghĩa là xóa một khóa. Chạy `omarchy security ssh key` để xem khóa công khai của máy tính này. Lần đầu tiên, nó sẽ tạo một khóa.

Khóa hoạt động mà không cần cụm mật khẩu hay lời nhắc, và tệp của nó vô dụng trên bất kỳ máy nào khác, nên nó không thể bị sao chép ra ngoài và dùng ở nơi khác. Một chương trình chạy dưới người dùng của bạn trên máy tính này vẫn có thể dùng nó trong khi nó chạy. Khóa TPM là ECDSA, không phải Ed25519, thứ mà cả GitHub và OpenSSH đều chấp nhận.

Một máy tính không có TPM, chẳng hạn như một máy Mac Apple Silicon, sẽ không nhận được khóa từ Omarchy. Hãy mang khóa của riêng bạn, có cụm mật khẩu.

Để dùng khóa giữa các máy tính của bạn, đăng nhập bằng `gh auth login` để hiện Publish và Revoke trong menu SSH.

1. Chọn _Setup > Security > SSH > Publish SSH Key to GitHub_ trên mỗi máy tính, hoặc chạy `omarchy security ssh publish`. Nó tạo khóa nếu chưa có, sao chép nó, và mở trang GitHub để thêm nó. Đặt tiêu đề cho nó bằng tên của máy tính, để bạn có thể phân biệt chúng. Đó cũng là điều cho phép bạn `git push` qua SSH.
2. Trên một máy tính bạn muốn đăng nhập vào, chọn _Setup > Security > SSH > Allow SSH Logins_ và chọn lấy các khóa của bạn từ GitHub.
3. Khi bạn thêm hoặc loại bỏ một máy tính, chọn _Setup > Security > SSH > Sync SSH Keys from GitHub_ (hoặc chạy `omarchy security ssh sync`) trên những máy bạn đăng nhập vào. Nó thêm các khóa đã xuất bản kể từ đó và xóa những khóa bạn đã xóa khỏi GitHub. Các khóa bạn tự thêm bằng tay sẽ được để yên. Mỗi tài khoản được ghim vào ID tài khoản GitHub của nó, nên nếu một người khác từng chiếm tên người dùng của bạn, quá trình đồng bộ sẽ từ chối thay vì để khóa của họ vào. Sau khi đổi tên tài khoản của chính bạn, hãy đồng bộ tên mới.

Để loại bỏ một máy tính, hoặc cắt quyền của một máy bạn đã mất, chọn _Setup > Security > SSH > Revoke SSH Key on GitHub_ (hoặc chạy `omarchy security ssh revoke`). Nó mở trang GitHub chứa các khóa của bạn và hiện dấu vân tay của máy tính này, để bạn có thể xóa đúng khóa, rồi đồng bộ như ở bước 3. Nếu bạn xóa khóa cuối cùng trên tài khoản GitHub của mình, quá trình đồng bộ sẽ từ chối thay vì khóa bạn ở ngoài, nên hãy tự tay xóa dòng `github:` của nó khỏi `~/.ssh/authorized_keys`.

Nếu mọi khóa trên một tài khoản đã đồng bộ đều đã có các giới hạn SSH cục bộ, quá trình đồng bộ sẽ ghi ID tài khoản GitHub của nó trong một bình luận `# omarchy-ssh-sync` trong `~/.ssh/authorized_keys`. Xóa bình luận đó để ngừng đồng bộ trong khi vẫn giữ các khóa bị giới hạn của bạn.

GitHub xóa các khóa chưa được dùng với nó trong một năm. Một máy tính chỉ từng đăng nhập vào các máy tính khác của bạn sẽ bị loại ra theo cách đó, và lần đồng bộ tiếp theo sẽ xóa quyền truy cập của nó.

## SSH agent

Trên một máy tính có TPM, Omarchy chạy một SSH agent ngay khi cài xong: TPM agent, thứ giữ khóa của máy tính này. Các khóa khác bạn thêm bằng `ssh-add` sẽ đi tiếp đến agent riêng của OpenSSH phía sau nó, nên một agent phục vụ cả hai, và bạn nhập cụm mật khẩu của một khóa một lần cho mỗi lần đăng nhập.

Nếu trước đây bạn đã thiết lập agent gcr cũ hơn, Omarchy đã để yên nó. Chọn _Setup > Security > SSH > Switch SSH to TPM_ để chuyển sang, rồi đăng xuất và đăng nhập lại. Nó tạo khóa của máy tính này, và nếu `~/.ssh/config` gửi ssh đến gcr, nó sẽ trỏ dòng đó đến TPM agent và giữ tệp cũ dưới tên `~/.ssh/config.bak`. Chạy `ssh-add path/to/private-key` sau mỗi lần đăng nhập để mở khóa một khóa mà gcr từng mở khóa từ keyring của bạn.

Nếu bạn dùng 1Password cho SSH, dòng `IdentityAgent` của nó trong `~/.ssh/config` sẽ gửi ssh vượt qua khóa của máy tính này, và `omarchy security ssh key` sẽ nói như vậy. Xóa dòng đó để dùng khóa TPM, hoặc giữ cả hai: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` cho thấy cách để TPM agent cũng đến được các khóa của 1Password.

## Tường lửa

Tường lửa được bật theo mặc định và chặn mọi lưu lượng đến, với một vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Port 53317 | Chia sẻ tệp bằng [LocalSend](https://localsend.org/) |
| Multicast DNS (port 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và UPnP discovery | Các cho phép tiêu chuẩn của UFW, bao gồm việc nhận một địa chỉ từ router của bạn |
| Các truy vấn DNS từ các container Docker | Chỉ được chấp nhận tại địa chỉ cầu nối Docker (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho các container của nó |

Còn hai thứ nữa bị khóa mà bạn có thể mong đợi là mở:

- **SSH tắt** cho đến khi bạn bật nó qua _Setup > Security > SSH > Allow SSH Logins_, việc này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ khi đó mới mở port 22 (bị giới hạn tốc độ để chống brute force). _Stop SSH Logins_ trong cùng menu sẽ tắt nó lại.
- **Docker không thể vô tình mở các cổng ra thế giới.** Omarchy dùng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ các container của bạn không bị lộ ra.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho lưu trữ core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của riêng nó. Bạn có thể cài phần mềm từ AUR, nhưng bản cài đặt cơ bản không làm vậy. Chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.

Cơ sở hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror Arch) được lưu trữ trên CDN của Cloudflare, phía sau lớp bảo vệ DDoS của nó, thứ giữ cho nó luôn sẵn sàng. Mọi thứ đều được ký, xem [khóa ký](#signing-keys).

## Bàn giao một chiếc máy bạn đã dùng

Nếu bạn đang bàn giao máy của mình cho một người khác, bạn không phải cài lại nó. Chạy _Remove > Factory Reset_ trong menu Omarchy, gõ `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại.

Việc đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, vứt bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: các kết nối mạng, host keys, và tất cả. Thứ hiện lên lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng cho chủ mới của nó nhập tên của riêng họ và một mật khẩu, thứ cũng mở khóa ổ đĩa nếu nó được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [snapshot](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, nên nó chỉ có sẵn trên các máy được cài từ ISO Omarchy.
- Factory reset không phải là xóa an toàn. Trên một ổ đĩa không được mã hóa nó xóa các tệp của bạn, và trên một ổ đĩa được mã hóa nó đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy dùng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, hãy [tắt nó](#turn-off-secure-boot) trước khi reset. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, nên chủ tiếp theo của nó sẽ thiết lập Secure Boot từ đầu.

## Khóa Ký

Mọi ISO và gói Omarchy đều được ký, nên bạn có thể kiểm tra rằng thứ bạn đã tải xuống là thứ Omarchy đã xuất bản. Khóa công khai cho mọi chữ ký ISO và các gói kho lưu trữ Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách mọi thay đổi khóa trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của phiên bản Trung Quốc bắt đầu bằng `omarchy-cn` thay vì vậy, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel được ký trước khi nó khởi động chúng, nên không có thứ gì đã bị can thiệp có thể tải khi khởi động. Bạn không cần nó cho việc dùng hằng ngày, nhưng một số trò chơi cần, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết PC Intel và AMD, và trên các máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như các máy tính xách tay Snapdragon được hỗ trợ). Nó không có sẵn trên các máy Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, hoặc các máy ARM không có TPM 2.0 hoặc không có quản lý khóa UEFI Secure Boot. ZBook cần một cách giải quyết cho giấc ngủ xung đột với Secure Boot.

Cách dễ nhất để thiết lập nó là _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`), thứ hướng dẫn bạn qua mọi thứ bên dưới và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không có ở đó, Secure Boot không có sẵn trên bản cài đặt này. Các bước bên dưới là cùng một việc được làm bằng tay.

Một số bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết lập firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào đó.

### Trước khi bạn bắt đầu

Hãy biết bạn từ bỏ những gì:

- Ngủ đông không hoạt động trong khi Secure Boot đang bật.
- Một số snapshot cũ hơn không thể được khôi phục.

Rồi kiểm tra từng điều này:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật chưa?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đã bật chưa?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường được gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, thứ rào lại những gì các thiết bị có thể chạm tới trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép bạn. Một số máy tính xách tay, như nhiều Razer Blades, không cho phép, và chưa thể dùng Secure Boot.
- **Vẫn đang ở trên Limine với một đĩa MBR?** Trước khi Omarchy có thể chuyển sang systemd-boot cho Secure Boot, đĩa giữ phân vùng hệ thống EFI của bạn phải dùng GPT. Việc chuyển đổi dừng lại trước khi thực hiện thay đổi nếu nó tìm thấy MBR (`dos`).
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải dùng menu thay vì các bước bên dưới, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Việc đó mất hai lần khởi động lại và không thể hoàn tác. Việc chuyển đổi xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi menu khởi động, nên hãy chắc chắn menu khởi động riêng của máy tính bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy sửa nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại việc kiểm tra.

2. Nếu bạn đã thiết lập Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua đến bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với bất cứ ai quản lý những khóa đó. Việc xóa chúng có thể khiến một hệ điều hành khác ngừng khởi động. Nếu không, khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup`, xóa mọi khóa Secure Boot như được cho thấy trong bảng bên dưới, rồi lưu và thoát.

3. Quay lại Omarchy, đăng ký các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới đăng ký một lần (kể cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiện **Platform Key: Not Enrolled**, hãy thoát mà không lưu, đăng ký lại một lần nữa, rồi bật **Secure Boot** trong UEFI. Trên các mẫu khác, khởi động lại bình thường.

4. Hầu hết máy tính tự bật Secure Boot sau việc này. Nếu máy của bạn không làm vậy, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng đều phải nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Chọn tùy chọn xóa **tất cả** các khóa. Không chọn **Restore Factory Keys**, **Reset All Keys**, hoặc **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu, nên hãy kiểm tra sách hướng dẫn của máy tính bạn nếu bạn không tìm thấy nó.

| Thương hiệu | Nơi tìm nó |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, rồi **Delete All Keys**. Để Custom Mode bật. Trên các mẫu có menu _Security_ InsydeH2O (chẳng hạn như XPS 13 DX13260), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, rồi dưới _Expert Key Management_ bật **Custom Mode** và đặt **Delete all Keys** thành **YES**; chấp nhận bất kỳ mã xác nhận nào hiện lên khi khởi động lại. Xem [Khắc phục sự cố](#troubleshooting). Nếu màn hình vẫn đen khi khởi động sau đó trên một máy tính để bàn có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa hết chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, rồi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, rồi xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Để **Enforce Secure Boot** bật. |

### Windows và BitLocker

BitLocker là mã hóa đĩa của Windows, và nó có thể yêu cầu khóa khôi phục của nó khi thiết lập khởi động thay đổi. Nên nếu bạn cũng dùng Windows với BitLocker, hãy tạm dừng nó trong khi bạn thiết lập Secure Boot. (Tạm dừng là đủ ở đây. Cài đặt Omarchy bên cạnh Windows thì khác: cho việc đó, BitLocker phải được [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Trước tiên, lưu khóa khôi phục 48 chữ số của bạn ở một nơi khác ngoài máy tính này. Rồi, trước khi thay đổi bất kỳ cài đặt UEFI nào, mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, khởi động Windows từ menu khởi động riêng của máy tính bạn và chạy điều này trong một terminal administrator.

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

4. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách khắc phục |
|---|---|
| Việc kiểm tra nhắc đến các module DKMS | Các module DKMS là các driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải chúng. Xóa gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay thế nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Cho các tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| TPM 2.0 bị thiếu | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có một cài đặt ngân hàng PCR, chọn **SHA-256**. |
| IOMMU không có sẵn | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Một lỗi khóa `immutable` trong khi đăng ký | Firmware của bạn có thể chỉ đã xóa một khóa. Nếu bạn đang thiết lập với các khóa mới, hãy dùng tùy chọn xóa **tất cả** các khóa Secure Boot. |
| Thiết lập cứ yêu cầu bạn xóa các khóa, hoặc UEFI chỉ cung cấp **Audit Mode** | Trên firmware Dell bị ảnh hưởng, xóa mọi khóa Secure Boot và chọn **Audit Mode** trong UEFI. Trên firmware InsydeH2O của XPS 13 DX13260 (tab _Security_), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, rồi dưới _Expert Key Management_ đặt **Custom Mode** thành **Enabled** và **Delete all Keys** thành **YES**, và chấp nhận mã xác nhận hiện lên khi khởi động lại. Việc thực thi Secure Boot vẫn tắt trong khi firmware ở Audit Mode. Khởi động Omarchy và mở _Setup > Security > Secure Boot_. Chọn **Re-enroll Secure Boot keys** nếu được cung cấp, rồi xác nhận **Enable Secure Boot now?** và làm theo hướng dẫn khởi động lại của trình hướng dẫn. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Một lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, cài lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, chạy `sudo pacman -S systemd-boot-omarchy-signed`. Rồi chạy `sudo omarchy boot rebuild`. Không dùng `sbctl sign` trên các tệp của Omarchy. |
| Factory reset hoặc khôi phục snapshot từ chối chạy | Hãy [tắt Secure Boot](#turn-off-secure-boot) trước. |
