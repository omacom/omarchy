# Khắc phục sự cố

Chương này dành cho khi có thứ gì đó bị hỏng. Hãy tìm triệu chứng của bạn bên dưới. Đối với các câu hỏi "làm thế nào để...", hãy xem [Câu hỏi thường gặp](51-faq.md).

Nếu vấn đề của bạn không có ở đây, hãy chạy `omarchy debug` trong terminal. Chọn _Upload log_ và chia sẻ liên kết trong #omarchy-help trên [Discord](https://omarchy.org/discord). Nếu bạn đang ngoại tuyến, hãy chọn _Save in current directory_ và chia sẻ log khi bạn trực tuyến trở lại.

## Cài đặt và khởi động

### USB không khởi động được

Hãy tắt **Secure Boot** trong cài đặt UEFI của bạn (màn hình thiết lập firmware, còn gọi là BIOS) trước khi khởi động từ USB, nhưng vẫn để **TPM 2.0** bật. Trình cài đặt không thể khởi động khi Secure Boot đang bật. Bạn sẽ [thiết lập lại Secure Boot](49-security.md#secure-boot) sau khi Omarchy đã được cài đặt. Xem [Cài đặt Omarchy](02-getting-started.md).

### Tôi không gõ được mật khẩu đĩa lúc khởi động

Có lẽ bạn đang dùng bàn phím Bluetooth. Không thể nhập mật khẩu đĩa từ bàn phím đó lúc khởi động, cũng giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên PC. Hãy dùng bàn phím có dây hoặc dongle 2.4GHz. Xem [Cài đặt Omarchy](02-getting-started.md).

### Windows đã biến mất khỏi menu khởi động

Chạy `omarchy boot backend` để xem bạn đang dùng bootloader nào. Với `systemd-boot`, hãy giữ `Space` trong khi máy tính khởi động để hiển thị menu, và nếu Windows không được liệt kê, hãy chọn Windows Boot Manager từ menu khởi động riêng của máy tính thay thế. Với `limine`, hãy chạy `limine-scan` để thêm Windows. Xem [khởi động song song](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows yêu cầu khóa khôi phục BitLocker

Điều đó xảy ra khi Windows có BitLocker được khởi động từ menu khởi động của Omarchy. Hãy khởi động nó từ menu khởi động riêng của máy tính thay thế. Xem [khởi động song song](04-dual-boot-install.md#turning-bitlocker-back-on).

### Thiết lập Secure Boot thất bại hoặc báo lỗi

Xem [bảng khắc phục sự cố Secure Boot](49-security.md#troubleshooting).

## Cập nhật

### Một bản cập nhật đã làm hỏng hệ thống của tôi

Hãy khôi phục về snapshot được chụp ngay trước bản cập nhật: xem [snapshot hệ thống](48-system-snapshots.md). Nếu cách đó không khắc phục được, hãy chạy `omarchy debug`, chọn _Upload log_, và chia sẻ liên kết trong #omarchy-help trên [Discord](https://omarchy.org/discord). Phương án cuối cùng, `omarchy reinstall` sẽ cài lại mọi gói và cấu hình mặc định, và ghi đè các thay đổi cấu hình của riêng bạn. Xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

## Đăng nhập

### Mật khẩu của tôi bị từ chối khi đăng nhập hoặc dùng sudo

Có lẽ bạn đã gõ sai mười lần và bị khóa. Khóa sẽ tự hết sau hai phút.

Nếu bạn có một tài khoản quản trị viên khác, hãy nhấn `Ctrl + Alt + F2` để đăng nhập vào tài khoản đó tại console văn bản và chạy `sudo faillock --reset --user <your-username>`. Nếu không, hãy đợi khóa hết trước khi thử lại.

### Mật khẩu của tôi được chấp nhận, nhưng tôi lại quay về màn hình đăng nhập

Một tệp môi trường phiên bị hỏng có thể ngăn desktop khởi động ngay cả khi mật khẩu của bạn đúng. Điều này đặc biệt đáng kiểm tra sau khi chỉnh sửa `~/.config/uwsm/env.d/`.

Nhấn `Ctrl + Alt + F2`, đăng nhập bằng tên người dùng và mật khẩu thông thường của bạn, và kiểm tra nhật ký người dùng của lần khởi động hiện tại:

```bash
journalctl -b -t omarchy-session --no-pager
journalctl --user -b -u omarchy-hyprland.service --no-pager
```

Hãy tìm lỗi nêu tên một trong các tệp môi trường của bạn và chuyển tệp đó ra khỏi `env.d` trước khi thử đăng nhập lại. Ví dụ, nếu lỗi nêu tên `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Một lỗi nghiêm trọng trong khi một override đang chạy có thể ngăn desktop khởi động. Việc khôi phục snapshot hệ thống sẽ giữ nguyên các tệp này trong `/home`.

Khi bạn đã đăng nhập được, hãy sửa bản sao đã lưu trước khi chuyển nó trở lại. `bash -n` sẽ bắt các lỗi cú pháp mà không chạy tệp. Hãy giữ một terminal đang hoạt động mở trong khi kiểm tra các thay đổi.

### Desktop không khởi động, hoặc máy không có đủ bộ nhớ cho nó

Tiny là Omarchy đã bị loại bỏ mọi thứ trừ window manager. Bạn nhận được Hyprland với các phím tắt và cửa sổ thực, một thanh trạng thái nhỏ với các workspace, đồng hồ và pin, và một launcher nhỏ trên `Super + Space` để mở ứng dụng và khởi động lại hoặc tắt máy. Thanh trên cùng, các panel, thông báo và hiệu ứng chuyển động vẫn tắt.

Bạn sẽ muốn dùng nó trong hai trường hợp: làm cách quay trở lại khi desktop đầy đủ không khởi động được, hoặc để chạy một máy có rất ít bộ nhớ (một laptop 2 GB, một Raspberry Pi) hoặc một máy nên dành toàn bộ bộ nhớ cho một công việc, như một mô hình cục bộ.

Để vào trong một lần khởi động, khi desktop bị hỏng:

1. Mở menu khởi động khi máy tính khởi động. Trên systemd-boot, giữ `Space`. Trên Limine, nhấn bất kỳ phím nào ngay khi nó xuất hiện. (`omarchy boot backend` đã cho bạn biết bạn đang dùng cái nào, hồi mọi thứ còn hoạt động; nếu bạn không biết, hãy thử cả hai.)
2. Trên systemd-boot, chọn _Tiny Omarchy_. Trên Limine, nhấn `e` trên mục Omarchy và thêm `omarchy.tiny` vào cuối dòng lệnh kernel.
3. Đăng nhập, mở terminal, và sửa thứ bị hỏng. Lần khởi động tiếp theo sẽ lại là desktop đầy đủ.

Để ở lại Tiny cho đến khi bạn bảo khác:

1. Mở menu System (`Super + Escape`), giữ `Ctrl`, và _Reboot_ sẽ biến thành _Reboot into Tiny_. Hoặc chạy `omarchy system tiny on`.
2. Để quay lại, hãy chạy `omarchy system tiny off`, lệnh này sẽ khởi động lại vào desktop đầy đủ.

`omarchy system tiny status` cho bạn biết bạn hiện đang ở cái nào và lần khởi động tiếp theo sẽ là cái nào.

Một vài thứ hoạt động khác trong Tiny, vì các thành phần thường làm chúng không đang chạy:

- Khóa bằng `Super + Ctrl + L`, đóng nắp, hoặc tạm dừng sẽ đăng xuất bạn về màn hình đăng nhập. Không có gì khóa khi máy ngồi không, nhưng trên laptop màn hình sẽ tắt sau mười phút không gõ phím hoặc di chuyển con trỏ (chỉ cuộn, nhấp hoặc chạm thôi thì không tính), và bất kỳ phím nào cũng sẽ bật nó lại. Video và trò chơi sẽ giữ nó bật.
- Không có thông báo.
- Wi-Fi và Bluetooth được thiết lập từ terminal: `nmtui` cho Wi-Fi, và `omarchy bluetooth start` để bật Bluetooth trước khi bạn dùng `omarchy bluetooth`.
- Bất cứ thứ gì thường sẽ bật lên lời nhắc mật khẩu đều cần `sudo` trong terminal thay thế.
- Theme được thay đổi bằng `omarchy theme set`.

## Bàn phím và màn hình

### Tất cả các phím tắt Super của tôi đã ngừng hoạt động

Trên một số laptop ASUS ROG và TUF, `Fn + Super` là một tổ hợp dễ bỏ qua, nó bật tắt khóa phím Windows ở firmware (dành cho chơi game để bạn không rời khỏi trò chơi do vô tình). Không có gì trên màn hình cho bạn biết điều đó đã xảy ra. Khi khóa đang bật, Super hoàn toàn không phát ra gì, vì vậy mọi phím tắt Omarchy dùng Super đều ngừng hoạt động, và trông như Hyprland đã hỏng.

Hãy nhấn `Fn + Super` một lần trước khi bạn đào sâu vào `~/.config/hypr/`, và nếu cách đó không đưa Super trở lại, hãy nhấn lại để bạn không để khóa vẫn bật. Đây không phải Fn-lock, thứ chỉ thay đổi cách hàng phím F hoạt động.

### Một số ứng dụng quá lớn hoặc quá nhỏ trên màn hình của tôi

Các ứng dụng GTK và X11 dùng chung một tỷ lệ trên tất cả các màn hình. Khi có nhiều màn hình được kết nối, các ứng dụng có thể trông nhỏ trên màn hình dày điểm ảnh hơn. Nếu các ứng dụng quá lớn, hãy kiểm tra override `GDK_SCALE` trong `~/.config/hypr/monitors.lua`. Hãy chọn một tỷ lệ cho màn hình của bạn trong panel màn hình (`Super + Ctrl + D`) và khởi động lại các ứng dụng bị ảnh hưởng. Xem [màn hình](34-monitors.md#when-some-apps-come-out-oversized).

Đối với Spotify, bạn có thể dùng `Ctrl + Minus` để thu nhỏ giao diện người dùng (và `Ctrl + Plus` để phóng to hơn).

## Phần cứng

### Tất cả phần cứng của tôi có hoạt động không?

Chạy `omarchy rollcall` trong terminal. Nó kiểm tra những thứ thường bị thiếu trên phần cứng mới hoặc khác thường, và cho biết đạt, không đạt, hoặc bỏ qua cho từng mục, kèm lý do:

| Kiểm tra | Đạt khi |
| --- | --- |
| `wifi` | Bộ điều hợp Wi-Fi có driver và NetworkManager có thể dùng nó |
| `bluetooth` | Bộ điều khiển Bluetooth có driver và được cấp nguồn |
| `audio-output` | Loa hoặc tai nghe đến được hệ thống âm thanh |
| `audio-input` | Micro tích hợp cũng vậy (laptop) |
| `panel` | Màn hình tích hợp được kết nối (laptop) |
| `backlight` | Có thể đặt độ sáng của màn hình tích hợp (laptop) |
| `touchpad` | Bàn di chuột tích hợp được phát hiện (laptop) |
| `graphics` | Desktop được vẽ bởi GPU, không phải CPU |
| `battery` | Có thể đọc mức sạc và tình trạng pin |
| `services` | Không có dịch vụ hệ thống nào bị lỗi |

Phần cứng mà máy của bạn không có sẽ bị bỏ qua, và một radio mà bạn tự tắt cũng vậy. Phần cứng có ở đó mà không có driver hoạt động được là một lỗi.

Hãy nêu tên các kiểm tra để chỉ chạy một số, như `omarchy rollcall wifi bluetooth`. Nó không thay đổi gì và không cần mật khẩu.

Báo cáo bỏ qua mọi thứ cá nhân, như tên mạng, số sê-ri, và tên người dùng của bạn, vì vậy bạn có thể dán nó thẳng vào một [issue trên GitHub](https://github.com/omacom/omarchy/issues) hoặc #omarchy-help trên Discord.

### Wi-Fi, Bluetooth, âm thanh, hoặc trackpad vừa ngừng hoạt động

Trước khi khởi động lại, hãy thử tự khởi động lại thành phần gây ra vấn đề. _Update > Hardware_ trong menu Omarchy (`Super + Space`) có Wi-Fi, Bluetooth, Audio, và Trackpad, và việc tải lại một trong số đó sẽ giải quyết phần lớn các tình huống "năm phút trước nó vẫn hoạt động": một tai nghe Bluetooth không kết nối lại được, một trackpad chết sau khi tạm dừng, âm thanh biến mất khi bạn rút màn hình.

### Loa ngoài của tôi không phát tiếng

Có lẽ vì chúng chưa được đặt làm đầu ra chính. Nhấp vào biểu tượng loa ở phía bên phải của thanh trên cùng, và nó sẽ mở panel âm lượng nơi bạn có thể chọn thiết bị đầu ra (và trộn âm lượng theo từng ứng dụng nữa).

### Loa laptop của tôi nghe không ổn

Trên một số laptop, Omarchy tự động áp dụng một tinh chỉnh loa để điều chỉnh đáp ứng tần số của loa tích hợp. `omarchy audio tuning status` cho bạn biết liệu một tinh chỉnh có đang hoạt động trên máy của bạn không, và `omarchy audio tuning off` sẽ tắt nó nếu bạn muốn nghe loa nguyên bản hơn.

### Tạm dừng hoặc ngủ đông không hoạt động đáng tin cậy

Không phải phần cứng nào cũng ngủ tốt. Bạn có thể ẩn tạm dừng bằng `omarchy toggle suspend` và loại bỏ ngủ đông bằng `omarchy hibernation remove`. Xem [nguồn, ngủ và ngủ đông](37-system-sleep.md).

### Camera trên Intel Mac của tôi không xuất hiện

Firmware của nó được tải xuống khi Mac đã trực tuyến. Xem [camera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Ứng dụng

### Các lời nhắc ủy quyền của 1Password cho SSH agent hoặc CLI không xuất hiện

Có hai lý do có thể:

1. Tăng tốc phần cứng đang tắt. Để lời nhắc phê duyệt phong phú xuất hiện, _Settings > Advanced > Use Hardware Acceleration_ phải được bật trong 1Password. Điều này cần khởi động lại để bắt đầu hoạt động.
2. Bạn chưa khởi chạy 1Password kể từ khi khởi động máy. Hãy khởi động nó, và các lời nhắc sẽ xuất hiện.

![1Password's Advanced settings with Use Hardware Acceleration ticked](images/troubleshooting-1password.webp)
