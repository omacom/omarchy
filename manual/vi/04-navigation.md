# Điều hướng

Mọi thứ trong Omarchy đều diễn ra qua bàn phím — _MỌI THỨ!_ Khi hệ thống mới khởi động, bạn thực sự không thể làm được gì chỉ bằng chuột. Nhưng bạn có thể nhấn `Super + Space` để hiện Omarchy Menu và từ đây bạn có thể làm gần như mọi thứ.

Nhưng Omarchy menu thậm chí không được dự định là cách chính để vận hành hệ thống trong hầu hết thời gian. Chúng ta có thể làm nhanh hơn thế! Tất cả các ứng dụng quan trọng nhất đều được gán trực tiếp vào các phím tắt riêng. Bạn khởi động terminal bằng `Super + Return` và trình duyệt bằng `Super + Shift + Return`. Hãy thử làm cái này rồi đến cái kia, và bạn sẽ thấy điều kỳ diệu của cơ chế xếp cửa sổ của Hyprland đang hoạt động:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Bạn sau đó có thể nhấn `Super + J` để xếp chúng chồng lên nhau thay vì cạnh nhau:

 ![navigation-stacked](images/navigation-stacked.webp)

Nhấn `Super + J` lần nữa để đưa chúng trở lại vị trí cạnh nhau. Sau đó thử `Super + Shift + Arrow Right` khi đang ở trong trình duyệt để hoán đổi các cửa sổ.

Giờ hãy thử `Super + Shift + T` để khởi động Activity monitor. Nó sẽ xuất hiện dưới dạng cửa sổ nổi, với thanh tiêu đề để kéo nó và các nút để thu nhỏ, phóng to, xếp cửa sổ và đóng nó. Mọi cửa sổ nổi đều có một thanh như vậy, dù nó ở đâu. Bạn có thể xếp nó bằng nút xếp cửa sổ của nó hoặc `Super + T` (và nhấn lại lần nữa để biến nó thành cửa sổ nổi trở lại, vì cửa sổ đã xếp không có thanh tiêu đề). Giờ nhấn `Super + Shift + F` để mở trình quản lý tệp. Bạn sẽ có một bố cục bốn cửa sổ gọn gàng:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Bạn di chuyển giữa các cửa sổ mà bạn muốn kích hoạt bằng `Super + Arrow`. Thao tác này sẽ chuyển tiêu điểm và di chuyển con trỏ đến giữa ứng dụng mới. Ở rìa của một màn hình, nó sẽ tiếp tục sang màn hình ở phía đó.

Nếu bạn nhấn `Super + Shift + 2`, bạn sẽ di chuyển ứng dụng đang được tập trung hiện tại sang workspace thứ hai. `Super + Shift + 1` di chuyển nó trở lại. (Và `Super + Shift + Alt + 2` sẽ di chuyển ứng dụng đang được tập trung hiện tại sang workspace thứ hai mà không chuyển sang nó).

Với nhiều màn hình, mỗi màn hình có các workspace 1 đến 10 của riêng nó. `Super + 2` đi đến workspace thứ hai của màn hình bạn đang ở, và thanh trên cùng của mỗi màn hình hiển thị các workspace của riêng nó và workspace nó đang hiển thị. `Super + Tab` chuyển vòng qua các workspace trên màn hình bạn đang ở. `Super + Shift + Ctrl + Arrows` di chuyển cửa sổ bạn đang ở sang màn hình theo hướng đó, vào workspace mà màn hình đó đang hiển thị, và `Super + Shift + Alt + Arrows` di chuyển workspace bạn đang ở sang màn hình theo hướng đó, tại đó nó mang cùng số nếu số đó còn trống. Một màn hình vẫn giữ các workspace của nó khi bạn rút nó ra: chúng nhập vào một màn hình khác, được đánh số sau các workspace mà màn hình đó đã có, và quay lại dưới số cũ khi màn hình trở lại.

Nếu bạn giữ `Super` và dùng chuột để nhấp vào một cửa sổ, bạn sẽ có thể sắp xếp lại vị trí của nó. Nếu bạn giữ `Super` và dùng nút phải của chuột, bạn có thể tự do thay đổi kích thước cửa sổ.

Bạn đóng một cửa sổ bằng `Super + W` hoặc `Super + Q` (và đóng tất cả các cửa sổ bằng `Ctrl + Alt + Delete`).

Bạn cũng có thể chuyển sang toàn màn hình bằng `Super + F` hoặc thậm chí chỉ toàn chiều rộng (vẫn giữ thanh trên cùng) bằng `Super + Alt + F` hoặc toàn màn hình bên trong một cửa sổ bằng `Super + Ctrl + F` (rất hay cho YouTube!).

