# Ảnh chụp màn hình & Quay màn hình

Mọi thứ bạn có thể lấy ra khỏi màn hình đều nằm trên phím Print Screen. Một phím riêng lẻ sẽ chụp ảnh, còn các phím bổ trợ sẽ quay màn hình, lấy một màu, hoặc lấy văn bản bên trong một vùng. Nếu bàn phím của bạn hoàn toàn không có phím Print Screen, `Super + Ctrl + Alt + C` sẽ chụp cùng một ảnh chụp màn hình đó, và `Super + Ctrl + C` sẽ mở toàn bộ bộ tính năng dưới dạng một menu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Ảnh chụp màn hình |
| `Super + Ctrl + Alt + C` | Ảnh chụp màn hình |
| `Alt + Print Screen` | Quay màn hình (hoặc dừng bản ghi đang chạy) |
| `Super + Shift + Ctrl + Alt + C` | Quay màn hình không có âm thanh, bỏ qua menu (nhấn lại để dừng) |
| `Super + Print Screen` | Công cụ chọn màu |
| `Super + Ctrl + Print Screen` | Trích xuất văn bản từ một vùng |
| `Super + Ctrl + C` | Menu chụp |
| `Super + Ctrl + .` | Chuyển mã một hình ảnh hoặc video |

## Ảnh chụp màn hình

Nhấn `Print Screen` (hoặc `Super + Ctrl + Alt + C`) và Omasnap sẽ chụp màn hình đang được focus trước khi lớp phủ của nó xuất hiện, vì vậy không có gì xê dịch bên dưới bạn trong lúc bạn ngắm. Kéo một vùng tự do, nhấp vào một cửa sổ để chụp nó, hoặc nhấp vào khoảng trống để chụp toàn bộ màn hình. Nhấn `S` trước khi vẽ để chụp một vùng cuộn. Đã đổi ý? Nhấn lại cùng phím đó để đóng Omasnap.

Sau khi bạn chọn một vùng, Omasnap sẽ lưu ảnh chụp, sao chép nó vào clipboard, và hiển thị một thông báo kèm hình thu nhỏ của nó, giống như một bản quay màn hình đã lưu. Chọn Open để xem ảnh đã lưu trong trình xem ảnh của bạn, hoặc Edit để chú thích nó.

Trình chỉnh sửa chú thích có thể vẽ mũi tên, đường thẳng, hình dạng, vùng làm nổi bật, dấu đánh số, văn bản và vùng che an toàn; cắt xén hoặc cắt bỏ một phần của hình ảnh; OCR văn bản của nó; và thêm một phông nền. Trong trình chỉnh sửa, nhấn `Enter` để sao chép và lưu PNG đã hoàn thiện, `Ctrl + C` để sao chép nó mà không lưu, hoặc `Ctrl + S` để lưu nó mà không sao chép.

Ảnh chụp màn hình đã lưu mặc định nằm trong `~/Pictures/Screenshots`, với một tên như `screenshot-2026-08-13_14-22-05-firefox.png`. Đặt `OMASNAP_SCREENSHOT_DIR` để dùng một thư mục khác — xem [câu hỏi thường gặp](46-faq.md) để biết nên đặt các biến môi trường của phiên ở đâu. Omasnap sẽ tạo thư mục khi nó lưu ảnh đầu tiên. Đặt `[output] autosave = false` trong `~/.config/omasnap/omasnap.conf` để tắt tính năng lưu tự động; khi đó ảnh chụp chỉ được sao chép, và được hiển thị trong một bản xem trước trong 7 giây mà bạn có thể giữ trên màn hình bằng nút ghim của nó hoặc `Ctrl + P`.

Từ terminal, `omarchy screenshot` sẽ mở cùng lớp phủ đó, và bạn có thể chọn chế độ bắt đầu của nó: `omarchy capture screenshot region`, `windows`, `fullscreen`, hoặc `scroll`. Một đối số thứ hai là `copy` hoặc `save` sẽ gửi ảnh thẳng tới đích đó. Để chỉnh sửa trước khi xuất ra, hãy dùng `omarchy screenshot --editor=overlay` cho một trình chỉnh sửa toàn màn hình hoặc `omarchy screenshot --editor=window` cho một cửa sổ riêng.

