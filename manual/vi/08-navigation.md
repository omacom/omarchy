# Cửa sổ & Không gian làm việc

Omarchy là một desktop xếp lớp: các cửa sổ tự sắp xếp để lấp đầy màn hình thay vì chồng lên nhau, và bạn di chuyển giữa chúng, cũng như giữa các không gian làm việc (các desktop ảo), từ bàn phím. Mọi thứ trong Omarchy đều diễn ra qua bàn phím. _MỌI THỨ!_

Khi hệ thống khởi động lần đầu, bạn nhận được một không gian làm việc trống với thanh trên cùng và thanh dock, và bạn có thể nhấp vào một ứng dụng trong thanh dock hoặc logo Omarchy trên thanh trên cùng. Nhưng cách nhanh là nhấn `Super + Space` để mở menu Omarchy, và từ đây bạn có thể làm gần như mọi thứ.

![Một không gian làm việc trống với thanh trên cùng ở phía trên và thanh dock chứa các ứng dụng đã ghim ở phía dưới](images/navigation-dock.webp)

Nhưng menu Omarchy thậm chí không được dự định là cách chính để vận hành hệ thống trong hầu hết thời gian. Bạn có thể nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gán trực tiếp vào các phím tắt riêng. Bạn mở terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Thử làm cái này nối tiếp cái kia, và bạn sẽ thấy phép màu của cơ chế xếp lớp của Hyprland trong thực tế:

![Một trình duyệt và một terminal được xếp lớp cạnh nhau](images/navigation-browser-terminal.webp)

Sau đó bạn có thể nhấn `Super + J` để xếp chồng chúng lên nhau thay vì đặt cạnh nhau:

