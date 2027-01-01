# Ảnh chụp màn hình & Quay màn hình

Mọi thứ bạn có thể lấy từ màn hình đều gắn với phím `Print Screen`. Chỉ một phím thôi là chụp một bức ảnh, còn các phím bổ trợ sẽ quay màn hình, chọn một màu, hoặc lấy văn bản bên trong một vùng. Nếu bàn phím của bạn hoàn toàn không có phím `Print Screen`, `Super + Ctrl + Alt + C` sẽ chụp cùng một ảnh chụp màn hình đó, còn `Super + Ctrl + C` sẽ mở toàn bộ bộ công cụ dưới dạng menu.

| Phím tắt | Chức năng |
| ------ | -------- |
| `Print Screen` | Ảnh chụp màn hình |
| `Super + Ctrl + Alt + C` | Ảnh chụp màn hình |
| `Alt + Print Screen` | Quay màn hình (hoặc dừng bản quay đang chạy) |
| `Super + Shift + Ctrl + Alt + C` | Quay màn hình không có âm thanh, bỏ qua menu (nhấn lại để dừng) |
| `Super + Print Screen` | Công cụ chọn màu |
| `Super + Ctrl + Print Screen` | Trích xuất văn bản từ một vùng |
| `Super + Ctrl + C` | Menu chụp/quay |
| `Super + Ctrl + .` | Chuyển mã một hình ảnh hoặc video |

## Ảnh chụp màn hình

Nhấn `Print Screen` (hoặc `Super + Ctrl + Alt + C`) và Omasnap, công cụ chụp màn hình của Omarchy, sẽ chụp màn hình đang được focus trước khi lớp phủ của nó xuất hiện, vì vậy không có gì dịch chuyển dưới tay bạn trong lúc bạn ngắm. Kéo một vùng tự do, nhấp vào một cửa sổ để chụp nó, hoặc nhấp vào khoảng trống để chụp toàn bộ màn hình. Nhấn `S` trước khi vẽ để chụp một vùng cuộn. Đổi ý? Nhấn lại cùng phím đó để đóng Omasnap.

Sau khi bạn chọn một khu vực, Omasnap sẽ lưu ảnh đã chụp, sao chép nó vào clipboard, và hiển thị một thông báo kèm hình thu nhỏ của nó, giống như một bản quay màn hình đã lưu. Chọn Open để xem ảnh đã chụp trong trình xem ảnh của bạn, hoặc Edit để chú thích nó.

Trình chỉnh sửa chú thích có thể vẽ mũi tên, đường thẳng, hình dạng, vùng làm nổi bật, dấu đánh số, văn bản, và vùng che kín an toàn. Nó cũng có thể cắt xén hoặc cắt bỏ một phần của hình ảnh, trích xuất văn bản trong đó, và thêm một nền phía sau. Trong trình chỉnh sửa, nhấn `Return` để sao chép và lưu PNG đã hoàn thiện, `Ctrl + C` để sao chép mà không lưu, hoặc `Ctrl + S` để lưu mà không sao chép.

Theo mặc định, ảnh chụp màn hình đã lưu sẽ nằm trong `~/Pictures/Screenshots`, với tên như `screenshot-2026-08-13_14-22-05-firefox.png`. Đặt biến môi trường `OMASNAP_SCREENSHOT_DIR` để dùng một thư mục khác. Xem [FAQ](51-faq.md) để biết nơi đặt các biến môi trường. Omasnap sẽ tạo thư mục khi nó lưu ảnh đầu tiên. Đặt `[output] autosave = false` trong `~/.config/omasnap/omasnap.conf` để tắt lưu tự động; khi đó ảnh chụp chỉ được sao chép, và được hiển thị trong một bản xem trước trong 7 giây mà bạn có thể giữ trên màn hình bằng nút ghim của nó hoặc `Ctrl + P`.

Từ terminal, `omarchy screenshot` sẽ mở cùng một lớp phủ đó, và bạn có thể chọn chế độ bắt đầu của nó: `omarchy capture screenshot region`, `windows`, `fullscreen`, hoặc `scroll`. Một đối số thứ hai là `copy` hoặc `save` sẽ gửi ảnh thẳng tới đích đó. Để chỉnh sửa trước khi xuất ra, dùng `omarchy screenshot --editor=overlay` cho trình chỉnh sửa toàn màn hình hoặc `omarchy screenshot --editor=window` cho một cửa sổ riêng.

### Điều khiển công cụ chọn bằng bàn phím

Trong lúc vùng chọn đang hiển thị, bạn hoàn toàn không cần dùng tới chuột:

