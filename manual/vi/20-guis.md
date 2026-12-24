# Ứng dụng desktop

Đây là các ứng dụng đồ họa đi kèm với Omarchy, dành cho những việc bạn không muốn làm trong terminal. Hầu hết đều khởi động từ menu Omarchy (`Super + Space`, rồi gõ tên), và những ứng dụng bạn dùng hằng ngày đều có phím tắt riêng. Trình duyệt có [chương riêng](18-browsers.md), cũng như [ứng dụng web](19-web-apps.md) và [ứng dụng terminal](29-tuis.md).

## Tệp và đĩa

### Files

Files (Folio) là trình quản lý tệp đồ họa. `Super + Shift + F` mở nó, và `Super + Shift + Alt + F` mở nó tại thư mục mà terminal của bạn đang ở, giúp bạn đỡ phải nhấp chuột rất nhiều. `Ctrl + L` cho phép bạn gõ một đường dẫn, và nhấn `Space` trên bất kỳ tệp nào sẽ xem trước tệp đó ở kích thước đầy đủ mà không cần mở nó.

![Files hiển thị thư mục Pictures theo dạng cột với bản xem trước và chi tiết của hình ảnh đã chọn](images/guis-folio.webp)

Cắm thẻ USB hoặc thẻ SD vào và nó sẽ được gắn tự động, vì vậy nó sẽ xuất hiện ngay trong thanh bên. Đối với bất cứ việc gì phức tạp hơn — định dạng ổ đĩa, kiểm tra tình trạng SMART, tạo phân vùng — hãy khởi chạy _Disks_ từ menu Omarchy (`Super + Space`). SMART là báo cáo tình trạng do chính ổ đĩa cung cấp.

Một ổ đĩa đã mã hóa sẽ yêu cầu mật khẩu của nó khi được cắm vào. Để một ổ đĩa tự mở khóa:

1. Thêm một keyfile vào nó bằng `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Tìm UUID của phân vùng đã mã hóa bằng `lsblk -dno UUID /dev/sdX1`.
3. Đặt keyfile tại `~/.config/omarchy/drive-keys/<UUID>`, chỉ bạn mới đọc được (`chmod 600`).

Nếu keyfile đó bị thiếu hoặc bị từ chối, bạn sẽ được yêu cầu nhập mật khẩu như thường lệ.

Nhấp đúp chuột tuân theo các mặc định hợp lý: hình ảnh, video và nhạc mở trong Omaview, PDF mở trong Document Viewer, Markdown mở trong Omawrite, và văn bản thuần mở trong trình soạn thảo của bạn, Plain trừ khi bạn chọn một trình soạn thảo khác trong _Setup > Defaults > Editor_.

#### Máy tính khác, thư mục chia sẻ qua mạng và điện thoại

Các máy trong mạng [Tailscale](36-networking.md#tailscale) của bạn tự xuất hiện trong thanh bên của Files, và mở qua SFTP. Đó là cách dễ nhất để truy cập các máy tính của chính bạn.

Một thư mục chia sẻ Windows hoặc một NAS cần một lệnh trong terminal trước. Omarchy đi kèm với những gì cần thiết để gắn chúng, nhưng Files không có nút cho việc đó:

```
gio mount smb://nas.local/photos
```

Nó sẽ yêu cầu tên người dùng và mật khẩu nếu thư mục chia sẻ cần chúng. Thư mục chia sẻ sau đó xuất hiện dưới dạng một thư mục trong `/run/user/$UID/gvfs/`, bạn có thể mở thư mục này trong Files bằng cách nhấn `Ctrl + L` và gõ đường dẫn đó, và ghim bằng `Ctrl + P` để lần sau chỉ cần một lần nhấp. NFS hoạt động tương tự với `nfs://server/path`. `gio mount -u smb://nas.local/photos` ngắt kết nối nó.

Một điện thoại Android hoạt động tương tự qua cáp USB. Đặt điện thoại sang _File transfer_ khi nó hỏi cáp dùng để làm gì, sau đó chạy `gio mount -li` để xem địa chỉ của nó (địa chỉ bắt đầu bằng `mtp://`), gắn địa chỉ đó bằng `gio mount`, và bộ nhớ của nó sẽ xuất hiện trong cùng thư mục đó.

