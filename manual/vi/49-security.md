# Bảo mật

Omarchy cực kỳ nghiêm túc về bảo mật. Đây là hệ điều hành mà bạn có thể dùng để làm _Việc Thực_ trong _Thế Giới Thực_, nơi việc mất laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Ngay từ đầu, bạn không cần thiết đặt gì cả:

- **ISO Omarchy hiện tại mã hóa hệ thống và các tệp của bạn.** Nó dùng LUKS, công nghệ mã hóa đĩa tiêu chuẩn của Linux. Mật khẩu đĩa của bạn bảo vệ các tệp nếu máy tính bị mất hoặc bị đánh cắp. Các bản cài cũ hơn có thể đã được thiết đặt mà không có mã hóa.
- **Tường lửa đã bật.** Mọi lưu lượng đến đều bị chặn, ngoại trừ một ít mà mạng gia đình cần. Xem [tường lửa](#the-firewall).
- **Các bản vá bảo mật đến nhanh.** Arch, bản phân phối mà Omarchy dựa trên, là một bản phân phối rolling, nên bản vá cho bất kỳ lỗ hổng nào cũng có ngay khi nó được đóng gói. Chạy `omarchy update` và bạn sẽ có nó.
- **Phần mềm của bạn đến từ một danh sách ngắn các nguồn.** Xem [phần mềm của bạn đến từ đâu](#where-your-software-comes-from).

Phần còn lại của chương này là những gì bạn có thể thay đổi: mật khẩu của bạn, khi nào máy yêu cầu chúng, cách bàn giao một máy, và Secure Boot. Về đăng nhập bằng vân tay và FIDO2, xem [xác thực phần cứng](38-hardware-authentication.md).

## Đổi mật khẩu của bạn

Một bản cài đã mã hóa có hai mật khẩu: một mật khẩu mở khóa ổ đĩa lúc khởi động, mật khẩu còn lại dùng cho đăng nhập và `sudo`. Lúc thiết đặt, chúng được đặt giống nhau, và _Update > Password_ trong menu Omarchy (`Super + Space`) đổi cả hai cùng nhau, nên chúng vẫn giống nhau. Nó yêu cầu mật khẩu ổ đĩa hiện tại, rồi mật khẩu mới, đổi mật khẩu của ổ đĩa, rồi đặt mật khẩu đăng nhập của bạn cho khớp.

- Trên máy không có mã hóa ổ đĩa, nó chỉ đổi mật khẩu đăng nhập của bạn.
- Nếu việc đổi bị gián đoạn, hãy chạy lại _Update > Password_. Nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất việc đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó.
- Để đổi mật khẩu của một ổ đĩa đã mã hóa khác, chạy `omarchy drive password` trong một terminal.

## sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một đoạn dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ bật tính năng đó, và nó vẫn bật, kể cả qua các lần khởi động lại, cho đến khi bạn tắt nó. Một biểu tượng cảnh báo, màu đỏ trong hầu hết các theme, nằm cạnh các chỉ báo khác trên thanh trên cùng trong suốt thời gian đó. Nhấp vào nó, hoặc chạy lại lệnh đó, để tắt sudo không cần mật khẩu. Từ một terminal, lệnh đó là `omarchy security passwordless sudo`.

Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết lỗi đó trước khi thử lại: một lỗi không có nghĩa là sudo không cần mật khẩu đã tắt.

Hãy tỉnh táo về điều này: khi nó đang bật, bất cứ thứ gì chạy dưới người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không bị hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Khóa đĩa

Trên máy tính có chip bảo mật TPM 2.0, _Setup > Security > Disk Lock_ gắn ổ đĩa đã mã hóa của bạn với máy tính này. Bạn vẫn nhập cùng một mật khẩu đĩa lúc khởi động, nhưng nó chỉ hoạt động cùng với chip, nên ai đó lấy ổ đĩa ra, hoặc sao chép nó, cũng không thể mở nó chỉ bằng mật khẩu. Một bản cài mới thường tự bật tính năng này khi máy tính hỗ trợ nó, nhưng để nó tắt trên một ổ đĩa đã mã hóa mà bạn tự chuẩn bị.

Bật nó sẽ cho bạn một khóa khôi phục, trừ khi ổ đĩa đã có một khóa. Hãy lưu nó trong trình quản lý mật khẩu của bạn: nó mở ổ đĩa nếu chip bị đặt lại hoặc thay thế. Chọn Disk Lock lần nữa để tắt nó, việc bạn nên làm trước khi chuyển ổ đĩa sang máy tính khác hoặc thay bo mạch chủ. Trong một terminal, `omarchy security tpm` làm điều tương tự.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy ở xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa ổ đĩa vào ảnh khởi động, nên máy khởi động thẳng vào desktop của bạn. Thức dậy từ chế độ ngủ cũng ngừng yêu cầu mật khẩu của bạn. Nó vẫn bật, với một biểu tượng cảnh báo trên thanh trên cùng, cho đến khi bạn nhấp vào biểu tượng đó hoặc chạy lại nó để tắt, việc này sẽ xóa khóa khỏi ổ đĩa.

Khi nó đang bật, mã hóa không còn bảo vệ máy trước ai đó lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần nó. (Về các bản cài không cần giám sát cho những máy như vậy, xem [cài đặt không giám sát](06-unattended-installs.md).)

## Khóa SSH

Mọi máy tính có TPM, chip bảo mật được tích hợp trong hầu hết laptop từ năm 2016, đều có thể có một khóa SSH riêng, gắn với chip đó. Không có bí mật nào bị sao chép giữa các máy tính của bạn, và mất một laptop có nghĩa là xóa một khóa. Chạy `omarchy security ssh key` để xem khóa công khai của máy tính này. Lần đầu tiên, nó tạo một khóa.

Khóa hoạt động mà không cần passphrase hay lời nhắc, và tệp của nó vô dụng trên bất kỳ máy nào khác, nên nó không thể bị sao chép đi và dùng ở nơi khác. Một chương trình chạy dưới người dùng của bạn trên máy tính này vẫn có thể dùng nó khi nó đang chạy. Khóa TPM là ECDSA, không phải Ed25519, mà cả GitHub và OpenSSH đều chấp nhận.

Một máy tính không có TPM, chẳng hạn như Mac dùng Apple Silicon, sẽ không nhận được khóa từ Omarchy. Hãy mang khóa của riêng bạn, có passphrase.

Để dùng khóa giữa các máy tính của bạn, đăng nhập bằng `gh auth login` để hiển thị Publish và Revoke trong menu SSH.

1. Chọn _Setup > Security > SSH > Publish Key to GitHub_ trên mỗi máy tính, hoặc chạy `omarchy security ssh publish`. Nó tạo khóa nếu chưa có, sao chép nó, và mở trang GitHub để thêm nó. Đặt tiêu đề cho nó bằng tên của máy tính, để bạn phân biệt được chúng. Đó cũng là điều cho phép bạn `git push` qua SSH.
2. Trên một máy tính bạn muốn đăng nhập vào, chọn _Setup > Security > SSH > Allow Logins_ và chọn lấy các khóa của bạn từ GitHub.
3. Khi bạn thêm hoặc loại bỏ một máy tính, chọn _Setup > Security > SSH > Sync Keys from GitHub_ (hoặc chạy `omarchy security ssh sync`) trên những máy bạn đăng nhập vào. Nó thêm các khóa đã được xuất bản kể từ đó và xóa những khóa bạn đã xóa khỏi GitHub. Các khóa bạn thêm bằng tay được để nguyên. Mỗi tài khoản được ghim với GitHub account ID của nó, nên nếu người khác chiếm tên người dùng của bạn, việc đồng bộ sẽ từ chối thay vì để khóa của họ vào. Sau khi đổi tên tài khoản của chính bạn, hãy đồng bộ tên mới.

Để loại bỏ một máy tính, hoặc cắt quyền của một máy bạn đã mất, chọn _Setup > Security > SSH > Revoke Key on GitHub_ (hoặc chạy `omarchy security ssh revoke`). Nó mở trang GitHub chứa các khóa của bạn và hiển thị dấu vân tay của máy tính này, để bạn xóa đúng khóa, rồi đồng bộ như ở bước 3. Nếu bạn xóa khóa cuối cùng trên tài khoản GitHub của mình, việc đồng bộ sẽ từ chối thay vì khóa bạn ở ngoài, nên hãy xóa dòng `github:` của nó khỏi `~/.ssh/authorized_keys` bằng tay.

Nếu mọi khóa trên một tài khoản đã đồng bộ đều đã có các hạn chế SSH cục bộ, việc đồng bộ sẽ ghi GitHub account ID của nó trong một chú thích `# omarchy-ssh-sync` trong `~/.ssh/authorized_keys`. Xóa chú thích đó để ngừng đồng bộ trong khi vẫn giữ các khóa bị hạn chế của bạn.

GitHub xóa các khóa không được dùng với nó trong một năm. Một máy tính chỉ đăng nhập vào các máy tính khác của bạn sẽ bị loại theo cách đó, và lần đồng bộ tiếp theo sẽ xóa quyền truy cập của nó.

## SSH agent

Trên một máy tính có TPM, Omarchy chạy một SSH agent ngay từ đầu: TPM agent, thứ giữ khóa của máy tính này. Các khóa khác bạn thêm bằng `ssh-add` sẽ đi tiếp đến agent riêng của OpenSSH phía sau nó, nên một agent phục vụ cả hai, và bạn nhập passphrase của một khóa một lần cho mỗi lần đăng nhập.

Nếu trước đây bạn đã thiết đặt gcr agent cũ hơn, Omarchy để nó nguyên. Chọn _Setup > Security > SSH > Switch to TPM_ để chuyển sang, rồi đăng xuất và đăng nhập lại. Nó tạo khóa của máy tính này, và nếu `~/.ssh/config` gửi ssh đến gcr, nó sẽ trỏ dòng đó đến TPM agent và giữ tệp cũ dưới dạng `~/.ssh/config.bak`. Chạy `ssh-add path/to/private-key` sau mỗi lần đăng nhập để mở khóa một khóa mà gcr từng mở khóa từ keyring của bạn.

Nếu bạn dùng 1Password cho SSH, dòng `IdentityAgent` của nó trong `~/.ssh/config` gửi ssh vượt qua khóa của máy tính này, và `omarchy security ssh key` sẽ nói như vậy. Xóa dòng đó để dùng khóa TPM, hoặc giữ cả hai: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` cho thấy cách để TPM agent tiếp cận được cả các khóa của 1Password.

## Tường lửa

Tường lửa bật theo mặc định và chặn mọi lưu lượng đến, với vài ngoại lệ:

| Được phép vào | Lý do |
| --- | --- |
| Cổng 53317 | Chia sẻ tệp [LocalSend](https://localsend.org/) |
| Multicast DNS (cổng 5353) | Cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau. Nó cũng thông báo tên máy tính của bạn ở đó. |
| Ping, DHCP, và khám phá UPnP | Các cho phép tiêu chuẩn của UFW, bao gồm việc nhận một địa chỉ từ router của bạn |
| Các truy vấn DNS từ các container Docker | Chỉ được chấp nhận tại địa chỉ Docker bridge (172.17.0.1), trình phân giải riêng của máy tính, từ các dải địa chỉ riêng mà Docker cấp cho các container của nó |

Hai thứ nữa bị khóa mà bạn có thể mong đợi là mở:

- **SSH đã tắt** cho đến khi bạn bật nó qua _Setup > Security > SSH > Allow Logins_, việc này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (giới hạn tốc độ để chống brute force). _Stop Logins_ trong cùng menu tắt nó lại.
- **Docker không thể vô tình mở cổng ra thế giới.** Omarchy dùng thiết đặt [ufw-docker](https://github.com/chaifeng/ufw-docker) để giữ các container của bạn không bị lộ.

## Phần mềm của bạn đến từ đâu

Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Omarchy Package Repository của chính nó. Các trình cài đặt trình duyệt và trình soạn thảo tích hợp cũng dùng các kho này. Bạn vẫn có thể cài phần mềm từ AUR bằng _Install > AUR_.

Hạ tầng phân phối của Omarchy (các ISO, các gói Omarchy, mirror Arch) được lưu trữ trên CDN của Cloudflare, phía sau lớp bảo vệ DDoS của nó, giúp nó luôn sẵn sàng. Mọi thứ đều được ký, xem [khóa ký](#signing-keys).

## Bàn giao một máy bạn đã dùng

Nếu bạn bàn giao máy của mình cho người khác, bạn không phải cài lại nó. Chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa của bạn nếu được hỏi, và khởi động lại.

Việc đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, vứt bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy: các kết nối mạng, host keys, và tất cả. Thứ quay lại là trình hướng dẫn thiết đặt từ lần khởi động đầu tiên, sẵn sàng cho chủ mới của nó nhập tên và mật khẩu của riêng họ, mật khẩu này cũng mở khóa ổ đĩa nếu nó được mã hóa.

Ba điều cần biết trước:

- Nó hoạt động bằng cách khôi phục [snapshot](48-system-snapshots.md) cơ sở mà trình cài đặt chụp, nên nó chỉ có trên các máy được cài từ ISO Omarchy.
- Đặt lại về trạng thái nhà máy không phải là xóa an toàn. Trên một ổ đĩa không mã hóa, nó xóa các tệp của bạn, và trên một ổ đĩa đã mã hóa, nó đổi mật khẩu mà không mã hóa lại những gì đã ở đó. Nếu dữ liệu nhạy cảm, hãy dùng quy trình xóa an toàn của nhà sản xuất ổ đĩa trước khi cài lại và bàn giao máy.
- Nếu bạn đã bật Secure Boot, [tắt nó](#turn-off-secure-boot) trước khi đặt lại. Một máy đã được chuyển sang systemd-boot cho Secure Boot sẽ quay lại bootloader gốc của nó, nên chủ tiếp theo của nó thiết đặt Secure Boot từ đầu.

## Khóa ký

Mọi ISO và gói Omarchy đều được ký, nên bạn có thể kiểm tra rằng thứ bạn tải xuống là thứ Omarchy đã xuất bản. Khóa công khai cho mọi chữ ký ISO và các gói của repo Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kiểm tra tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa nó, và là cách mọi thay đổi khóa trong tương lai đến được máy của bạn.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, hoặc `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Các ISO của bản China bắt đầu bằng `omarchy-cn` thay vào đó, như `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot khiến máy tính của bạn kiểm tra rằng bootloader (chương trình nhỏ khởi động Omarchy) và kernel đã được ký trước khi khởi động chúng, nên không có gì bị can thiệp có thể tải lúc khởi động. Bạn không cần nó cho việc dùng hàng ngày, nhưng một số trò chơi cần nó, như [Fortnite](23-gaming.md#fortnite).

Nó hoạt động trên hầu hết PC Intel và AMD, và trên các máy UEFI ARM64 có TPM 2.0, ARM SMMU, và kernel ARM64 đã ký (`linux-omarchy-efi-signed`, chẳng hạn như các laptop Snapdragon được hỗ trợ). Nó không có trên Mac, Raspberry Pi, Steam Deck, hoặc các máy ARM không có TPM 2.0 hoặc quản lý khóa UEFI Secure Boot.

Cách dễ nhất để thiết đặt nó là _Setup > Security > Secure Boot_ trong menu Omarchy (`Super + Space`), thứ hướng dẫn bạn qua quá trình thiết đặt và mở lại sau mỗi lần khởi động lại. Nếu mục menu đó không có ở đó, Secure Boot không có trên bản cài này. Các bước dưới đây là cùng một việc được làm bằng tay. Trên các bo mạch MSI, cũng hãy kiểm tra firmware preset ở bước 4 của [Bật Secure Boot](#turn-on-secure-boot).

Một số bước diễn ra trong cài đặt UEFI của bạn, màn hình thiết đặt firmware từng được gọi là BIOS. `systemctl reboot --firmware-setup` khởi động lại thẳng vào đó.

### Trước khi bắt đầu

Biết bạn từ bỏ điều gì:

- Chế độ ngủ đông không hoạt động khi Secure Boot đang bật.
- Một số snapshot cũ hơn không thể được khôi phục.

Rồi kiểm tra từng điều sau:

- **Windows với BitLocker?** [Tạm dừng BitLocker](#windows-and-bitlocker) trước khi thay đổi bất cứ điều gì trong cài đặt UEFI của bạn.
- **Đã cập nhật chưa?** Chạy `omarchy update` và khởi động lại nếu nó yêu cầu bạn.
- **TPM 2.0 và IOMMU đã bật chưa?** Trong cài đặt UEFI của bạn, bật **TPM 2.0**, chip bảo mật trong máy tính của bạn (thường được gọi là Intel PTT hoặc AMD fTPM), và **IOMMU**, thứ rào chắn những gì các thiết bị có thể tiếp cận trong bộ nhớ (Intel VT-d hoặc AMD-Vi).
- **Bạn có thể xóa các khóa Secure Boot không?** Cài đặt UEFI của bạn phải cho phép bạn. Một số laptop, như nhiều Razer Blade, không cho phép, và chưa thể dùng Secure Boot.
- **Vẫn dùng Limine với một đĩa MBR?** Trước khi Omarchy có thể chuyển sang systemd-boot cho Secure Boot, đĩa chứa phân vùng hệ thống EFI của bạn phải dùng GPT. Việc chuyển sẽ dừng trước khi thực hiện thay đổi nếu nó thấy MBR (`dos`).
- **Bootloader nào?** Chạy `omarchy boot backend`. Nếu nó nói `limine`, bạn phải dùng menu thay vì các bước dưới đây, vì nó trước tiên chuyển máy tính của bạn sang systemd-boot, bootloader mà Secure Boot cần. Việc đó mất hai lần khởi động lại và không thể hoàn tác. Việc chuyển xóa các snapshot cũ hơn của bạn, và Windows có thể biến mất khỏi menu khởi động, nên hãy đảm bảo menu khởi động riêng của máy tính bạn có thể khởi động Windows trước khi bạn bắt đầu.

### Bật Secure Boot

1. Kiểm tra xem máy tính của bạn đã sẵn sàng chưa.

   ```bash
   sudo omarchy boot secure --check
   ```

   Nếu nó không in ra gì, bạn đã sẵn sàng. Nếu nó báo một vấn đề, hãy sửa nó (xem [Khắc phục sự cố](#troubleshooting)) và chạy lại kiểm tra.

2. Nếu bạn đã thiết đặt Omarchy Secure Boot và giữ các khóa của nó, hoặc bạn quản lý các khóa của mình bằng `sbctl`, hãy bỏ qua đến bước 3. Nếu bạn dựa vào các khóa Secure Boot tùy chỉnh khác, hãy dừng ở đây và kiểm tra với người quản lý các khóa đó. Thay đổi chúng có thể khiến một hệ điều hành khác ngừng khởi động. Nếu không, khởi động lại vào cài đặt UEFI của bạn bằng `systemctl reboot --firmware-setup` và làm theo các bước cho firmware của bạn dưới đây để vào Setup Mode. Lưu các thay đổi cuối cùng của bạn và khởi động Omarchy.

3. Quay lại Omarchy, đăng ký các khóa Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Trên Snapdragon X2 HP OmniBook Ultra 14, khởi động lại thẳng vào cài đặt UEFI bằng `systemctl reboot --firmware-setup` và đặt **Secure Boot** thành **Enabled** trước khi khởi động Omarchy. Trong lần khởi động đầu tiên ngay sau **Clear All Secure Boot Keys**, firmware HP có thể xóa các khóa mới đăng ký một lần (kể cả khi vào UEFI trực tiếp); nếu UEFI vẫn hiển thị **Platform Key: Not Enrolled**, hãy thoát mà không lưu, đăng ký lại một lần nữa, rồi bật **Secure Boot** trong UEFI. Trên các mẫu khác, khởi động lại bình thường.

4. Hầu hết máy tính tự bật Secure Boot sau việc này. Nếu máy của bạn không tự bật, hãy bật nó trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**.

   Trên các bo mạch MSI, nếu cài đặt UEFI của bạn có tùy chọn **Secure Boot Preset**, hãy đảm bảo nó được đặt thành **Maximum Security**, kể cả khi Secure Boot tự bật. Làm việc này trước khi tiếp tục BitLocker nếu bạn đã tạm dừng nó. Preset **Hardware/OS Compatibility** có thể cho phép các thành phần khởi động không đạt kiểm tra chữ ký.

5. Kiểm tra rằng nó đang hoạt động. Mọi dòng đều nên nói `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Xóa các khóa Secure Boot

Dùng các bước cho firmware của bạn để vào Setup Mode. Trên các thương hiệu khác, chọn tùy chọn xóa **tất cả** các khóa Secure Boot. Chỉ chọn **Restore Factory Keys** khi các bước đó yêu cầu nó. Tránh **Reset All Keys** và **Reset BIOS Defaults**. Tên menu khác nhau giữa các mẫu, nên hãy kiểm tra sách hướng dẫn của máy tính nếu bạn không tìm thấy tùy chọn.

| Thương hiệu | Tìm ở đâu |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: bật **Custom Mode**, rồi **Delete All Keys**. Để Custom Mode bật. Trên các mẫu có menu _Security_ của InsydeH2O (chẳng hạn như XPS 13 DX13260), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, rồi trong _Expert Key Management_ bật **Custom Mode** và đặt **Delete all Keys** thành **YES**; chấp nhận bất kỳ mã xác nhận nào hiển thị khi khởi động lại. Xem [Khắc phục sự cố](#troubleshooting). Nếu màn hình vẫn đen lúc khởi động sau đó trên một desktop có card đồ họa, hãy cắm màn hình vào bo mạch chủ thay vào đó. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Trên một số mẫu, **Reset to Setup Mode** không xóa tất cả chúng. |
| **ASUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, tắt **Provision Factory Default Keys**, rồi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Reset to Setup Mode_. Trả lời không nếu nó đề nghị **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: đặt **Secure Boot Mode** thành **Custom**, rồi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (hoặc _Boot Options_ trên OmniBook): **Clear All Secure Boot Keys**, rồi xác nhận khi bạn khởi động lại. |
| **Framework** | _Security > Secure Boot > PK Options_: chỉ xóa **Platform Key (PK)**. Để **Enforce Secure Boot** nguyên như vậy trong khi xóa PK. Tránh **Erase all Secure Boot Settings**, thứ có thể ẩn trạng thái Secure Boot khỏi Linux trên firmware bị ảnh hưởng. Nếu bạn đã xóa các khóa, tắt **Enforce Secure Boot**, chọn **Restore Secure Boot to Factory Settings**, rồi lưu và khởi động Omarchy một lần. Quay lại firmware để xóa PK và để **Enforce Secure Boot** tắt cho đến khi Omarchy đăng ký các khóa của nó. Sau khi đăng ký và khởi động lại, bật lại **Enforce Secure Boot** trong UEFI nếu Secure Boot vẫn tắt. |

### Windows và BitLocker

BitLocker là mã hóa đĩa của Windows, và nó có thể yêu cầu khóa khôi phục của nó khi thiết đặt khởi động thay đổi. Vì vậy nếu bạn cũng dùng Windows với BitLocker, hãy tạm dừng nó trong khi bạn thiết đặt Secure Boot. (Tạm dừng là đủ ở đây. Cài Omarchy bên cạnh Windows thì khác: với việc đó, BitLocker phải được [tắt hoàn toàn](04-dual-boot-install.md#bitlocker).)

Trước tiên, lưu khóa khôi phục 48 chữ số của bạn ở nơi nào đó không phải máy tính này. Rồi, trước khi thay đổi bất kỳ cài đặt UEFI nào, mở một terminal với quyền administrator trong Windows và chạy:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Khi bạn sẵn sàng bật lại BitLocker, khởi động Windows từ menu khởi động riêng của máy tính và chạy lệnh này trong một terminal administrator.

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

4. Nếu bạn đã tạm dừng BitLocker, khởi động vào Windows và [bật lại nó](#windows-and-bitlocker).

### Khắc phục sự cố

| Vấn đề | Cách sửa |
|---|---|
| Kiểm tra nhắc đến các module DKMS | Các module DKMS là các driver mà máy tính của bạn tự xây dựng, và Secure Boot không thể tải chúng. Xóa gói `-dkms` mà nó nêu tên và thư mục còn sót lại của nó trong `/var/lib/dkms`, hoặc thay nó bằng phiên bản đã ký của Omarchy, chẳng hạn như `linux-omarchy-nvidia-open` cho `nvidia-open-dkms`. Đối với tay cầm Xbox, chạy `omarchy install gaming xbox-controllers`. Các driver đã ký cần `linux-omarchy` là kernel duy nhất của bạn, và không bị giữ lại khỏi các bản cập nhật. |
| Thiếu TPM 2.0 | Bật **TPM 2.0** (Intel PTT hoặc AMD fTPM) trong cài đặt UEFI của bạn. Nếu có cài đặt PCR bank, chọn **SHA-256**. |
| IOMMU không có | Bật **Intel VT-d** hoặc **AMD-Vi** trong cài đặt UEFI của bạn. |
| `iommu.passthrough=0 missing or overridden` | Chạy `sudo omarchy boot rebuild` và khởi động lại. |
| Lỗi khóa `immutable` trong lúc đăng ký | Một khóa firmware hiện có có thể đang chặn việc đăng ký. Nếu bạn đang thiết đặt với các khóa mới, hãy làm theo [hướng dẫn cho firmware của bạn](#clearing-secure-boot-keys) để vào Setup Mode. |
| Quá trình thiết đặt liên tục yêu cầu bạn xóa các khóa, hoặc UEFI chỉ cung cấp **Audit Mode** | Trên firmware Dell bị ảnh hưởng, xóa tất cả các khóa Secure Boot và chọn **Audit Mode** trong UEFI. Trên firmware InsydeH2O của XPS 13 DX13260 (tab _Security_), đặt **Secure Boot** thành **Enabled**, **Select Secure Mode** thành **Audit Mode**, rồi trong _Expert Key Management_ đặt **Custom Mode** thành **Enabled** và **Delete all Keys** thành **YES**, và chấp nhận mã xác nhận hiển thị khi khởi động lại. Việc thực thi Secure Boot vẫn tắt trong khi firmware ở Audit Mode. Khởi động Omarchy và mở _Setup > Security > Secure Boot_. Chọn **Re-enroll Secure Boot keys** nếu được cung cấp, rồi xác nhận **Enable Secure Boot now?** và làm theo hướng dẫn khởi động lại của trình hướng dẫn. |
| `SecureBoot=0` sau khi khởi động lại | Bật **Secure Boot** trong cài đặt UEFI của bạn. Trên các bo mạch ASUS, cũng đặt **OS Type** thành **Windows UEFI Mode**. |
| Lỗi `extra signature` | Một công cụ khác, chẳng hạn như `sbctl sign`, đã ký lại các tệp khởi động của Omarchy. Chạy `sudo omarchy boot secure status` và dùng `sudo sbctl remove-file <path>` cho mỗi đường dẫn được liệt kê trên dòng `sbctl tracking`. Nếu lỗi nêu tên kernel, cài lại nó bằng `sudo pacman -S linux-omarchy`. Nếu nó nêu tên loader, chạy `sudo pacman -S systemd-boot-omarchy-signed`. Rồi chạy `sudo omarchy boot rebuild`. Không dùng `sbctl sign` trên các tệp của Omarchy. |
| Đặt lại về trạng thái nhà máy hoặc khôi phục snapshot từ chối chạy | [Tắt Secure Boot](#turn-off-secure-boot) trước. |