| Phím | Chức năng |
| --- | -------- |
| `S` | Bật/tắt chế độ vùng cuộn |
| `Super + Arrow keys` | Di chuyển giữa các cửa sổ trong chế độ Window |
| `Return` | Chụp cửa sổ đang được làm nổi bật |
| `Ctrl + A` | Chụp toàn bộ màn hình đang được focus |
| `R` | Khôi phục vùng cuối cùng đã vẽ trong phiên này |
| `Esc` | Đóng Omasnap |

Các phím gán này chỉ tồn tại trong khi Omasnap đang mở, vì vậy chúng không thể xung đột với bất cứ thứ gì trong cấu hình của riêng bạn.

## Quay màn hình

`Alt + Print Screen` sẽ mở _Trigger > Capture > Screenrecord_, mục này sẽ hỏi bạn muốn gì trên bản âm thanh: không có âm thanh, âm thanh của desktop, desktop cộng với microphone, hoặc desktop cộng với microphone cộng với webcam. Tùy chọn cuối cùng đó chỉ xuất hiện nếu bạn thực sự đang cắm một camera. Chọn một tùy chọn và công cụ chọn quay của Omarchy sẽ cho bạn kéo một vùng hoặc nhấp vào một cửa sổ hay màn hình. Để bỏ qua menu và quay ngay không có âm thanh, nhấn `Super + Shift + Ctrl + Alt + C`.

Kết quả là một MP4 trong `~/Videos`, có tên `screenrecording-2026-08-13_14-22-05.mp4`. Đặt `OMARCHY_SCREENRECORD_DIR` để thay đổi điều đó, nhưng lưu ý rằng không giống thư mục ảnh chụp màn hình, thư mục này phải đã tồn tại sẵn, nếu không bản quay sẽ từ chối bắt đầu.

Việc quay chạy trên gpu-screen-recorder, công cụ mã hóa trên GPU ở 60fps và chuyển về CPU nếu buộc phải vậy. Bất cứ thứ gì lớn hơn 4K đều được quay ở 4K, vì vậy tệp sẽ phát được ở mọi nơi. Trên các GPU mà nó không hỗ trợ, chẳng hạn như của Apple Silicon, Omarchy sẽ quay bằng wf-recorder thay thế.

Trong lúc bạn đang quay, một chỉ báo nhỏ sẽ xuất hiện trên thanh trên cùng. Nhấp vào nó để dừng. Bạn cũng có thể dừng bằng `Alt + Print Screen` một lần nữa, hoặc bằng mục _Stop Screenrecording_ dưới _Trigger > Capture > Screenrecord_, mục này chỉ xuất hiện trong khi thực sự đang có thứ gì đó được quay.

Việc dừng quay sẽ dọn dẹp một chút trước khi trao tệp cho bạn: khung hình đầu tiên sẽ bị cắt bỏ, và nếu có âm thanh, độ lớn của nó sẽ được cân đều (tới -14 LUFS) và tiếng bụp ở ngay đầu sẽ bị tắt tiếng. Sau đó một thông báo sẽ xuất hiện kèm một hình thu nhỏ từ bản quay. Chọn _Open_ để phát tệp trong Omaview, hoặc _Cut_ để cắt nó trong Omacut.

### Phím tắt hiển thị

Đang làm một screencast? Bật _Trigger > Toggle > Visible Hotkeys On_ (hoặc chạy `omarchy toggle visible-hotkeys`), và mọi phím tắt bạn nhấn sẽ xuất hiện trên màn hình dưới dạng một hàng phím. Chỉ các tổ hợp với `Super`, `Ctrl` hoặc `Alt` mới được hiển thị, không bao giờ hiển thị những gì bạn gõ, vì vậy một mật khẩu sẽ không xuất hiện trong bản quay. _Visible Hotkeys Off_ ở cùng chỗ đó sẽ tắt nó đi lần nữa.

### Lớp phủ webcam

Khi bạn quay kèm webcam, camera sẽ xuất hiện dưới dạng một cửa sổ chân dung đã được ghim, đã cắt xén ở góc dưới-phải của bất cứ thứ gì bạn đang quay. Nếu nó đang nằm trên thứ bạn cần, hãy đổi kích thước nó ngay lập tức:

| Phím tắt | Chức năng |
| ------ | -------- |
| `Super + Alt + [` | Làm lớp phủ webcam nhỏ hơn |
| `Super + Alt + ]` | Làm lớp phủ webcam lớn hơn |

Có ba kích thước (nhỏ, vừa, và lớn) và các phím tắt sẽ bước giữa chúng. Vừa là mặc định. Chúng tỉ lệ với bản quay, vì vậy camera chiếm cùng một tỉ lệ của khung hình dù bạn đang quay một màn hình 1080p hay một màn hình 6K. Và nếu bạn đã quay một vùng chứ không phải toàn bộ màn hình hiển thị, lớp phủ sẽ neo vào góc của vùng đó chứ không phải của màn hình, vì vậy nó vẫn nằm bên trong bức ảnh.

