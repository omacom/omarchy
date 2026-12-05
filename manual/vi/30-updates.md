# Cập nhật

Omarchy và các gói của bạn được giữ cập nhật qua _Update > Omarchy_ trong menu Omarchy (`Super + Space`).

Bản thân Omarchy được cài đặt dưới dạng các gói pacman thông thường từ [Kho gói Omarchy](https://github.com/omacom-io/omarchy-pkgs), vì vậy một lần cập nhật sẽ cài đặt [bản phát hành Omarchy mới nhất](https://github.com/omacom/omarchy/releases), chạy mọi migration đang chờ để đồng bộ hệ thống của bạn với bản mới nhất, và cập nhật tất cả các gói hệ thống từ [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) và [AUR](https://aur.archlinux.org/) (nếu bạn đã cài bất kỳ gói AUR nào).

Khi có bản phát hành mới, một biểu tượng mũi tên vòng tròn sẽ xuất hiện ở phía bên phải đồng hồ của bạn. Nhấp vào đó và quá trình cập nhật sẽ bắt đầu.

![update-available](images/update-available.webp)

### Bốn kênh

Omarchy được cập nhật theo bốn kênh: stable, RC, edge và dev. Các bản cài đặt mới bắt đầu trên kênh stable (edge trên Apple Silicon, nơi bạn có thể chọn stable trong _Update > Channel_), kênh này theo dõi [các bản phát hành chính thức](https://github.com/omacom/omarchy/releases/), cũng như [Omarchy Arch mirror ổn định](https://github.com/omacom-io/omarchy-mirror) chạy chậm hơn một tháng so với bản mới nhất, để chúng tôi có thể phát hiện mọi vấn đề không tương thích mới cần thay đổi cấu hình trước khi chúng gây rắc rối cho mọi người.

Nhưng nếu bạn muốn giúp phát hiện những vấn đề tiềm ẩn đó, bạn có thể chạy trên kênh edge. Điều đó sẽ giữ các gói Omarchy của bạn luôn theo dõi các bản dựng phát triển mới nhất, và cho phép bạn cập nhật lên các gói Arch mới nhất ngay khi chúng có sẵn. Bạn chỉ nên làm điều này nếu bạn đã có kinh nghiệm với Linux và biết cách khôi phục một hệ thống gặp sự cố.

Trước mỗi bản phát hành lớn mới, chúng tôi sẽ thực hiện bước kiểm tra cuối cùng bằng kênh RC. Nếu bạn quan tâm đến việc giúp hoàn thiện ở giai đoạn cuối, hãy ghé qua #omarchy-release-candidates trên Discord.

Cuối cùng, có kênh dev, kênh này liên kết Omarchy trực tiếp tới một bản checkout git của mã nguồn trong `~/omarchy`, kết hợp với các gói edge. Bạn chỉ nên dùng kênh này nếu bạn là người dùng Linux có kinh nghiệm, đang làm việc trực tiếp trên Omarchy và sẵn sàng chấp nhận hỏng hóc.

Bạn có thể chuyển đổi giữa các kênh bằng _Update > Channel_ từ menu Omarchy (hoặc `omarchy channel set <stable|rc|edge|dev>` trong terminal, với `omarchy channel current` để xem bạn đang ở đâu).

### Chuyển đổi kernel

Omarchy khởi động bằng kernel `linux-omarchy` của riêng mình, nhưng bạn có thể giữ các kernel khác được cài đặt bên cạnh nó, như kernel `linux` gốc của Arch hoặc một bản dựng thử nghiệm mà bạn đang kiểm tra. Khi có nhiều hơn một kernel, _Update > Kernel_ trong menu Omarchy sẽ liệt kê chúng với một dấu chọn bên cạnh kernel khởi động theo mặc định. Chọn một kernel khác, nhập mật khẩu của bạn một lần, và nó sẽ khởi động sau lần khởi động lại tiếp theo. Các kernel còn lại vẫn ở trong menu khởi động, vì vậy bạn vẫn có thể tự chọn một kernel nếu kernel mặc định mới gây rắc rối cho bạn. Trong terminal, đó là `omarchy kernel` để xem kernel mặc định hiện tại, `omarchy kernel list` để xem những gì đã được cài đặt, và `omarchy kernel set <kernel>` để chuyển đổi.

### Cập nhật firmware

Các gói của bạn không phải là thứ duy nhất trở nên lỗi thời. Nhiều laptop và thiết bị ngoại vi cung cấp firmware cho BIOS, SSD và dock thông qua Linux Vendor Firmware Service, và _Update > Firmware_ trong menu Omarchy sẽ tải và cài đặt bất cứ thứ gì phần cứng của bạn đang chờ. Nó sẽ cài đặt `fwupd` trong lần đầu tiên bạn chạy. Rất nhiều firmware chỉ có thể được ghi trong lúc khởi động lại, vì vậy đừng ngạc nhiên nếu bạn được yêu cầu khởi động lại.

Khi bạn cần thay đổi một cài đặt trong chính BIOS, hãy giữ `Alt` trong menu hệ thống (`Super + Escape`) và _Reboot_ sẽ biến thành _Reboot to BIOS_, tùy chọn này khởi động lại thẳng vào phần thiết lập firmware mà không cần phải canh đúng phím khi khởi động. Từ terminal, đó là `omarchy system firmware`.

### Cảnh báo về việc cập nhật trực tiếp bằng pacman/yay

Nếu bạn đã quen với Arch, bạn có thể bị cám dỗ tự mình chạy `pacman -Syu` hoặc `yay -Syu`, nhưng nếu làm vậy, bạn sẽ bỏ lỡ snapshot, các migration và các bản cập nhật cấu hình mà Omarchy chạy cùng với các gói mới. Đó là lý do Omarchy thực tế sẽ chặn một lần nâng cấp hệ thống trực tiếp và hướng bạn tới `omarchy update` thay vào đó. (Nếu bạn thực sự biết mình đang làm gì, cơ chế chặn này sẽ cho bạn biết cách bỏ qua nó cho một giao dịch duy nhất.)

### Khôi phục sau các bản cập nhật lỗi

Nếu bạn từng gặp sự cố sau khi cập nhật, bạn có thể khôi phục hệ thống của mình về snapshot được chụp trước khi cập nhật. Trên các bản cài đặt mới, chọn _System > Snapshots_ trong menu Omarchy, hoặc giữ `Space` trong khi máy khởi động, và chọn snapshot từ trước khi cập nhật. Trên các bản cài đặt cũ khởi động bằng Limine, hãy nhấn phím bất kỳ khi Limine bắt đầu và chọn snapshot ở đó. Xem [snapshot hệ thống](47-system-snapshots.md) để biến một snapshot thành hệ thống của bạn trở lại.

![bootloader](images/bootloader.webp)

Nếu bằng cách nào đó các tệp cấu hình của bạn đã bị hỏng, bạn cũng có thể thực hiện cài đặt lại Omarchy bằng `omarchy reinstall` trong terminal. Thao tác này sẽ cài đặt lại tất cả các gói Omarchy mặc định, đưa bạn về stable (edge trên Apple Silicon) và hạ cấp mọi gói quá mới, đồng thời đặt lại tất cả các tệp cấu hình. Lưu ý rằng làm như vậy sẽ ghi đè lên tất cả các thay đổi cấu hình người dùng của bạn đối với các mặc định của Omarchy!
