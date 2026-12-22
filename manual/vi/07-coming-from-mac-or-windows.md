# Chuyển từ Mac hoặc Windows

Nếu bạn đã dành nhiều năm trên macOS hoặc Windows, ngón tay bạn biết cả trăm thứ mà não bạn đã quên là mình từng học. Chương này là lớp chuyển đổi: những bản năng đó đi về đâu trong Omarchy. Bản thân các tính năng được trình bày kỹ ở nơi khác. Đây chỉ là bản đồ.

### Super là trung tâm của mọi thứ

Mọi trí nhớ cơ bắp bạn đã xây quanh Cmd hoặc phím Windows đều chuyển sang một phím duy nhất: Super. Đó là phím Windows trên bàn phím PC, và nó là điểm neo cho gần như mọi phím tắt trong Omarchy.

Phản xạ Spotlight hoặc Raycast hoặc menu Start của bạn trở thành `Super + Space`. Thao tác đó mở menu Omarchy, nơi khởi chạy ứng dụng, thay đổi cài đặt, cài đặt phần mềm, chụp màn hình và gần như mọi thứ khác. Bắt đầu gõ để lọc. `Super + Alt + Space` hiển thị mọi ứng dụng trên một lưới duy nhất, giống như cách Launchpad làm. Xem [cửa sổ & các không gian làm việc](08-navigation.md).

### Không có biểu tượng trên desktop, và dock luôn tránh đường

