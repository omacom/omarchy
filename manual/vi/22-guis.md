# GUIs

## Files

Files (Folio) là trình quản lý tệp đồ họa. `Super + Shift + F` mở nó, và `Super + Shift + Alt + F` mở nó trong thư mục mà terminal của bạn đang ở, giúp tiết kiệm rất nhiều lần nhấp chuột. `Ctrl + L` cho phép bạn nhập một đường dẫn, và nhấn `Space` trên bất kỳ tệp nào sẽ xem trước nó ở kích thước đầy đủ mà không cần mở nó.

Cắm một USB hoặc một thẻ SD vào và nó được gắn tự động, vì vậy nó chỉ xuất hiện trong thanh bên. Đối với bất cứ việc gì phức tạp hơn — định dạng một ổ đĩa, kiểm tra sức khỏe SMART, tạo phân vùng — hãy khởi chạy _Disks_ từ trình khởi chạy ứng dụng (`Super + Space`).

Một ổ đĩa đã mã hóa sẽ yêu cầu mật khẩu của nó khi được cắm vào. Để một ổ đĩa tự mở khóa, hãy thêm một keyfile vào nó bằng `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` và đặt keyfile đó tại `~/.config/omarchy/drive-keys/<UUID>`, được đặt tên theo UUID mà `lsblk -dno UUID /dev/sdX1` in ra cho phân vùng đã mã hóa, và chỉ bạn mới có thể đọc được (`chmod 600`). Nếu keyfile đó bị thiếu hoặc bị từ chối, bạn sẽ được hỏi mật khẩu như thường lệ.

Việc nhấp đúp tuân theo các mặc định hợp lý: hình ảnh, video và nhạc mở trong Omaview, PDF trong Document Viewer, Markdown trong Omawrite, và văn bản thuần trong trình soạn thảo của bạn, Plain trừ khi bạn chọn một trình soạn thảo khác trong _Setup > Defaults > Editor_.

## Disktree

