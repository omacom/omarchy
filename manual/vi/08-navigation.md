# Cửa sổ & Workspace

Omarchy là một desktop tiling: các cửa sổ tự sắp xếp để lấp đầy màn hình thay vì chồng chéo lên nhau, và bạn di chuyển giữa chúng, cũng như giữa các workspace (desktop ảo), bằng bàn phím. Mọi thứ trong Omarchy đều diễn ra qua bàn phím. _MỌI THỨ!_

Khi hệ thống khởi động lần đầu, bạn sẽ thấy một workspace trống với thanh trên cùng và dock, và bạn có thể nhấp vào một ứng dụng trong dock hoặc logo Omarchy trên thanh trên cùng. Nhưng cách nhanh là nhấn `Super + Space` để mở menu Omarchy, và từ đây bạn có thể làm gần như mọi thứ.

![Một workspace trống với thanh trên cùng ở phía trên và dock chứa các ứng dụng đã ghim ở phía dưới](images/navigation-dock.webp)

Nhưng menu Omarchy thậm chí không phải là cách chính để vận hành hệ thống trong hầu hết thời gian. Bạn còn có thể nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gán trực tiếp vào từng phím tắt riêng. Bạn mở terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Thử làm cái này rồi đến cái kia, và bạn sẽ thấy điều kỳ diệu của tiling trong Hyprland:

![Một trình duyệt và một terminal được lát cạnh nhau](images/navigation-browser-terminal.webp)

Sau đó bạn có thể nhấn `Super + J` để xếp chúng chồng lên nhau thay vì cạnh nhau:

![Trình duyệt được xếp chồng lên trên terminal](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng về vị trí cạnh nhau. Sau đó thử `Super + Shift + Arrow Right` khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Giờ thử `Super + Shift + T` để mở Activity Monitor. Nó sẽ xuất hiện dưới dạng cửa sổ nổi, với một thanh tiêu đề để kéo nó và các nút để thu nhỏ, phóng to, tile và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể tile nó bằng nút tile của nó hoặc `Super + T` (và nhấn lại lần nữa để nó nổi trở lại, vì một cửa sổ đã tile không có thanh tiêu đề). Giờ nhấn `Super + Shift + F` để mở trình quản lý file. Bạn sẽ có một bố cục bốn cửa sổ gọn gàng:

![Bốn cửa sổ được lát: trình duyệt, terminal, activity monitor, và trình quản lý file](images/navigation-fourway-tiling.webp)

### Di chuyển qua lại

Đây là các phím tắt bạn sẽ dùng cả ngày. Danh sách đầy đủ nằm trong [phím tắt](10-hotkeys.md), và `Super + K` hiển thị nó trên màn hình.

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Arrow` | Di chuyển tiêu điểm đến cửa sổ theo hướng đó. Con trỏ di chuyển đến trung tâm của nó, và ở cạnh của một màn hình, tiêu điểm tiếp tục sang màn hình ở phía đó |
| `Super + Shift + Arrow` | Hoán đổi cửa sổ với cửa sổ theo hướng đó |
| `Super + 2` | Đi đến workspace thứ hai |
| `Super + Shift + 2` | Di chuyển cửa sổ đang có tiêu điểm đến workspace thứ hai (`Super + Shift + 1` đưa nó trở lại) |
| `Super + Shift + Alt + 2` | Di chuyển cửa sổ đang có tiêu điểm đến workspace thứ hai mà không chuyển sang nó |
| `Super + W` hoặc `Super + Q` | Đóng cửa sổ |
| `Ctrl + Alt + Delete` | Đóng mọi cửa sổ |
| `Super + F` | Toàn màn hình |
| `Super + Alt + F` | Toàn chiều rộng, giữ thanh trên cùng |
| `Super + Ctrl + F` | Toàn màn hình bên trong cửa sổ (tuyệt vời cho YouTube!) |

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải trên chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

### Nhiều hơn một màn hình

Với nhiều hơn một màn hình, mỗi màn hình có các workspace từ 1 đến 10 của riêng nó, và thanh trên cùng của mỗi màn hình hiển thị các workspace của chính nó và workspace mà nó đang hiển thị.

- `Super + 2` đi đến workspace thứ hai của màn hình bạn đang ở.
- `Super + Tab` chuyển vòng qua các workspace trên màn hình bạn đang ở.
- `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở đến màn hình theo hướng đó, lên workspace mà màn hình đó đang hiển thị.
- `Super + Shift + Alt + Arrows` di chuyển workspace bạn đang ở qua màn hình theo hướng đó, nơi nó lấy cùng một số nếu số đó còn trống.

Một màn hình vẫn giữ các workspace của nó khi bạn rút nó ra: chúng nhập vào một màn hình khác, được đánh số tiếp sau những workspace mà màn hình đó đã có, và quay về với số cũ của chúng khi màn hình trở lại.

### Bố cục dwindle so với scrolling

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ mọi cửa sổ bạn mở trên một workspace luôn hiển thị mọi lúc, ngay cả khi nó phải thu nhỏ chúng xuống.

![Bố cục dwindle với ba cửa sổ chia sẻ một workspace](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một workspace thành bố cục scrolling, nơi các cửa sổ được xếp cạnh nhau, vượt ra ngoài cạnh hiển thị của màn hình. Hoặc bạn có thể biến nó thành floating, nơi các cửa sổ chồng lên nhau tự do và bạn tự đặt chúng.

![Bố cục scrolling với hai cửa sổ có chiều cao đầy đủ và một thông báo rằng bố cục workspace được đặt thành scrolling](images/navigation-scrolling-layout.webp)

Nhấn `Super + L` sẽ biến một workspace thành floating, nhấn lại lần nữa sẽ biến nó thành scrolling, và nhấn lần thứ ba sẽ đưa nó về dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại.

Thanh trên cùng đánh dấu workspace bạn đang ở bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho floating, và một hình tròn cho scrolling. Nhấp vào dấu đó cũng chuyển vòng qua các bố cục, và phím display trên các laptop có phím đó cũng vậy.

Lựa chọn này áp dụng cho từng workspace, và nó được giữ nguyên. Vì vậy bạn có thể giữ workspace 1 ở dwindle để duyệt web và workspace 2 ở scrolling để viết code, và chúng sẽ trở lại như vậy sau khi khởi động lại.

Một cửa sổ vốn đã nổi (một cửa sổ bạn đã bật ra bằng `Super + T`, hoặc một ứng dụng luôn mở dưới dạng nổi) vẫn sẽ nổi khi workspace quay về tiling.

### Bố cục mặc định

Các workspace mới, và bất kỳ workspace nào bạn chưa gán một bố cục riêng bằng `Super + L`, sẽ dùng bố cục mặc định. Chọn nó trong _Appearance > Workspace Layout_: Tiling, Floating, hoặc Scrolling. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

Thay đổi bố cục mặc định sẽ đặt lại mọi workspace không có cửa sổ theo nó, trong khi một workspace có cửa sổ trên đó vẫn giữ bố cục mà nó đang có. Một cửa sổ được thu nhỏ xuống dock vẫn được tính là một cửa sổ trên workspace mà nó đã rời khỏi.

### Các workspace floating

Một workspace floating hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và thay đổi kích thước chúng. Mỗi cửa sổ có một thanh tiêu đề theo màu sắc của theme của bạn, với các nút để thu nhỏ, phóng to, tile, và đóng.

![Một workspace floating với các cửa sổ chồng lên nhau, mỗi cửa sổ có một thanh tiêu đề và các nút thu nhỏ, phóng to, tile, và đóng](images/navigation-floating-workspace.webp)

- Nhấp vào một cửa sổ để đưa nó lên trước.
- Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào.
- Nhấp đúp vào một thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lại để lấy lại kích thước cũ của nó.
- `Super + M` cũng thu nhỏ cửa sổ đang có tiêu điểm. Một cửa sổ đã thu nhỏ chờ trong dock; nhấp vào ứng dụng của nó để đưa nó trở lại.

Chrome và các trình duyệt dựa trên Chromium khác có cùng thanh tiêu đề, vì Omarchy đặt chúng sử dụng thanh tiêu đề hệ thống. Một trình duyệt bạn đã chuyển về khung riêng của nó sẽ bỏ qua thanh tiêu đề và thay vào đó dùng header riêng của nó; `Super + Alt + F` phóng to nó, và `Super + M` thu nhỏ nó.

### Dock

Mỗi workspace đều có một dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một nút apps mở một lưới chứa mọi ứng dụng. `Super + Alt + Space` và _Apps_ trong menu Omarchy cũng mở lưới đó. Dock vẫn hiện ra khi một workspace trống, và một khi workspace có một cửa sổ, nó sẽ ẩn đi cho đến khi con trỏ chạm tới cạnh của nó. Một cửa sổ toàn màn hình sẽ ẩn nó hoàn toàn.

![Dock được hiển thị trên hai cửa sổ đã lát, trình quản lý file và Neovim](images/navigation-dock-windows.webp)

![Lưới ứng dụng với một trường tìm kiếm và một biểu tượng cho mọi ứng dụng đã cài đặt](images/navigation-apps-grid.webp)

| Làm điều này | Để |
| --- | --- |
| Nhấp vào một ứng dụng | Mở nó, hoặc đưa cửa sổ của nó lên trước. Nhấp lại lần nữa để chuyển vòng qua các cửa sổ của nó |
| Nhấp chuột giữa vào một ứng dụng | Mở một cửa sổ mới |
| Nhấp chuột phải vào một ứng dụng | Giữ nó trong dock, lấy nó ra, hoặc thoát nó |
| Kéo một biểu tượng dọc theo dock | Di chuyển nó. Kéo một ứng dụng đang chạy vào giữa các ứng dụng khác sẽ giữ nó ở đó |
| Kéo nút apps về phía một cạnh khác của màn hình | Di chuyển dock đến đó |
| Nhấp chuột phải vào nút apps | Đặt _Position_, _Layout_, _Visibility_, và _Background_ |
| Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete` | Gỡ cài đặt nó |

Một vài ứng dụng phản hồi một cú nhấp khác đi. Files chỉ đưa trở lại một cửa sổ từ workspace bạn đang ở và nếu không thì mở một cửa sổ mới. Terminal và Agent luôn mở một cửa sổ khác, mặc dù một cửa sổ đã thu nhỏ sẽ quay lại trước. Các ứng dụng bạn giữ trong dock bị mờ đi khi chúng không chạy.

Menu của nút apps, _Appearance_ trong menu Omarchy, và các lệnh trong một terminal đều thay đổi cùng những cài đặt đó:

| Cài đặt | Nó làm gì | Trong menu Omarchy | Từ một terminal |
| --- | --- | --- | --- |
| _Position_ | Chọn cạnh của màn hình mà dock nằm trên đó | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Đặt [bố cục mặc định](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Giữ dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Giữ các biểu tượng luôn _Glassy_ hoặc _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Trừ khi bạn đặt một nền, các biểu tượng đứng trơ trọi trên một workspace trống, và trên một kệ glassy làm mờ bất cứ thứ gì phía sau chúng một khi workspace có một cửa sổ.

Để tắt dock, dùng _Appearance > Dock > Visibility > Disable_ hoặc `omarchy dock visibility off`.

### Nhóm các cửa sổ

Một group là nhiều cửa sổ chia sẻ một tile, giống như các tab. Bạn nhóm các cửa sổ bằng `Super + G`. Một khi bạn đã ở trong một group, mọi cửa sổ bạn mở trong khi group đó đang hoạt động sẽ thuộc về group. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi trực tiếp đến các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi nhóm bằng `Super + Alt + G` hoặc giải tán toàn bộ nhóm bằng cách nhấn `Super + G` lần nữa. Cuối cùng, bạn có thể di chuyển các cửa sổ bên ngoài nhóm vào trong nó bằng `Super + Alt + Arrows`.

### Bật cửa sổ ra

Bạn có thể bật một cửa sổ ra khỏi vị trí được phân bổ trên workspace của nó bằng `Super + O`. Điều đó sẽ ghim nó dưới dạng một cửa sổ nổi đi theo bạn đến bất cứ workspace nào bạn chuyển tới. Tuyệt vời cho các trình phát video và những thứ tương tự.

![Activity monitor đã bật ra và nổi phía trên hai cửa sổ đã lát](images/navigation-popped-window.webp)

### Workspace scratchpad

Có một workspace scratchpad đặc biệt có kích thước đầy đủ, phủ lên bất cứ workspace nào bạn đang ở. Bạn truy cập những gì trên nó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh mà không rời khỏi workspace hiện tại.

### Quake console

Cuối cùng, có một Quake console cao nửa màn hình thả xuống phía trên bất cứ workspace nào bạn đang ở. Bật/tắt nó bằng `Super + the key above Tab` (grave trên các bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở, nó sẽ khởi động [agent](32-ai.md) mặc định của bạn, hoặc yêu cầu bạn chọn một agent nếu bạn chưa chọn. Trong khi console chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một panel ở giữa thay vì trải dài khắp màn hình. Đặt một ứng dụng thứ hai lên nó và nó quay lại chiều rộng đầy đủ, để cả hai có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ khỏi scratchpad hoặc console, hãy gửi nó trực tiếp đến một workspace khác bằng thứ gì đó như `Super + Shift + 1`.

### Cần một chút thời gian để làm quen!

Cần một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ khó mà quay lại trải nghiệm desktop truyền thống dùng chuột!
