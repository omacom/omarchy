# Điều hướng

Mọi thứ trong Omarchy đều diễn ra qua bàn phím — _MỌI THỨ!_ Khi hệ thống mới khởi động, bạn thực sự không thể làm được gì chỉ bằng chuột. Nhưng bạn có thể nhấn `Super + Space` để hiện Menu Omarchy và từ đây bạn có thể làm gần như mọi thứ.

Nhưng menu Omarchy thậm chí không được dự định là cách chính để vận hành hệ thống trong phần lớn thời gian. Chúng ta có thể nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gắn trực tiếp với các phím tắt riêng. Bạn khởi động terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Thử làm cái này nối tiếp cái kia, và bạn sẽ thấy phép màu của tiling trong Hyprland đang hoạt động:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Sau đó bạn có thể nhấn `Super + J` để xếp chúng chồng lên nhau thay vì cạnh nhau:

 ![navigation-stacked](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng trở lại vị trí cạnh nhau. Sau đó thử `Super + Shift + Arrow Right` trong khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Bây giờ thử `Super + Shift + T` để khởi động Activity monitor. Nó sẽ xuất hiện dưới dạng một cửa sổ nổi, với một thanh tiêu đề để kéo nó và các nút để thu nhỏ, phóng to, xếp lát và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể xếp lát nó bằng nút tile của nó hoặc `Super + T` (và nhấn lại lần nữa để làm nó nổi trở lại, vì một cửa sổ đã xếp lát không có thanh tiêu đề). Bây giờ nhấn `Super + Shift + F` để mở trình quản lý tệp. Bạn sẽ có một bố cục bốn hướng gọn gàng:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Bạn điều hướng giữa các cửa sổ mà bạn muốn kích hoạt bằng `Super + Arrow`. Thao tác này sẽ chuyển tiêu điểm và di chuyển con trỏ đến trung tâm của ứng dụng mới. Ở cạnh của một màn hình, nó tiếp tục sang màn hình ở phía đó.

Nếu bạn nhấn `Super + Shift + 2`, bạn sẽ di chuyển ứng dụng đang được tập trung hiện tại sang không gian làm việc thứ hai. `Super + Shift + 1` di chuyển nó trở lại. (Và `Super + Shift + Alt + 2` sẽ di chuyển ứng dụng đang được tập trung hiện tại sang không gian làm việc thứ hai mà không chuyển sang đó).

Với nhiều màn hình, mỗi màn hình có các không gian làm việc 1 đến 10 của riêng nó. `Super + 2` đi đến không gian làm việc thứ hai của màn hình bạn đang ở, và thanh trên cùng của mỗi màn hình hiển thị các không gian làm việc của nó và cái nó đang hiển thị. `Super + Tab` chuyển vòng qua các không gian làm việc trên màn hình bạn đang ở. `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở sang màn hình theo hướng đó, vào không gian làm việc nó đang hiển thị, và `Super + Shift + Alt + Arrows` di chuyển không gian làm việc bạn đang ở sang màn hình theo hướng đó, nơi nó lấy cùng một số nếu còn trống. Một màn hình giữ các không gian làm việc của nó khi bạn rút nó ra: chúng nhập vào một màn hình khác, được đánh số sau các số nó đã có, và quay trở lại dưới số cũ của chúng khi màn hình trở lại.

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải trên chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

Bạn đóng một cửa sổ bằng `Super + W` hoặc `Super + Q` (và đóng tất cả các cửa sổ bằng `Ctrl + Alt + Delete`).

Bạn cũng có thể chuyển sang toàn màn hình bằng `Super + F` hoặc thậm chí chỉ toàn chiều rộng (giữ thanh trên cùng) bằng `Super + Alt + F` hoặc toàn màn hình bên trong một cửa sổ bằng `Super + Ctrl + F` (tốt cho YouTube!).

### Bố cục dwindle so với scrolling

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ tất cả các cửa sổ bạn mở trên một không gian làm việc luôn hiển thị, ngay cả khi nó phải thu nhỏ chúng xuống.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một không gian làm việc thành bố cục scrolling, nơi các cửa sổ được xếp cạnh nhau, vượt ra ngoài cạnh hiển thị của màn hình. Hoặc bạn có thể biến nó thành floating, nơi các cửa sổ chồng lên nhau tự do và bạn tự đặt chúng.

Nhấn `Super + L` biến một không gian làm việc đơn lẻ thành floating, nhấn lại biến nó thành scrolling, và nhấn lần thứ ba đưa nó trở lại dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại. Một cửa sổ vốn đã nổi — một cửa sổ bạn bật ra bằng `Super + T`, hoặc một ứng dụng luôn mở dưới dạng nổi — vẫn giữ trạng thái nổi khi không gian làm việc quay trở lại tiling. Thanh trên cùng đánh dấu không gian làm việc bạn đang ở bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho floating, và một hình tròn cho scrolling. Nhấp vào dấu đó cũng chuyển vòng bố cục, và phím display trên các laptop có phím đó cũng vậy.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Lựa chọn này áp dụng cho từng không gian làm việc, và nó được giữ nguyên. Vì vậy bạn có thể giữ không gian làm việc 1 ở dwindle để duyệt web và không gian làm việc 2 ở scrolling để viết code, và chúng sẽ quay lại như vậy sau khi khởi động lại.

Nếu bạn muốn dùng bố cục scrolling làm mặc định, bạn có thể đặt điều đó trong `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Các không gian làm việc floating

Một không gian làm việc floating hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và định kích thước chúng. Mỗi cửa sổ có một thanh tiêu đề theo màu sắc của theme của bạn, với các nút để thu nhỏ, phóng to, xếp lát và đóng. `Super + M` cũng thu nhỏ cửa sổ đang được tập trung. Một cửa sổ đã thu nhỏ chờ trong dock; nhấp vào ứng dụng của nó để đưa nó trở lại. Nhấp vào một cửa sổ để đưa nó lên trước. Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào. Nhấp đúp vào thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lần nữa để lấy lại kích thước cũ của nó. Chrome và các trình duyệt dựa trên Chromium khác, Disks và Document Viewer bỏ qua thanh tiêu đề và thay vào đó dùng header riêng của chúng; `Super + Alt + F` phóng to chúng, và `Super + M` thu nhỏ chúng.

Mỗi không gian làm việc có một dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một lưới mọi ứng dụng đằng sau nút apps, mà `Super + Alt + Space` và _Apps_ trong menu Omarchy cũng mở. Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete`, để gỡ cài đặt nó. Nhấp vào một ứng dụng để mở nó, hoặc để đưa cửa sổ của nó lên trước; nhấp lần nữa để chuyển vòng qua các cửa sổ của nó. Files chỉ đưa trở lại một cửa sổ từ không gian làm việc bạn đang ở và nếu không sẽ mở một cửa sổ mới, và Terminal và Agent luôn khởi động thêm một cái nữa, mặc dù một cửa sổ đã thu nhỏ sẽ quay lại trước. Nhấp chuột giữa mở một cửa sổ mới. Kéo một biểu tượng dọc theo dock để di chuyển nó; kéo một ứng dụng đang chạy vào giữa các ứng dụng còn lại sẽ giữ nó ở đó. Nhấp chuột phải để giữ một ứng dụng trong dock, lấy nó ra, hoặc thoát nó. Dock vẫn hiện ra trong khi một không gian làm việc trống, và một khi không gian làm việc có một cửa sổ, nó ẩn đi cho đến khi con trỏ chạm tới cạnh của nó. Một cửa sổ toàn màn hình ẩn nó hoàn toàn. Kéo nút apps về phía một cạnh khác của màn hình để di chuyển dock đến đó. Nhấp chuột phải vào nó để chọn _Position_, để chọn một cạnh, _Layout_, để đặt bố cục mặc định như _Appearance > Workspace Layout_ làm, và _Visibility_, để giữ dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn. `omarchy dock visibility always` đặt điều đó từ một terminal. Các biểu tượng đứng trên một kệ kính mờ làm mờ bất cứ thứ gì đằng sau chúng; _Background > Clear_ trong cùng menu để chúng trơ trụi thay vào đó, như _Appearance > Dock > Dock Background > Clear Dock_ và `omarchy dock background none` làm. Vị trí cũng nằm dưới _Appearance > Dock > Dock Position_, và `omarchy dock position left` đặt nó từ một terminal. Các ứng dụng bạn giữ trong dock bị mờ đi trong khi chúng không chạy. Để tắt dock, dùng _Appearance > Dock > Dock Visibility > Disable Dock_ hoặc `omarchy dock visibility off`.

Các không gian làm việc mới, và bất kỳ cái nào bạn chưa cấp một bố cục riêng bằng `Super + L`, dùng bố cục mặc định. Thay đổi mặc định đặt lại mọi không gian làm việc không có cửa sổ về nó, trong khi một cái có cửa sổ trên đó giữ bố cục nó có. Một cửa sổ được thu nhỏ vào dock vẫn tính là một cửa sổ trên không gian làm việc nó đã rời. Chọn nó dưới _Appearance > Workspace Layout_: Tiling, Floating, hoặc Scrolling. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

### Nhóm các cửa sổ

Các cửa sổ có thể được nhóm bằng `Super + G`. Một khi bạn ở trong một nhóm, mọi cửa sổ bạn khởi động trong khi nhóm đó đang hoạt động sẽ thuộc về nhóm. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi trực tiếp đến các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi nhóm bằng `Super + Alt + G` hoặc tháo rời toàn bộ nhóm bằng cách nhấn `Super + G` lần nữa. Cuối cùng, bạn có thể di chuyển các cửa sổ bên ngoài nhóm vào trong nó bằng `Super + Alt + Arrows`.

### Bật cửa sổ ra

Bạn có thể bật một cửa sổ ra khỏi phân bổ không gian làm việc của nó bằng `Super + O`. Điều đó sẽ ghim nó thành một cửa sổ nổi đi theo bạn đến bất kỳ không gian làm việc nào bạn đi tới. Tuyệt vời cho các trình phát video và những thứ tương tự.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Không gian làm việc scratchpad

Có một không gian làm việc scratchpad đặc biệt có kích thước đầy đủ, phủ lên bất kỳ không gian làm việc nào bạn đang ở. Bạn truy cập những gì trên nó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh chóng mà không rời khỏi không gian làm việc hiện tại.

### Bảng điều khiển Quake

Cuối cùng, có một bảng điều khiển Quake cao bằng nửa, thả xuống phủ lên bất kỳ không gian làm việc nào bạn đang ở. Bật/tắt nó bằng `Super + the key above Tab` (grave trên các bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở, nó khởi động agent mặc định của bạn, hoặc yêu cầu bạn chọn một agent nếu bạn chưa chọn. Trong khi bảng điều khiển chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một panel ở giữa thay vì trải rộng khắp màn hình. Đặt một ứng dụng thứ hai lên nó và nó quay trở lại chiều rộng đầy đủ, để hai ứng dụng có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ ra khỏi scratchpad hoặc bảng điều khiển, gửi nó trực tiếp đến một không gian làm việc khác bằng một phím như `Super + Shift + 1`.

### Cần chút thời gian để làm quen!

Cần một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ khó quay lại trải nghiệm desktop truyền thống điều khiển bằng chuột!