### Bố cục dwindle so với bố cục cuộn

Bố cục mặc định của Omarchy được gọi là dwindle. Nó giữ tất cả các cửa sổ bạn mở trên một workspace luôn hiển thị mọi lúc, ngay cả khi phải thu nhỏ chúng xuống.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Nhưng bạn cũng có thể chọn biến một workspace thành bố cục cuộn, nơi các cửa sổ được xếp cạnh nhau, vượt ra ngoài rìa hiển thị của màn hình. Hoặc bạn có thể biến nó thành dạng nổi, nơi các cửa sổ tự do chồng lên nhau và bạn tự đặt chúng.

Nhấn `Super + L` biến một workspace duy nhất thành dạng nổi, nhấn lại biến nó thành dạng cuộn, và lần nhấn thứ ba đưa nó trở lại dwindle. `Super + Alt + L` đi qua chúng theo chiều ngược lại. Một cửa sổ vốn đã nổi — một cửa sổ bạn đã tách ra bằng `Super + T`, hoặc một ứng dụng luôn mở ở dạng nổi — vẫn giữ dạng nổi khi workspace quay lại cơ chế xếp cửa sổ. Thanh trên cùng đánh dấu workspace bạn đang ở bằng bố cục của nó: một hình vuông cho dwindle, một hình tam giác cho dạng nổi, và một hình tròn cho dạng cuộn. Nhấp vào dấu đó cũng chuyển vòng qua các bố cục, và phím display trên các laptop có phím đó cũng vậy.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Lựa chọn này áp dụng cho từng workspace, và nó được giữ lại. Vì vậy bạn có thể giữ workspace 1 ở dwindle để duyệt web và workspace 2 ở dạng cuộn để viết code, và chúng sẽ trở lại như vậy sau khi khởi động lại.

