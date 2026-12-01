# Bảo mật

Omarchy cực kỳ nghiêm túc về bảo mật. Đây phải là một hệ điều hành mà bạn có thể dùng để làm _Công Việc Thực Thụ_ trong _Thế Giới Thực_. Nơi việc mất một chiếc laptop không thể dẫn đến một tình huống khẩn cấp về bảo mật. Vì vậy đây là những gì chúng tôi làm:

1. *Mã hóa toàn bộ ổ đĩa luôn được bật*: Đây là bước quan trọng nhất để bảo vệ dữ liệu của bạn về mặt vật lý. Nếu máy tính của bạn bị mất hoặc bị đánh cắp, dữ liệu được mã hóa hoàn toàn bằng LUKS tiêu chuẩn (Linux Unified Key Setup).
2. *Tường lửa được bật theo mặc định*: Mọi lưu lượng đến đều bị chặn theo mặc định, với vài ngoại lệ: cổng 53317 cho [LocalSend](https://localsend.org/); các truy vấn DNS tới trình phân giải của chính máy tính tại địa chỉ Docker bridge (172.17.0.1), được chấp nhận từ các dải địa chỉ riêng mà Docker cấp cho các container của nó; và multicast DNS (cổng 5353), cho phép máy in và các thiết bị khác trên mạng của bạn tìm thấy nhau và cũng thông báo tên máy tính của bạn ở đó. Ngoài những thứ đó, tường lửa vẫn giữ các cho phép tiêu chuẩn của UFW cho ping, nhận địa chỉ từ router của bạn (DHCP), và khám phá UPnP. Ngay cả ssh cũng tắt cho đến khi bạn bật nó qua _Cài đặt > Bảo mật > SSHD_, thao tác này ủy quyền khóa SSH của bạn, tắt đăng nhập bằng mật khẩu, và chỉ sau đó mới mở cổng 22 (được giới hạn tốc độ để chống brute force). Chúng tôi thậm chí còn khóa chặt quyền truy cập Docker bằng thiết lập [ufw-docker](https://github.com/chaifeng/ufw-docker) để ngăn các container của bạn vô tình bị lộ ra thế giới bên ngoài.
3. *Arch luôn có các bản cập nhật mới nhất*: Arch, bản phân phối nền tảng mà Omarchy được xây dựng trên đó, là một bản phân phối rolling. Điều này có nghĩa là bất kỳ lỗ hổng bảo mật nào được phát hiện và vá trong bất kỳ gói nào cũng nhanh chóng có sẵn để cài đặt bằng `omarchy-update`. Bằng cách đó, bạn luôn chạy các phiên bản mới nhất, an toàn nhất của mọi thứ.
4. *Omarchy tự duy trì các gói và mirror của riêng mình*: Theo mặc định, Omarchy chỉ dựa vào các gói từ các kho core/extra/multilib của chính Arch (của Arch Linux ARM trên các máy ARM) và Kho Gói Omarchy của riêng mình. Bạn có thể cài đặt phần mềm trực tiếp từ AUR, nhưng bản cài đặt cơ sở thì không — chỉ một vài bản cài đặt tùy chọn, như các trình duyệt của bên thứ ba, mới lấy từ AUR.
5. *Cloudflare bảo vệ chúng tôi khỏi DDoS*: Cơ sở hạ tầng phân phối của Omarchy — các ISO, các gói Omarchy, mirror Arch — được bảo vệ sau lá chắn DDoS đáng gờm của Cloudflare và được lưu trữ trên CDN của họ. Điều này mang lại khả năng sẵn sàng tuyệt vời.

## Thay đổi mật khẩu của bạn

Bạn có hai mật khẩu trên một bản cài đặt đã mã hóa: mật khẩu mở khóa ổ đĩa khi khởi động, và mật khẩu bạn dùng để đăng nhập và `sudo`. Thiết lập làm cho chúng giống nhau. _Cập nhật > Mật khẩu_ trong menu Omarchy thay đổi cả hai cùng lúc, vì vậy chúng vẫn giống nhau: nó yêu cầu mật khẩu ổ đĩa hiện tại, sau đó là mật khẩu mới, thay đổi mật khẩu của ổ đĩa rồi đặt mật khẩu đăng nhập của bạn cho khớp. Nếu không có mã hóa ổ đĩa, nó chỉ thay đổi mật khẩu đăng nhập của bạn. Nếu một thay đổi bị gián đoạn, hãy chạy lại _Cập nhật > Mật khẩu_: nó yêu cầu mật khẩu hiện đang mở khóa ổ đĩa, hoàn tất thay đổi, và đặt mật khẩu đăng nhập của bạn thành mật khẩu đó. Để thay đổi mật khẩu của một ổ đĩa đã mã hóa khác, hãy chạy `omarchy-drive-password` trong một terminal.

## Bàn giao một chiếc máy bạn đã dùng

Nếu bạn đang bàn giao máy của mình cho người khác, bạn không cần phải cài đặt lại. Hãy chạy _Gỡ bỏ > Khôi phục cài đặt gốc_ trong menu Omarchy, gõ `reset` để xác nhận, nhập mật khẩu mã hóa ổ đĩa nếu được yêu cầu, và khởi động lại. Thao tác đó xóa mọi tài khoản người dùng và mọi thứ trong `/home`, loại bỏ mọi gói và thay đổi hệ thống bạn đã thực hiện kể từ khi cài đặt, và xóa danh tính của máy — các kết nối mạng, khóa host, và tất cả. Thứ khởi động trở lại là trình hướng dẫn thiết lập từ lần khởi động đầu tiên, sẵn sàng để chủ sở hữu mới nhập tên và mật khẩu của riêng họ, mật khẩu này cũng mở khóa ổ đĩa nếu ổ đĩa được mã hóa.

Nó hoạt động bằng cách khôi phục snapshot cơ sở mà trình cài đặt tạo ra, vì vậy nó chỉ khả dụng trên các máy được cài đặt từ ISO của Omarchy. Và trên một ổ đĩa được cài đặt mà không có mã hóa, như các trình cài đặt cũ hơn đã cho phép, việc đặt lại là xóa chứ không phải xóa an toàn, vì vậy nếu dữ liệu nhạy cảm, hãy cài đặt mới thay vào đó.

## Sudo không cần mật khẩu

Đôi khi bạn muốn `sudo` ngừng hỏi, thường nhất là khi một AI agent đang làm một chặng dài công việc hệ thống cho bạn. _Cài đặt > Bảo mật > Sudo không cần mật khẩu_ hỏi bạn muốn cho phép truy cập trong bao lâu: **15 phút**, **1 giờ**, **1 ngày**, hoặc **Vĩnh viễn**. Một biểu tượng cảnh báo màu đỏ xuất hiện bên cạnh các chỉ báo khác trên thanh menu trong khi quyền truy cập đang hoạt động. Nhấp vào nó hoặc chạy lại lệnh để tắt quyền truy cập. Bạn cũng có thể truyền số phút của riêng bạn (từ 1 đến 1440) bằng `omarchy-sudo-passwordless 30`, hoặc dùng `omarchy-sudo-passwordless permanent`.

Quyền truy cập có thời hạn sẽ tự động hết hạn, bao gồm ngay sau khi tiếp tục từ trạng thái tạm dừng đã vượt qua thời hạn. Khởi động lại máy tính sẽ kết thúc nó sớm. Quyền truy cập vĩnh viễn tồn tại qua các lần khởi động lại và vẫn được bật cho đến khi bạn tắt nó.

Việc cập nhật hoặc gỡ bỏ gói cài đặt của Omarchy sẽ kết thúc bất kỳ quyền cấp tạm thời nào trước khi hỗ trợ hết hạn của nó thay đổi. Nếu lệnh báo lỗi ủy quyền hoặc lỗi dọn dẹp, hãy giải quyết lỗi đó trước khi thử bật một quyền cấp khác; một lỗi không có nghĩa là quyền truy cập không cần mật khẩu đang không hoạt động.

Hãy tỉnh táo về điều này: trong khi nó đang bật, bất cứ thứ gì chạy dưới người dùng của bạn đều có thể làm bất cứ điều gì với quyền root mà không bị hỏi. Đó là toàn bộ mục đích, và đó cũng là toàn bộ rủi ro.

## Đăng nhập không cần mật khẩu

Một số máy phải khởi động khi không có ai ở đó để gõ mật khẩu ổ đĩa: một máy ở xa, một máy chủ tại nhà, hoặc một máy bạn đã giao cho một agent. _Cài đặt > Bảo mật > Đăng nhập không cần mật khẩu_ đặt một khóa mở khóa ổ đĩa vào image khởi động, vì vậy máy khởi động thẳng tới desktop của bạn, cho **Lần khởi động tiếp theo**, **3 lần khởi động tiếp theo**, hoặc **Luôn luôn**. Việc thức dậy từ trạng thái ngủ cũng ngừng yêu cầu mật khẩu của bạn. Chạy lại nó để tắt, thao tác này sẽ gỡ khóa khỏi ổ đĩa.

Trong khi nó đang bật, mã hóa không còn bảo vệ máy chống lại người lấy nó: khóa đi cùng với nó. Chỉ bật nó trong thời gian bạn cần.

## Khóa ký

Khóa công khai cho mọi chữ ký ISO và gói của kho Omarchy là `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([xác minh tại openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Gói `omarchy/omarchy-keyring` cũng chứa khóa này và sẽ được dùng để triển khai mọi bản cập nhật tiềm năng một cách liền mạch.

Bạn có thể tìm chữ ký cho bất kỳ bản phát hành ISO nào bằng cách thêm `.sig` vào URL của nó, như `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` hoặc `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
