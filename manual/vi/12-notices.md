# Thông báo & Nhắc nhở

Thông báo từ các ứng dụng và từ chính Omarchy xuất hiện ở góc trên bên phải của màn hình đang được tập trung, trừ khi theme của bạn đặt chúng ở vị trí khác. Nhắc nhở là thông báo bạn yêu cầu bằng phím nóng: ngày và giờ, trạng thái pin, và thời tiết hiện tại.

## Thông báo

Thông báo từ cùng một ứng dụng hoặc trang web sẽ xếp chồng thành một bộ, vì vậy một kênh Slack nói nhiều cũng không đẩy thông báo lỗi build của bạn khỏi màn hình. Di chuột lên một bộ để xòe nó ra; không có gì mới trượt vào dưới con trỏ trong lúc bạn đang đọc. Nhấn vào một thẻ để chuyển tới nơi nó xuất phát. Nhấn chuột phải, nhấn chuột giữa, hoặc nhấn ✕ để bỏ qua nó.

Các thẻ cung cấp những gì chúng mang theo: _Copy code_ cho mã xác minh (được giữ ngoài [lịch sử clipboard](11-unified-clipboard-history.md) và bị xóa sau một phút), cùng với bất kỳ nút nào mà ứng dụng cung cấp. Liên kết trong nội dung của thông báo sẽ mở ra khi được nhấn.

### Phím nóng thông báo

| Phím nóng | Chức năng |
| --- | --- |
| `Super + ,` | Bỏ qua thông báo mới nhất, hoặc mở thứ nó trỏ tới khi nó cung cấp lựa chọn đó |
| `Super + Alt + ,` | Chỉ bỏ qua thông báo cuối cùng |
| `Super + Shift + ,` | Bỏ qua tất cả |
| `Super + Shift + Alt + ,` | Mở lịch sử |
| `Super + Ctrl + ,` | Điều khiển thông báo bằng bàn phím |
| `Super + Ctrl + Alt + ,` | Tắt tiếng thông báo, hoặc ngừng tắt tiếng |

`Super + Ctrl + ,` cho phép bạn dùng thông báo mà không cần chuột. Thông báo mới nhất được chọn và các nút của nó được đánh số: nhấn một số để dùng nút tương ứng, `Return` để nhấn vào thông báo, `↑` và `↓` để di chuyển giữa các thông báo, `Delete` để bỏ qua một thông báo, và `Esc` để trả lại bàn phím. Nó cũng tự kết thúc sau vài giây không hoạt động.

### Tắt tiếng thông báo

`Super + Ctrl + Alt + ,` tắt tiếng thông báo (không làm phiền). Không có gì bật lên khi chế độ này đang bật, và biểu tượng chuông bị gạch chéo nằm trên thanh trên cùng để nhắc bạn vì sao desktop lại yên tĩnh như vậy. Nó cũng nằm dưới _Trigger > Toggle_ trong menu Omarchy, cùng với các [công tắc bật/tắt](16-toggles-idle-screensaver.md) khác.

Có ba loại tin nhắn vẫn được phép lọt qua: xác nhận của chính Omarchy cho việc bạn vừa làm ("Theme changed", "Screenshot saved"), cảnh báo nghiêm trọng gửi từ dòng lệnh, và mã xác minh. Các ứng dụng trò chuyện đánh dấu mọi thứ là nghiêm trọng để ép đường chen lên trước mặt bạn thì không đạt tiêu chuẩn đó.

Thông báo cũng bị giữ lại theo cách tương tự khi một cửa sổ đang ở chế độ toàn màn hình trên màn hình đó, vì vậy một trò chơi hay một video sẽ không bị ngắt quãng.

Tuy nhiên, không có gì bị mất. Đưa vài thông báo gần nhất trở lại màn hình, dù bị giữ lại hay không, bằng `Super + Shift + Alt + ,`. Lịch sử được giữ trong một ngày.

## Nhắc nhở bằng phím nóng

### Ngày & Giờ

`Super + Ctrl + Alt + T`

![Một nhắc nhở hiển thị thứ, giờ, ngày tháng và số tuần](images/notice-datetime.webp)

### Thời tiết

`Super + Ctrl + Alt + W`

![Một nhắc nhở thời tiết với nhiệt độ hiện tại, gió, độ ẩm và dự báo ba ngày](images/notice-weather.webp)

Vị trí được phát hiện từ địa chỉ IP của bạn, thường đủ gần với thực tế, nhưng không phải lúc nào cũng vậy. Bạn có thể ghim nó lại bằng `omarchy weather location --set Malibu`, hoặc chính xác hơn bằng cách thêm tọa độ: `omarchy weather location --set Malibu 34.0259,-118.7798`. Chạy `omarchy weather location` một mình để xem nó nghĩ bạn đang ở đâu, và `--clear` để quay lại chế độ tự động phát hiện.

Đơn vị (°C hoặc °F) tuân theo quốc gia của địa điểm đã ghim khi có một địa điểm được lưu, và việc chọn một gợi ý tìm kiếm sẽ lưu quốc gia của nó cho bạn. Từ terminal, hãy truyền mã quốc gia gồm hai chữ cái: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` giữ Melbourne ở °C ngay cả khi ngôn ngữ hệ thống của bạn là tiếng Anh Mỹ. Khi không có quốc gia đã lưu, đơn vị sẽ tuân theo quốc gia mà dịch vụ thời tiết báo cáo, rồi đến ngôn ngữ và định dạng của hệ thống của bạn.

### Pin

`Super + Ctrl + Alt + B`

![Một nhắc nhở hiển thị phần trăm pin, thời gian tới khi đầy và mức tiêu thụ điện](images/notice-battery.webp)
