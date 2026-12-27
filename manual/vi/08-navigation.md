# Cửa sổ & Không gian làm việc

Omarchy là một desktop dạng tiling: các cửa sổ tự sắp xếp để lấp đầy màn hình thay vì chồng lên nhau, và bạn di chuyển giữa chúng, cũng như giữa các không gian làm việc (desktop ảo), từ bàn phím. Mọi thứ trong Omarchy đều diễn ra qua bàn phím. _MỌI THỨ!_

Khi hệ thống khởi động lần đầu, bạn nhận được một không gian làm việc trống với thanh trên cùng và dock, và bạn có thể nhấp vào một ứng dụng trong dock hoặc logo Omarchy trên thanh trên cùng. Nhưng cách nhanh là nhấn `Super + Space` để mở menu Omarchy, và từ đây bạn có thể làm gần như mọi thứ.

![Một không gian làm việc trống với thanh trên cùng ở phía trên và dock chứa các ứng dụng đã ghim ở phía dưới](images/navigation-dock.webp)

Nhưng menu Omarchy thậm chí còn không được thiết kế để trở thành cách chính để vận hành hệ thống trong hầu hết thời gian. Bạn có thể nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gán trực tiếp vào các phím tắt riêng. Bạn khởi động terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Hãy thử làm cái này nối tiếp cái kia, và bạn sẽ thấy điều kỳ diệu của cơ chế tiling trong Hyprland:

![Một trình duyệt và một terminal được xếp cạnh nhau](images/navigation-browser-terminal.webp)

Sau đó bạn có thể nhấn `Super + J` để xếp chúng chồng lên nhau thay vì đặt cạnh nhau:

