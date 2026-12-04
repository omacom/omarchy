# Chơi game

Omarchy không chỉ dành cho _pRoDUcTiVItY_, nó còn để giải trí, và còn gì vui hơn chơi game? Omarchy đi kèm với cả một bộ công cụ chơi game — Steam và RetroArch cho game gốc và game retro, Epic Games Launcher, Battle.net, Lutris và Heroic cho các cửa hàng ngoài Steam, Moonlight để truyền phát từ PC, Xbox Cloud Gaming + NVIDIA GeForce NOW cho chơi game trên đám mây, cộng thêm Minecraft bất hủ.

Nhờ công trình tuyệt vời của Valve trên [lớp tương thích proton](https://en.wikipedia.org/wiki/Proton_(software)), hiện nay đã có hàng chục nghìn game hiện đại chơi được trên Linux. À, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Tất cả trình cài đặt game đều nằm trong _Install > Gaming_ ở menu Omarchy (`Super + Space`). Nếu muốn gỡ bỏ bất kỳ trình cài đặt nào, hãy dùng _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris và Heroic chỉ được cung cấp trên các máy x86.

Khi một game đang được chọn, con trỏ chuột sẽ tránh gây phiền: nó ẩn đi sau vài giây đứng yên và xuất hiện lại khi bạn di chuyển chuột. Rất tiện khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng cách chọn _Install > Gaming > Steam_ trong menu Omarchy (`Super + Space`).

Sau khi cài đặt xong, bạn sẽ có thể khởi chạy Steam bằng `Super + Space`.

Lưu ý rằng Steam có thể mất 10-20 giây để khởi động và sẽ không hiển thị bất kỳ dấu hiệu nào cho thấy nó đang tải.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng cách chọn _Install > Gaming > Epic Games_ trong menu Omarchy (`Super + Space`).

### Fortnite

Fortnite chạy trên Omarchy trong bản beta Linux của Epic, trên các PC Intel và AMD đã thiết lập Secure Boot:

1. Thiết lập [Secure Boot](48-security.md#secure-boot).
2. Cài đặt Epic Games Launcher, đăng nhập và cài đặt Fortnite.
3. Khởi động Fortnite và làm theo mọi hướng dẫn của Easy Anti-Cheat.

Các giải đấu vẫn chưa có trong bản beta Linux. Xem [FAQ về bản beta Linux của Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng cách chọn _Install > Gaming > RetroArch_ trong menu Omarchy (`Super + Space`). Nó đi kèm với đầy đủ các core libretro, nên mọi hệ máy cổ điển đều được hỗ trợ.

RetroArch đã được cấu hình sẵn hoàn toàn với shader CRT Royale tuyệt đẹp để có diện mạo retro hoàn hảo. Menu của nó là cảnh hoàng hôn pixel-art trên lưới neon, được vẽ bằng các màu của theme hiện tại của bạn, cùng với ảnh bìa bên cạnh mỗi game sau khi bạn quét ROM. Đổi theme và menu sẽ thay đổi theo vào lần khởi động RetroArch tiếp theo.

Để bắt đầu:

1. Thả các tệp BIOS vào `~/Games/bios` và ROM vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể tạo mục riêng cho một game yêu thích trong trình khởi chạy ứng dụng bằng _Install > Gaming > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, rồi nhảy thẳng vào game từ `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Cài đặt ứng dụng web Xbox Cloud Gaming bằng cách chọn _Install > Gaming > Xbox Cloud Gaming_ trong menu Omarchy (`Super + Space`). Nó "chỉ" là một ứng dụng web cho dịch vụ, nhưng khởi động nhanh và chạy rất tốt ở độ phân giải 1080p.

Ở những nơi dịch vụ có sẵn, Fortnite được truyền phát miễn phí bằng tài khoản Microsoft, và các gói Game Pass có chơi trên đám mây sẽ mở ra phần còn lại của thư viện.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cài đặt dịch vụ chơi game trên đám mây [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng cách chọn _Install > Gaming > NVIDIA GeForce NOW_ trong menu Omarchy (`Super + Space`). Một cách tuyệt vời khác để chơi những tựa game không có sẵn nguyên bản trên Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Cài đặt Minecraft bằng cách chọn _Install > Gaming > Minecraft_ trong menu Omarchy (`Super + Space`).

Giống như Steam, lưu ý rằng sau khi đăng nhập hoặc khởi động, có thể mất một lúc màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong lúc chờ.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Tay cầm Xbox

Tay cầm Xbox hoạt động ngay. Cắm một tay cầm bằng cáp USB, hoặc ghép nối qua Bluetooth (`Super + Ctrl + B`).

Nếu tay cầm không dây vẫn nhấp nháy sau khi ghép nối, hãy chạy _Install > Gaming > Xbox Controllers_ trong menu Omarchy (`Super + Space`) nếu mục đó có ở đó, sau đó quên tay cầm và ghép nối lại. Các thiết bị Bluetooth khác cũng có thể cần ghép nối lại.

Nếu bạn đã cài đặt một kernel khác hoặc đã giữ kernel của Omarchy không cho cập nhật, _Install > Gaming > Xbox Controllers_ sẽ bổ sung hỗ trợ Bluetooth để dùng khi tắt Secure Boot. Để chuyển sang driver đã ký, hãy quay lại chỉ dùng kernel của Omarchy, để nó cập nhật, rồi chạy `omarchy install gaming xbox-controllers`.

## Moonlight (Truyền phát game từ PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng cách chọn _Install > Gaming > Moonlight_ trong menu Omarchy (`Super + Space`), và bạn có thể truyền phát game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả hai máy đều có dây, luồng truyền phát sẽ cho cảm giác như đang chơi tại chỗ. Đặt độ phân giải gốc, 120Hz và bitrate tối đa, bạn có thể chơi các game chỉ dành cho Windows như Valorant hoặc Call of Duty ngay từ màn hình Omarchy của mình.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này sẽ cài đặt Sunshine và mở các cổng truyền phát Moonlight cho LAN và Tailscale của bạn.

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng cách chọn _Install > Gaming > Battle.net_ trong menu Omarchy (`Super + Space`). Điều này mang đến cho bạn các tựa game như Diablo, Starcraft và World of Warcraft dưới dạng cài đặt độc lập chạy trên GE-Proton — không cần Steam, Lutris hay Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng cách chọn _Install > Gaming > Lutris_ trong menu Omarchy (`Super + Space`). Lutris là cách để chơi các game Windows từ những cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng ở trên.

Quá trình cài đặt hơi trục trặc và đôi lúc trông như không có gì xảy ra — cứ kiên nhẫn, nó đang hoạt động trong nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng cách chọn _Install > Gaming > Heroic Launcher_ trong menu Omarchy (`Super + Space`). Heroic là trình khởi chạy mã nguồn mở cho các game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống như Lutris, nó có thể chậm và trục trặc trong lúc cài đặt game. Hãy cho nó thời gian.
