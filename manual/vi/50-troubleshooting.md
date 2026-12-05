# Khắc phục sự cố

Chương này dành cho khi có gì đó bị hỏng. Hãy tìm triệu chứng của bạn dưới đây. Đối với các câu hỏi "làm cách nào để...", hãy xem [FAQ](51-faq.md).

Nếu vấn đề của bạn không có ở đây, hãy chạy `omarchy debug` trong terminal. Chọn _Tải nhật ký lên_ và chia sẻ liên kết trong #omarchy-help trên [Discord](https://omarchy.org/discord). Nếu bạn đang ngoại tuyến, hãy chọn _Lưu trong thư mục hiện tại_ và chia sẻ nhật ký khi bạn trực tuyến trở lại.

## Cài đặt và khởi động

### Thanh USB không khởi động được

Hãy tắt **Secure Boot** trong cài đặt UEFI của bạn (màn hình thiết lập firmware, còn gọi là BIOS) trước khi khởi động từ thanh USB, nhưng vẫn bật **TPM 2.0**. Trình cài đặt không thể bắt đầu khi Secure Boot đang bật. Bạn [thiết lập lại Secure Boot](49-security.md#secure-boot) sau khi Omarchy đã được cài đặt. Xem [Cài đặt Omarchy](02-getting-started.md).

### Tôi không thể nhập mật khẩu đĩa khi khởi động

Có lẽ bạn đang dùng bàn phím Bluetooth. Không thể nhập mật khẩu đĩa từ một bàn phím như vậy khi khởi động, giống như bạn không thể dùng bàn phím Bluetooth để vào BIOS trên PC. Hãy dùng bàn phím có dây hoặc đầu thu 2.4GHz. Xem [Cài đặt Omarchy](02-getting-started.md).

### Windows biến mất khỏi menu khởi động

Chạy `omarchy boot backend` để xem bạn đang dùng bộ nạp khởi động nào. Với `systemd-boot`, hãy giữ `Space` trong khi máy tính khởi động để hiển thị menu, và nếu Windows không được liệt kê, thay vào đó hãy chọn Windows Boot Manager từ menu khởi động riêng của máy tính. Với `limine`, hãy chạy `limine-scan` để thêm Windows. Xem [khởi động song song](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows yêu cầu khóa khôi phục BitLocker

Điều đó xảy ra khi Windows có BitLocker được khởi động từ menu khởi động của Omarchy. Thay vào đó, hãy khởi động nó từ menu khởi động riêng của máy tính. Xem [khởi động song song](04-dual-boot-install.md#turning-bitlocker-back-on).

### Thiết lập Secure Boot thất bại hoặc báo lỗi

Xem [bảng khắc phục sự cố Secure Boot](49-security.md#troubleshooting).

## Cập nhật

### Một bản cập nhật làm hỏng hệ thống của tôi

Hãy khôi phục về ảnh chụp được tạo ngay trước bản cập nhật: xem [ảnh chụp hệ thống](48-system-snapshots.md). Nếu cách đó không khắc phục được, hãy chạy `omarchy debug`, chọn _Tải nhật ký lên_, và chia sẻ liên kết trong #omarchy-help trên [Discord](https://omarchy.org/discord). Như phương án cuối cùng, `omarchy reinstall` sẽ khôi phục mọi gói và cấu hình mặc định, đồng thời ghi đè các thay đổi cấu hình của riêng bạn. Xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

## Đăng nhập

### Mật khẩu của tôi bị từ chối khi đăng nhập hoặc sudo

Có lẽ bạn đã nhập sai mười lần và bị khóa. Việc khóa sẽ tự hết sau hai phút.

Nếu bạn có một tài khoản quản trị viên khác, hãy nhấn `Ctrl + Alt + F2` để đăng nhập vào tài khoản đó tại một console dạng văn bản và chạy `sudo faillock --reset --user <your-username>`. Nếu không, hãy đợi việc khóa hết trước khi thử lại.

### Mật khẩu của tôi được chấp nhận, nhưng tôi quay lại màn hình đăng nhập

Một tệp môi trường phiên bị hỏng có thể ngăn màn hình nền khởi động ngay cả khi mật khẩu của bạn đúng. Điều này đặc biệt đáng kiểm tra sau khi chỉnh sửa `~/.config/uwsm/env.d/`.

Nhấn `Ctrl + Alt + F2`, đăng nhập bằng tên người dùng và mật khẩu thông thường của bạn, rồi kiểm tra nhật ký người dùng của lần khởi động hiện tại:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Hãy tìm một lỗi nêu tên một trong các tệp môi trường của bạn, chẳng hạn như `bad substitution`, ngay trước một thông báo cho biết không tìm thấy dấu đánh dấu đầu ra của env. Hãy di chuyển tệp đó ra khỏi `env.d` trước khi thử đăng nhập lại. Ví dụ, nếu lỗi nêu tên `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

UWSM, trình quản lý phiên khởi động màn hình nền, sẽ bỏ qua một tệp có lỗi cú pháp, nhưng một lỗi nghiêm trọng chỉ xuất hiện trong khi tệp chạy, như `bad substitution`, vẫn có thể ngăn màn hình nền khởi động. Việc khôi phục ảnh chụp hệ thống không sửa được các tệp này, vì `/home` không được khôi phục.

Khi bạn có thể đăng nhập, hãy sửa bản sao đã lưu trước khi di chuyển nó trở lại. `sh -n` bắt được các lỗi cú pháp mà không chạy tệp, nhưng không thể bắt mọi lỗi xảy ra khi tệp được nạp. Hãy giữ một terminal đang hoạt động mở trong khi kiểm tra các thay đổi.

### Màn hình nền không khởi động, hoặc máy không đủ bộ nhớ cho nó

Tiny là Omarchy đã loại bỏ mọi thứ trừ trình quản lý cửa sổ. Bạn có Hyprland với các phím nóng và cửa sổ thật của mình, một thanh trạng thái nhỏ với các không gian làm việc, đồng hồ và pin, cùng một trình khởi chạy nhỏ trên `Super + Space` để mở ứng dụng và khởi động lại hoặc tắt máy. Thanh trên cùng, các bảng, thông báo và hiệu ứng chuyển động vẫn tắt.

Bạn sẽ muốn dùng nó trong hai trường hợp: như một đường quay lại khi màn hình nền đầy đủ không khởi động được, hoặc để chạy một máy có rất ít bộ nhớ (một máy tính xách tay 2 GB, một Raspberry Pi) hoặc một máy nên dành toàn bộ bộ nhớ cho một công việc, như một mô hình cục bộ.

Để vào trong một lần khởi động, khi màn hình nền bị hỏng:

1. Hiển thị menu khởi động khi máy tính bắt đầu khởi động. Trên systemd-boot, hãy giữ `Space`. Trên Limine, hãy nhấn phím bất kỳ ngay khi nó xuất hiện. (`omarchy boot backend` đã cho bạn biết bạn đang dùng loại nào, hồi mọi thứ còn hoạt động; nếu bạn không biết, hãy thử cả hai.)
2. Trên systemd-boot, hãy chọn _Tiny Omarchy_. Trên Limine, hãy nhấn `e` trên mục Omarchy và thêm `omarchy.tiny` vào cuối dòng lệnh kernel.
3. Đăng nhập, mở một terminal, và sửa những gì bị hỏng. Lần khởi động tiếp theo sẽ lại là màn hình nền đầy đủ.

Để ở trong Tiny cho đến khi bạn có chỉ dẫn khác:

1. Mở menu System (`Super + Escape`), giữ `Ctrl`, và _Khởi động lại_ sẽ biến thành _Khởi động lại vào Tiny_. Hoặc chạy `omarchy system tiny on`.
2. Để quay lại, hãy chạy `omarchy system tiny off`, lệnh này sẽ khởi động lại vào màn hình nền đầy đủ.

`omarchy system tiny status` cho bạn biết bạn đang ở chế độ nào và lần khởi động tiếp theo sẽ là chế độ nào.

Một vài thứ hoạt động khác đi trong Tiny, vì các thành phần thường làm chúng không đang chạy:

- Khóa bằng `Super + Ctrl + L`, đóng nắp, hoặc tạm dừng sẽ đăng xuất bạn về màn hình đăng nhập. Không có gì khóa khi máy ngồi không.
- Không có thông báo.
- Wi-Fi và Bluetooth được thiết lập từ terminal: `nmtui` cho Wi-Fi, và `omarchy bluetooth start` để bật Bluetooth trước khi bạn dùng `omarchy bluetooth`.
- Bất cứ thứ gì thường hiển thị lời nhắc mật khẩu thay vào đó đều cần `sudo` trong một terminal.
- Các chủ đề được thay đổi bằng `omarchy theme set`.

## Bàn phím và màn hình

### Tất cả phím nóng Super của tôi ngừng hoạt động

Trên một số máy tính xách tay ASUS ROG và TUF, `Fn + Super` là một tổ hợp dễ bỏ qua, nó bật tắt một khóa phím Windows ở firmware (dành cho chơi game để bạn không vô tình thoát khỏi trò chơi). Không có gì trên màn hình cho bạn biết điều đó đã xảy ra. Khi khóa đang bật, Super hoàn toàn không phát ra tín hiệu nào, vì vậy mọi phím nóng Omarchy dùng Super đều ngừng hoạt động, và trông như thể Hyprland đã hỏng.

Hãy nhấn `Fn + Super` một lần trước khi đào sâu vào `~/.config/hypr/`, và nếu cách đó không mang Super trở lại, hãy nhấn nó lần nữa để bạn không để khóa vẫn bật. Đây không phải là Fn-lock, vốn chỉ thay đổi cách hàng phím F hoạt động.

### Một số ứng dụng quá lớn trên màn hình của tôi

Các ứng dụng GTK và X11 ban đầu được vẽ cho màn hình 2x. Nếu bạn đang dùng màn hình 1x, hãy chọn 1x cho nó trong bảng màn hình (`Super + Ctrl + D`), rồi khởi động lại bất kỳ ứng dụng nào bị quá lớn. Xem [màn hình](34-monitors.md#when-some-apps-come-out-oversized).

Đối với Spotify, bạn có thể dùng `Ctrl + Minus` để thu nhỏ giao diện (và `Ctrl + Plus` để làm nó lớn hơn).

## Phần cứng

### Toàn bộ phần cứng của tôi có hoạt động không?

Chạy `omarchy rollcall` trong một terminal. Nó kiểm tra những thứ thường bị thiếu trên phần cứng mới hoặc khác thường, và cho biết đạt, không đạt, hoặc bỏ qua cho từng mục, cùng với lý do:

| Kiểm tra | Đạt khi |
| --- | --- |
| `wifi` | Bộ điều hợp Wi-Fi có trình điều khiển và NetworkManager có thể dùng nó |
| `bluetooth` | Bộ điều khiển Bluetooth có trình điều khiển và đã được bật nguồn |
| `audio-output` | Loa hoặc tai nghe kết nối được với hệ thống âm thanh |
| `audio-input` | Micrô tích hợp cũng vậy (máy tính xách tay) |
| `panel` | Màn hình tích hợp đã kết nối (máy tính xách tay) |
| `backlight` | Có thể đặt độ sáng của màn hình tích hợp (máy tính xách tay) |
| `touchpad` | Bàn di chuột tích hợp được phát hiện (máy tính xách tay) |
| `graphics` | Màn hình nền được vẽ bởi GPU, không phải CPU |
| `battery` | Có thể đọc mức sạc và tình trạng pin |
| `services` | Không có dịch vụ hệ thống nào bị lỗi |

Phần cứng máy của bạn không có sẽ bị bỏ qua, và một thiết bị vô tuyến do chính bạn tắt cũng vậy. Phần cứng có mặt nhưng không có trình điều khiển hoạt động được là một lỗi.

Hãy nêu tên các kiểm tra để chỉ chạy một số kiểm tra, như `omarchy rollcall wifi bluetooth`. Nó không thay đổi gì và không cần mật khẩu.

Báo cáo bỏ qua mọi thứ mang tính cá nhân, như tên mạng, số sê-ri, và tên người dùng của bạn, vì vậy bạn có thể dán nó trực tiếp vào một [vấn đề trên GitHub](https://github.com/omacom/omarchy/issues) hoặc #omarchy-help trên Discord.

### Wi-Fi, Bluetooth, âm thanh, hoặc bàn di chuột vừa ngừng hoạt động

Trước khi khởi động lại, hãy thử khởi động lại riêng thành phần gây lỗi. _Cập nhật > Phần cứng_ trong menu Omarchy (`Super + Space`) có Wi-Fi, Bluetooth, Audio, và Trackpad, và việc tải lại một trong số đó sẽ giải quyết phần lớn các tình huống "mới năm phút trước còn hoạt động": một tai nghe Bluetooth không kết nối lại được, một bàn di chuột chết sau khi tạm dừng, âm thanh biến mất khi bạn rút màn hình.

### Loa ngoài của tôi không phát tiếng

Có lẽ vì chúng không được đặt làm đầu ra chính. Hãy nhấp vào biểu tượng loa ở phía bên phải của thanh trên cùng, và nó sẽ mở bảng âm lượng, nơi bạn có thể chọn thiết bị đầu ra (và cũng có thể trộn âm lượng cho từng ứng dụng).

### Loa máy tính xách tay của tôi nghe không ổn

Trên một số máy tính xách tay, Omarchy tự động áp dụng một tinh chỉnh loa, nó hiệu chỉnh đáp ứng tần số của loa tích hợp. `omarchy audio tuning status` cho bạn biết một tinh chỉnh có đang hoạt động trên máy của bạn hay không, và `omarchy audio tuning off` sẽ tắt nó nếu bạn muốn nghe loa ở dạng nguyên bản hơn.

### Tạm dừng hoặc ngủ đông không hoạt động ổn định

Không phải phần cứng nào cũng ngủ ngon. Bạn có thể ẩn tạm dừng bằng `omarchy toggle suspend` và loại bỏ ngủ đông bằng `omarchy hibernation remove`. Xem [nguồn, ngủ và ngủ đông](37-system-sleep.md).

### Camera trên máy Intel Mac của tôi không xuất hiện

Firmware của nó được tải xuống một khi máy Mac đã trực tuyến. Xem [camera FaceTime HD](05-mac-support.md#the-facetime-hd-camera).

## Ứng dụng

### Lời nhắc ủy quyền của 1Password cho SSH agent hoặc CLI không xuất hiện

Có hai lý do có thể:

1. Tăng tốc phần cứng đang tắt. Để lời nhắc phê duyệt đầy đủ xuất hiện, _Cài đặt > Nâng cao > Use Hardware Acceleration_ phải được bật trong 1Password. Việc này cần khởi động lại mới bắt đầu hoạt động.
2. Bạn chưa khởi chạy 1Password kể từ khi khởi động máy. Hãy khởi động nó, và các lời nhắc sẽ xuất hiện.

![Cài đặt Nâng cao của 1Password với Use Hardware Acceleration đã được chọn](images/troubleshooting-1password.webp)