iPhone không được hỗ trợ qua cáp. Thay vào đó hãy dùng [LocalSend](#localsend), ứng dụng này hoạt động với bất kỳ điện thoại nào trên cùng mạng Wi-Fi và không cần cáp gì cả.

#### Mở một tệp bằng ứng dụng khác

Để mở một tệp bằng thứ gì đó khác với mặc định, nhấp chuột phải vào tệp đó trong Files (hoặc nhấn `Alt + Enter`) và chọn mở nó bằng một ứng dụng khác.

Trình duyệt, terminal và trình soạn thảo của bạn được chọn trong _Setup > Defaults_ trong menu Omarchy, và mọi ứng dụng đều tuân theo lựa chọn đó.

Đối với bất kỳ loại tệp nào khác, bạn thay đổi mặc định từ terminal. Giả sử bạn muốn PDF mở trong Chrome thay vì Document Viewer:

1. Hỏi đó là loại tệp gì: `xdg-mime query filetype ~/Documents/report.pdf` trả lời `application/pdf`.
2. Tìm tên của ứng dụng: `ls /usr/share/applications ~/.local/share/applications` liệt kê mọi ứng dụng dưới dạng tệp `.desktop`, và tệp của Chrome là `google-chrome.desktop`.
3. Kết hợp cả hai lại: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` cho biết những gì đang được đặt ngay bây giờ.

### Disktree

Khi ổ đĩa đầy và bạn không biết thứ gì đang ăn hết dung lượng, hãy khởi chạy [Disktree](https://github.com/tobi/disktree) từ menu Omarchy (`Super + Space`). Nó hiển thị một treemap đồ họa của thư mục home của bạn. Các khối lớn hơn chiếm nhiều không gian hơn; đi vào các thư mục bằng bàn phím hoặc chuột, đánh dấu những gì cần xóa, và xem lại các lựa chọn của bạn trước khi xóa bất cứ thứ gì. Chạy `disktree --disk` để quét toàn bộ đĩa.

## Viết lách và văn phòng

### Plain

[Plain](https://github.com/omacom/plain) là trình soạn thảo văn bản đơn giản đến chết người của riêng Omarchy dành cho các tệp cấu hình, với các phím thông thường như `Ctrl + S`, `Ctrl + Z`, và `Ctrl + F`. Nó là trình soạn thảo mặc định trên các bản cài đặt mới, vì vậy nó là thứ mở các tệp cấu hình và văn bản trừ khi bạn chọn một trình soạn thảo khác trong _Setup > Defaults > Editor_.

![Plain đang chỉnh sửa một tệp cấu hình Lua với danh sách tệp trong thanh bên](images/guis-plain.webp)

Bạn khởi động Plain bằng `Super + Shift + N`, hoặc dưới tên _Text Editor_ qua menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) là ứng dụng viết Markdown đơn giản đến chết người của riêng Omarchy. Không vault, không plugin, chỉ có bạn và những con chữ.

Bạn khởi động Omawrite bằng `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) là một ứng dụng ghi chú miễn phí và có khả năng mở rộng cao, sử dụng các tệp Markdown đơn giản để lưu trữ.

Obsidian miễn phí cho mọi mục đích, bao gồm sử dụng cá nhân, thương mại và phi lợi nhuận. Nó cũng cung cấp một [tiện ích bổ sung thương mại để đồng bộ hóa](https://obsidian.md/sync) với các ứng dụng di động trên iOS và Android (xem [giá cả](https://obsidian.md/pricing)).

Bạn khởi động Obsidian bằng `Super + Shift + O`. Để nó tuân theo theme Omarchy của bạn, hãy chọn theme Omarchy qua _Appearance > Themes_ bên trong ứng dụng.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) là một bộ ứng dụng văn phòng hoàn chỉnh với trình xử lý văn bản, bảng tính, trình chiếu, ứng dụng vẽ, và nhiều hơn nữa. Nó tương thích với các tệp từ Microsoft Office, vì vậy đây là một cách tuyệt vời để có thể mở những tài liệu Word đó.

Bạn khởi động LibreOffice qua menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) là ứng dụng trình chiếu của riêng Omarchy. Bộ slide của bạn là một tệp Markdown duy nhất với các hình ảnh và video của nó ở bên cạnh: viết mỗi slide bên dưới một bản xem trước trực tiếp, kéo các slide vào đúng thứ tự, sau đó trình chiếu toàn màn hình hoặc xuất ra PDF và PowerPoint. Nó thậm chí còn theo theme Omarchy của bạn.

![Hype đang chỉnh sửa một slide, với các hình thu nhỏ của slide ở bên trái và Markdown của slide bên dưới bản xem trước](images/guis-hype.webp)

Bạn khởi động Hype qua menu Omarchy (`Super + Space`). Nhấn `?` bên trong nó để xem mọi phím tắt.

### Signed