![Trình duyệt được xếp chồng lên trên terminal](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng trở lại vị trí cạnh nhau. Sau đó thử `Super + Shift + Arrow Right` khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Giờ hãy thử `Super + Shift + T` để mở Activity Monitor. Nó sẽ xuất hiện dưới dạng một cửa sổ nổi, với một thanh tiêu đề để kéo nó đi và các nút để thu nhỏ, phóng to, xếp lớp và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể xếp lớp nó bằng nút xếp lớp của nó hoặc `Super + T` (và nhấn lại phím đó để biến nó thành cửa sổ nổi lần nữa, vì một cửa sổ đã xếp lớp thì không có thanh tiêu đề). Giờ nhấn `Super + Shift + F` để mở trình quản lý tệp. Bạn sẽ có một bố cục bốn cửa sổ gọn gàng:

![Bốn cửa sổ được xếp lớp: trình duyệt, terminal, activity monitor, và trình quản lý tệp](images/navigation-fourway-tiling.webp)

### Di chuyển qua lại

Đây là các phím tắt bạn sẽ dùng cả ngày. Danh sách đầy đủ nằm trong [phím tắt](10-hotkeys.md), và `Super + K` hiển thị nó trên màn hình.

| Phím tắt | Chức năng |
| --- | --- |
| `Super + Arrow` | Di chuyển tiêu điểm đến cửa sổ theo hướng đó. Con trỏ di chuyển đến trung tâm của nó, và ở rìa của một màn hình, tiêu điểm tiếp tục sang màn hình ở phía đó |
| `Super + Shift + Arrow` | Hoán đổi cửa sổ với cửa sổ theo hướng đó |
| `Super + 2` | Đi đến không gian làm việc thứ hai |
| `Super + Shift + 2` | Di chuyển cửa sổ đang được tập trung đến không gian làm việc thứ hai (`Super + Shift + 1` đưa nó trở lại) |
| `Super + Shift + Alt + 2` | Di chuyển cửa sổ đang được tập trung đến không gian làm việc thứ hai mà không chuyển sang nó |
| `Super + W` hoặc `Super + Q` | Đóng cửa sổ |
| `Ctrl + Alt + Delete` | Đóng mọi cửa sổ |
| `Super + F` | Toàn màn hình |
| `Super + Alt + F` | Toàn chiều rộng, giữ thanh trên cùng |
| `Super + Ctrl + F` | Toàn màn hình bên trong cửa sổ (tốt cho YouTube!) |

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải trên chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

### Nhiều màn hình

Với nhiều màn hình, mỗi màn hình có các không gian làm việc từ 1 đến 10 của riêng nó, và thanh trên cùng của mỗi màn hình hiển thị các không gian làm việc của nó và không gian nó đang hiển thị.

- `Super + 2` đi đến không gian làm việc thứ hai của màn hình bạn đang ở.
- `Super + Tab` luân chuyển qua các không gian làm việc trên màn hình bạn đang ở.
- `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở sang màn hình theo hướng đó, vào không gian làm việc mà màn hình đó đang hiển thị.
- `Super + Shift + Alt + Arrows` di chuyển không gian làm việc bạn đang ở sang màn hình theo hướng đó, tại đó nó giữ cùng số nếu số đó còn trống.

Một màn hình giữ các không gian làm việc của nó khi bạn rút nó ra: chúng nhập vào các không gian của một màn hình khác, được đánh số sau các không gian mà màn hình đó đã có, và quay lại với các số cũ của chúng khi màn hình trở lại.

### Bố cục dwindle so với bố cục cuộn

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ mọi cửa sổ bạn mở trên một không gian làm việc luôn hiển thị mọi lúc, ngay cả khi phải thu nhỏ chúng xuống.

![Bố cục dwindle với ba cửa sổ chia sẻ một không gian làm việc](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một không gian làm việc thành bố cục cuộn, nơi các cửa sổ xếp thành hàng cạnh nhau, vượt ra ngoài rìa hiển thị của màn hình. Hoặc bạn có thể biến nó thành nổi, nơi các cửa sổ chồng lên nhau tự do và bạn tự đặt chúng.

![Bố cục cuộn với hai cửa sổ cao đầy đủ và một thông báo rằng bố cục không gian làm việc được đặt thành cuộn](images/navigation-scrolling-layout.webp)

Nhấn `Super + L` biến một không gian làm việc đơn lẻ thành nổi, nhấn lại biến nó thành cuộn, và nhấn lần thứ ba đưa nó trở lại dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại.

Thanh trên cùng đánh dấu không gian làm việc bạn đang ở bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho nổi, và một hình tròn cho cuộn. Nhấp vào dấu đó cũng luân chuyển bố cục, và phím display trên các laptop có phím đó cũng vậy.

Lựa chọn áp dụng cho từng không gian làm việc, và nó được giữ lại. Vì vậy bạn có thể giữ không gian làm việc 1 ở dwindle để duyệt web và không gian làm việc 2 ở cuộn để viết code, và chúng sẽ quay lại như vậy sau khi khởi động lại.

Một cửa sổ vốn đã nổi (một cửa sổ bạn đã bật ra bằng `Super + T`, hoặc một ứng dụng luôn mở dưới dạng nổi) vẫn giữ trạng thái nổi khi không gian làm việc quay lại xếp lớp.

### Bố cục mặc định

Các không gian làm việc mới, và bất kỳ không gian nào bạn chưa gán một bố cục riêng bằng `Super + L`, đều dùng bố cục mặc định. Chọn nó trong _Giao diện > Bố cục không gian làm việc_: Xếp lớp, Nổi, hoặc Cuộn. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

Thay đổi bố cục mặc định sẽ đặt lại mọi không gian làm việc không có cửa sổ theo nó, trong khi một không gian có cửa sổ trên đó giữ bố cục nó đang có. Một cửa sổ được thu nhỏ xuống thanh dock vẫn được tính là một cửa sổ trên không gian làm việc nó đã rời khỏi.

### Không gian làm việc nổi

Một không gian làm việc nổi hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và thay đổi kích thước chúng. Mỗi cửa sổ nhận một thanh tiêu đề mang màu sắc của theme của bạn, với các nút để thu nhỏ, phóng to, xếp lớp và đóng.

![Một không gian làm việc nổi với các cửa sổ chồng lên nhau, mỗi cửa sổ có một thanh tiêu đề và các nút thu nhỏ, phóng to, xếp lớp, và đóng](images/navigation-floating-workspace.webp)

- Nhấp vào một cửa sổ để đưa nó lên trước.
- Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào.
- Nhấp đúp vào một thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lần nữa để lấy lại kích thước cũ của nó.
- `Super + M` cũng thu nhỏ cửa sổ đang được tập trung. Một cửa sổ đã thu nhỏ chờ trong thanh dock; nhấp vào ứng dụng của nó để đưa nó trở lại.

Chrome và các trình duyệt dựa trên Chromium khác nhận cùng một thanh tiêu đề, vì Omarchy đặt chúng dùng thanh tiêu đề của hệ thống. Một trình duyệt bạn đã chuyển trở lại khung riêng của nó sẽ bỏ qua thanh tiêu đề và dùng phần header riêng của nó thay thế; `Super + Alt + F` phóng to nó, và `Super + M` thu nhỏ nó.

### Thanh dock

Mỗi không gian làm việc có một thanh dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một nút ứng dụng mở một lưới chứa mọi ứng dụng. `Super + Alt + Space` và _Ứng dụng_ trong menu Omarchy cũng mở lưới đó. Thanh dock vẫn hiển thị trong khi một không gian làm việc còn trống, và một khi không gian làm việc có một cửa sổ, nó ẩn đi cho đến khi con trỏ chạm tới cạnh của nó. Một cửa sổ toàn màn hình ẩn nó hoàn toàn.

![Thanh dock hiển thị trên hai cửa sổ được xếp lớp, trình quản lý tệp và Neovim](images/navigation-dock-windows.webp)

![Lưới ứng dụng với một trường tìm kiếm và một biểu tượng cho mọi ứng dụng đã cài đặt](images/navigation-apps-grid.webp)

| Làm việc này | Để |
| --- | --- |
| Nhấp vào một ứng dụng | Mở nó, hoặc đưa cửa sổ của nó lên trước. Nhấp lần nữa để luân chuyển qua các cửa sổ của nó |
| Nhấp chuột giữa vào một ứng dụng | Mở một cửa sổ mới |
| Nhấp chuột phải vào một ứng dụng | Giữ nó trong thanh dock, lấy nó ra, hoặc thoát nó |
| Kéo một biểu tượng dọc theo thanh dock | Di chuyển nó. Kéo một ứng dụng đang chạy vào giữa các ứng dụng khác sẽ giữ nó ở đó |
| Kéo nút ứng dụng về phía một cạnh khác của màn hình | Di chuyển thanh dock tới đó |
| Nhấp chuột phải vào nút ứng dụng | Đặt _Vị trí_, _Bố cục_, _Hiển thị_, và _Nền_ |
| Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete` | Gỡ cài đặt nó |

Một vài ứng dụng phản hồi một cú nhấp theo cách khác. Files chỉ đưa trở lại một cửa sổ từ không gian làm việc bạn đang ở và nếu không thì mở một cửa sổ mới. Terminal và Agent luôn mở một cửa sổ khác, dù một cửa sổ đã thu nhỏ sẽ quay lại trước. Các ứng dụng bạn giữ trong thanh dock bị mờ đi trong khi chúng không chạy.

Menu của nút ứng dụng, _Giao diện_ trong menu Omarchy, và các lệnh trong một terminal đều thay đổi cùng các cài đặt:

| Cài đặt | Nó làm gì | Trong menu Omarchy | Từ một terminal |
| --- | --- | --- | --- |
| _Vị trí_ | Chọn cạnh của màn hình mà thanh dock nằm trên đó | _Giao diện > Dock > Vị trí Dock_ | `omarchy dock position left` |
| _Bố cục_ | Đặt [bố cục mặc định](#the-default-layout) | _Giao diện > Bố cục không gian làm việc_ | `omarchy hyprland workspace layout default scrolling` |
| _Hiển thị_ | Giữ thanh dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn | _Giao diện > Dock > Hiển thị Dock_ | `omarchy dock visibility always` |
| _Nền_ | Giữ các biểu tượng _Glassy_ hoặc _Clear_ luôn luôn | _Giao diện > Dock > Nền Dock_ | `omarchy dock background glassy` |

Trừ khi bạn đặt một nền, các biểu tượng đứng trơ trên một không gian làm việc trống, và trên một kệ kính làm mờ bất cứ thứ gì phía sau chúng một khi không gian làm việc có một cửa sổ.

Để tắt thanh dock, dùng _Giao diện > Dock > Hiển thị Dock > Tắt Dock_ hoặc `omarchy dock visibility off`.

### Nhóm các cửa sổ

Một nhóm là nhiều cửa sổ chia sẻ một ô xếp lớp, giống như các tab. Bạn nhóm các cửa sổ bằng `Super + G`. Một khi bạn đã ở trong một nhóm, mọi cửa sổ bạn mở trong khi nhóm đó đang hoạt động sẽ thuộc về nhóm. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi trực tiếp đến các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi nhóm bằng `Super + Alt + G` hoặc giải tán toàn bộ nhóm bằng cách nhấn `Super + G` lần nữa. Cuối cùng, bạn có thể di chuyển các cửa sổ bên ngoài nhóm vào trong nó bằng `Super + Alt + Arrows`.

### Bật cửa sổ ra

Bạn có thể bật một cửa sổ ra khỏi vị trí đã phân bổ trong không gian làm việc của nó bằng `Super + O`. Điều đó sẽ ghim nó dưới dạng một cửa sổ nổi đi theo bạn đến bất kỳ không gian làm việc nào bạn tới. Tuyệt vời cho các trình phát video và những thứ tương tự.

![Màn hình hoạt động được bật ra và nổi phía trên hai cửa sổ được xếp lớp](images/navigation-popped-window.webp)

### Không gian làm việc scratchpad

Có một không gian làm việc scratchpad đặc biệt có kích thước đầy đủ, phủ lên bất kỳ không gian làm việc nào bạn đang ở. Bạn truy cập những gì trên đó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh mà không rời khỏi không gian làm việc hiện tại.

### Bảng điều khiển Quake

Cuối cùng, có một bảng điều khiển Quake cao nửa màn hình thả xuống trên bất kỳ không gian làm việc nào bạn đang ở. Bật/tắt nó bằng `Super + the key above Tab` (grave trên các bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở, nó khởi động [agent](32-ai.md) mặc định của bạn, hoặc yêu cầu bạn chọn một agent nếu bạn chưa chọn một agent nào. Trong khi bảng điều khiển chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một bảng ở giữa thay vì trải rộng toàn màn hình. Đặt một ứng dụng thứ hai lên nó và nó quay lại chiều rộng đầy đủ, để hai ứng dụng có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ khỏi scratchpad hoặc bảng điều khiển, gửi nó trực tiếp đến một không gian làm việc khác bằng phím như `Super + Shift + 1`.

### Cần một chút thời gian để làm quen!

Cần một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ rất khó để quay lại trải nghiệm desktop truyền thống điều khiển bằng chuột!
