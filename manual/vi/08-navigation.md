# Cửa sổ & Không gian làm việc

Omarchy là một desktop tiling: các cửa sổ tự sắp xếp để lấp đầy màn hình thay vì chồng lên nhau, và bạn di chuyển giữa chúng, và giữa các không gian làm việc (desktop ảo), từ bàn phím. Mọi thứ trong Omarchy đều diễn ra qua bàn phím. _MỌI THỨ!_

Cách nhanh nhất để học được điều này là để Omi chỉ cho bạn: chọn _Learn > Tour with Omi_ trong menu Omarchy, hoặc nhấp vào thông báo bạn nhận được khi mới cài đặt. Cô ấy mở vài ứng dụng, di chuyển chúng xung quanh, rồi để bạn tự thử các phím tắt. Việc này mất vài phút, bật âm thanh của bạn lên nếu đang tắt tiếng, và dừng lại bằng `Super + D`.

Khi hệ thống khởi động lần đầu, bạn nhận được một không gian làm việc trống với thanh trên cùng và dock, và bạn có thể nhấp vào một ứng dụng trong dock hoặc logo Omarchy trên thanh trên cùng. Nhưng cách nhanh là nhấn `Super + Space` để mở menu Omarchy, và từ đây bạn có thể làm gần như mọi thứ.

![Một không gian làm việc trống với thanh trên cùng ở trên và dock các ứng dụng đã ghim ở dưới](images/navigation-dock.webp)

Nhưng menu Omarchy thậm chí không được dự định là cách chính để vận hành hệ thống trong phần lớn thời gian. Bạn có thể còn nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gán trực tiếp vào từng phím tắt riêng. Bạn khởi động terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Hãy thử làm cái này nối tiếp cái kia, và bạn sẽ thấy điều kỳ diệu của tiling trong Hyprland đang hoạt động:

![Một trình duyệt và một terminal được xếp lát cạnh nhau](images/navigation-browser-terminal.webp)

Sau đó bạn có thể nhấn `Super + J` để xếp chồng chúng lên nhau thay vì đặt cạnh nhau:

