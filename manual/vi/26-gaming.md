# Chơi game

Omarchy không chỉ dành cho _nĂnG sUấT_, mà còn để vui chơi, và còn gì vui hơn chơi game? Omarchy đi kèm cả một bộ lựa chọn chơi game — Steam và RetroArch cho game native và game retro, Epic Games Launcher, Battle.net, Lutris và Heroic cho các cửa hàng ngoài Steam, Moonlight để truyền phát từ PC, Xbox Cloud Gaming + NVIDIA GeForce NOW cho cloud, cộng thêm Minecraft bất hủ.

Nhờ công trình đáng kinh ngạc của Valve trên [lớp tương thích proton](https://en.wikipedia.org/wiki/Proton_(software)), giờ đây đã có hàng chục nghìn game hiện đại chơi được trên Linux. À, và bạn có biết [Steam Deck](https://store.steampowered.com/steamdeck/) thực ra chạy Arch không!

Tất cả trình cài đặt game đều nằm trong _Cài đặt > Chơi game_ trong menu Omarchy (`Super + Space`). Nếu bao giờ muốn gỡ bỏ một cái, hãy dùng _Gỡ bỏ > Chơi game_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris và Heroic chỉ được cung cấp trên máy x86.

Khi một game đang được focus, con trỏ chuột sẽ tránh đường: nó ẩn đi sau vài giây đứng yên, và hiện lại khi bạn di chuyển chuột. Tiện lợi khi bạn chơi bằng tay cầm.

## Steam

Cài đặt [Steam](https://store.steampowered.com/) bằng cách chọn _Cài đặt > Chơi game > Steam_ từ menu Omarchy (`Super + Space`).

Sau khi cài đặt xong, bạn sẽ có thể khởi chạy Steam bằng `Super + Space`.

Lưu ý Steam có thể mất 10-20 giây để khởi động, và nó sẽ không cho bất kỳ phản hồi trực quan nào cho thấy nó đang tải.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Cài đặt [Epic Games Launcher](https://launcher.epicgames.com/) bằng cách chọn _Cài đặt > Chơi game > Epic Games_ từ menu Omarchy (`Super + Space`). Đây là launcher Linux native của chính Epic, vẫn đang ở bản preview, và nó tự thiết lập Proton ngay lần đầu một game Windows cần đến. Các game dựa vào anti-cheat, như Fortnite, vẫn chưa chạy được trên Linux.

## RetroArch

Cài đặt [RetroArch](https://www.retroarch.com/) bằng cách chọn _Cài đặt > Chơi game > RetroArch_ từ menu Omarchy (`Super + Space`). Nó đi kèm bộ đầy đủ các core libretro, nên mọi hệ máy cổ điển đều được bao quát.

RetroArch được cấu hình sẵn hoàn toàn với shader CRT Royale đẹp mắt cho vẻ ngoài retro hoàn hảo đó.

Để bắt đầu:

1. Thả các file BIOS của bạn vào `~/Games/bios` và các ROM của bạn vào `~/Games/roms`.
2. Khởi chạy RetroArch bằng `Super + Space` và gõ `retro`.
3. Quét thư mục `~/Games/roms` và bạn đã sẵn sàng chơi.

Bạn cũng có thể cho một game yêu thích mục riêng của nó trong trình khởi chạy ứng dụng bằng _Cài đặt > Chơi game > RetroArch Game Launcher_, cho phép bạn chọn một core và một ROM, rồi nhảy thẳng vào game từ `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Cài đặt ứng dụng web Xbox Cloud Gaming bằng cách chọn _Cài đặt > Chơi game > Xbox Cloud Gaming_ từ menu Omarchy (`Super + Space`). Nó "chỉ" là một ứng dụng web cho dịch vụ, nhưng khởi động nhanh và chạy rất tốt ở 1080p.

Nếu bạn đã có Xbox Game Pass, đây là một cách vững chắc để chơi Fortnite và các tựa game khác mà bạn không thể chạy native trên Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Cài đặt dịch vụ chơi game trên cloud [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) bằng cách chọn _Cài đặt > Chơi game > NVIDIA GeForce NOW_ từ menu Omarchy (`Super + Space`). Một cách tuyệt vời khác để chơi các tựa game không có sẵn native trên Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Cài đặt Minecraft bằng cách chọn _Cài đặt > Chơi game > Minecraft_ từ menu Omarchy (`Super + Space`).

Giống Steam, lưu ý rằng có thể mất một lúc sau khi đăng nhập hoặc khởi động thì màn hình tiếp theo mới xuất hiện, và bạn sẽ không nhận được bất kỳ phản hồi nào trong lúc chờ đợi.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Tay cầm Xbox

Cài đặt hỗ trợ cho tay cầm Xbox Bluetooth bằng cách chọn _Cài đặt > Chơi game > Xbox Controllers_ từ menu Omarchy (`Super + Space`). Ghép nối tay cầm qua Bluetooth (`Super + Ctrl + B`) và chúng sẽ hoạt động trong mọi game của bạn. Bạn không cần mục này nếu chỉ cắm cứng tay cầm bằng cáp USB-C.

## Moonlight (Truyền phát game từ PC)

Cài đặt [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) bằng cách chọn _Cài đặt > Chơi game > Moonlight_ từ menu Omarchy (`Super + Space`), và bạn có thể truyền phát game từ một PC Windows đang chạy [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Nếu cả máy Omarchy của bạn và PC chơi game từ xa đều được cắm dây, trải nghiệm sẽ không thể phân biệt được với chơi tại chỗ. Tăng độ phân giải lên native, đặt tần số quét thành 120Hz, và tối đa bitrate — đây là cách tốt nhất để chơi các game bắn súng cạnh tranh như Fortnite trên Linux.

Bạn cũng có thể biến một máy Omarchy thành máy chủ bằng cách chạy `omarchy install service sunshine`, lệnh này cài đặt Sunshine và mở các cổng truyền phát Moonlight cho LAN và Tailscale của bạn.

## Battle.net

Cài đặt [Battle.net](https://eu.shop.battle.net/en-us) bằng cách chọn _Cài đặt > Chơi game > Battle.net_ từ menu Omarchy (`Super + Space`). Mục này cho bạn các tựa game như Diablo, Starcraft và World of Warcraft dưới dạng cài đặt độc lập chạy dưới GE-Proton — không cần Steam, Lutris hay Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Game Windows)

Cài đặt [Lutris](https://lutris.net/) bằng cách chọn _Cài đặt > Chơi game > Lutris_ từ menu Omarchy (`Super + Space`). Lutris là cách để chơi game Windows từ các cửa hàng như EA và Ubisoft Connect vốn không có trình cài đặt riêng ở trên.

Quá trình cài đặt hơi chập chờn và đôi lúc trông như không có gì xảy ra — cứ kiên nhẫn, nó đang làm việc ở chế độ nền.

## Heroic Launcher

Cài đặt [Heroic Launcher](https://heroicgameslauncher.com/) bằng cách chọn _Cài đặt > Chơi game > Heroic Launcher_ từ menu Omarchy (`Super + Space`). Heroic là một launcher mã nguồn mở cho game từ GOG và Amazon Prime Gaming, và nó cũng có thể chạy thư viện Epic Games của bạn.

Giống Lutris, nó có thể cảm thấy chậm và chập chờn khi cài đặt game. Cứ cho nó thời gian.
