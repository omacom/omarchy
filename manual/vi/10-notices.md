# Thông báo

Thông báo xuất hiện ở góc trên bên phải của màn hình đang được focus. Bạn cũng có thể nhanh chóng xem ngày giờ, trạng thái pin và thời tiết hiện tại bằng các thông báo bằng phím nóng.

## Các thông báo

Các thông báo từ cùng một ứng dụng hoặc trang web xếp chồng thành một bộ, để một kênh Slack lắm lời không đẩy thông báo build thất bại của bạn khỏi màn hình. Di chuột lên một bộ để xòe nó ra; không có gì mới trượt vào dưới con trỏ trong lúc bạn đang đọc. Nhấp vào một thẻ để nhảy tới nơi nó xuất phát, nhấp chuột phải, nhấp chuột giữa, hoặc nhấn ✕ để bỏ qua nó.

Thẻ cung cấp những gì chúng mang theo: _Copy code_ cho mã xác minh (được giữ ngoài [lịch sử clipboard](08-unified-clipboard-history.md) và bị xóa sau một phút), cùng với bất kỳ nút nào ứng dụng cung cấp. Liên kết trong nội dung của thông báo sẽ mở khi được nhấp.

`Super + ,` bỏ qua thông báo mới nhất, hoặc mở thứ nó trỏ tới khi nó cung cấp tùy chọn đó, `Super + Alt + ,` chỉ bỏ qua thông báo cuối cùng, `Super + Shift + ,` bỏ qua tất cả, và `Super + Shift + Alt + ,` mở lịch sử. Để dùng chúng mà không cần chuột, nhấn `Super + Ctrl + ,`. Thông báo mới nhất được chọn và các nút của nó được đánh số: nhấn một số để dùng một nút, `Enter` để nhấp vào thông báo, `↑` và `↓` để di chuyển giữa các thông báo, `Delete` để bỏ qua một thông báo, và `Esc` để trả lại bàn phím. Nó cũng tự nhả ra sau vài giây không thao tác.

Tắt tiếng thông báo sẽ giữ chúng lại, ngoại trừ các xác nhận của chính Omarchy, cảnh báo khẩn cấp và mã xác minh mà bạn vừa yêu cầu cách đây ít lâu. Thông báo cũng bị giữ lại theo cách tương tự khi một cửa sổ đang ở chế độ fullscreen trên màn hình đó, để một game hoặc một video không bị gián đoạn. Đưa vài thông báo gần nhất trở lại màn hình, dù bị giữ lại hay không, bằng `Super + Shift + Alt + ,`. Lịch sử được giữ trong một ngày.

## Thông báo bằng phím nóng

### Ngày & Giờ

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Thời tiết

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Vị trí được phát hiện từ địa chỉ IP của bạn, thường là đủ gần, nhưng không phải lúc nào cũng vậy. Bạn có thể ghim lại bằng `omarchy weather location --set Malibu`, hoặc chính xác về nó bằng cách thêm tọa độ: `omarchy weather location --set Malibu 34.0259,-118.7798`. Chạy riêng `omarchy weather location` để xem nó nghĩ bạn đang ở đâu, và `--clear` để quay lại chế độ tự động phát hiện.

Đơn vị tuân theo quốc gia của địa điểm đã ghim khi có một quốc gia được lưu, và việc chọn một gợi ý tìm kiếm sẽ lưu quốc gia của nó cho bạn. Từ CLI, truyền một mã hai chữ cái: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` giữ Melbourne ở °C trên một phiên `en_US` ngay cả khi wttr.in không khả dụng. Khi không có quốc gia đã lưu, đơn vị tuân theo quốc gia do wttr.in báo cáo, rồi đến locale của phiên.

### Pin

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