![Trình duyệt được xếp chồng lên trên terminal](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng trở lại vị trí cạnh nhau. Sau đó thử `Super + Shift + Arrow Right` khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Giờ hãy thử `Super + Shift + T` để khởi động Activity Monitor. Nó sẽ xuất hiện dưới dạng một cửa sổ nổi, với một thanh tiêu đề để kéo nó và các nút để thu nhỏ, phóng to, xếp lát và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể xếp lát nó bằng nút xếp lát của nó hoặc `Super + T` (và nhấn lại lần nữa để biến nó thành cửa sổ nổi trở lại, vì một cửa sổ đã xếp lát không có thanh tiêu đề). Giờ nhấn `Super + Shift + F` để mở trình quản lý tệp. Bạn sẽ có một bố cục bốn cửa sổ gọn gàng:

![Bốn cửa sổ được xếp lát: trình duyệt, terminal, trình giám sát hoạt động và trình quản lý tệp](images/navigation-fourway-tiling.webp)

### Di chuyển xung quanh

Đây là các phím tắt bạn sẽ dùng cả ngày. Danh sách đầy đủ nằm trong [phím tắt](10-hotkeys.md), và `Super + K` hiển thị nó trên màn hình.

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Arrow` | Di chuyển tiêu điểm tới cửa sổ theo hướng đó. Con trỏ di chuyển tới giữa cửa sổ đó, và ở cạnh của một màn hình, tiêu điểm tiếp tục sang màn hình ở phía đó |
| `Super + Shift + Arrow` | Hoán đổi cửa sổ với cửa sổ theo hướng đó |
| `Super + 2` | Đi tới không gian làm việc thứ hai |
| `Super + Shift + 2` | Di chuyển cửa sổ đang có tiêu điểm tới không gian làm việc thứ hai (`Super + Shift + 1` di chuyển nó trở lại) |
| `Super + Shift + Alt + 2` | Di chuyển cửa sổ đang có tiêu điểm tới không gian làm việc thứ hai mà không chuyển sang nó |
| `Super + W` hoặc `Super + Q` | Đóng cửa sổ |
| `Ctrl + Alt + Delete` | Đóng tất cả cửa sổ |
| `Super + F` | Toàn màn hình |
| `Super + Alt + F` | Toàn chiều rộng, giữ lại thanh trên cùng |
| `Super + Ctrl + F` | Toàn màn hình bên trong cửa sổ (rất hợp cho YouTube!) |

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

### Nhiều màn hình

Với nhiều màn hình, mỗi màn hình có các không gian làm việc từ 1 đến 10 của riêng nó, và thanh trên cùng của mỗi màn hình hiển thị các không gian làm việc của chính nó cùng không gian làm việc mà nó đang hiển thị.

- `Super + 2` đi tới không gian làm việc thứ hai của màn hình bạn đang ở trên đó.
- `Super + Tab` chuyển vòng qua các không gian làm việc trên màn hình bạn đang ở trên đó.
- `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở trên đó tới màn hình theo hướng đó, vào không gian làm việc mà màn hình đó đang hiển thị.
- `Super + Shift + Alt + Arrows` di chuyển không gian làm việc bạn đang ở trên đó sang màn hình theo hướng đó, nơi nó mang cùng số thứ tự nếu số đó còn trống.

Một màn hình giữ lại các không gian làm việc của nó khi bạn rút nó ra: chúng nhập vào các không gian làm việc của một màn hình khác, được đánh số tiếp sau những không gian làm việc mà màn hình đó đã có, và trở lại với số cũ của chúng khi màn hình quay trở lại.

### Bố cục dwindle và bố cục cuộn

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ mọi cửa sổ bạn mở trên một không gian làm việc luôn hiển thị mọi lúc, ngay cả khi phải thu nhỏ chúng xuống.

![Bố cục dwindle với ba cửa sổ chia sẻ một không gian làm việc](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một không gian làm việc thành bố cục cuộn, nơi các cửa sổ được xếp thành hàng cạnh nhau, vượt ra ngoài cạnh có thể nhìn thấy của màn hình. Hoặc bạn có thể biến nó thành dạng nổi, nơi các cửa sổ chồng lên nhau tự do và bạn tự đặt chúng.

![Bố cục cuộn với hai cửa sổ có chiều cao toàn màn hình và một thông báo rằng bố cục không gian làm việc được đặt thành cuộn](images/navigation-scrolling-layout.webp)

Nhấn `Super + L` biến một không gian làm việc duy nhất thành dạng nổi, nhấn lần nữa biến nó thành dạng cuộn, và nhấn lần thứ ba đưa nó trở lại dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại.

Thanh trên cùng đánh dấu không gian làm việc bạn đang ở trên đó bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho dạng nổi, và một hình tròn cho dạng cuộn. Nhấp vào dấu đó cũng chuyển vòng qua các bố cục, và phím hiển thị trên các laptop có phím đó cũng vậy.

Lựa chọn này theo từng không gian làm việc, và nó được giữ lại. Vậy nên bạn có thể giữ không gian làm việc 1 ở dwindle để duyệt web và không gian làm việc 2 ở dạng cuộn để viết mã, và chúng sẽ quay lại như vậy sau khi khởi động lại.

Một cửa sổ vốn đã nổi (một cửa sổ bạn đã bật ra bằng `Super + T`, hoặc một ứng dụng luôn mở dưới dạng nổi) vẫn giữ dạng nổi khi không gian làm việc trở lại dạng xếp lát.

### Bố cục mặc định

Các không gian làm việc mới, và bất kỳ không gian làm việc nào bạn chưa đặt bố cục riêng bằng `Super + L`, đều dùng bố cục mặc định. Chọn nó trong _Appearance > Workspace Layout_: Tiling, Floating, hoặc Scrolling. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

Thay đổi giá trị mặc định sẽ đặt lại mọi không gian làm việc không có cửa sổ nào về bố cục đó, trong khi một không gian làm việc có cửa sổ trên đó giữ lại bố cục nó đang có. Một cửa sổ bị thu nhỏ xuống dock vẫn tính là một cửa sổ trên không gian làm việc mà nó đã rời đi.

### Không gian làm việc nổi

Một không gian làm việc nổi hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và thay đổi kích thước chúng. Mỗi cửa sổ có một thanh tiêu đề với màu sắc của theme của bạn, cùng các nút để thu nhỏ, phóng to, xếp lát và đóng.

![Một không gian làm việc nổi với các cửa sổ chồng lên nhau, mỗi cửa sổ có một thanh tiêu đề và các nút thu nhỏ, phóng to, xếp lát và đóng](images/navigation-floating-workspace.webp)

- Nhấp vào một cửa sổ để đưa nó lên trước.
- Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào.
- Nhấp đúp vào một thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lần nữa để lấy lại kích thước cũ của nó.
- `Super + M` cũng thu nhỏ cửa sổ đang có tiêu điểm. Một cửa sổ đã thu nhỏ chờ trong dock; nhấp vào ứng dụng của nó để đưa nó trở lại.

Chrome và các trình duyệt dựa trên Chromium khác cũng có cùng thanh tiêu đề đó, vì Omarchy đặt chúng dùng thanh tiêu đề của hệ thống. Một trình duyệt bạn đã chuyển trở lại dùng khung riêng của nó sẽ bỏ qua thanh tiêu đề và thay vào đó dùng phần đầu trang riêng của nó; `Super + Alt + F` phóng to nó, và `Super + M` thu nhỏ nó.

### Dock

Mỗi không gian làm việc có một dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một nút ứng dụng mở ra một lưới chứa mọi ứng dụng. `Super + Alt + Space` và _Apps_ trong menu Omarchy cũng mở lưới đó. Dock vẫn hiện ra khi một không gian làm việc còn trống, và một khi không gian làm việc đã có một cửa sổ, nó sẽ ẩn đi cho đến khi con trỏ chạm tới cạnh của nó. Một cửa sổ toàn màn hình sẽ ẩn nó hoàn toàn.

![Dock được hiển thị trên hai cửa sổ xếp lát, trình quản lý tệp và Neovim](images/navigation-dock-windows.webp)

![Lưới ứng dụng với một trường tìm kiếm và một biểu tượng cho mỗi ứng dụng đã cài đặt](images/navigation-apps-grid.webp)

| Làm thế này | Để |
| --- | --- |
| Nhấp vào một ứng dụng | Mở nó, hoặc đưa cửa sổ của nó lên trước. Nhấp lần nữa để chuyển vòng qua các cửa sổ của nó |
| Nhấp chuột giữa vào một ứng dụng | Mở một cửa sổ mới |
| Nhấp chuột phải vào một ứng dụng | Giữ nó trong dock, lấy nó ra, hoặc thoát nó |
| Kéo một biểu tượng dọc theo dock | Di chuyển nó. Kéo một ứng dụng đang chạy vào giữa các ứng dụng khác sẽ giữ nó ở đó |
| Kéo nút ứng dụng về phía một cạnh khác của màn hình | Di chuyển dock tới đó |
| Nhấp chuột phải vào nút ứng dụng | Đặt _Position_, _Layout_, _Visibility_, và _Background_ |
| Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete` | Gỡ cài đặt nó |

Một vài ứng dụng phản hồi lại một lần nhấp theo cách khác. Files chỉ đưa trở lại một cửa sổ từ không gian làm việc bạn đang ở trên đó và nếu không sẽ mở một cửa sổ mới. Terminal và Agent luôn khởi động thêm một cửa sổ nữa, dù một cửa sổ đã thu nhỏ sẽ quay lại trước. Các ứng dụng bạn giữ trong dock sẽ bị mờ đi khi chúng không chạy.

Menu của nút ứng dụng, _Appearance_ trong menu Omarchy, và các lệnh trong một terminal đều thay đổi cùng các cài đặt đó:

| Cài đặt | Nó làm gì | Trong menu Omarchy | Từ một terminal |
| --- | --- | --- | --- |
| _Position_ | Chọn cạnh của màn hình mà dock nằm trên đó | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Đặt [bố cục mặc định](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Giữ dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Giữ các biểu tượng _Glassy_ hoặc _Clear_ luôn như vậy | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Trừ khi bạn đặt một nền, các biểu tượng đứng trơ trọi trên một không gian làm việc trống, và trên một kệ kính làm mờ bất cứ thứ gì phía sau chúng một khi không gian làm việc đã có một cửa sổ.

Để tắt dock, dùng _Appearance > Dock > Visibility > Disable_ hoặc `omarchy dock visibility off`. Khi đó nó chỉ xuất hiện khi một cửa sổ bị thu nhỏ, để bạn có thể lấy lại cửa sổ đó, trừ khi thanh có một [danh sách cửa sổ hoặc thanh menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Biểu tượng trên desktop

Desktop trống trơn như khi nó mới đến. _Appearance > Desktop Icons_ đặt các biểu tượng xuống phía bên trái hoặc bên phải của nó, cho máy tính của bạn, thư mục nhà, tài liệu, đĩa, mạng, trình duyệt, terminal, cài đặt và thùng rác. Nhấp đúp vào một biểu tượng để mở nó.

Để chỉ có một số trong chúng, hãy nêu tên những cái bạn muốn, theo thứ tự:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Nhóm các cửa sổ

Một nhóm là nhiều cửa sổ chia sẻ một ô lát, giống như các tab. Bạn nhóm các cửa sổ bằng `Super + G`. Một khi bạn đang ở trong một nhóm, mọi cửa sổ bạn khởi động trong khi nhóm đó đang hoạt động sẽ thuộc về nhóm. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi trực tiếp tới các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi nhóm bằng `Super + Alt + G` hoặc tháo rời toàn bộ nhóm bằng cách nhấn `Super + G` lần nữa. Cuối cùng, bạn có thể di chuyển các cửa sổ bên ngoài nhóm vào trong nó bằng `Super + Alt + Arrows`.

### Bật cửa sổ ra

Bạn có thể bật một cửa sổ ra khỏi phần được phân bổ trong không gian làm việc của nó bằng `Super + O`. Việc đó sẽ ghim nó thành một cửa sổ nổi đi theo bạn tới bất kỳ không gian làm việc nào bạn đi tới. Rất tuyệt cho các trình phát video và những thứ tương tự.

![Trình giám sát hoạt động được bật ra và nổi phía trên hai cửa sổ xếp lát](images/navigation-popped-window.webp)

### Không gian làm việc scratchpad

Có một không gian làm việc scratchpad đặc biệt có kích thước toàn màn hình, chồng lên bất kỳ không gian làm việc nào bạn đang ở trên đó. Bạn truy cập những gì trên đó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh chóng mà không rời khỏi không gian làm việc hiện tại.

### Bảng điều khiển Quake

Cuối cùng, có một bảng điều khiển Quake có chiều cao bằng một nửa, thả xuống trên bất kỳ không gian làm việc nào bạn đang ở trên đó. Bật tắt nó bằng `Super + the key above Tab` (phím grave trên bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở, nó khởi động một terminal. Nếu bạn muốn [agent](32-ai.md) mặc định của mình ở đó thay vào đó, hãy chọn nó trong _Setup > Keyboard > Qconsole_. Các máy được cài đặt trước khi cài đặt này tồn tại vẫn ở trên agent cho đến khi bạn thay đổi nó.

Khi bảng điều khiển chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một bảng ở giữa thay vì trải rộng khắp màn hình. Đặt một ứng dụng thứ hai lên nó và nó trở lại chiều rộng đầy đủ, để cả hai có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ khỏi scratchpad hoặc bảng điều khiển, hãy gửi nó trực tiếp tới một không gian làm việc khác bằng một phím như `Super + Shift + 1`.

### Cần chút thời gian để làm quen!

Sẽ mất một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ khó mà quay lại trải nghiệm desktop truyền thống điều khiển bằng chuột!
