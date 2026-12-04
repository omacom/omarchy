# Chơi game

Omarchy không chỉ dành cho _pRoDUcTiVItY_, nó còn dành cho giải trí, và còn gì vui hơn chơi game? Omarchy đi kèm với cả một bộ tùy chọn chơi game — Steam và RetroArch cho game native và game retro, Epic Games Launcher, Battle.net, Lutris và Heroic cho các cửa hàng ngoài Steam, Moonlight để stream từ PC, Xbox Cloud Gaming + NVIDIA GeForce NOW cho cloud, cộng thêm Minecraft không bao giờ lỗi thời.

Nhờ công việc đáng kinh ngạc của Valve trên [lớp tương thích Proton](https://en.wikipedia.org/wiki/Proton_(software)), giờ đây đã có hàng chục nghìn game hiện đại chơi được trên Linux. Ồ, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Tất cả trình cài đặt game đều nằm trong _Install > Gaming_ trong menu của Omarchy (`Super + Space`). Nếu bao giờ muốn gỡ bỏ một cái, hãy dùng _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris và Heroic chỉ được cung cấp trên máy x86.

Khi một game đang có focus, con trỏ chuột sẽ tránh đường: nó ẩn đi sau vài giây đứng yên, và hiện lại khi bạn di chuyển chuột. Rất tiện khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng cách chọn _Install > Gaming > Steam_ từ menu của Omarchy (`Super + Space`).

Sau khi đã cài đặt, bạn sẽ có thể khởi chạy Steam bằng `Super + Space`.

Lưu ý rằng Steam có thể mất 10-20 giây để khởi động, và nó sẽ không cho bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng cách chọn _Install > Gaming > Epic Games_ từ menu của Omarchy (`Super + Space`). Đây là launcher Linux native của chính Epic, vẫn đang ở bản preview, và nó tự thiết lập Proton ngay lần đầu tiên một game Windows cần tới nó. Các game dựa vào anti-cheat, như Fortnite, vẫn chưa chạy được trên Linux.

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng cách chọn _Install > Gaming > RetroArch_ từ menu của Omarchy (`Super + Space`). Nó đi kèm với bộ đầy đủ các core libretro, vì vậy tất cả các hệ máy cổ điển đều được hỗ trợ.

RetroArch đã được cấu hình sẵn hoàn toàn với shader CRT Royale xinh đẹp cho vẻ ngoài retro hoàn hảo đó. Menu của nó là một cảnh hoàng hôn pixel-art trên một lưới neon, được vẽ bằng các màu của theme hiện tại của bạn, với box art bên cạnh mỗi game sau khi bạn đã quét ROM của mình. Đổi theme và menu sẽ thay đổi theo vào lần tiếp theo bạn khởi động RetroArch.

Để bắt đầu:

1. Thả các file BIOS của bạn vào `~/Games/bios` và ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể cho một game yêu thích mục riêng của chính nó trong trình khởi chạy ứng dụng bằng _Install > Gaming > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, và nhảy thẳng vào game từ `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Cài đặt web app Xbox Cloud Gaming bằng cách chọn _Install > Gaming > Xbox Cloud Gaming_ từ menu của Omarchy (`Super + Space`). Nó "chỉ" là một web app cho dịch vụ, nhưng nó khởi động nhanh và chạy rất tốt ở 1080p.

Nếu bạn đã có Xbox Game Pass, đây là một cách chắc chắn để chơi Fortnite và các tựa game khác mà bạn không thể chạy native trên Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cài đặt dịch vụ chơi game trên cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng cách chọn _Install > Gaming > NVIDIA GeForce NOW_ từ menu của Omarchy (`Super + Space`). Một cách tuyệt vời khác để chơi các tựa game không có sẵn native trên Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Cài đặt Minecraft bằng cách chọn _Install > Gaming > Minecraft_ từ menu của Omarchy (`Super + Space`).

Giống như Steam, lưu ý rằng có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong lúc bạn đang chờ.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Tay cầm Xbox

Cài đặt hỗ trợ cho tay cầm Xbox Bluetooth bằng cách chọn _Install > Gaming > Xbox Controllers_ từ menu của Omarchy (`Super + Space`). Ghép nối các tay cầm qua Bluetooth (`Super + Ctrl + B`) và chúng sẽ hoạt động trong tất cả các game của bạn. Bạn không cần cái này nếu bạn chỉ cắm tay cầm bằng cáp USB-C.

## Moonlight (Truyền phát game từ một PC)

Cài đặt [client Moonlight](https://github.com/moonlight-stream/moonlight-qt) bằng cách chọn _Install > Gaming > Moonlight_ từ menu của Omarchy (`Super + Space`), và bạn có thể stream game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả máy Omarchy của bạn và PC chơi game từ xa đều được cắm dây, trải nghiệm sẽ không thể phân biệt với việc chơi tại chỗ. Tăng độ phân giải lên native, đặt tần số quét thành 120Hz, và tăng bitrate lên tối đa — đây là cách tốt nhất để chơi các game bắn súng cạnh tranh như Fortnite trên Linux.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng stream của Moonlight cho LAN và Tailscale của bạn.

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng cách chọn _Install > Gaming > Battle.net_ từ menu của Omarchy (`Super + Space`). Điều này cho bạn các tựa game như Diablo, Starcraft và World of Warcraft dưới dạng một bản cài đặt độc lập chạy trên GE-Proton — không cần Steam, Lutris hay Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng cách chọn _Install > Gaming > Lutris_ từ menu của Omarchy (`Super + Space`). Lutris là cách để chơi game Windows từ các cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng của chúng ở trên.

Việc cài đặt hơi chập chờn và đôi lúc trông như không có gì đang xảy ra — cứ kiên nhẫn, nó đang hoạt động ở chế độ nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng cách chọn _Install > Gaming > Heroic Launcher_ từ menu của Omarchy (`Super + Space`). Heroic là một launcher mã nguồn mở cho game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống như Lutris, nó có thể cảm thấy chậm và chập chờn trong lúc cài đặt game. Hãy cho nó thời gian.