[Signed](https://github.com/omacom/signed) là cách của riêng Omarchy để ký PDF và điền vào chúng. Đặt chữ ký đã lưu, văn bản và ngày hôm nay của bạn ở bất cứ đâu trên một trang, sau đó lưu một bản sao đã ký bên cạnh bản gốc. Xem [Điền vào tệp PDF](21-filling-out-pdfs.md) để biết cách làm.

![Signed với một hợp đồng thuê nhà đã được điền ngày tháng và chữ ký](images/guis-signed.webp)

Bạn khởi động Signed qua menu Omarchy (`Super + Space`), hoặc mở một tệp PDF bằng nó từ trình quản lý tệp.

## Hình ảnh, video và nhạc

### Omaview

[Omaview](https://github.com/omacom/omaview) là trình xem hình ảnh và trình phát đa phương tiện của riêng Omarchy: một cửa sổ cho ảnh, video và nhạc của bạn. Mở một ảnh và các phím mũi tên sẽ bước qua phần còn lại của thư mục chứa nó, `N` và `P` làm điều đó cho bất cứ thứ gì, và `Ctrl + M` hiển thị toàn bộ thư mục dưới dạng lưới. Nó cũng hiển thị ảnh HEIC, AVIF và JPEG XL, và tiếp tục từ chỗ bạn đã dừng lại trong bất cứ thứ gì dài.

![Omaview hiển thị một thư mục hình ảnh dưới dạng lưới các hình thu nhỏ](images/guis-omaview.webp)

Nhấn `F` để toàn màn hình, `E` để chỉnh sửa một hình ảnh trong Omasnap hoặc cắt một video trong Omacut, `Ctrl + P` để in một hình ảnh, và `Delete` để di chuyển một tệp vào Trash (`Ctrl + Z` đưa nó trở lại). Nhấn `?` bên trong nó để xem mọi phím tắt.

Bạn khởi động Omaview dưới tên _Media Viewer_ qua menu Omarchy (`Super + Space`), hoặc chỉ cần nhấp đúp vào một hình ảnh, video hoặc bài hát trong trình quản lý tệp.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) là trình cắt video của riêng Omarchy. Khi tất cả những gì bạn cần là cắt bỏ phần đầu và phần cuối của một clip, nó ăn đứt việc phải khởi động một trình chỉnh sửa video đầy đủ.

Bạn khởi động Omacut qua menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) là trình ghi webcam của riêng Omarchy. Chọn camera và microphone của bạn một lần, sau đó nhấn `Space` để ghi, và nhấn lại để tạm dừng và tiếp tục cùng một bản ghi. Nó luôn ghi ở độ phân giải cao nhất của camera của bạn, với một đồng hồ đo microphone trực tiếp để bạn có thể kiểm tra mức âm lượng của mình trước khi bắt đầu.

Dừng bản ghi và nó mở ngay trong một trình chỉnh sửa tích hợp. Nhấp đúp vào một clip để chia nó, kéo các tay cầm để cắt từng đoạn, và loại bỏ những phần bạn không muốn. Sau đó lưu nó dưới dạng MP4. Bản ghi gốc của bạn được giữ lại cho đến khi bạn loại bỏ nó, vì vậy bạn luôn có thể quay lại và cắt nó theo cách khác.

Bạn khởi động Monologue qua menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tạo hình ảnh, clip video và bài hát ngay trên máy của bạn bằng [mô hình cục bộ](32-ai.md#local-models) của Omarchy. Mô tả một bức tranh và xem nó xuất hiện, sau đó thay đổi nó bằng cách nói những gì cần thay đổi.

![Fantasi hiển thị một hình ảnh đã tạo với các kết quả trước đó ở bên cạnh](images/guis-fantasi.webp)

Bạn khởi động Fantasi qua menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) phát nhạc vô tận theo thể loại bạn chọn, được tạo ngay trên máy của bạn bởi mô hình nhạc cục bộ.

![Flowtunes đang phát một giai điệu lo-fi với dạng sóng và các nút điều khiển phát lại](images/guis-flowtunes.webp)

Bạn khởi động Flowtunes qua menu Omarchy (`Super + Space`).

## Chia sẻ và nhắn tin

### LocalSend

