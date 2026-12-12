# Cài đặt không cần giám sát

Chương này dành cho những người cài Omarchy trên nhiều máy hoặc máy ảo (VM) và không muốn trả lời các câu hỏi của trình cài đặt mỗi lần. Nếu bạn đang cài cho máy tính của chính mình, bạn có thể bỏ qua chương này.

ISO Omarchy có thể tự cài đặt mà không cần ai ngồi trước bàn phím. Bạn cung cấp các câu trả lời cho nó dưới dạng một vài tập tin trên một ổ đĩa thứ hai nhỏ. Nếu trình cài đặt tìm thấy một ổ đĩa thứ hai có nhãn `cidata` chứa các tập tin đó, nó sẽ sao chép chúng ra, bỏ qua hoàn toàn trình hướng dẫn thiết lập, và tự khởi động lại vào hệ thống đã hoàn thiện. Không có bản dựng ISO đặc biệt nào và cũng không có mục menu khởi động bổ sung nào: khi không gắn ổ đĩa như vậy, mọi thứ không thay đổi và bạn sẽ nhận được trình hướng dẫn thông thường.

Điều này khiến Omarchy trở thành một image cơ sở tuyệt vời cho các môi trường phát triển dùng một lần: tạo một VM trong Proxmox hoặc bằng Packer, khởi động nó, nhập mật khẩu đĩa khi nó khởi động lại, rồi SSH vào. Nhãn `cidata` không phải là phát minh của Omarchy. Đó là nhãn mà cloud-init, công cụ tiêu chuẩn để cấu hình các máy trên cloud, sử dụng cho các ổ đĩa `NoCloud` của nó, vì vậy tất cả các công cụ ảo hóa phổ biến đều đã biết cách gắn một ổ đĩa như vậy.

## Các tập tin cấu hình

Các tập tin này chính xác là những gì trình hướng dẫn của chính trình cài đặt ghi ra, vì vậy cách dễ nhất để có một bộ khởi đầu là chạy một lần cài đặt tương tác (chẳng hạn trong một VM) và sao chép những gì nó đã ghi vào `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Có | Đĩa, hostname, múi giờ, bàn phím |
| `user_credentials.json` | Có | Tên người dùng và băm mật khẩu, cùng mật khẩu mã hóa đĩa |
| `authorized_keys` | Không | Các khóa công khai SSH, mỗi khóa một dòng |
| `tailscale_authkey` | Không | Khóa xác thực Tailscale để tham gia tailnet của bạn (mạng Tailscale riêng của bạn) trong lần khởi động đầu tiên |

Một vài chi tiết khi điền chúng:

- Tạo băm mật khẩu cho `user_credentials.json` bằng `openssl passwd -6 "yourpassword"`.
- Mật khẩu mã hóa đĩa nằm ở cấp cao nhất của `user_credentials.json` dưới tên `encryption_password`. Đó là nơi trình cài đặt đọc nó, không phải từ khối `disk_encryption` trong `user_configuration.json`. Nếu không có nó, trừ khi việc cấp phát được trì hoãn, quá trình cài đặt sẽ dừng lại trước khi động vào đĩa.
- Tên và email cho các commit git không phải là một phần của quá trình cài đặt. Hãy đặt chúng sau khi máy đã hoạt động, chẳng hạn qua SSH, bằng `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Vì nó chứa mật khẩu đĩa, hãy đối xử với ổ đĩa cidata đúng như bí mật mà nó vốn là.

### Cài đặt khi chưa có chủ sở hữu

Bạn cũng có thể thả vào một tập tin trống có tên `defer-provisioning` thay cho `user_credentials.json`. Việc đó chạy cùng một [cài đặt chuẩn bị cho chủ sở hữu khác](02-getting-started.md) mà bạn có thể kích hoạt theo cách tương tác: máy được cài đặt mà không có bất kỳ thông tin cá nhân nào, và bất kỳ ai khởi động nó đầu tiên sẽ chọn bàn phím của họ và tạo người dùng của họ. Đó là chế độ dành cho các hệ thống tạo image, nơi ổ đĩa không nên mang theo thông tin đăng nhập của bất kỳ ai.

## Truy cập SSH

Khi `authorized_keys` hiện diện, quá trình cài đặt sẽ thiết lập các khóa đó làm `~/.ssh/authorized_keys` của người dùng, bật `sshd` (dịch vụ chấp nhận các lần đăng nhập SSH), và mở tường lửa cho nó. Một bản cài Omarchy nguyên bản được đi kèm với dịch vụ đó bị tắt và cổng bị đóng, vì vậy một máy không được giám sát nếu không sẽ không thể truy cập được. Quá trình cài đặt chỉ thêm các khóa của bạn. Nó không nới lỏng bất kỳ cài đặt xác thực nào khác của daemon SSH.

Khi `tailscale_authkey` hiện diện, thay vào đó máy sẽ tham gia tailnet của bạn trong lần khởi động đầu tiên: Tailscale được cài đặt từ các gói đi kèm trong ISO, tường lửa cho phép giao diện tailnet, và một tác vụ nền chạy việc tham gia ngay khi máy thực sự có mạng, thử lại cho đến khi thành công. Hãy dùng một khóa có thể tái sử dụng, đã được cấp quyền trước để một image ổ đĩa có thể phục vụ nhiều máy.

## Tạo ổ đĩa cidata

Bất kỳ hệ thống tập tin nào có nhãn đúng đều hoạt động. Một ISO nhỏ là cách dễ dàng:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Sau đó gắn nó vào VM cùng với ISO Omarchy. Dưới đây là một ví dụ Proxmox đầy đủ:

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

Thứ tự khởi động cố ý liệt kê đĩa trước: đĩa trống sẽ chuyển tiếp sang ISO trong lần khởi động đầu tiên, và hệ thống đã cài đặt sẽ khởi động từ đĩa mãi về sau.

## Mật khẩu đĩa lúc khởi động

Mọi bản cài đều được mã hóa, vì vậy các bản cài không cần giám sát không hoàn toàn không cần giám sát: vẫn phải có ai đó nhập mật khẩu đĩa mỗi lần khởi động.

- Một máy phải khởi động khi không có ai ở đó có thể bật [Đăng nhập không mật khẩu](49-security.md#passwordless-login) sau lần khởi động đầu tiên của nó.
- Với `defer-provisioning`, lần khởi động đầu tiên tự mở khóa để thiết lập, và mật khẩu được chọn tại đó sẽ mở khóa ổ đĩa từ đó trở đi.