![Trình duyệt xếp chồng lên trên terminal](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng trở lại vị trí cạnh nhau. Sau đó hãy thử `Super + Shift + Arrow Right` khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Giờ hãy thử `Super + Shift + T` để khởi động Activity Monitor. Nó sẽ xuất hiện dưới dạng một cửa sổ nổi, với thanh tiêu đề để kéo nó đi và các nút để thu nhỏ, phóng to, xếp tile và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể xếp tile nó bằng nút tile của nó hoặc `Super + T` (và nhấn lại lần nữa để biến nó thành cửa sổ nổi lần nữa, vì cửa sổ đã xếp tile thì không có thanh tiêu đề). Giờ nhấn `Super + Shift + F` để mở trình quản lý tệp. Bạn sẽ có một bố cục bốn cửa sổ gọn gàng:

![Bốn cửa sổ được xếp tile: trình duyệt, terminal, activity monitor và trình quản lý tệp](images/navigation-fourway-tiling.webp)

### Di chuyển xung quanh

Đây là những phím tắt bạn sẽ dùng cả ngày. Danh sách đầy đủ nằm trong [phím tắt](10-hotkeys.md), và `Super + K` hiển thị nó trên màn hình.

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Arrow` | Chuyển tiêu điểm tới cửa sổ theo hướng đó. Con trỏ di chuyển tới trung tâm của nó, và ở rìa của một màn hình, tiêu điểm tiếp tục sang màn hình ở phía đó |
| `Super + Shift + Arrow` | Hoán đổi cửa sổ với cửa sổ theo hướng đó |
| `Super + 2` | Đi tới không gian làm việc thứ hai |
| `Super + Shift + 2` | Di chuyển cửa sổ đang có tiêu điểm tới không gian làm việc thứ hai (`Super + Shift + 1` di chuyển nó trở lại) |
| `Super + Shift + Alt + 2` | Di chuyển cửa sổ đang có tiêu điểm tới không gian làm việc thứ hai mà không chuyển sang nó |
| `Super + W` hoặc `Super + Q` | Đóng cửa sổ |
| `Ctrl + Alt + Delete` | Đóng tất cả các cửa sổ |
| `Super + F` | Toàn màn hình |
| `Super + Alt + F` | Toàn chiều rộng, giữ lại thanh trên cùng |
| `Super + Ctrl + F` | Toàn màn hình bên trong cửa sổ (rất hợp cho YouTube!) |

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải trên chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

### Hơn một màn hình

Với hơn một màn hình, mỗi màn hình có các không gian làm việc 1 đến 10 của riêng nó, và thanh trên cùng của mỗi màn hình hiển thị các không gian làm việc của nó và cái mà nó đang hiển thị.

- `Super + 2` đi tới không gian làm việc thứ hai của màn hình bạn đang ở.
- `Super + Tab` chuyển qua các không gian làm việc trên màn hình bạn đang ở.
- `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở tới màn hình theo hướng đó, vào không gian làm việc mà màn hình đó đang hiển thị.
- `Super + Shift + Alt + Arrows` di chuyển không gian làm việc bạn đang ở sang màn hình theo hướng đó, nơi nó lấy cùng một số nếu số đó còn trống.

Một màn hình giữ lại các không gian làm việc của nó khi bạn rút nó ra: chúng nhập vào một màn hình khác, được đánh số sau những cái màn hình đó đã có, và trở lại với số cũ của chúng khi màn hình quay lại.

### Dwindle so với bố cục scrolling

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ cho tất cả các cửa sổ bạn mở trên một không gian làm việc luôn hiển thị mọi lúc, ngay cả khi nó phải thu nhỏ chúng xuống.

![Bố cục dwindle với ba cửa sổ chia sẻ một không gian làm việc](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một không gian làm việc thành bố cục scrolling, nơi các cửa sổ được xếp cạnh nhau, vượt ra ngoài rìa hiển thị của màn hình. Hoặc bạn có thể biến nó thành floating, nơi các cửa sổ chồng lên nhau tự do và bạn tự đặt chúng.

![Bố cục scrolling với hai cửa sổ có chiều cao đầy đủ và một thông báo rằng bố cục không gian làm việc được đặt thành scrolling](images/navigation-scrolling-layout.webp)

Nhấn `Super + L` biến một không gian làm việc thành floating, nhấn lại lần nữa biến nó thành scrolling, và nhấn lần thứ ba đưa nó trở lại dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại.

Thanh trên cùng đánh dấu không gian làm việc bạn đang ở bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho floating, và một hình tròn cho scrolling. Nhấp vào dấu đó cũng chuyển đổi bố cục, và phím display trên các laptop có phím đó cũng vậy.

Lựa chọn này áp dụng cho từng không gian làm việc, và nó được giữ nguyên. Vì vậy bạn có thể giữ không gian làm việc 1 ở dwindle để duyệt web và không gian làm việc 2 ở scrolling để viết code, và chúng sẽ trở lại như vậy sau khi khởi động lại.

Một cửa sổ vốn đã nổi (một cửa sổ bạn đã bật ra bằng `Super + T`, hoặc một ứng dụng luôn mở dưới dạng floating) vẫn giữ trạng thái floating khi không gian làm việc trở lại tiling.

### Bố cục mặc định

Các không gian làm việc mới, và bất kỳ cái nào bạn chưa gán một bố cục riêng bằng `Super + L`, đều dùng bố cục mặc định. Hãy chọn nó trong _Appearance > Workspace Layout_: Tiling, Floating, hoặc Scrolling. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

Thay đổi bố cục mặc định sẽ đặt lại mọi không gian làm việc không có cửa sổ theo nó, trong khi một không gian làm việc có cửa sổ trên đó giữ lại bố cục nó đang có. Một cửa sổ được thu nhỏ xuống dock vẫn được tính là một cửa sổ trên không gian làm việc nó đã rời đi.

### Các không gian làm việc floating

Một không gian làm việc floating hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và thay đổi kích thước chúng. Mỗi cửa sổ nhận được một thanh tiêu đề với màu sắc của theme của bạn, với các nút để thu nhỏ, phóng to, xếp tile và đóng.

![Một không gian làm việc floating với các cửa sổ chồng lên nhau, mỗi cửa sổ có một thanh tiêu đề và các nút thu nhỏ, phóng to, xếp tile và đóng](images/navigation-floating-workspace.webp)

- Nhấp vào một cửa sổ để đưa nó lên phía trước.
- Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào.
- Nhấp đúp vào một thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lần nữa để lấy lại kích thước cũ của nó.
- `Super + M` cũng thu nhỏ cửa sổ đang có tiêu điểm. Một cửa sổ đã thu nhỏ chờ trong dock; hãy nhấp vào ứng dụng của nó để đưa nó trở lại.

Chrome và các trình duyệt dựa trên Chromium khác nhận được cùng một thanh tiêu đề, vì Omarchy đặt chúng dùng thanh tiêu đề của hệ thống. Một trình duyệt bạn đã chuyển trở lại khung riêng của nó sẽ bỏ qua thanh tiêu đề và dùng header riêng của nó thay thế; `Super + Alt + F` phóng to nó, và `Super + M` thu nhỏ nó.

### Dock

Mỗi không gian làm việc có một dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một nút apps mở ra một lưới chứa mọi ứng dụng. `Super + Alt + Space` và _Apps_ trong menu Omarchy cũng mở lưới đó. Dock vẫn hiện ra khi một không gian làm việc trống, và một khi không gian làm việc có một cửa sổ, nó sẽ ẩn đi cho đến khi con trỏ chạm tới rìa của nó. Một cửa sổ toàn màn hình sẽ ẩn nó hoàn toàn.

![Dock hiển thị trên hai cửa sổ đã xếp tile, trình quản lý tệp và Neovim](images/navigation-dock-windows.webp)

![Lưới ứng dụng với một trường tìm kiếm và một biểu tượng cho mọi ứng dụng đã cài đặt](images/navigation-apps-grid.webp)

| Làm việc này | Để |
| --- | --- |
| Nhấp vào một ứng dụng | Mở nó, hoặc đưa cửa sổ của nó lên phía trước. Nhấp lần nữa để chuyển qua các cửa sổ của nó |
| Nhấp chuột giữa vào một ứng dụng | Mở một cửa sổ mới |
| Nhấp chuột phải vào một ứng dụng | Giữ nó trong dock, lấy nó ra, hoặc thoát nó |
| Kéo một biểu tượng dọc theo dock | Di chuyển nó. Kéo một ứng dụng đang chạy vào giữa các ứng dụng khác sẽ giữ nó ở đó |
| Kéo nút apps về phía một rìa khác của màn hình | Di chuyển dock tới đó |
| Nhấp chuột phải vào nút apps | Đặt _Position_, _Layout_, _Visibility_ và _Background_ |
| Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete` | Gỡ cài đặt nó |

Một vài ứng dụng phản hồi lại một lần nhấp theo cách khác. Files chỉ đưa trở lại một cửa sổ từ không gian làm việc bạn đang ở và nếu không thì mở một cửa sổ mới. Terminal và Agent luôn khởi động một cửa sổ khác, mặc dù một cửa sổ đã thu nhỏ sẽ trở lại trước. Các ứng dụng bạn giữ trong dock sẽ mờ đi khi chúng không chạy.

Menu của nút apps, _Appearance_ trong menu Omarchy, và các lệnh trong một terminal đều thay đổi cùng những cài đặt đó:

| Cài đặt | Nó làm gì | Trong menu Omarchy | Từ một terminal |
| --- | --- | --- | --- |
| _Position_ | Chọn rìa của màn hình mà dock nằm trên đó | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Đặt [bố cục mặc định](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Giữ dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Giữ các biểu tượng luôn _Glassy_ hoặc _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Trừ khi bạn đặt một nền, các biểu tượng đứng trơ trọi trên một không gian làm việc trống, và trên một kệ glassy làm mờ bất cứ thứ gì phía sau chúng một khi không gian làm việc có một cửa sổ.

Để tắt dock, hãy dùng _Appearance > Dock > Visibility > Disable_ hoặc `omarchy dock visibility off`.

### Biểu tượng trên desktop

Desktop trơ trọi ngay từ đầu. _Appearance > Desktop Icons_ đặt các biểu tượng xuống phía bên trái hoặc bên phải của nó, cho computer, home folder, documents, disk, network, browser, terminal, settings và trash của bạn. Hãy nhấp đúp vào một biểu tượng để mở nó.

Để chỉ có một vài trong số chúng, hãy nêu tên những cái bạn muốn, theo thứ tự:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Nhóm các cửa sổ

Một group là nhiều cửa sổ chia sẻ một tile, giống như các tab. Bạn nhóm các cửa sổ bằng `Super + G`. Một khi bạn đang ở trong một group, mọi cửa sổ bạn khởi động trong khi group đó đang hoạt động sẽ thuộc về group. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi trực tiếp tới các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi group bằng `Super + Alt + G` hoặc tháo rời toàn bộ group bằng cách nhấn `Super + G` lần nữa. Cuối cùng, bạn có thể di chuyển các cửa sổ bên ngoài group vào trong nó bằng `Super + Alt + Arrows`.

### Bật cửa sổ ra

Bạn có thể bật một cửa sổ ra khỏi phân bổ không gian làm việc của nó bằng `Super + O`. Điều đó sẽ ghim nó thành một cửa sổ nổi đi theo bạn tới bất kỳ không gian làm việc nào bạn đi tới. Rất tuyệt cho các trình phát video và những thứ tương tự.

![Activity monitor được bật ra và nổi phía trên hai cửa sổ đã xếp tile](images/navigation-popped-window.webp)

### Không gian làm việc scratchpad

Có một không gian làm việc scratchpad đặc biệt có kích thước đầy đủ, chồng lên bất kỳ không gian làm việc nào bạn đang ở. Bạn truy cập những gì trên đó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh mà không rời khỏi không gian làm việc hiện tại.

### Quake console

Cuối cùng, có một Quake console cao bằng nửa màn hình, thả xuống trên bất kỳ không gian làm việc nào bạn đang ở. Hãy bật/tắt nó bằng `Super + the key above Tab` (grave trên các bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở ra, nó khởi động một terminal. Nếu bạn muốn có [agent](32-ai.md) mặc định của mình ở đó thay thế, hãy chọn nó trong _Setup > Keyboard > Qconsole_. Các máy được cài đặt trước khi cài đặt này tồn tại vẫn ở agent cho đến khi bạn thay đổi nó.

Trong khi console chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một bảng ở giữa thay vì trải rộng khắp màn hình. Hãy đặt một ứng dụng thứ hai lên nó và nó sẽ trở lại chiều rộng đầy đủ, để hai ứng dụng có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ khỏi scratchpad hoặc console, hãy gửi nó trực tiếp tới một không gian làm việc khác bằng một phím như `Super + Shift + 1`.

### Cần một chút thời gian để làm quen!

Cần một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ khó mà quay lại trải nghiệm desktop truyền thống điều khiển bằng chuột!
