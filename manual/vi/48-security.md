# Bảo mật

Omarchy cực kỳ coi trọng bảo mật. Đây phải là một hệ điều hành bạn có thể dùng để làm _Công việc Thực sự_ trong _Thế giới Thực_. Nơi đánh mất một chiếc laptop không thể dẫn tới một tình huống khẩn cấp về bảo mật. Vì vậy, đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ đĩa luôn bật*: Đây là bước quan trọng nhất để bảo vệ dữ liệu của bạn về mặt vật lý. Nếu máy tính của bạn bị thất lạc hoặc đánh cắp, dữ liệu được mã hóa hoàn toàn bằng LUKS (Linux Unified Key Setup) tiêu chuẩn.
2. *Tường lửa được bật theo mặc định*: Mọi lưu lượng đến đều bị chặn theo mặc định, với một vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS tới trình phân giải riêng của máy tính tại địa chỉ cầu Docker (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng mà Docker cấp cho các container của nó; và DNS multicast (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau, đồng thời cũng thông báo tên máy tính của bạn tại đó. Ngoài những ngoại lệ đó, tường lửa vẫn giữ các cho phép tiêu chuẩn của UFW cho ping, nhận địa chỉ từ router của bạn (DHCP) và khám phá UPnP. Ngay cả ssh cũng tắt cho tới khi bạn bật nó qua _Setup > Security > SSHD_, thao tác này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ khi đó mới mở cổng 22 (có giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa chặt quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị lộ ra thế giới bên ngoài.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối cuốn chiếu. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng nhanh chóng có sẵn để cài đặt bằng `omarchy-update`. Nhờ đó, bạn luôn chạy các phiên bản mới nhất và an toàn nhất của mọi thứ.
4. *Omarchy duy trì các gói và mirror của riêng mình*: Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM, cộng với Asahi ALARM trên Apple Silicon) và Omarchy Package Repository của riêng mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, mirror Arch — được bảo vệ sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại tính sẵn sàng tuyệt vời.

## Thay đổi mật khẩu của bạn

Trên một bản cài đặt đã mã hóa, bạn có hai mật khẩu: một mật khẩu để mở khóa ổ đĩa khi khởi động, và một mật khẩu bạn dùng để đăng nhập và `sudo`. Trình thiết lập đặt chúng giống nhau. _Update > Password_ trong menu Omarchy thay đổi cả hai cùng lúc, để chúng vẫn giống nhau: nó yêu cầu mật khẩu ổ đĩa hiện tại, rồi mật khẩu mới, thay đổi mật khẩu của ổ đĩa và sau đó đặt mật khẩu đăng nhập của bạn khớp với nó. Khi không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn. Nếu một lần thay đổi bị gián đoạn, hãy chạy lại _Update > Password_: nó sẽ yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất việc thay đổi và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong terminal.

## Chuyển giao một máy bạn đã sử dụng

Nếu bạn đang giao máy của mình cho người khác, bạn không phải cài đặt lại. Hãy chạy _Remove > Factory Reset_ trong menu Omarchy, nhập `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa nếu được yêu cầu, rồi khởi động lại. Thao tác đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa sạch danh tính của máy — các kết nối mạng, khóa máy chủ, và tất cả. Thứ khởi động trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ sở hữu mới nhập tên, mật khẩu và mật khẩu mã hóa của chính họ.

Nó hoạt động bằng cách khôi phục snapshot cơ sở mà trình cài đặt tạo ra, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO Omarchy. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn từng cho phép, việc đặt lại là xóa bỏ chứ không phải xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay vào đó.

## sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một chặng dài công việc hệ thống cho bạn. _Setup > Security > Passwordless Sudo_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 giờ**, **1 ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng mình (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập có thời hạn sẽ tự động hết hạn, kể cả ngay sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua hạn chót. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn vẫn tồn tại qua các lần khởi động lại và duy trì được bật cho tới khi bạn vô hiệu hóa nó.

Việc cập nhật hoặc gỡ bỏ gói cài đặt của Omarchy sẽ kết thúc mọi quyền cấp tạm thời trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi ủy quyền hoặc dọn dẹp, hãy giải quyết lỗi đó trước khi cố gắng bật một quyền cấp khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy tỉnh táo về điều này: trong khi nó đang bật, bất cứ thứ gì chạy với tư cách người dùng của bạn đều có thể làm bất cứ điều gì với tư cách root mà không bị hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để nhập mật khẩu đĩa: một máy từ xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Setup > Security > Passwordless Login_ đặt một khóa mở khóa đĩa vào ảnh khởi động, để máy khởi động thẳng tới màn hình desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc đánh thức khỏi trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, thao tác này sẽ gỡ khóa khỏi đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy trước người lấy mất nó: khóa đi theo nó. Chỉ bật nó trong thời gian bạn cần.

## Khóa ký

Khóa công khai cho mọi chữ ký ISO và gói trong repo Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([kiểm chứng tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai mọi bản cập nhật tiềm năng một cách liền mạch.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` hoặc `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
