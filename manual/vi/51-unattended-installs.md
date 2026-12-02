# Cài đặt không cần giám sát

ISO của Omarchy có thể tự cài đặt mà không cần ai ngồi trước bàn phím. Nếu trình cài đặt tìm thấy một ổ đĩa thứ hai có nhãn `cidata` chứa các tệp cấu hình của nó, nó sẽ sao chép chúng ra, bỏ qua hoàn toàn trình hướng dẫn thiết lập, và tự khởi động lại vào hệ thống đã hoàn thiện. Không cần bản dựng ISO đặc biệt, không cần thêm mục nào vào menu khởi động — nếu không gắn ổ đĩa như vậy, không có gì thay đổi và bạn vẫn nhận được trình hướng dẫn bình thường.

Điều này khiến Omarchy trở thành một image nền tuyệt vời cho các môi trường dev dùng một lần: tạo một VM trong Proxmox hoặc bằng Packer, khởi động nó, nhập mật khẩu ổ đĩa khi nó khởi động lại, rồi SSH vào. `cidata` là nhãn `NoCloud` của cloud-init, vì vậy mọi công cụ ảo hóa phổ biến đều đã biết cách gắn một ổ đĩa như vậy.

## Các tệp cấu hình

Các tệp này chính xác là những gì trình hướng dẫn của chính trình cài đặt ghi ra, vì vậy cách dễ nhất để có một bộ khởi đầu là chạy một lần cài đặt tương tác (chẳng hạn trong một VM) và sao chép những gì nó đã ghi vào `/root`:

| Tệp | Bắt buộc | Mục đích |
|------|----------|---------|
| `user_configuration.json` | Có | Ổ đĩa, tên máy, múi giờ, bàn phím |
| `user_credentials.json` | Có | Tên người dùng và hash mật khẩu, cùng cụm mật khẩu LUKS |
| `authorized_keys` | Không | Các khóa công khai SSH, mỗi khóa một dòng |
| `tailscale_authkey` | Không | Khóa xác thực Tailscale để tham gia tailnet của bạn ngay lần khởi động đầu tiên |

Tạo hash mật khẩu cho `user_credentials.json` bằng `openssl passwd -6 "yourpassword"`.

Tên và email cho các commit của git không phải là một phần của quá trình cài đặt. Hãy đặt chúng sau khi máy đã hoạt động, chẳng hạn qua SSH, bằng `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Bạn cũng có thể thả vào một tệp trống có tên `defer-provisioning` thay cho `user_credentials.json`. Việc đó sẽ chạy cùng một [quá trình cài đặt chuẩn bị cho một chủ sở hữu khác](02-getting-started.md) mà bạn có thể kích hoạt trong chế độ tương tác: máy được cài đặt mà không có bất kỳ thông tin cá nhân nào, và người đầu tiên khởi động nó sẽ chọn bàn phím của họ và tạo người dùng của họ. Đó là chế độ dành cho các dàn máy tạo image, nơi ổ đĩa hoàn toàn không nên mang theo thông tin đăng nhập của bất kỳ ai.

## Truy cập SSH

Khi có `authorized_keys`, quá trình cài đặt sẽ thiết lập các khóa này thành `~/.ssh/authorized_keys` của người dùng, bật `sshd`, và mở tường lửa cho nó. (Một bản cài đặt Omarchy nguyên bản đi kèm openssh với dịch vụ bị vô hiệu hóa và cổng bị đóng, vì vậy một máy không được giám sát nếu không sẽ không thể tiếp cận được.) Quá trình cài đặt chỉ thêm các khóa của bạn — nó không nới lỏng bất kỳ cài đặt xác thực nào khác của daemon SSH.

Khi có `tailscale_authkey`, thay vào đó máy sẽ tham gia tailnet của bạn ngay lần khởi động đầu tiên: Tailscale được cài đặt từ các gói đi kèm trong ISO, tường lửa cho phép giao diện tailnet, và một tác vụ nền sẽ thực hiện việc tham gia ngay khi máy thực sự có mạng, thử lại cho đến khi thành công. Hãy dùng một khóa có thể tái sử dụng và đã được cấp phép trước để một image ổ đĩa có thể phục vụ nhiều máy.

## Tạo ổ đĩa cidata

Bất kỳ hệ thống tệp nào có nhãn đúng đều hoạt động. Một ISO nhỏ là cách dễ dàng:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Sau đó gắn nó vào VM cùng với ISO của Omarchy. Đây là một ví dụ đầy đủ với Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

Thứ tự khởi động cố ý liệt kê ổ đĩa trước: ổ đĩa trống sẽ chuyển tiếp sang ISO ở lần khởi động đầu tiên, và hệ thống đã cài đặt sẽ khởi động từ ổ đĩa mãi về sau.

## Hai lưu ý

Mọi bản cài đặt đều được mã hóa, vì vậy cài đặt không cần giám sát không hoàn toàn không cần giám sát — vẫn phải có người nhập cụm mật khẩu LUKS ở mỗi lần khởi động. Một máy phải khởi động khi không có ai ở đó có thể bật [Đăng nhập không cần mật khẩu](48-security.md#passwordless-login) sau lần khởi động đầu tiên của nó. Với `defer-provisioning`, lần khởi động đầu tiên tự mở khóa để thiết lập, và mật khẩu được chọn tại đó sẽ mở khóa ổ đĩa kể từ đó trở đi.

Cụm mật khẩu nằm ở cấp cao nhất của `user_credentials.json` dưới dạng `encryption_password` — archinstall đọc nó ở đó, không phải từ khối `disk_encryption` trong `user_configuration.json` — vì vậy hãy đối xử với ổ đĩa cidata như bí mật mà nó vốn là. Nếu không có cụm mật khẩu, trừ khi việc cấp phép được trì hoãn, quá trình cài đặt sẽ dừng lại trước khi nó chạm vào bất kỳ ổ đĩa nào.
