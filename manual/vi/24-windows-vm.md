# Windows VM

Khi có một chương trình Windows mà bạn nhất định phải có, như Microsoft Office, bạn có thể chạy Windows 11 trong một máy ảo (VM) ngay trên desktop Omarchy của mình. Nó dành cho các ứng dụng thông thường: không có GPU passthrough, nên nó không phù hợp để chơi game hay chỉnh sửa video. Nó có sẵn trên các máy x86_64 và aarch64 (cài đặt Windows 11 on Arm trên aarch64, bao gồm cả các máy Mac Apple Silicon đang chạy Omarchy).

## Cài đặt

Trước khi bắt đầu, hãy kiểm tra hai điều:

- **Ảo hoá.** Máy của bạn cần KVM, công nghệ ảo hoá được tích hợp sẵn trong Linux, mà hầu hết các máy đều hỗ trợ. Trên x86_64, nó đôi khi bị tắt trong BIOS; trên aarch64, Linux phải khởi động với quyền truy cập vào chế độ hypervisor (EL2). Trình cài đặt sẽ cho bạn biết nếu KVM không khả dụng.
- **Dung lượng đĩa.** Bạn cần bất cứ dung lượng nào bạn cấp cho Windows, cộng thêm khoảng 10GB cho chính image.

Sau đó:

1. Chọn _Cài đặt > Windows_ từ menu Omarchy (`Super + Space`).
2. Trả lời xem bạn muốn giao bao nhiêu RAM, bao nhiêu lõi CPU, và bao nhiêu dung lượng đĩa (64GB trở lên là mức tối thiểu hợp lý).
3. Chọn tên người dùng và mật khẩu cho Windows. Để trống những mục đó và bạn sẽ nhận được `docker` / `admin`.
4. Chờ quá trình tải xuống. 10-15 phút là bình thường, và bạn có thể theo dõi tiến trình trong trình duyệt tại `http://127.0.0.1:8006`. Trình duyệt sẽ yêu cầu cùng tên người dùng và mật khẩu đó trước khi mở bảng điều khiển.

![Một desktop Windows với Outlook đang mở, chạy trong một cửa sổ trên Omarchy](images/windows-vm.webp)

## Sử dụng

Sau khi đã cài đặt xong, hãy khởi chạy _Windows_ từ menu Omarchy (`Super + Space`). Thao tác đó sẽ khởi động VM nếu nó chưa chạy và kết nối bạn tới nó ở chế độ toàn màn hình qua RDP, giao thức remote desktop của chính Windows. Hãy cho nó 15-30 giây khi khởi động nguội.

Phiên làm việc truyền cả âm thanh, microphone của bạn và một clipboard dùng chung, nên việc sao chép văn bản giữa Linux và Windows cứ thế là hoạt động. Độ phân giải đi theo cửa sổ của bạn, và Omarchy chuyển tiếp tỷ lệ hiển thị của bạn qua, nên nó không thành một mớ mờ nhoè trên màn hình HiDPI.

Khi bạn đóng cửa sổ, VM sẽ tự động tắt. Nếu bạn muốn để nó tiếp tục chạy hơn, chẳng hạn bạn có thứ gì đó đang miệt mài chạy trong đó, hãy khởi chạy nó bằng `omarchy windows vm launch --keep-alive` thay vào đó.

Phần điều khiển còn lại đều nằm trên cùng một lệnh:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Chia sẻ tệp

Thư mục `~/Windows` trong thư mục home của bạn được tự động chia sẻ với VM. Hãy đặt các tệp vào đó nếu bạn muốn Windows truy cập được chúng. Đĩa ảo của chính VM nằm trong `~/.windows`.

Windows không thể chạm tới bất cứ thứ gì khác trên hệ thống tệp của bạn, nên bạn an toàn trước bất cứ thứ khó chịu nào ở phía Windows. Không thứ gì trên mạng của bạn cũng có thể chạm tới Windows: các cổng của nó chỉ trả lời trên localhost, và bảng điều khiển web trên cổng 8006 yêu cầu tên người dùng và mật khẩu Windows, nên một tài khoản cục bộ khác không thể điều khiển VM.

Cả hai thư mục đều có thể là symlink tới các thư mục thuộc sở hữu của bạn, điều này rất tiện khi bạn muốn đặt đĩa ảo trên một ổ đĩa lớn hơn. Trình cài đặt đo dung lượng trống trên hệ thống tệp thực sự chứa `~/.windows`. Hãy giữ hai thư mục này tách riêng, và đừng đặt cái này bên trong cái kia: thao tác gỡ bỏ sẽ làm trống thư mục đĩa và giữ lại thư mục được chia sẻ, và Omarchy sẽ từ chối gỡ bỏ bất cứ thứ gì nếu nó không thể phân biệt được hai thư mục.

## Giấy phép

Phiên bản được cài đặt là Windows 11 Pro, chưa được kích hoạt. Bạn sẽ cần khóa bản quyền của riêng mình để sử dụng các tính năng bị giới hạn.

Nếu máy tính này được bán kèm Windows, khóa OEM vẫn còn trong firmware ngay cả sau khi cài đặt Omarchy. Hãy in nó ra bằng `omarchy windows key`. Khóa đó gắn liền với máy này. Nó sẽ kích hoạt Windows được cài đặt lại trên phần cứng này, nhưng thường sẽ không kích hoạt được VM.

## Thay đổi hoặc gỡ bỏ

Để thay đổi việc phân bổ tài nguyên sau này, hãy chạy `omarchy windows vm install` trong terminal, lệnh này sẽ viết lại cấu hình của VM từ các câu trả lời của bạn.

Tệp Docker Compose của VM nằm tại `/var/lib/omarchy/windows/docker-compose.yml` và thuộc sở hữu của root, nên một tiến trình chạy dưới quyền của bạn không thể viết lại nó. Nếu bạn cần sửa nó bằng tay (ví dụ để gắn một thiết bị USB), hãy sửa nó bằng `sudo` và xem mọi tùy chọn trên [dự án Dockur Windows](https://github.com/dockur/windows).

Để loại bỏ toàn bộ, hãy dùng _Gỡ bỏ > Windows_ từ menu Omarchy. Thao tác đó sẽ xoá đĩa của VM trong `~/.windows` và mọi thứ đã cài đặt bên trong Windows, vì vậy hãy sao chép bất cứ thứ gì bạn cần ra khỏi VM trước. Thư mục `~/Windows` được chia sẻ của bạn sẽ được giữ nguyên.