### Điều khiển bộ chọn bằng bàn phím

Trong lúc vùng chọn đang hiển thị, bạn hoàn toàn không cần phải dùng chuột:

| Key | Function |
| --- | -------- |
| `S` | Bật/tắt chế độ vùng cuộn |
| `Super + Arrow keys` | Di chuyển giữa các cửa sổ trong chế độ Window |
| `Return` | Chụp cửa sổ đang được làm nổi bật |
| `Ctrl + A` | Chụp toàn bộ màn hình đang được focus |
| `R` | Khôi phục vùng cuối cùng đã vẽ trong phiên này |
| `Esc` | Đóng Omasnap |

Các phím này chỉ tồn tại trong lúc Omasnap đang mở, vì vậy chúng không thể xung đột với bất cứ thứ gì trong cấu hình của riêng bạn.

## Quay màn hình

`Alt + Print Screen` sẽ mở _Trigger > Capture > Screenrecord_, mục này sẽ hỏi bạn muốn gì trên soundtrack: không có âm thanh, âm thanh desktop, desktop cộng microphone, hoặc desktop cộng microphone cộng webcam. Lựa chọn cuối cùng đó chỉ xuất hiện nếu bạn thực sự có một camera đang cắm vào. Chọn một lựa chọn và bộ chọn ghi hình của Omarchy sẽ cho phép bạn kéo một vùng hoặc nhấp vào một cửa sổ hoặc màn hình. Để bỏ qua menu và quay ngay lập tức mà không có âm thanh, hãy nhấn `Super + Shift + Ctrl + Alt + C`.

Việc quay chạy trên gpu-screen-recorder, công cụ này mã hóa trên GPU ở 60fps và chuyển sang CPU nếu buộc phải làm vậy. Bất cứ thứ gì lớn hơn 4K đều được quay ở 4K, vì vậy tệp sẽ phát được ở mọi nơi. Trên các GPU mà nó không hỗ trợ, chẳng hạn như của Apple Silicon, Omarchy thay vào đó sẽ quay bằng wf-recorder. Kết quả là một MP4 trong `~/Videos`, có tên `screenrecording-2026-08-13_14-22-05.mp4`. Đặt `OMARCHY_SCREENRECORD_DIR` để thay đổi điều đó — nhưng lưu ý rằng không giống thư mục ảnh chụp màn hình, thư mục này phải tồn tại sẵn rồi, nếu không việc quay sẽ từ chối bắt đầu.

Trong lúc bạn đang quay, một chỉ báo nhỏ sẽ xuất hiện trên thanh. Nhấp vào nó để dừng. Bạn cũng có thể dừng bằng `Alt + Print Screen` một lần nữa, hoặc bằng mục _Stop Screenrecording_ trong _Trigger > Capture > Screenrecord_, mục này chỉ xuất hiện trong lúc có thứ gì đó thực sự đang quay.

Việc dừng sẽ dọn dẹp một chút trước khi giao tệp cho bạn: khung hình đầu tiên sẽ bị cắt bỏ, và nếu có âm thanh, nó sẽ được chuẩn hóa về -14 LUFS với tiếng bụp khi bắt đầu thu của PipeWire ở ngay đầu được tắt tiếng. Sau đó một thông báo sẽ xuất hiện kèm một hình thu nhỏ từ bản ghi. Chọn _Open_ để phát tệp trong Omaview, hoặc _Cut_ để cắt nó trong Omacut.

### Lớp phủ webcam

