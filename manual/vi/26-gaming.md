# Chơi game

Omarchy không chỉ dành cho _pRoDUcTiVItY_, nó còn dành cho giải trí, và còn gì vui hơn chơi game? Omarchy đi kèm với cả một bộ tùy chọn chơi game — Steam và RetroArch cho chơi game gốc và game retro, Epic Games Launcher, Battle.net, Lutris, và Heroic cho các cửa hàng không phải Steam, Moonlight cho streaming từ PC, Xbox Cloud Gaming + NVIDIA GeForce NOW cho chơi game trên đám mây, cộng với Minecraft bất hủ.

Nhờ công trình đáng kinh ngạc của Valve trên [lớp tương thích Proton](https://en.wikipedia.org/wiki/Proton_(software)), hiện nay có hàng chục nghìn trò chơi hiện đại có thể chơi được trên Linux. Ồ, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Tất cả các trình cài đặt game đều nằm trong _Install > Gaming_ trong menu Omarchy (`Super + Space`). Nếu bạn muốn gỡ bỏ một cái, hãy dùng _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, và Heroic chỉ được cung cấp trên các máy x86.

Khi một trò chơi đang được focus, con trỏ chuột sẽ tránh đường: nó ẩn đi sau vài giây không di chuyển, và hiện lại khi bạn di chuyển chuột. Tiện lợi khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng cách chọn _Install > Gaming > Steam_ từ menu Omarchy (`Super + Space`).

Sau khi đã cài đặt, bạn sẽ có thể khởi chạy Steam bằng `Super + Space`.

Lưu ý Steam có thể mất 10-20 giây để khởi động, và nó sẽ không đưa ra bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng cách chọn _Install > Gaming > Epic Games_ từ menu Omarchy (`Super + Space`).

### Fortnite

Fortnite chạy trên Omarchy trong bản beta Linux của Epic, trên các PC Intel và AMD với Secure Boot đã được thiết lập:

1. Thiết lập [Secure Boot](48-security.md#secure-boot).
2. Cài đặt Epic Games Launcher, đăng nhập, và cài đặt Fortnite.
3. Khởi động Fortnite và làm theo bất kỳ hướng dẫn Easy Anti-Cheat nào.

Các giải đấu chưa có sẵn trong bản beta Linux. Xem [FAQ bản beta Linux của Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng cách chọn _Install > Gaming > RetroArch_ từ menu Omarchy (`Super + Space`). Nó đi kèm với đầy đủ bộ libretro cores, vì vậy mọi hệ máy cổ điển đều được hỗ trợ.

RetroArch được cấu hình sẵn hoàn toàn với shader CRT Royale tuyệt đẹp cho diện mạo retro hoàn hảo đó. Menu của nó là một cảnh hoàng hôn pixel-art trên lưới neon, được vẽ bằng các màu của theme hiện tại của bạn, với box art bên cạnh mỗi trò chơi sau khi bạn đã quét các ROM của mình. Đổi theme và menu sẽ đi theo vào lần tiếp theo bạn khởi động RetroArch.

Để bắt đầu:

1. Thả các file BIOS của bạn vào `~/Games/bios` và các ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng để chơi.

Bạn cũng có thể cho một trò chơi yêu thích mục riêng của nó trong app launcher bằng _Install > Gaming > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, và nhảy thẳng vào trò chơi từ `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Cài đặt web app Xbox Cloud Gaming bằng cách chọn _Install > Gaming > Xbox Cloud Gaming_ từ menu Omarchy (`Super + Space`). Nó "chỉ" là một web app cho dịch vụ, nhưng nó khởi động nhanh và chạy tuyệt vời ở 1080p.

Ở nơi dịch vụ có sẵn, Fortnite stream miễn phí với một tài khoản Microsoft, và các gói Game Pass có cloud play mở ra phần còn lại của thư viện.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cài đặt dịch vụ chơi game trên đám mây [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng cách chọn _Install > Gaming > NVIDIA GeForce NOW_ từ menu Omarchy (`Super + Space`). Một cách tuyệt vời khác để chơi các tựa game không có sẵn nguyên bản trên Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Cài đặt Minecraft bằng cách chọn _Install > Gaming > Minecraft_ từ menu Omarchy (`Super + Space`).

Giống như Steam, lưu ý rằng có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong lúc bạn đang chờ.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Tay cầm Xbox

Tay cầm Xbox dùng được ngay. Cắm một cái bằng cáp USB, hoặc ghép nối nó qua Bluetooth (`Super + Ctrl + B`).

Nếu một tay cầm không dây cứ nhấp nháy sau khi ghép nối, hãy chạy _Install > Gaming > Xbox Controllers_ từ menu Omarchy (`Super + Space`) nếu nó có ở đó, rồi forget tay cầm và ghép nối lại. Các thiết bị Bluetooth khác cũng có thể cần ghép nối lại.

Nếu bạn đã cài một kernel khác hoặc đã giữ kernel của Omarchy không cho cập nhật, _Install > Gaming > Xbox Controllers_ sẽ thêm hỗ trợ Bluetooth để dùng khi Secure Boot tắt. Để chuyển sang driver đã ký, hãy quay lại chỉ dùng kernel của Omarchy, để nó cập nhật, rồi chạy `omarchy install gaming xbox-controllers`.

## Công cụ chơi game

Cài đặt MangoHud, Gamescope, và GameMode trong một lần bằng cách chọn _Install > Gaming > Gaming Tools_ từ menu Omarchy (`Super + Space`). Dùng chúng từ launch options của một trò chơi trong Steam hoặc một launcher khác: `MANGOHUD=1 %command%` hiển thị một overlay với FPS và thời gian khung hình, `gamemoderun %command%` cho trò chơi ưu tiên CPU, và `gamescope -f -- %command%` chạy nó trong micro-compositor riêng của nó. Đăng xuất và đăng nhập lại sau khi cài đặt để GameMode có thể áp dụng các tăng độ ưu tiên của nó.

## Moonlight (Streaming game từ PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng cách chọn _Install > Gaming > Moonlight_ từ menu Omarchy (`Super + Space`), và bạn có thể stream game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả hai máy đều nối dây, stream cho cảm giác như chơi tại chỗ. Đặt native resolution, 120Hz, và maximum bitrate, và bạn có thể chơi các game chỉ có trên Windows như Valorant hoặc Call of Duty từ desktop Omarchy của bạn.

Bạn cũng có thể biến một máy Omarchy thành host bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng streaming Moonlight cho LAN và Tailscale của bạn.

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng cách chọn _Install > Gaming > Battle.net_ từ menu Omarchy (`Super + Space`). Điều này cho bạn các tựa game như Diablo, Starcraft, và World of Warcraft dưới dạng cài đặt độc lập chạy dưới GE-Proton — không cần Steam, Lutris, hay Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng cách chọn _Install > Gaming > Lutris_ từ menu Omarchy (`Super + Space`). Lutris là cách để chơi các game Windows từ các cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng ở trên.

Việc cài đặt hơi lủng củng và trông như không có gì đang xảy ra vào một số lúc — cứ kiên nhẫn, nó đang làm việc ở nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng cách chọn _Install > Gaming > Heroic Launcher_ từ menu Omarchy (`Super + Space`). Heroic là một launcher mã nguồn mở cho các game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống như Lutris, nó có thể cảm thấy chậm và lủng củng trong khi cài đặt game. Hãy cho nó thời gian.