Nếu bạn muốn sử dụng bố cục cuộn làm mặc định, bạn có thể đặt điều đó trong `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Các workspace nổi

Một workspace nổi hoạt động như một desktop truyền thống: các cửa sổ chồng lên nhau, và bạn tự di chuyển và định kích thước chúng. Mỗi cửa sổ có một thanh tiêu đề theo màu sắc chủ đề của bạn, với các nút để thu nhỏ, phóng to, xếp cửa sổ và đóng. `Super + M` cũng thu nhỏ cửa sổ đang được tập trung. Một cửa sổ đã thu nhỏ chờ trong dock; nhấp vào ứng dụng của nó để đưa nó trở lại. Nhấp vào một cửa sổ để đưa nó lên trước. Thay đổi kích thước nó từ bất kỳ cạnh hoặc góc nào. Nhấp đúp vào thanh tiêu đề để phóng to cửa sổ trong khi vẫn giữ thanh trên cùng trong tầm nhìn, và nhấp đúp lại để lấy lại kích thước cũ của nó. Chrome và các trình duyệt dựa trên Chromium khác, Disks và Document Viewer bỏ qua thanh tiêu đề và thay vào đó dùng phần đầu trang riêng của chúng; `Super + Alt + F` phóng to chúng, và `Super + M` thu nhỏ chúng.

Mỗi workspace đều có một dock, với các ứng dụng đã ghim của bạn, mọi thứ đang chạy, và một lưới mọi ứng dụng phía sau nút apps, mà `Super + Alt + Space` và _Apps_ trong Omarchy menu cũng mở. Nhấp chuột phải vào một ứng dụng trên lưới, hoặc nhấn `Delete`, để gỡ cài đặt nó. Nhấp vào một ứng dụng để mở nó, hoặc để đưa cửa sổ của nó lên trước; nhấp lại để chuyển vòng qua các cửa sổ của nó. Files chỉ đưa trở lại một cửa sổ từ workspace bạn đang ở và nếu không sẽ mở một cửa sổ mới, và Terminal và Agent luôn khởi động một cái khác, dù cửa sổ đã thu nhỏ sẽ trở lại trước. Nhấp chuột giữa mở một cửa sổ mới. Kéo một biểu tượng dọc theo dock để di chuyển nó; kéo một ứng dụng đang chạy vào giữa các ứng dụng khác sẽ giữ nó ở đó. Nhấp chuột phải để giữ một ứng dụng trong dock, lấy nó ra, hoặc thoát nó. Dock ở ngoài khi một workspace trống, và một khi workspace có một cửa sổ, nó ẩn đi cho đến khi con trỏ chạm tới cạnh của nó. Một cửa sổ toàn màn hình sẽ ẩn nó hoàn toàn. Kéo nút apps về phía một cạnh khác của màn hình để di chuyển dock tới đó. Nhấp chuột phải vào nó để chọn _Position_, để chọn một cạnh, _Layout_, để đặt bố cục mặc định như _Appearance > Workspace Layout_ làm, và _Visibility_, để giữ dock luôn bật, để ứng dụng đầu tiên ẩn nó, hoặc giữ nó luôn ẩn. `omarchy dock visibility always` đặt điều đó từ một terminal. Vị trí cũng nằm dưới _Appearance > Dock > Dock Position_, và `omarchy dock position left` đặt nó từ một terminal. Các ứng dụng bạn giữ trong dock sẽ bị mờ đi khi chúng không chạy. Để tắt dock, dùng _Appearance > Dock > Dock Visibility > Disable Dock_ hoặc `omarchy dock visibility off`.

Các workspace mới, và bất kỳ workspace nào bạn chưa tự cấp một bố cục bằng `Super + L`, sẽ dùng bố cục mặc định. Việc thay đổi mặc định sẽ đặt lại mọi workspace không có cửa sổ về bố cục đó, trong khi một workspace có cửa sổ trên đó vẫn giữ bố cục nó đang có. Một cửa sổ đã thu nhỏ vào dock vẫn được tính là một cửa sổ trên workspace mà nó đã rời đi. Chọn nó tại _Appearance > Workspace Layout_: Tiling, Floating, hoặc Scrolling. `omarchy hyprland workspace layout default scrolling` đặt nó từ một terminal.

### Nhóm các cửa sổ

Các cửa sổ có thể được nhóm bằng `Super + G`. Một khi bạn ở trong một nhóm, mọi cửa sổ bạn khởi động trong khi nhóm đó đang hoạt động sẽ thuộc về nhóm. Bạn có thể di chuyển giữa các cửa sổ đã nhóm này bằng `Super + Ctrl + Arrow Left/Right` hoặc `Super + Alt + 1/2/3/4` để đi thẳng đến các cửa sổ đã nhóm theo thứ tự.

Bạn có thể di chuyển một cửa sổ ra khỏi nhóm bằng `Super + Alt + G` hoặc tháo rời toàn bộ nhóm bằng cách nhấn `Super + G` lại. Cuối cùng, bạn có thể di chuyển các cửa sổ ở ngoài nhóm vào trong nó bằng `Super + Alt + Arrows`.

### Tách cửa sổ ra

Bạn có thể tách một cửa sổ khỏi việc phân bổ workspace của nó bằng `Super + O`. Thao tác đó sẽ ghim nó thành một cửa sổ nổi đi theo bạn đến bất kỳ workspace nào bạn đến. Rất tuyệt cho các trình phát video và những thứ tương tự.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Workspace scratchpad

Có một workspace scratchpad đặc biệt có kích thước đầy đủ, chồng lên bất kỳ workspace nào bạn đang ở hiện tại. Bạn truy cập những gì trên nó bằng `Super + S`, và bạn đặt các cửa sổ ở đó bằng `Super + Alt + S`.

Nó hoạt động tốt cho các điều khiển hoặc một terminal bạn muốn tương tác nhanh chóng mà không rời khỏi workspace hiện tại.

### Quake console

Cuối cùng, có một Quake console cao bằng nửa màn hình thả xuống trên bất kỳ workspace nào bạn đang ở hiện tại. Bật/tắt nó bằng `Super + the key above Tab` (phím grave trên các bố cục US), và đặt một cửa sổ ở đó bằng `Super + Shift + the key above Tab`.

Lần đầu tiên nó mở, nó khởi động agent mặc định của bạn, hoặc yêu cầu bạn chọn một agent nếu bạn chưa chọn. Trong khi console chỉ chứa một cửa sổ duy nhất, nó thả xuống dưới dạng một bảng ở giữa thay vì trải rộng khắp màn hình. Đặt một ứng dụng thứ hai lên nó và nó trở lại chiều rộng đầy đủ, để hai cửa sổ có chỗ ngồi cạnh nhau.

Để di chuyển một cửa sổ khỏi scratchpad hoặc console, hãy gửi thẳng nó đến một workspace khác bằng thứ gì đó như `Super + Shift + 1`.

### Cần một chút thời gian để làm quen!

Cần một chút thời gian để làm quen với việc điều hướng desktop của bạn như thế này, nhưng một khi bạn đã quen, sẽ khó để quay lại trải nghiệm desktop truyền thống dùng chuột!