Bạn cũng có thể gọi nó trực tiếp bằng `omarchy capture webcam resize small`, hoặc `reset` để trở lại mức vừa.

## Chia sẻ màn hình của bạn trong một cuộc gọi

Khi bạn nhấn nút chia sẻ trong một cuộc gọi video, dù đó là trong Google Meet, Zoom, Teams, hay Slack trong trình duyệt hay dưới dạng một web app, Omarchy sẽ mở công cụ chọn của riêng nó và hỏi phía bên kia nên thấy gì. Nó đi theo theme của bạn, và hiển thị một bản xem trước của mọi lựa chọn.

1. Bắt đầu chia sẻ từ cuộc gọi, giống như cách bạn làm trên bất kỳ hệ thống nào khác.
2. Chọn thứ cần chia sẻ: một trong các màn hình của bạn (đó là tab mà công cụ chọn mở ra), một cửa sổ duy nhất, hoặc một vùng bạn kéo ra.
3. Nhấp vào bản xem trước. Một lần nhấp là đủ.

Dừng chia sẻ từ chính cuộc gọi.

Cùng công cụ chọn đó sẽ xuất hiện cho bất kỳ ứng dụng nào khác yêu cầu chụp màn hình của bạn.

## Văn bản, mã QR, và màu sắc

`Super + Ctrl + Print Screen` sẽ chọn một vùng và đặt văn bản trong đó vào clipboard. Điều đó được trình bày trong [trích xuất văn bản](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ cũng làm mẹo tương tự cho mã QR. Chọn vùng có mã trong đó, và giá trị đã giải mã sẽ đi vào clipboard. Nó chỉ tìm mã QR, không tìm các mã vạch khác.

Giá trị đã giải mã đi vào clipboard và không đi đâu khác. Nó không được in ra, nó không nằm trong thông báo, và nó không lưu lại trong [lịch sử clipboard](11-unified-clipboard-history.md#clipboard-history). Mã QR thường xuyên mang theo bí mật, như mã thiết lập cho xác thực hai yếu tố, và bạn không muốn thứ đó nằm trong một nhật ký. Việc dán vẫn hoạt động bình thường.

`Super + Print Screen` (hoặc _Trigger > Capture > Color_) sẽ biến con trỏ thành một ống nhỏ giọt. Nhấp vào bất cứ thứ gì trên màn hình và màu sẽ nằm trên clipboard. Nhấn phím tắt một lần nữa để thoát ra mà không chọn.

## Chuyển mã trước khi bạn chia sẻ

Một bản quay màn hình 4K hoặc một HEIC thô từ điện thoại của bạn thường quá lớn để cứ thế gửi đi. `Super + Ctrl + .` (hoặc _Trigger > Transcode_) sẽ khắc phục điều đó. Nó cung cấp cho bạn một công cụ chọn tệp mờ trên `~/Pictures` và `~/Videos`, rồi hỏi về định dạng và kích thước.

Hình ảnh đi tới jpg hoặc png ở mức cao, vừa, hoặc thấp, vốn giới hạn chiều rộng ở 3160, 2160, và 1080 pixels. Video đi tới mp4 hoặc một gif động ở 4k, 1080p, hoặc 720p. Tệp đã chuyển đổi được ghi bên cạnh tệp gốc với độ phân giải trong tên (`demo-1080p.mp4`), và đường dẫn được sao chép vào clipboard dưới dạng một file URI, vì vậy bạn có thể dán nó trực tiếp vào một ứng dụng nhận thả tệp.

Nó cũng hoạt động từ terminal, nếu bạn đã biết bạn muốn gì: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Còn có `omarchy transcode ascii`, lệnh biến một hình ảnh thành ASCII art. Lệnh đó chủ yếu dành cho [thương hiệu](42-branding.md).

### Nâng cấp độ phân giải và chuyển lời thành văn bản

Hai lệnh nữa dùng [mô hình cục bộ](32-ai.md#local-models), vì vậy không có gì rời khỏi máy của bạn:

- `omarchy media upscale photo.png --5k` làm một hình ảnh lớn hơn, và lưu nó bên cạnh tệp gốc. Thiết lập mô hình trước bằng `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` in ra những gì được nói trong một bản ghi hoặc video, và `omarchy media transcribe talk.mp4 -o talk.srt` tạo phụ đề. Thiết lập mô hình trước bằng `omarchy models use best voice`.

## Gửi nó đi đâu đó

Khi bạn đã có tệp, `Super + Ctrl + S` sẽ mở menu Share và gửi nó tới một thiết bị khác trên mạng của bạn qua LocalSend. Xem [LocalSend](20-guis.md#localsend) cho việc đó.
