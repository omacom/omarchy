# Hình nền

Mỗi theme đều đi kèm bộ hình nền riêng. Nhấn `Super + Ctrl + W` để chọn giữa các hình nền dành cho theme hiện tại của bạn. Theme nào không có hình nền riêng sẽ được tạo một hình nền từ màu sắc của nó: logo Omarchy với màu nhấn của theme trên màu nền của nó.

## Thêm hình nền của riêng bạn

Hình nền bổ sung được lưu theo từng theme, vì vậy hình nền bạn thêm chỉ xuất hiện cùng theme mà bạn đã thêm nó vào. Để thêm một hình nền:

1. Vào _Appearance > Background > Install_ trong menu Omarchy (`Super + Space`). Thao tác này sẽ mở thư mục nơi lưu trữ hình nền cho theme hiện tại của bạn.
2. Nhấn `Super + Shift + F` để mở một trình quản lý file khác, tìm hình nền của bạn và sao chép nó sang.
3. Nhấn `Super + Ctrl + W`, và nó sẽ xuất hiện trong các lựa chọn.

Việc thêm hình nền của riêng bạn vào một theme trước đó không có hình nền nào sẽ thay thế hình nền logo được vẽ ra.

Bạn có thể tìm thấy một bộ sưu tập khổng lồ các hình nền tuyển chọn tuyệt vời tại [dharmx/walls](https://github.com/dharmx/walls).

## Hình nền video

Hình nền cũng có thể là video chứ không chỉ là hình ảnh tĩnh. Thả một file `mp4`, `m4v`, `mov`, `webm`, `mkv`, hoặc `avi` vào cùng thư mục và nó sẽ xuất hiện cùng với các hình ảnh.

Video được phát bởi công cụ hình nền OWE. Nó giải mã video một lần cho tất cả màn hình, phát âm thanh của video qua thiết bị xuất âm thanh mặc định, và dừng phát bất cứ khi nào không có gì có thể nhìn thấy nó. Hình nền video vẫn tốn nhiều năng lượng hơn hẳn hình nền tĩnh.

Màn hình khóa hiển thị một khung hình tĩnh của hình nền video, giống như cách nó hiển thị một khung hình tĩnh của ảnh GIF động.

## Video mở đầu và video lặp

Một theme có thể cung cấp cho một hình nền tĩnh hai loại video đi kèm. Cả hai đều không xuất hiện trong bộ chọn hình nền.

| | Mở đầu | Lặp |
| --- | --- | --- |
| Nó là gì | Một video ngắn phát một lần, sau đó quay lại hình tĩnh | Một phiên bản yên tĩnh của cùng một bức hình nhưng liên tục chuyển động, được hiển thị thay cho hình tĩnh |
| File cho `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Khi nào phát | Khi khởi động, khi chuyển sang một theme đã chọn hình nền đó, và khi chọn hình nền đó. Không phát khi làm mới một theme. | Mọi lúc, sau video mở đầu nếu có. Khi dùng pin, hình tĩnh sẽ hiển thị thay vào đó, và video lặp sẽ quay lại khi bạn cắm sạc. |

Việc chọn _Appearance > Animations Off_ sẽ tắt cả video mở đầu lẫn video lặp, và Omarchy thực hiện điều này theo mặc định trong VM. Để chỉ tắt video mở đầu, hãy chạy `omarchy theme bg intro toggle`.
