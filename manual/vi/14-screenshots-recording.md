# Ảnh chụp màn hình & Quay màn hình

Mọi thứ bạn có thể lấy từ màn hình đều nằm trên phím `Print Screen`. Một phím đơn độc chụp một bức ảnh, và các phím bổ trợ quay màn hình, lấy một màu, hoặc lấy văn bản bên trong một vùng. Nếu bàn phím của bạn hoàn toàn không có phím `Print Screen`, `Super + Ctrl + Alt + C` chụp cùng một ảnh chụp màn hình đó, và `Super + Ctrl + C` mở toàn bộ bộ tính năng dưới dạng một menu.

| Phím tắt | Chức năng |
| ------ | -------- |
| `Print Screen` | Chụp màn hình |
| `Super + Ctrl + Alt + C` | Chụp màn hình |
| `Alt + Print Screen` | Quay màn hình (hoặc dừng bản đang chạy) |
| `Super + Shift + Ctrl + Alt + C` | Quay màn hình không có âm thanh, bỏ qua menu (nhấn lại để dừng) |
| `Super + Print Screen` | Bộ chọn màu |
| `Super + Ctrl + Print Screen` | Trích xuất văn bản từ một vùng |
| `Super + Ctrl + C` | Menu chụp |
| `Super + Ctrl + .` | Chuyển mã một hình ảnh hoặc video |

## Ảnh chụp màn hình

Nhấn `Print Screen` (hoặc `Super + Ctrl + Alt + C`) và Omasnap, công cụ chụp màn hình của Omarchy, chụp màn hình đang được focus trước khi lớp phủ của nó xuất hiện, vì vậy không có gì dịch chuyển dưới bạn trong lúc bạn ngắm. Kéo một vùng tự do, nhấp vào một cửa sổ để chụp nó, hoặc nhấp vào khoảng trống để chụp toàn bộ màn hình. Nhấn `S` trước khi vẽ để chụp một vùng cuộn. Đổi ý? Nhấn lại cùng phím đó để đóng Omasnap.

Sau khi bạn chọn một vùng, Omasnap lưu ảnh chụp, sao chép nó vào clipboard, và hiển thị một thông báo với hình thu nhỏ của nó, giống như một bản quay màn hình đã lưu. Chọn Open để xem ảnh đã lưu trong trình xem hình ảnh của bạn, hoặc Edit để chú thích nó.

Trình chỉnh sửa chú thích có thể vẽ mũi tên, đường thẳng, hình dạng, vùng làm nổi bật, điểm đánh dấu được đánh số, văn bản, và vùng che giấu an toàn. Nó cũng có thể cắt xén hoặc cắt bỏ một phần của hình ảnh, trích xuất văn bản trong đó, và thêm một nền. Trong trình chỉnh sửa, nhấn `Return` để sao chép và lưu PNG đã hoàn thành, `Ctrl + C` để sao chép nó mà không lưu, hoặc `Ctrl + S` để lưu nó mà không sao chép.

Ảnh chụp màn hình đã lưu nằm trong `~/Pictures/Screenshots` theo mặc định, với một tên như `screenshot-2026-08-13_14-22-05-firefox.png`. Đặt biến môi trường `OMASNAP_SCREENSHOT_DIR` để dùng một thư mục khác. Xem [FAQ](51-faq.md) về nơi đặt các biến môi trường. Omasnap tạo thư mục khi nó lưu ảnh đầu tiên. Đặt `[output] autosave = false` trong `~/.config/omasnap/omasnap.conf` để tắt lưu tự động; các ảnh chụp khi đó chỉ được sao chép, và hiển thị trong một bản xem trước trong 7 giây mà bạn có thể giữ trên màn hình bằng nút ghim của nó hoặc `Ctrl + P`.

Từ terminal, `omarchy screenshot` mở cùng lớp phủ đó, và bạn có thể chọn chế độ bắt đầu của nó: `omarchy capture screenshot region`, `windows`, `fullscreen`, hoặc `scroll`. Một đối số thứ hai là `copy` hoặc `save` sẽ gửi ảnh thẳng tới đích đó. Để chỉnh sửa trước khi xuất, dùng `omarchy screenshot --editor=overlay` cho một trình chỉnh sửa toàn màn hình hoặc `omarchy screenshot --editor=window` cho một cửa sổ riêng.

### Điều khiển trình chọn bằng bàn phím