Khi ổ đĩa đầy và bạn không biết thứ gì đang ăn hết dung lượng, hãy khởi chạy [Disktree](https://github.com/tobi/disktree) từ trình khởi chạy ứng dụng (`Super + Space`). Nó hiển thị một treemap đồ họa của thư mục nhà của bạn. Các khối lớn hơn chiếm nhiều dung lượng hơn; đi vào các thư mục bằng bàn phím hoặc chuột, đánh dấu những thứ cần loại bỏ, và xem lại các lựa chọn của bạn trước khi xóa bất cứ thứ gì. Chạy `disktree --disk` để quét toàn bộ đĩa.

## Obsidian

[Obsidian](https://obsidian.md/) là một ứng dụng ghi chú miễn phí và có khả năng mở rộng cao, sử dụng các tệp Markdown đơn giản để lưu trữ.

Obsidian miễn phí cho mọi mục đích, bao gồm sử dụng cá nhân, thương mại và phi lợi nhuận.

Obsidian cũng cung cấp một [tiện ích bổ sung thương mại để đồng bộ hóa](https://obsidian.md/sync) với các ứng dụng di động trên iOS và Android. (https://obsidian.md/pricing).

Bạn khởi chạy Obsidian bằng `Super + Shift + O`. Để sử dụng đồng bộ hóa theme, bạn phải chọn theme `Omarchy` trong phần cài đặt.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) là ứng dụng viết Markdown cực kỳ đơn giản của chính Omarchy. Không vault, không plugin, chỉ có bạn và những con chữ.

Bạn khởi chạy Omawrite bằng `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) là trình soạn thảo văn bản cực kỳ đơn giản của chính Omarchy dành cho các tệp cấu hình, với các phím thông thường như `Ctrl + S`, `Ctrl + Z`, và `Ctrl + F`. Nó là trình soạn thảo mặc định trên các bản cài đặt mới, vì vậy nó là thứ mở các tệp cấu hình và văn bản trừ khi bạn chọn một trình soạn thảo khác trong _Setup > Defaults > Editor_.

Bạn khởi chạy Plain bằng `Super + Shift + N`, hoặc dưới tên _Text Editor_ qua trình khởi chạy ứng dụng (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) tạo hình ảnh, video clip và bài hát ngay trên máy của bạn bằng [các mô hình cục bộ](17-ai.md#local-models) của Omarchy. Mô tả một bức tranh và xem nó xuất hiện, sau đó thay đổi nó bằng cách nói điều cần thay đổi.

Bạn khởi chạy Fantasi qua trình khởi chạy ứng dụng (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) phát nhạc bất tận theo thể loại bạn chọn, được tạo ngay trên máy của bạn bởi mô hình âm nhạc cục bộ.

Bạn khởi chạy Flowtunes qua trình khởi chạy ứng dụng (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) là một công cụ chỉnh sửa hình ảnh cơ bản, rất tuyệt để cắt, thay đổi kích thước và các thao tác cơ bản khác. Chỉ đừng mong đợi một sự thay thế cho Photoshop. Nhưng nó vẫn có Magic Wand và các lớp!

Bạn khởi chạy Pinta qua trình khởi chạy ứng dụng (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) là một ứng dụng tạo theme có thể trích xuất màu sắc từ một hình nền và biến chúng thành một theme hoàn chỉnh, đồng bộ. Đây là cách dễ nhất để [tạo theme của riêng bạn](43-making-your-own-theme.md).

Bạn khởi chạy Aether qua trình khởi chạy ứng dụng (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) cho phép bạn gửi tệp tới các thiết bị khác trên cùng mạng đang chạy ứng dụng, giống như AirDrop của Apple. Tuy nhiên, nó đa nền tảng, vì vậy bạn có thể gửi tệp đến và đi từ Windows, macOS, Android, iOS, và tất nhiên là Linux.

Bạn có thể mở menu Share trên `Super + Ctrl + S` hoặc trong _Trigger > Share_ trong menu Omarchy. Nó cung cấp cho bạn bốn tùy chọn:

- **Clipboard** gửi bất cứ thứ gì bạn đã sao chép dưới dạng một tệp văn bản. Rất tuyệt để đưa một liên kết hoặc một đoạn mã lên điện thoại của bạn mà không cần tự gửi email cho mình.
- **File** mở một trình chọn tệp, nơi bạn có thể chọn nhiều tệp cùng một lúc.
- **Folder** gửi toàn bộ một thư mục.
- **Receive** mở LocalSend đúng nghĩa để một thiết bị khác có thể gửi thứ gì đó cho bạn.

Điều tương tự cũng hoạt động từ terminal với `omarchy share clipboard`, `omarchy share file [path]`, và `omarchy share folder [path]`. Bỏ đường dẫn đi và bạn sẽ nhận được trình chọn tệp.

Bạn cũng có thể gửi thẳng từ trình quản lý tệp: nhấp chuột phải vào bất kỳ lựa chọn nào trong Files và chia sẻ nó bằng LocalSend.

Tường lửa của Omarchy đóng theo mặc định ngoại trừ cổng của LocalSend, vì vậy tính năng này hoạt động ngay lập tức trên một bản cài đặt mới. Xem [bảo mật](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) là một bộ ứng dụng văn phòng hoàn chỉnh với trình xử lý văn bản, bảng tính, trình chiếu, ứng dụng vẽ, và hơn thế nữa. Nó tương thích với các tệp từ Microsoft Office, vì vậy đây là một cách tuyệt vời để có thể mở những tài liệu Word đó.

Bạn khởi chạy LibreOffice qua trình khởi chạy ứng dụng (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) là ứng dụng thuyết trình cực kỳ đơn giản của chính Omarchy. Bộ slide của bạn là một tệp Markdown duy nhất với hình ảnh và video của nó bên cạnh: viết mỗi slide bên dưới một phần xem trước trực tiếp, kéo các slide theo thứ tự, sau đó thuyết trình toàn màn hình hoặc xuất sang PDF và PowerPoint. Nó thậm chí còn tiếp nhận theme Omarchy của bạn.

Bạn khởi chạy Hype qua trình khởi chạy ứng dụng (`Super + Space`). Nhấn `?` bên trong nó để xem mọi phím tắt.

## Signed

[Signed](https://github.com/omacom/signed) là cách cực kỳ đơn giản của chính Omarchy để ký PDF và điền vào chúng. Đặt chữ ký đã lưu, văn bản và ngày hôm nay của bạn ở bất cứ đâu trên một trang, sau đó lưu một bản sao đã ký bên cạnh bản gốc. Xem [Điền vào PDF](27-filling-out-pdfs.md) để biết cách làm.

Bạn khởi chạy Signed qua trình khởi chạy ứng dụng (`Super + Space`), hoặc mở một PDF bằng nó từ trình quản lý tệp.

## Game Vibes

Game Vibes, trong trình khởi chạy ứng dụng (`Super + Space`), là nơi các trò chơi nhỏ của Omarchy sống: Checkmate, một trò cờ vua 3D đấu với một người bạn hoặc đối thủ tích hợp sẵn; Cards, trò solitaire Klondike; Death Wish, một trò platformer chính xác đến từng pixel gồm mười phòng đầy gai và cưa; và Neon Swarm, một trò bắn súng arcade. Mỗi trò là một trang web duy nhất theo theme của bạn. Chọn một trò bằng các phím mũi tên và `Enter`, và quay lại danh sách bằng `Esc` từ màn hình tiêu đề của một trò chơi hoặc `Q` khi nó đang tạm dừng. Nó mở toàn màn hình: `Super + F` biến nó thành một cửa sổ, và `Super + W` đóng nó. Nhấn `N` trong danh sách để bắt đầu một trò chơi mới với agent của bạn, hoặc `V` trên một trò chơi để mở nó với phần trò chuyện với agent bên cạnh và tiếp tục làm việc trên nó trực tiếp.

Các trò chơi bạn tạo với một agent cũng xuất hiện ở đây: chọn _Make something cool → Game_ trong bảng agents và mô tả một trò, hoặc nêu tên một trò chơi đã có trong Game Vibes để tiếp tục làm việc trên nó. Agent sao chép nó vào `~/Games/vibes`, nơi nó thuộc về bạn để thay đổi, và mở nó khi hoàn thành. Bạn có thể tự tạo bản sao đó bằng `omarchy games vibes copy <game>`. Một trò chơi mà người khác chia sẻ sẽ cài đặt giống như một theme: chọn _Install > Gaming > Game Vibes_ và dán địa chỉ git của nó, hoặc chạy `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ sẽ loại bỏ một trò lần nữa, và _Update > Game Vibes Games_ sẽ lấy các phiên bản mới. Các trò chơi sử dụng bản sao của three.js đi kèm với Omarchy, vì vậy chúng chơi được mà không cần kết nối.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) là máy tính cực kỳ đơn giản của chính Omarchy, mở trong một cửa sổ nổi.

Bạn khởi chạy Omacalc bằng `Super + Shift + Q` (hoặc phím máy tính, nếu bàn phím của bạn có một phím như vậy).

## Signal

[Signal](https://signal.org/) là kẻ tiên phong của nhắn tin được mã hóa E2E, và một lựa chọn giao tiếp tuyệt vời cho bất kỳ ai muốn không đi qua một trong những tập đoàn công nghệ lớn.

Bạn khởi chạy Signal bằng `Super + Shift + G`. Nó không phải là một phần của bản cài đặt cơ sở, vì vậy lần đầu tiên bạn nhấn phím đó, Omarchy sẽ đề nghị cài đặt nó cho bạn (nó cũng nằm trong _Install > Service_ trong menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) là trình xem hình ảnh và trình phát đa phương tiện cực kỳ đơn giản của chính Omarchy: một cửa sổ cho ảnh, video và nhạc của bạn. Mở một bức ảnh và các phím mũi tên sẽ bước qua phần còn lại của thư mục của nó, `N` và `P` làm vậy với bất cứ thứ gì, và `Ctrl + M` hiển thị toàn bộ thư mục dưới dạng một lưới. Nó cũng hiển thị ảnh HEIC, AVIF và JPEG XL, và tiếp tục từ chỗ bạn đã dừng lại trong bất cứ thứ gì dài.

Nhấn `F` để toàn màn hình, `E` để chỉnh sửa một bức ảnh trong Omasnap hoặc cắt một video trong Omacut, `Ctrl + P` để in một bức ảnh, và `Delete` để di chuyển một tệp vào Trash (`Ctrl + Z` mang nó trở lại). Nhấn `?` bên trong nó để xem mọi phím tắt.

Bạn khởi chạy Omaview dưới tên _Media Viewer_ qua trình khởi chạy ứng dụng (`Super + Space`), hoặc chỉ cần nhấp đúp vào một bức ảnh, video hoặc bài hát trong trình quản lý tệp.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) là công cụ cắt video cực kỳ đơn giản của chính Omarchy. Khi tất cả những gì bạn cần là cắt bỏ phần đầu và phần cuối của một clip, nó thắng việc khởi động một trình chỉnh sửa video đầy đủ.

Bạn khởi chạy Omacut qua trình khởi chạy ứng dụng (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) là trình ghi webcam cực kỳ đơn giản của chính Omarchy. Chọn camera và microphone của bạn một lần, sau đó nhấn `Space` để ghi, và nhấn lần nữa để tạm dừng và tiếp tục cùng một lần ghi. Nó luôn ghi ở độ phân giải cao nhất của camera của bạn, với một đồng hồ đo microphone trực tiếp để bạn có thể kiểm tra các mức của mình trước khi bắt đầu.

Dừng lần ghi và nó mở ngay trong một trình chỉnh sửa tích hợp sẵn. Nhấp đúp vào một clip để chia nó, kéo các tay cầm để cắt mỗi phần, và loại bỏ các phần bạn không muốn. Sau đó lưu nó dưới dạng MP4. Bản ghi gốc của bạn được giữ cho đến khi bạn loại bỏ nó, vì vậy bạn luôn có thể quay lại và cắt nó theo cách khác.

Bạn khởi chạy Monologue qua trình khởi chạy ứng dụng (`Super + Space`).
