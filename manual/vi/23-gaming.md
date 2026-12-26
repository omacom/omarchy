# Chơi game

Omarchy không chỉ dành cho _pRoDUcTiVItY_, nó còn để vui chơi, và có gì vui hơn chơi game? Nhờ công việc đáng kinh ngạc của Valve trên [lớp tương thích Proton](https://en.wikipedia.org/wiki/Proton_(software)), thứ cho phép game Windows chạy trên Linux, hiện đã có hàng chục nghìn game hiện đại chơi được ở đây. Ồ, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Mọi trình cài đặt game đều nằm trong _Install > Gaming_ trong menu Omarchy (`Super + Space`), và _Remove > Gaming_ sẽ gỡ bỏ bất kỳ trình nào trong số chúng. Sau khi cài đặt, bạn khởi động từng trình bằng cách gõ tên của nó ở đó, như mọi ứng dụng khác.

| Trình cài đặt | Dùng để làm gì | Máy |
| --- | --- | --- |
| [Steam](#steam) | Thư viện Steam của bạn, với game Windows chạy qua Proton | Tất cả |
| [Epic Games](#epic-games) | Epic Games Launcher, bao gồm Fortnite | Chỉ x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Chỉ x86 |
| [Lutris](#lutris-windows-games) | Game Windows từ các cửa hàng như EA và Ubisoft Connect | Chỉ x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming và thư viện Epic của bạn | Chỉ x86 |
| [RetroArch](#retroarch) | Giả lập các hệ máy cổ điển | Tất cả |
| [Minecraft](#minecraft) | Minecraft | Chỉ x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Truyền phát đám mây từ Microsoft | Tất cả |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Truyền phát đám mây từ NVIDIA | Chỉ x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Truyền phát từ PC chơi game của riêng bạn | Tất cả |
| [Xbox Controllers](#xbox-controllers) | Bản sửa lỗi cho tay cầm không dây không chịu ghép nối | Tất cả |

Khi một game đang được focus, con trỏ chuột sẽ tránh đường: nó ẩn đi sau vài giây đứng yên, và hiện lại khi bạn di chuyển chuột. Tiện lợi khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng _Install > Gaming > Steam_.

Lưu ý rằng Steam có thể mất 10-20 giây để khởi động, và nó sẽ không cho bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

![Cửa hàng Steam đang chạy trên Omarchy](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng _Install > Gaming > Epic Games_.

### Fortnite

Fortnite chạy trên Omarchy trong bản beta Linux của Epic, trên PC Intel và AMD đã thiết lập Secure Boot:

1. Thiết lập [Secure Boot](49-security.md#secure-boot).
2. Cài đặt Epic Games Launcher, đăng nhập và cài đặt Fortnite.
3. Khởi động Fortnite và làm theo mọi lời nhắc của Easy Anti-Cheat.

Các giải đấu chưa có trong bản beta Linux. Xem [Câu hỏi thường gặp về bản beta Linux của Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng _Install > Gaming > Battle.net_. Thao tác này cho bạn các tựa game như Diablo, Starcraft và World of Warcraft dưới dạng bản cài đặt độc lập chạy trên GE-Proton (một bản dựng Proton của cộng đồng), vì vậy không cần Steam, Lutris hay Heroic.

![StarCraft đang chạy qua Battle.net](images/gaming-starcraft.webp)

## Lutris (game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng _Install > Gaming > Lutris_. Lutris là cách để chơi game Windows từ các cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng ở đây.

Quá trình cài đặt hơi lủng củng và có lúc trông như chẳng có gì đang xảy ra. Cứ kiên nhẫn, nó đang hoạt động trong nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng _Install > Gaming > Heroic Launcher_. Heroic là một trình khởi chạy mã nguồn mở cho game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống Lutris, nó có thể cho cảm giác chậm và lủng củng khi cài đặt game. Hãy cho nó thời gian.

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng _Install > Gaming > RetroArch_. Nó đi kèm với trọn bộ libretro core (chính là các trình giả lập), vì vậy mọi hệ máy cổ điển đều được hỗ trợ.

RetroArch được cấu hình sẵn hoàn toàn với shader CRT Royale tuyệt đẹp cho vẻ ngoài retro hoàn hảo đó. Menu của nó là cảnh hoàng hôn pixel-art trên lưới neon, được vẽ bằng màu sắc của theme hiện tại của bạn, với box art bên cạnh mỗi game sau khi bạn đã quét ROM của mình. Chuyển theme và menu sẽ theo theme đó vào lần tiếp theo bạn khởi động RetroArch.

Để bắt đầu:

1. Thả các file BIOS của bạn vào `~/Games/bios` và ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng cách nhấn `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể cho một game yêu thích mục riêng của nó trong menu Omarchy bằng _Install > Gaming > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, rồi nhảy thẳng vào game từ `Super + Space`.

![Một game arcade đang chạy trong RetroArch với bộ lọc CRT](images/gaming-retroarch.webp)

## Minecraft

Cài đặt Minecraft bằng _Install > Gaming > Minecraft_.

Giống Steam, nó có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong lúc chờ đợi.

![Trình khởi chạy Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Cài đặt ứng dụng web Xbox Cloud Gaming bằng _Install > Gaming > Xbox Cloud Gaming_. Nó "chỉ" là một ứng dụng web cho dịch vụ, nhưng nó khởi động nhanh và chạy rất tốt ở 1080p.

Ở những nơi dịch vụ có sẵn, Fortnite truyền phát miễn phí bằng tài khoản Microsoft, và các gói Game Pass có chơi qua đám mây sẽ mở ra phần còn lại của danh mục.

![Thư viện Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Cài đặt dịch vụ chơi game đám mây [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng _Install > Gaming > NVIDIA GeForce NOW_. Một cách tuyệt vời khác để chơi các tựa game không có sẵn nguyên bản trên Linux.

![Thư viện game NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (Truyền phát game từ PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng _Install > Gaming > Moonlight_, và bạn có thể truyền phát game từ PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả hai máy đều có dây, luồng truyền phát cho cảm giác như ngay tại máy. Đặt độ phân giải gốc, 120Hz và bitrate tối đa, và bạn có thể chơi các game chỉ dành cho Windows như Valorant hoặc Call of Duty từ desktop Omarchy của mình.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng truyền phát Moonlight cho LAN và Tailscale của bạn.

## Laptop có hai GPU

Một số laptop chơi game, như ASUS ROG Zephyrus G14, có cả GPU tích hợp tiết kiệm điện và GPU rời dành cho game. Trên những máy đó, menu Omarchy có một công tắc trong _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ chỉ dùng GPU tích hợp, và giữ GPU rời tắt. Đó là lựa chọn cho thời lượng pin.
- _Switch to dGPU_ quay lại chế độ hybrid, trong đó GPU rời sẵn sàng cho game.

Chỉ lựa chọn bạn đang không dùng mới được hiển thị. Chọn nó sẽ yêu cầu bạn xác nhận, rồi khởi động lại, vì thay đổi chỉ có hiệu lực khi khởi động mới. Lần đầu tiên, nó cũng cài đặt công cụ `supergfxctl` thực hiện việc chuyển đổi.

Từ terminal, `omarchy device gpu hybrid` cũng làm điều tương tự. Trên máy có một GPU, mục đó hoàn toàn không có trong menu.

## Xbox Controllers

Tay cầm Xbox dùng được ngay. Cắm một chiếc bằng cáp USB, hoặc ghép nối nó qua Bluetooth (`Super + Ctrl + B`).

Nếu một tay cầm không dây cứ nhấp nháy sau khi ghép nối, hãy chạy _Install > Gaming > Xbox Controllers_ nếu nó có ở đó, rồi quên tay cầm đi và ghép nối lại. Các thiết bị Bluetooth khác cũng có thể cần ghép nối lại.

Nếu bạn đã cài đặt một kernel khác hoặc giữ kernel của Omarchy không cho cập nhật, _Install > Gaming > Xbox Controllers_ sẽ thêm hỗ trợ Bluetooth chỉ hoạt động khi [Secure Boot](49-security.md#secure-boot) tắt. Để chuyển sang driver đã ký, hãy quay lại chỉ dùng kernel của Omarchy, để nó cập nhật, rồi chạy `omarchy install gaming xbox-controllers`.