Trong lúc vùng chọn đang hiển thị, bạn không hề phải dùng chuột:

| Phím | Chức năng |
| --- | -------- |
| `S` | Bật/tắt chế độ vùng cuộn |
| `Super + Arrow keys` | Di chuyển giữa các cửa sổ trong chế độ Window |
| `Return` | Chụp cửa sổ được làm nổi bật |
| `Ctrl + A` | Chụp toàn bộ màn hình đang được focus |
| `R` | Khôi phục vùng cuối cùng đã vẽ trong phiên này |
| `Esc` | Đóng Omasnap |

Các phím gán này chỉ tồn tại khi Omasnap đang mở, vì vậy chúng không thể xung đột với bất cứ thứ gì trong cấu hình của riêng bạn.

## Quay màn hình

`Alt + Print Screen` mở _Trigger > Capture > Screenrecord_, mục này hỏi bạn muốn gì trên bản âm thanh: không có âm thanh, âm thanh desktop, desktop cộng micro, hoặc desktop cộng micro cộng webcam. Lựa chọn cuối cùng đó chỉ xuất hiện nếu bạn thực sự đã cắm một camera. Chọn một cái và trình chọn quay của Omarchy cho phép bạn kéo một vùng hoặc nhấp vào một cửa sổ hoặc màn hình. Để bỏ qua menu và quay ngay mà không có âm thanh, nhấn `Super + Shift + Ctrl + Alt + C`.

Kết quả là một MP4 trong `~/Videos`, có tên `screenrecording-2026-08-13_14-22-05.mp4`. Đặt `OMARCHY_SCREENRECORD_DIR` để thay đổi điều đó, nhưng lưu ý rằng không giống thư mục ảnh chụp màn hình, thư mục này phải tồn tại sẵn, hoặc bản quay sẽ từ chối bắt đầu.

Việc quay chạy trên gpu-screen-recorder, công cụ này mã hóa trên GPU ở 60fps và quay về CPU nếu buộc phải làm vậy. Bất cứ thứ gì lớn hơn 4K đều được quay ở 4K, vì vậy tệp phát được ở mọi nơi. Trên các GPU mà nó không hỗ trợ, như của Apple Silicon, Omarchy thay vào đó quay bằng wf-recorder.

Trong khi bạn đang quay, một chỉ báo nhỏ xuất hiện trên thanh trên cùng. Nhấp vào nó để dừng. Bạn cũng có thể dừng bằng `Alt + Print Screen` lần nữa, hoặc bằng mục _Stop Screenrecording_ dưới _Trigger > Capture > Screenrecord_, mục này chỉ xuất hiện khi có thứ gì đó thực sự đang quay.

Việc dừng sẽ dọn dẹp một chút trước khi trao tệp cho bạn: khung hình đầu tiên được cắt bỏ, và nếu có âm thanh, độ lớn của nó được làm đều (tới -14 LUFS) và tiếng bật ở ngay đầu được tắt tiếng. Sau đó một thông báo xuất hiện với một hình thu nhỏ từ bản quay. Chọn _Open_ để phát tệp trong Omaview, hoặc _Cut_ để cắt nó trong Omacut.

### Phím tắt hiển thị trên màn hình

Đang làm một screencast? Bật _Trigger > Toggle > Visible Hotkeys On_ (hoặc chạy `omarchy toggle visible-hotkeys`), và mọi phím tắt bạn nhấn sẽ xuất hiện trên màn hình dưới dạng một hàng phím. Chỉ các tổ hợp với `Super`, `Ctrl` hoặc `Alt` mới được hiển thị, không bao giờ hiển thị những gì bạn gõ, vì vậy một mật khẩu sẽ không xuất hiện trong bản quay. _Visible Hotkeys Off_ ở cùng chỗ sẽ tắt nó đi lần nữa.

### Lớp phủ webcam

Khi bạn quay với một webcam, camera xuất hiện dưới dạng một cửa sổ chân dung được ghim, đã cắt xén ở góc dưới-phải của bất cứ thứ gì bạn đang quay. Nếu nó nằm trên thứ bạn cần, hãy thay đổi kích thước nó ngay lập tức:

| Phím tắt | Chức năng |
| ------ | -------- |
| `Super + Alt + [` | Làm lớp phủ webcam nhỏ hơn |
| `Super + Alt + ]` | Làm lớp phủ webcam lớn hơn |