Khi bạn quay kèm webcam, camera sẽ xuất hiện dưới dạng một cửa sổ chân dung đã ghim, đã cắt xén ở góc dưới-phải của bất cứ thứ gì bạn đang quay. Nếu nó đang nằm trên thứ gì đó bạn cần, hãy thay đổi kích thước của nó ngay tức thì:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Làm lớp phủ webcam nhỏ hơn |
| `Super + Alt + ]` | Làm lớp phủ webcam lớn hơn |

Có ba kích thước — nhỏ, vừa và lớn — và các phím tắt sẽ bước qua lại giữa chúng. Vừa là mặc định. Chúng tỉ lệ với bản ghi, vì vậy camera chiếm cùng một tỉ lệ khung hình cho dù bạn đang quay một màn hình 1080p hay một màn hình 6K. Và nếu bạn đã quay một vùng thay vì toàn bộ màn hình, lớp phủ sẽ neo vào góc của vùng đó thay vì của màn hình, vì vậy nó luôn nằm bên trong khung hình.

Bạn cũng có thể gọi nó trực tiếp bằng `omarchy-capture-webcam-resize small`, hoặc `reset` để quay lại kích thước vừa.

## Văn bản, mã QR, và màu sắc

`Super + Ctrl + Print Screen` sẽ chọn một vùng và OCR nó vào clipboard. Điều đó được trình bày đầy đủ trong [Trích xuất văn bản & Đọc chính tả](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ cũng làm trò tương tự đối với mã QR. Chọn vùng có mã trong đó, và giá trị đã giải mã sẽ vào clipboard. Nó chỉ tìm mã QR — nếu không nội dung màn hình dày đặc có thói quen dương tính giả thành barcode. Điều đáng biết: giá trị đã giải mã sẽ vào clipboard và không đi đâu khác. Nó không được in ra, nó không nằm trong thông báo, và nó được đánh dấu là nhạy cảm để nó không ở lại trong [lịch sử clipboard](08-unified-clipboard-history.md). Mã QR thường xuyên mang theo bí mật — chẳng hạn như URI `otpauth://` đằng sau một mã thiết lập 2FA — và bạn không muốn thứ đó nằm trong một log. Việc dán vẫn hoạt động bình thường.

`Super + Print Screen` (hoặc _Trigger > Capture > Color_) sẽ biến con trỏ thành một ống nhỏ giọt. Nhấp vào bất cứ thứ gì trên màn hình và màu sắc sẽ vào clipboard. Nhấn phím tắt một lần nữa để thoát ra mà không chọn.

## Chuyển mã trước khi bạn chia sẻ

Một bản quay màn hình 4K hoặc một HEIC thô từ điện thoại của bạn thường quá lớn để cứ thế mà gửi. `Super + Ctrl + .` (hoặc _Trigger > Transcode_) sẽ khắc phục điều đó. Nó đưa cho bạn một bộ chọn tệp mờ trên `~/Pictures` và `~/Videos`, sau đó hỏi một định dạng và một kích thước.

Hình ảnh sẽ chuyển sang jpg hoặc png ở mức cao, vừa hoặc thấp, giới hạn chiều rộng ở 3160, 2160 và 1080 pixels. Video sẽ chuyển sang mp4 hoặc một gif động ở 4k, 1080p, hoặc 720p. Tệp đã chuyển đổi được ghi bên cạnh tệp gốc với độ phân giải trong tên — `demo-1080p.mp4` — và đường dẫn được sao chép vào clipboard dưới dạng một file URI, vì vậy bạn có thể dán nó trực tiếp vào một ứng dụng nhận thả tệp.

Nó cũng hoạt động từ terminal, nếu bạn đã biết mình muốn gì: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Ngoài ra còn có `omarchy transcode ascii`, lệnh này biến một hình ảnh thành ASCII art — cái đó chủ yếu dành cho [thương hiệu](41-branding.md).

## Gửi nó đi đâu đó

Khi bạn đã có tệp, `Super + Ctrl + S` sẽ mở menu Share và gửi nó tới một thiết bị khác trên mạng của bạn qua LocalSend. Xem [GUIs](22-guis.md) về điều đó.