Không có biểu tượng nào để sắp xếp trên desktop. Có một dock, nhưng nó ẩn đi khi một không gian làm việc đã có cửa sổ, cho đến khi bạn đẩy con trỏ tới cạnh màn hình của nó (cạnh dưới, trừ khi bạn di chuyển nó). Xem [dock](08-navigation.md#the-dock).

Ứng dụng khởi chạy từ một phím tắt hoặc từ menu: `Super + Return` cho terminal, `Super + Shift + Return` cho trình duyệt, và `Super + K` cho danh sách mọi thứ đã được gán phím.

Mảnh giao diện duy nhất luôn hiện diện là [thanh trên cùng](09-the-top-bar.md), đảm nhiệm những gì thanh menu, khay hệ thống và Notification Center từng làm cho bạn trước đây. Gần như mọi widget trên đó đều làm gì đó khi nhấp chuột trái, phải và giữa.

### Cửa sổ tự sắp xếp vị trí

Thay đổi tư duy lớn nhất: bạn không kéo cửa sổ đi khắp nơi hay gắn chúng vào nửa màn hình. Mở một cửa sổ và nó chiếm toàn bộ màn hình. Mở cửa sổ thứ hai và chúng chia đôi màn hình. Bạn không bao giờ phải mò một cửa sổ ra khỏi bên dưới một cửa sổ khác, vì các cửa sổ không chồng lên nhau.

Khi bạn thực sự cần một cửa sổ nổi, `Super + T` sẽ chuyển cửa sổ đang hoạt động ra khỏi chế độ xếp ô (và quay lại). Nhưng trước hết hãy cho chế độ xếp ô một cơ hội thực sự. Nó là trái tim của toàn bộ hệ thống. [Cửa sổ & các không gian làm việc](08-navigation.md) sẽ hướng dẫn bạn.

Các không gian làm việc sẽ thấy quen thuộc: chúng là Spaces của macOS hoặc desktop ảo của Windows, ngoại trừ việc bạn sẽ thực sự dùng chúng, vì `Super + 1/2/3/4` nhảy thẳng tới một không gian và `Super + Shift + 1/2/3/4` gửi cửa sổ đang hoạt động tới đó. Không có độ trễ hoạt ảnh, chỉ có những cú nhảy tức thì. Điều này có nghĩa là bạn thậm chí có thể không cần nhiều màn hình, nếu trước đây bạn đã quen với điều đó.

### Sao chép và dán cứ dùng là được

Trên Mac bạn có Cmd + C ở mọi nơi. Trên Windows bạn có Ctrl + C ở mọi nơi, ngoại trừ terminal, nơi nó giết chương trình của bạn. Omarchy cho bạn `Super + C`, `Super + X`, và `Super + V`, và chúng hoạt động ở mọi nơi, kể cả terminal. Không cần học một phản xạ riêng cho shell.

Người dùng Windows: lịch sử clipboard Win + V của bạn nằm ở `Super + Ctrl + V`, và nó chứa cả hình ảnh lẫn văn bản. Xem [clipboard](11-unified-clipboard-history.md).

### Bảng chuyển đổi

| Bạn tìm đến | Trong Omarchy |
| ------------- | ---------- |
| Spotlight / Raycast / Start menu | `Super + Space`, menu Omarchy |
| AirDrop | LocalSend, qua `Super + Ctrl + S`. Xem [các ứng dụng desktop](20-guis.md#localsend) |
| Cmd + Shift + 4 / Win + Shift + S | `Super + Ctrl + Alt + C` hoặc `Print Screen`. Xem [ảnh chụp màn hình & quay màn hình](14-screenshots-recording.md) |
| Chia sẻ màn hình trong cuộc gọi | Bắt đầu từ cuộc gọi, rồi chọn một màn hình, cửa sổ hoặc vùng. Xem [chia sẻ màn hình](14-screenshots-recording.md#sharing-your-screen-in-a-call) |
| Máy in & Máy quét | _Print Settings_ trong lưới ứng dụng (`Super + Alt + Space`). Xem [làm thế nào để thêm máy in?](51-faq.md#how-do-i-add-a-printer) |
| Notification Center | Lịch sử thông báo trên `Super + Shift + Alt + ,` |
| Time Machine (cho hệ thống) | [Bản chụp hệ thống](48-system-snapshots.md) tự động trong mỗi lần cập nhật |
| App Store / tải xuống một trình cài đặt | _Install_ trong menu, hoặc `omarchy pkg add`. Xem [các gói khác](17-other-packages.md) |
| System Settings / Control Panel | _Setup_ trong menu, nơi chỉnh sửa các tệp cấu hình thuần văn bản. Xem [dotfiles](44-dotfiles.md) |
| Finder / File Explorer | Files, trên `Super + Shift + F`. Xem [các ứng dụng desktop](20-guis.md#files) |
| Safari / Edge | Google Chrome trên `Super + Shift + Return`; chọn một trình duyệt khác trong _Setup > Defaults > Browser_. Xem [các trình duyệt](18-browsers.md) |
| Preview / Photos | Omaview cho hình ảnh, video và nhạc, Document Viewer cho các tệp PDF. Xem [các ứng dụng desktop](20-guis.md#omaview) |
| TextEdit / Notepad | Plain, trên `Super + Shift + N`; chọn một trình soạn thảo khác trong _Setup > Defaults > Editor_ |

### Một số thứ thực sự khác biệt

Rất nhiều cài đặt nằm trong các tệp văn bản bạn chỉnh sửa, không phải các bảng bạn nhấp qua. Nghe có vẻ thô sơ cho đến khi bạn nhận ra điều đó có nghĩa là mọi tinh chỉnh đều có thể được nhìn thấy, sao chép sang máy tiếp theo của bạn và đưa vào quản lý phiên bản. Menu _Setup_ đưa bạn thẳng tới đúng tệp và khởi động lại bất cứ thứ gì cần khởi động lại khi bạn xong việc.

Cập nhật đến qua một lệnh duy nhất, _Update > Omarchy_, lệnh này cập nhật chính Omarchy và mọi gói trên hệ thống, đồng thời chụp một bản chụp hệ thống trước. Không có trình cập nhật riêng cho từng ứng dụng làm phiền bạn vào những lúc ngẫu nhiên. Xem [cập nhật](47-updates.md).

Phần mềm đến từ một trình quản lý gói, không phải từ các trình cài đặt tải xuống. Xem [các gói khác](17-other-packages.md).

Và khi bạn đóng một cửa sổ, ứng dụng thực sự thoát. Không có trạng thái lấp lửng kiểu macOS nơi chương trình vẫn tiếp tục chạy mà không có cửa sổ nào. `Super + W` (hoặc `Super + Q`, nếu đó là trí nhớ ngón tay bạn mang theo) có nghĩa là biến mất.

### Trên phần cứng Mac

Omarchy chạy tốt trên các máy Mac Intel, và trên các máy Mac M1, M2 và M3 với Omarchy for Apple Silicon. Xem [hỗ trợ Mac](05-mac-support.md). Và bàn phím rất tử tế với bạn: Omarchy không gán lại bất cứ thứ gì, và Linux coi phím Command là Super, vì vậy Super nằm ngay tại vị trí Cmd vẫn luôn ở đó. Ngón tay cái của bạn sẽ không nhận ra sự thay đổi.

### Hãy cho nó hai tuần

Các bản năng chuyển sang nhanh hơn bạn nghĩ. Hãy đọc lướt chương [phím tắt](10-hotkeys.md) một lần, và bất cứ khi nào bạn quên mất một gán phím, hãy nhấn `Super + K`. Nó cho bạn thấy tất cả. Đó là phím tắt duy nhất bạn thực sự phải ghi nhớ.
