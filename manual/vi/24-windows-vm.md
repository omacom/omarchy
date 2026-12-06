# Windows VM

Khi có một chương trình Windows mà bạn nhất định phải có, như Microsoft Office, bạn có thể chạy Windows 11 trong một máy ảo (VM) ngay trên desktop Omarchy của mình. Nó dành cho các ứng dụng thông thường: không có GPU passthrough, nên không phù hợp cho chơi game hay dựng video. Nó chỉ khả dụng trên các máy x86_64.

## Cài đặt

Trước khi bắt đầu, hãy kiểm tra hai điều:

- **Ảo hóa.** Máy của bạn cần KVM, công nghệ ảo hóa được tích hợp sẵn trong Linux, mà hầu hết các máy đều hỗ trợ. Đôi khi nó bị tắt trong BIOS, và trình cài đặt sẽ cho bạn biết nếu đúng như vậy.
- **Dung lượng ổ đĩa.** Bạn cần dung lượng bằng mức bạn cấp cho Windows, cộng thêm khoảng 10GB cho chính image.

Sau đó:

1. Chọn _Install > Windows_ từ menu Omarchy (`Super + Space`).
2. Cho biết cấp bao nhiêu RAM, bao nhiêu lõi CPU, và bao nhiêu dung lượng ổ đĩa (64GB trở lên là mức sàn hợp lý).
3. Chọn một tên người dùng và mật khẩu Windows. Cứ để trống những mục đó và bạn sẽ nhận được `docker` / `admin`.
4. Chờ quá trình tải xuống. 10-15 phút là bình thường, và bạn có thể theo dõi tiến trình trong trình duyệt tại `http://127.0.0.1:8006`. Trình duyệt sẽ yêu cầu cùng tên người dùng và mật khẩu đó trước khi mở console.

![Một desktop Windows với Outlook đang mở, chạy trong một cửa sổ trên Omarchy](images/windows-vm.webp)

## Sử dụng

Sau khi đã cài xong, khởi chạy _Windows_ từ menu Omarchy (`Super + Space`). Thao tác đó khởi động VM nếu nó chưa chạy và kết nối bạn với nó ở chế độ toàn màn hình qua RDP, giao thức remote desktop riêng của Windows. Hãy cho nó 15-30 giây khi khởi động nguội.

Phiên làm việc truyền cả âm thanh, microphone của bạn và một clipboard dùng chung, nên việc sao chép văn bản giữa Linux và Windows cứ thế là hoạt động. Độ phân giải đi theo cửa sổ của bạn, và Omarchy chuyển tiếp tỷ lệ scaling màn hình của bạn qua, nên nó không thành một mớ mờ nhòe trên màn hình HiDPI.

Khi bạn đóng cửa sổ, VM sẽ tự động tắt. Nếu bạn muốn cứ để nó chạy, chẳng hạn bạn có thứ gì đó đang miệt mài làm việc trong đó, thay vào đó hãy khởi chạy nó bằng `omarchy windows vm launch --keep-alive`.

Các điều khiển còn lại nằm trên cùng một lệnh:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Chia sẻ tệp

Thư mục `~/Windows` trong thư mục home của bạn được tự động chia sẻ với VM. Hãy đặt tệp vào đó nếu bạn muốn Windows truy cập được chúng. Ổ đĩa ảo riêng của VM nằm trong `~/.windows`.

Windows không thể chạm tới bất cứ thứ gì khác trên hệ thống tệp của bạn, nên bạn an toàn trước bất kỳ thứ khó chịu nào ở phía Windows. Cũng không có gì trên mạng của bạn chạm tới được Windows: các cổng của nó chỉ trả lời trên localhost, và console web trên cổng 8006 yêu cầu tên người dùng và mật khẩu Windows, nên một tài khoản cục bộ khác không thể điều khiển VM.

Cả hai thư mục đều có thể là symlink tới các thư mục thuộc sở hữu của bạn, điều này tiện lợi khi bạn muốn ổ đĩa ảo nằm trên một ổ lớn hơn. Trình cài đặt đo dung lượng trống trên filesystem thực sự chứa `~/.windows`. Hãy giữ hai thư mục này tách riêng nhau, và đừng đặt cái này bên trong cái kia: thao tác gỡ bỏ sẽ làm rỗng thư mục ổ đĩa và giữ lại thư mục được chia sẻ, và Omarchy từ chối gỡ bỏ bất cứ thứ gì nếu nó không thể phân biệt được hai thư mục.

## Cấp phép

Phiên bản được cài đặt là Windows 11 Pro, chưa được kích hoạt. Bạn sẽ cần khóa bản quyền của riêng mình để dùng các tính năng bị giới hạn.

Nếu máy tính này được bán kèm Windows, khóa OEM vẫn còn trong firmware ngay cả sau khi cài đặt Omarchy. In nó ra bằng `omarchy windows key`. Khóa đó gắn liền với máy này. Nó sẽ kích hoạt Windows được cài lại trên phần cứng này, nhưng thường sẽ không kích hoạt được VM.

## Thay đổi hoặc gỡ bỏ

Để thay đổi việc phân bổ tài nguyên về sau, hãy chạy `omarchy windows vm install` trong một terminal, lệnh này viết lại cấu hình của VM từ các câu trả lời của bạn.

Tệp Docker Compose của VM nằm tại `/var/lib/omarchy/windows/docker-compose.yml` và thuộc sở hữu của root, nên một tiến trình chạy dưới quyền của bạn không thể viết lại nó. Nếu bạn cần sửa nó thủ công (ví dụ để mount một thiết bị USB), hãy sửa nó bằng `sudo` và xem mọi tùy chọn trên [dự án Dockur Windows](https://github.com/dockur/windows).

Để loại bỏ toàn bộ thứ này, hãy dùng _Remove > Windows_ từ menu Omarchy. Thao tác đó xóa ổ đĩa của VM trong `~/.windows` và mọi thứ đã cài đặt bên trong Windows, nên hãy sao chép bất cứ thứ gì bạn cần ra khỏi VM trước. Thư mục `~/Windows` được chia sẻ của bạn sẽ được để nguyên.
