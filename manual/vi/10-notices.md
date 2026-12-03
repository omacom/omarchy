# Thông báo

Thông báo hiện ở góc trên bên phải của màn hình đang được focus. Bạn cũng có thể xem nhanh ngày giờ, trạng thái pin và thời tiết hiện tại bằng các thông báo phím tắt.

## Các thông báo

Các thông báo từ cùng một ứng dụng hoặc trang web xếp thành một chồng thẻ, nên một kênh Slack lắm lời sẽ không đẩy thông báo build thất bại của bạn khỏi màn hình. Di chuột lên một chồng để xòe nó ra; không có thông báo mới nào trượt vào dưới con trỏ trong lúc bạn đang đọc. Nhấp vào một thẻ để nhảy tới nơi nó xuất phát, nhấp chuột phải, nhấp chuột giữa, hoặc bấm ✕ để bỏ qua nó.

Các thẻ cung cấp những gì chúng mang theo: _Sao chép mã_ đối với mã xác minh (không lưu vào [lịch sử clipboard](08-unified-clipboard-history.md) và bị xóa sau một phút), cùng với bất kỳ nút nào ứng dụng cung cấp. Liên kết trong nội dung của một thông báo sẽ mở ra khi được nhấp.

`Super + ,` bỏ qua thông báo mới nhất, hoặc mở thứ nó trỏ tới khi nó có tùy chọn đó, `Super + Alt + ,` chỉ bỏ qua thông báo cuối cùng, `Super + Shift + ,` bỏ qua tất cả, và `Super + Shift + Alt + ,` mở lịch sử. Để dùng chúng mà không cần chuột, hãy bấm `Super + Ctrl + ,`. Thông báo mới nhất được chọn và các nút của nó được đánh số: bấm một số để dùng một nút, `Enter` để nhấp vào thông báo, `↑` và `↓` để di chuyển giữa các thông báo, `Delete` để bỏ qua một thông báo, và `Esc` để trả lại bàn phím. Nó cũng tự nhả ra sau vài giây không thao tác.

Tắt tiếng thông báo sẽ giữ chúng lại, ngoại trừ các xác nhận của chính Omarchy, cảnh báo khẩn cấp và mã xác minh mà bạn vừa yêu cầu cách đây ít lâu. Đưa vài thông báo gần nhất trở lại màn hình, dù chúng có bị giữ lại hay không, bằng `Super + Shift + Alt + ,`. Lịch sử được giữ trong một ngày.

## Thông báo bằng phím tắt

### Ngày & Giờ

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Thời tiết

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Vị trí được xác định từ địa chỉ IP của bạn, thường thì đủ gần, nhưng không phải lúc nào cũng vậy. Bạn có thể ghim chặt nó bằng `omarchy weather location --set Malibu`, hoặc cho chính xác luôn bằng cách thêm tọa độ: `omarchy weather location --set Malibu 34.0259,-118.7798`. Chạy `omarchy weather location` riêng để xem nó nghĩ bạn đang ở đâu, và `--clear` để quay lại chế độ tự động phát hiện.

Đơn vị tuân theo quốc gia của địa điểm đã ghim khi có một quốc gia được lưu, và việc chọn một gợi ý tìm kiếm sẽ lưu quốc gia của nó cho bạn. Từ CLI, hãy truyền mã hai chữ cái: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` giữ Melbourne ở °C trên một phiên `en_US` ngay cả khi wttr.in không khả dụng. Khi không có quốc gia đã lưu, đơn vị tuân theo quốc gia mà wttr.in báo cáo, rồi đến locale của phiên.

### Pin

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