[LocalSend](https://localsend.org/) cho phép bạn gửi tệp tới các thiết bị khác trên cùng mạng đang chạy ứng dụng này, giống như AirDrop của Apple. Tuy nhiên, nó đa nền tảng, vì vậy bạn có thể gửi tệp đến và đi từ Windows, macOS, Android, iOS, và tất nhiên là Linux.

Bạn có thể mở menu Share bằng `Super + Ctrl + S` hoặc trong _Trigger > Share_ trong menu Omarchy. Nó cho bạn bốn tùy chọn:

- **Clipboard** gửi bất cứ thứ gì bạn đã sao chép dưới dạng một tệp văn bản. Tuyệt vời để đưa một liên kết hoặc một đoạn mã lên điện thoại của bạn mà không cần tự gửi email cho mình.
- **File** mở một trình chọn tệp nơi bạn có thể chọn nhiều tệp cùng lúc.
- **Folder** gửi toàn bộ một thư mục.
- **Receive** mở LocalSend đúng nghĩa để một thiết bị khác có thể gửi thứ gì đó cho bạn.

Điều tương tự cũng hoạt động từ terminal với `omarchy share clipboard`, `omarchy share file [path]`, và `omarchy share folder [path]`. Bỏ đường dẫn đi và bạn sẽ nhận được trình chọn tệp.

Bạn cũng có thể gửi thẳng từ trình quản lý tệp: nhấp chuột phải vào bất kỳ lựa chọn nào trong Files và chia sẻ nó bằng LocalSend.

Tường lửa của Omarchy đóng theo mặc định ngoại trừ cổng của LocalSend, vì vậy việc này hoạt động ngay lập tức trên một bản cài đặt mới. Xem [bảo mật](49-security.md).

### Signal

[Signal](https://signal.org/) là ứng dụng tiên phong trong nhắn tin mã hóa đầu cuối, và là một lựa chọn giao tiếp tuyệt vời cho bất kỳ ai không muốn đi qua một trong các tập đoàn công nghệ lớn.

Bạn khởi động Signal bằng `Super + Shift + G`. Nó không phải là một phần của bản cài đặt cơ bản, vì vậy lần đầu tiên bạn nhấn phím đó, Omarchy sẽ đề nghị cài đặt nó cho bạn (nó cũng nằm trong _Install > Service_ trong menu Omarchy).

## Tiện ích và trò chơi

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) là máy tính của riêng Omarchy, mở trong một cửa sổ nổi.

Bạn khởi động Omacalc bằng `Super + Shift + Q` (hoặc phím máy tính, nếu bàn phím của bạn có phím đó).

### Aether

[Aether](https://github.com/bjarneo/aether) là một ứng dụng tạo theme có thể trích xuất màu sắc từ một hình nền và biến chúng thành một theme hoàn chỉnh, gắn kết. Đây là cách dễ nhất để [tự tạo theme của riêng bạn](43-making-your-own-theme.md).

Bạn khởi động Aether qua menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, trong menu Omarchy (`Super + Space`), là nơi các trò chơi nhỏ của Omarchy sinh sống. Mỗi trò chơi là một trang web duy nhất tuân theo theme của bạn:

![Trình khởi chạy Game Vibes với Cards đã được chọn và nhiều trò chơi hơn ở bên phải](images/guis-game-vibes.webp)

- **Checkmate** là một trò chơi cờ vua 3D đấu với bạn bè hoặc đối thủ tích hợp sẵn.
- **Cards** là trò chơi xếp bài Klondike solitaire.
- **Death Wish** là một trò chơi platformer chính xác đến từng pixel gồm mười phòng đầy gai và cưa.
- **Neon Swarm** là một trò chơi bắn súng arcade.

Game Vibes mở toàn màn hình: `Super + F` biến nó thành một cửa sổ, và `Super + W` đóng nó.

| Phím | Chức năng |
| --- | --- |
| Các phím mũi tên và `Return` | Chọn một trò chơi |
| `Esc` từ màn hình tiêu đề của một trò chơi, hoặc `Q` khi nó đang tạm dừng | Quay lại danh sách |
| `N` trong danh sách | Bắt đầu một trò chơi mới với [agent](32-ai.md) của bạn |
| `T` trong danh sách | Chuyển theme của trình khởi chạy: Cracktro, Synthwave, Arcade, hoặc Terminal |
| `V` trên một trò chơi | Mở nó với cuộc trò chuyện với agent ở bên cạnh và tiếp tục làm việc trực tiếp trên nó |

Các trò chơi bạn tạo với một agent cũng xuất hiện ở đây: chọn _Make something cool > Game_ trong bảng agents và mô tả một trò chơi, hoặc nêu tên một trò chơi đã có trong Game Vibes để tiếp tục làm việc trên nó. Agent sao chép nó vào `~/Games/vibes`, nơi nó là của bạn để thay đổi, và mở nó khi hoàn thành. Bạn có thể tự tạo bản sao đó bằng `omarchy games vibes copy <game>`.

Một trò chơi mà người khác chia sẻ cài đặt giống như một theme: chọn _Install > Gaming > Game Vibes_ và dán địa chỉ git của nó, hoặc chạy `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ gỡ một trò chơi ra lại, và _Update > Game Vibes Games_ lấy các phiên bản mới. Các trò chơi sử dụng bản sao của three.js đi kèm với Omarchy, vì vậy chúng chơi được mà không cần kết nối.
