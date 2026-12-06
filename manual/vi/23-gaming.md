# Chơi game

Omarchy không chỉ dành cho _pRoDUcTiVItY_, nó còn để giải trí, và có gì vui hơn chơi game? Nhờ công trình đáng kinh ngạc của Valve trên [lớp tương thích Proton](https://en.wikipedia.org/wiki/Proton_(software)), thứ cho phép các game Windows chạy trên Linux, giờ đây đã có hàng chục nghìn game hiện đại có thể chơi được ở đây. Ồ, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Mọi trình cài đặt game đều nằm dưới _Install > Gaming_ trong menu Omarchy (`Super + Space`), và _Remove > Gaming_ sẽ gỡ bỏ bất kỳ trình nào trong số chúng. Sau khi cài đặt, bạn khởi động từng trình bằng cách gõ tên của nó ở đó, giống như bất kỳ ứng dụng nào khác.

| Trình cài đặt | Dùng để làm gì | Máy |
| --- | --- | --- |
| [Steam](#steam) | Thư viện Steam của bạn, với các game Windows chạy qua Proton | Tất cả |
| [Epic Games](#epic-games) | Epic Games Launcher, bao gồm Fortnite | Chỉ x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Chỉ x86 |
| [Lutris](#lutris-windows-games) | Game Windows từ các cửa hàng như EA và Ubisoft Connect | Chỉ x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, và thư viện Epic của bạn | Chỉ x86 |
| [RetroArch](#retroarch) | Giả lập các hệ máy cổ điển | Tất cả |
| [Minecraft](#minecraft) | Minecraft | Chỉ x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Truyền phát đám mây từ Microsoft | Tất cả |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Truyền phát đám mây từ NVIDIA | Chỉ x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Truyền phát từ PC chơi game của chính bạn | Tất cả |
| [Gaming Tools](#gaming-tools) | MangoHud, Gamescope, và GameMode | Tất cả |
| [Xbox Controllers](#xbox-controllers) | Bản sửa lỗi cho các tay cầm không dây không chịu ghép nối | Tất cả |

Trong khi một game đang được chọn, con trỏ chuột sẽ tránh đường: nó ẩn đi sau vài giây đứng yên, và xuất hiện trở lại khi bạn di chuyển chuột. Tiện lợi khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng _Install > Gaming > Steam_.

Lưu ý rằng Steam có thể mất 10-20 giây để khởi động, và nó sẽ không cung cấp bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

![Cửa hàng Steam đang chạy trên Omarchy](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng _Install > Gaming > Epic Games_.

### Fortnite

Fortnite chạy trên Omarchy trong bản beta Linux của Epic, trên các PC Intel và AMD đã thiết lập Secure Boot:

1. Thiết lập [Secure Boot](49-security.md#secure-boot).
2. Cài đặt Epic Games Launcher, đăng nhập, và cài đặt Fortnite.
3. Khởi động Fortnite và làm theo bất kỳ hướng dẫn Easy Anti-Cheat nào.

Các giải đấu vẫn chưa có trong bản beta Linux. Xem [FAQ về bản beta Linux của Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng _Install > Gaming > Battle.net_. Điều này mang đến cho bạn các tựa game như Diablo, Starcraft, và World of Warcraft dưới dạng một bản cài đặt độc lập chạy trên GE-Proton (một bản dựng Proton của cộng đồng), vì vậy không cần Steam, Lutris, hay Heroic.

![StarCraft đang chạy qua Battle.net](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng _Install > Gaming > Lutris_. Lutris là cách để chơi các game Windows từ các cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng ở đây.

Việc cài đặt hơi lủng củng và có lúc trông như không có gì đang xảy ra. Cứ kiên nhẫn, nó đang hoạt động trong nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng _Install > Gaming > Heroic Launcher_. Heroic là một launcher mã nguồn mở cho các game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống như Lutris, nó có thể cảm thấy chậm và lủng củng trong khi cài đặt game. Hãy cho nó thời gian.

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng _Install > Gaming > RetroArch_. Nó đi kèm với đầy đủ bộ libretro cores (chính là các trình giả lập), vì vậy mọi hệ máy cổ điển đều được bao phủ.

RetroArch được cấu hình sẵn hoàn toàn với shader CRT Royale tuyệt đẹp cho diện mạo retro hoàn hảo đó. Menu của nó là một cảnh hoàng hôn pixel-art trên một lưới neon, được vẽ bằng các màu của theme hiện tại của bạn, với ảnh bìa hộp bên cạnh mỗi game sau khi bạn đã quét các ROM của mình. Đổi theme và menu sẽ đi theo vào lần tiếp theo bạn khởi động RetroArch.

Để bắt đầu:

1. Thả các file BIOS của bạn vào `~/Games/bios` và các ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng cách nhấn `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể cấp cho một game yêu thích mục riêng của nó trong menu Omarchy bằng _Install > Gaming > RetroArch Game Launcher_, thứ cho phép bạn chọn một core và một ROM, và nhảy thẳng vào game từ `Super + Space`.

![Một game arcade đang chạy trong RetroArch với bộ lọc CRT](images/gaming-retroarch.webp)

## Minecraft

Cài đặt Minecraft bằng _Install > Gaming > Minecraft_.

Giống như Steam, nó có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong khi đang chờ.

![Minecraft launcher](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Cài đặt web app Xbox Cloud Gaming bằng _Install > Gaming > Xbox Cloud Gaming_. Nó "chỉ" là một web app cho dịch vụ, nhưng nó khởi động nhanh và chạy rất tốt ở 1080p.

Ở những nơi dịch vụ có sẵn, Fortnite truyền phát miễn phí với một tài khoản Microsoft, và các gói Game Pass có chơi trên đám mây sẽ mở ra phần còn lại của danh mục.

![Thư viện Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Cài đặt dịch vụ chơi game đám mây [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng _Install > Gaming > NVIDIA GeForce NOW_. Một cách tuyệt vời khác để chơi các tựa game không có sẵn nguyên bản trên Linux.

![Thư viện game NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Truyền phát game từ một PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng _Install > Gaming > Moonlight_, và bạn có thể truyền phát game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả hai máy đều có dây, luồng truyền phát cho cảm giác như ở máy cục bộ. Đặt độ phân giải gốc, 120Hz, và bitrate tối đa, và bạn có thể chơi các game chỉ dành cho Windows như Valorant hoặc Call of Duty từ desktop Omarchy của mình.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng truyền phát Moonlight cho LAN và Tailscale của bạn.

## Gaming Tools

Cài đặt MangoHud, Gamescope, và GameMode trong một lần bằng _Install > Gaming > Gaming Tools_. Bạn dùng chúng từ các tùy chọn khởi chạy của một game trong Steam hoặc một launcher khác:

| Tùy chọn khởi chạy | Nó làm gì |
| --- | --- |
| `MANGOHUD=1 %command%` | Hiển thị một lớp phủ với FPS và thời gian khung hình |
| `gamemoderun %command%` | Cấp ưu tiên CPU cho game |
| `gamescope -f -- %command%` | Chạy game toàn màn hình trong compositor nhỏ của riêng nó, tách biệt khỏi desktop |

Đăng xuất và đăng nhập lại sau khi cài đặt để GameMode có thể áp dụng các đợt tăng ưu tiên của nó.

## Laptop có hai GPU

Một số laptop chơi game, như ASUS ROG Zephyrus G14, có cả một GPU tích hợp tiết kiệm điện và một GPU chuyên dụng cho game. Trên những máy đó, menu Omarchy có một công tắc dưới _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ chỉ dùng GPU tích hợp, và giữ GPU chuyên dụng tắt. Đó là lựa chọn dành cho thời lượng pin.
- _Switch to dGPU_ quay lại chế độ hybrid, trong đó GPU chuyên dụng sẵn sàng cho game.

Chỉ cái bạn hiện không ở trong đó mới được hiển thị. Chọn nó sẽ yêu cầu bạn xác nhận, rồi khởi động lại, vì thay đổi chỉ có hiệu lực khi khởi động mới. Lần đầu tiên, nó cũng cài đặt công cụ `supergfxctl` thực hiện việc chuyển đổi.

Từ một terminal, `omarchy device gpu hybrid` làm điều tương tự. Trên một máy có một GPU, mục này hoàn toàn không có trong menu.

## Xbox Controllers

Các tay cầm Xbox cứ thế là hoạt động. Cắm một cái bằng cáp USB, hoặc ghép nối nó qua Bluetooth (`Super + Ctrl + B`).

Nếu một tay cầm không dây cứ nhấp nháy sau khi ghép nối, hãy chạy _Install > Gaming > Xbox Controllers_ nếu nó có ở đó, rồi quên tay cầm đi và ghép nối lại. Các thiết bị Bluetooth khác cũng có thể cần ghép nối lại.

Nếu bạn đã cài đặt một kernel khác hoặc đã giữ kernel của Omarchy không cho cập nhật, _Install > Gaming > Xbox Controllers_ sẽ thêm hỗ trợ Bluetooth chỉ hoạt động khi [Secure Boot](49-security.md#secure-boot) tắt. Để chuyển sang driver đã ký, hãy quay lại chỉ dùng kernel của Omarchy, để nó cập nhật, rồi chạy `omarchy install gaming xbox-controllers`.
