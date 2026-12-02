# Chơi game

Omarchy không chỉ dành cho _nĂnG sUấT_, nó còn để vui chơi, và còn gì vui hơn chơi game? Omarchy đi kèm cả một bộ tùy chọn chơi game — Steam và RetroArch để chơi game gốc và game retro, Epic Games Launcher, Battle.net, Lutris, và Heroic cho các cửa hàng ngoài Steam, Moonlight để streaming từ PC, Xbox Cloud Gaming + NVIDIA GeForce NOW cho cloud, cộng thêm Minecraft bất hủ.

Nhờ công trình đáng kinh ngạc của Valve trên [lớp tương thích proton](https://en.wikipedia.org/wiki/Proton_(software)), hiện đã có hàng chục nghìn game hiện đại chơi được trên Linux. Ồ, và bạn có biết rằng [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Tất cả trình cài đặt game đều nằm dưới _Install > Gaming_ trong menu Omarchy (`Super + Space`). Nếu bạn muốn gỡ bỏ một cái, hãy dùng _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, và Heroic chỉ được cung cấp trên máy x86.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng cách chọn _Install > Gaming > Steam_ từ menu Omarchy (`Super + Space`).

Sau khi cài đặt xong, bạn sẽ có thể khởi chạy Steam bằng `Super + Space`.

Lưu ý rằng Steam có thể mất 10-20 giây để khởi động, và nó sẽ không cho bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng cách chọn _Install > Gaming > Epic Games_ từ menu Omarchy (`Super + Space`). Đây là trình khởi chạy Linux gốc của chính Epic, vẫn đang ở bản preview, và nó tự thiết lập Proton ngay lần đầu tiên một game Windows cần đến nó. Các game phụ thuộc vào anti-cheat, như Fortnite, vẫn chưa chạy được trên Linux.

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng cách chọn _Install > Gaming > RetroArch_ từ menu Omarchy (`Super + Space`). Nó đi kèm toàn bộ các libretro core, vì vậy mọi hệ máy cổ điển đều được bao phủ.

RetroArch được cấu hình sẵn hoàn toàn với shader CRT Royale tuyệt đẹp cho diện mạo retro hoàn hảo đó.

Để bắt đầu:

1. Thả các tệp BIOS của bạn vào `~/Games/bios` và các ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể cho một game yêu thích mục riêng của nó trong trình khởi chạy ứng dụng bằng _Install > Gaming > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, và nhảy thẳng vào game từ `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Cài đặt web app Xbox Cloud Gaming bằng cách chọn _Install > Gaming > Xbox Cloud Gaming_ từ menu Omarchy (`Super + Space`). Nó "chỉ" là một web app cho dịch vụ, nhưng khởi động nhanh và chạy tuyệt vời ở 1080p.

Nếu bạn đã có Xbox Game Pass, đây là một cách vững chắc để chơi Fortnite và các tựa game khác mà bạn không thể chạy gốc trên Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cài đặt dịch vụ chơi game trên cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng cách chọn _Install > Gaming > NVIDIA GeForce NOW_ từ menu Omarchy (`Super + Space`). Một cách tuyệt vời khác để chơi các tựa game không có sẵn gốc trên Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Cài đặt Minecraft bằng cách chọn _Install > Gaming > Minecraft_ từ menu Omarchy (`Super + Space`).

Giống như Steam, lưu ý rằng có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong khi chờ đợi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Tay cầm Xbox

Cài đặt hỗ trợ cho tay cầm Xbox Bluetooth bằng cách chọn _Install > Gaming > Xbox Controllers_ từ menu Omarchy (`Super + Space`). Ghép nối các tay cầm qua Bluetooth (`Super + Ctrl + B`) và chúng sẽ hoạt động trong mọi game của bạn. Bạn không cần điều này nếu bạn chỉ cắm tay cầm bằng cáp USB-C.

## Moonlight (Streaming game từ một PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng cách chọn _Install > Gaming > Moonlight_ từ menu Omarchy (`Super + Space`), và bạn có thể stream game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả máy Omarchy của bạn và PC chơi game từ xa đều được cắm dây, trải nghiệm sẽ không thể phân biệt được với chơi tại chỗ. Tăng độ phân giải lên mức gốc, đặt tần số quét thành 120Hz, và tăng bitrate lên tối đa — đây là cách tốt nhất để chơi các game bắn súng cạnh tranh như Fortnite trên Linux.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng streaming của Moonlight cho LAN và Tailscale của bạn.

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng cách chọn _Install > Gaming > Battle.net_ từ menu Omarchy (`Super + Space`). Điều này mang đến cho bạn các tựa game như Diablo, Starcraft, và World of Warcraft dưới dạng một bản cài đặt độc lập chạy dưới GE-Proton — không cần Steam, Lutris, hay Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng cách chọn _Install > Gaming > Lutris_ từ menu Omarchy (`Super + Space`). Lutris là cách để chơi game Windows từ các cửa hàng như EA và Ubisoft Connect mà không có trình cài đặt riêng ở trên.

Quá trình cài đặt hơi cà giật và đôi lúc trông như không có gì xảy ra — cứ kiên nhẫn, nó đang hoạt động trong nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng cách chọn _Install > Gaming > Heroic Launcher_ từ menu Omarchy (`Super + Space`). Heroic là một trình khởi chạy mã nguồn mở cho game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống như Lutris, nó có thể cảm thấy chậm và cà giật trong khi cài đặt game. Hãy cho nó thời gian.