Có ba kích thước (nhỏ, vừa và lớn) và các phím tắt bước qua lại giữa chúng. Vừa là mặc định. Chúng tỷ lệ với bản quay, vì vậy camera chiếm cùng một tỷ lệ khung hình dù bạn đang quay một màn hình 1080p hay một màn hình 6K. Và nếu bạn đã quay một vùng thay vì toàn bộ màn hình hiển thị, lớp phủ neo vào góc của vùng đó thay vì của màn hình, vì vậy nó ở lại bên trong ảnh chụp.

Bạn cũng có thể gọi nó trực tiếp bằng `omarchy capture webcam resize small`, hoặc `reset` để quay lại kích thước vừa.

## Chia sẻ màn hình của bạn trong một cuộc gọi

Khi bạn nhấn nút chia sẻ trong một cuộc gọi video, dù đó là trong Google Meet, Zoom, Teams, hoặc Slack trong trình duyệt hoặc dưới dạng một web app, Omarchy mở trình chọn của riêng nó và hỏi phía bên kia nên thấy gì. Nó tuân theo theme của bạn, và hiển thị một bản xem trước của mọi lựa chọn.

1. Bắt đầu chia sẻ từ cuộc gọi, giống như cách bạn làm trên bất kỳ hệ thống nào khác.
2. Chọn thứ cần chia sẻ: một trong các màn hình của bạn (đó là tab mà trình chọn mở ra), một cửa sổ đơn lẻ, hoặc một vùng bạn kéo ra.
3. Nhấp vào bản xem trước. Một lần nhấp là đủ.

Dừng chia sẻ từ chính cuộc gọi.

Cùng trình chọn đó xuất hiện cho bất kỳ ứng dụng nào khác yêu cầu chụp màn hình của bạn.

## Văn bản, mã QR và màu sắc

`Super + Ctrl + Print Screen` chọn một vùng và đặt văn bản trong đó vào clipboard. Điều đó được trình bày trong [trích xuất văn bản](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ làm cùng chiêu đó cho mã QR. Chọn vùng có mã trong đó, và giá trị đã giải mã đi vào clipboard. Nó chỉ tìm mã QR, không tìm các mã vạch khác.

Giá trị đã giải mã đi vào clipboard và không đi đâu khác. Nó không được in ra, nó không có trong thông báo, và nó không ở lại trong [lịch sử clipboard](11-unified-clipboard-history.md#clipboard-history). Mã QR thường xuyên mang theo bí mật, như mã thiết lập cho xác thực hai yếu tố, và bạn không muốn thứ đó trong một log. Dán vẫn hoạt động tốt.

`Super + Print Screen` (hoặc _Trigger > Capture > Color_) biến con trỏ thành một ống nhỏ giọt. Nhấp vào bất cứ thứ gì trên màn hình và màu sắc rơi vào clipboard. Nhấn lại phím tắt để thoát mà không chọn.

## Chuyển mã trước khi bạn chia sẻ

Một bản quay màn hình 4K hoặc một HEIC thô từ điện thoại của bạn thường quá lớn để cứ thế gửi đi. `Super + Ctrl + .` (hoặc _Trigger > Transcode_) sửa điều đó. Nó cung cấp cho bạn một trình chọn tệp fuzzy trên `~/Pictures` và `~/Videos`, sau đó hỏi một định dạng và một kích thước.

Hình ảnh đi tới jpg hoặc png ở mức cao, trung bình, hoặc thấp, các mức này giới hạn chiều rộng ở 3160, 2160, và 1080 pixel. Video đi tới mp4 hoặc một gif động ở 4k, 1080p, hoặc 720p. Tệp đã chuyển đổi được viết cạnh tệp gốc với độ phân giải trong tên (`demo-1080p.mp4`), và đường dẫn được sao chép vào clipboard dưới dạng một file URI, vì vậy bạn có thể dán nó trực tiếp vào một ứng dụng chấp nhận thả tệp.

Nó cũng hoạt động từ terminal, nếu bạn đã biết mình muốn gì: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Cũng có `omarchy transcode ascii`, lệnh này biến một hình ảnh thành ASCII art. Cái đó chủ yếu dành cho [nhận diện thương hiệu](42-branding.md).

## Gửi nó đi đâu đó

Khi bạn đã có tệp, `Super + Ctrl + S` mở menu Share và gửi nó tới một thiết bị khác trên mạng của bạn qua LocalSend. Xem [LocalSend](20-guis.md#localsend) cho việc đó.
