# Hình nền

Mọi theme đều đi kèm với bộ hình nền riêng của mình. Nhấn `Super + Ctrl + W` để chọn giữa các hình nền dành cho theme hiện tại của bạn. Một theme không có hình nền nào của riêng mình sẽ nhận được một hình nền được tạo ra từ màu sắc của nó: logo Omarchy bằng màu điểm nhấn của theme trên nền màu nền của theme.

## Thêm hình nền của riêng bạn

Các hình nền bổ sung được lưu theo từng theme, vì vậy hình nền bạn thêm vào chỉ xuất hiện cùng với theme mà bạn đã thêm nó vào. Để thêm một hình nền:

1. Truy cập _Install > Style > Background_ trong menu Omarchy (`Super + Space`). Thao tác này sẽ mở thư mục lưu trữ hình nền cho theme hiện tại của bạn.
2. Nhấn `Super + Shift + F` để mở thêm một trình quản lý tệp, tìm hình nền của bạn và sao chép nó vào.
3. Nhấn `Super + Ctrl + W`, và nó sẽ có trong các lựa chọn.

Việc thêm hình nền của riêng bạn vào một theme chưa có hình nền nào sẽ thay thế hình nền logo được vẽ sẵn.

Bạn có thể tìm thấy một bộ sưu tập khổng lồ các hình nền được tuyển chọn rất đẹp tại [dharmx/walls](https://github.com/dharmx/walls).

## Hình nền video

Hình nền cũng có thể là video thay vì chỉ là hình tĩnh. Thả một tệp `mp4`, `m4v`, `mov`, `webm`, `mkv` hoặc `avi` vào cùng thư mục và nó sẽ xuất hiện cùng với các hình ảnh.

Video được phát bởi wallpaper engine OWE. Nó giải mã video một lần cho tất cả các màn hình, phát âm thanh của video qua đầu ra âm thanh mặc định và dừng phát bất cứ khi nào không có gì có thể nhìn thấy nó. Hình nền video vẫn tốn điện hơn hình nền tĩnh rất nhiều.

Màn hình khóa hiển thị một khung hình tĩnh của hình nền video, giống như cách nó hiển thị một khung hình tĩnh của một GIF động.

## Intro và các vòng lặp

Một theme có thể cung cấp cho một hình nền tĩnh hai loại video đi kèm. Cả hai đều không xuất hiện trong trình chọn hình nền.

| | Intro | Loop |
| --- | --- | --- |
| Nó là gì | Một video ngắn phát một lần, sau đó quay lại hình tĩnh | Một phiên bản nhẹ nhàng của cùng một hình ảnh cứ chuyển động mãi, được hiển thị thay cho hình tĩnh |
| Tệp cho `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Khi nào nó phát | Lúc khởi động, khi chuyển sang một theme có hình nền đó được chọn và khi chọn hình nền đó. Không phát khi làm mới một theme. | Mọi lúc, sau intro nếu có. Khi dùng pin, hình tĩnh sẽ được hiển thị thay thế và vòng lặp sẽ quay lại khi bạn cắm sạc. |

Việc chọn _Appearance > Animations Off_ sẽ tắt cả intro lẫn các vòng lặp, và Omarchy thực hiện điều này theo mặc định trong một VM. Để chỉ tắt intro, hãy chạy `omarchy theme bg intro toggle`.
