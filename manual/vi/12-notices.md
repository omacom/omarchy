# Thông báo & Mẩu nhắc

Thông báo từ các ứng dụng và từ chính Omarchy xuất hiện ở góc trên bên phải của màn hình đang được tập trung. Mẩu nhắc là những thông báo bạn tự yêu cầu bằng phím tắt: ngày và giờ, trạng thái pin và thời tiết hiện tại.

## Thông báo

Thông báo từ cùng một ứng dụng hoặc trang web xếp chồng thành một bộ bài, vì vậy một kênh Slack nói nhiều sẽ không đẩy thông báo lỗi bản dựng của bạn khỏi màn hình. Di chuột lên một bộ bài để xòe nó ra; không có gì mới trượt vào dưới con trỏ của bạn trong khi bạn đang đọc. Nhấp vào một thẻ để nhảy đến nơi nó xuất phát. Nhấp chuột phải, nhấp chuột giữa hoặc nhấn ✕ để bỏ qua nó.

Các thẻ cung cấp những gì chúng mang theo: _Sao chép mã_ cho các mã xác minh (được giữ ngoài [lịch sử clipboard](11-unified-clipboard-history.md) và bị xóa sau một phút), cùng với bất kỳ nút nào ứng dụng cung cấp. Các liên kết trong văn bản của thông báo sẽ mở khi được nhấp vào.

### Phím tắt thông báo

| Hotkey | Function |
| --- | --- |
| `Super + ,` | Bỏ qua thông báo mới nhất, hoặc mở thứ nó trỏ đến khi nó cung cấp tùy chọn đó |
| `Super + Alt + ,` | Chỉ bỏ qua thông báo cuối cùng |
| `Super + Shift + ,` | Bỏ qua tất cả |
| `Super + Shift + Alt + ,` | Mở lịch sử |
| `Super + Ctrl + ,` | Điều khiển thông báo bằng bàn phím |
| `Super + Ctrl + Alt + ,` | Tắt tiếng thông báo, hoặc ngừng tắt tiếng chúng |

`Super + Ctrl + ,` cho phép bạn dùng thông báo mà không cần chuột. Thông báo mới nhất được chọn và các nút của nó được đánh số: nhấn một số để dùng một nút, `Return` để nhấp vào thông báo, `↑` và `↓` để di chuyển giữa các thông báo, `Delete` để bỏ qua một thông báo, và `Esc` để trả lại bàn phím. Nó cũng tự buông ra sau vài giây không hoạt động.

### Tắt tiếng thông báo

`Super + Ctrl + Alt + ,` tắt tiếng thông báo (không làm phiền). Không có gì bật lên khi chế độ này đang bật, và biểu tượng chuông bị gạch chéo nằm trên thanh trên cùng để nhắc bạn vì sao màn hình nền đã trở nên yên lặng. Nó cũng nằm dưới _Trigger > Toggle_ trong menu Omarchy, cùng với các [nút chuyển đổi](16-toggles-idle-screensaver.md) khác.

Ba loại tin nhắn vẫn lọt qua được: xác nhận của chính Omarchy cho việc bạn vừa làm ("Theme changed", "Screenshot saved"), cảnh báo nghiêm trọng gửi từ dòng lệnh, và mã xác minh. Các ứng dụng trò chuyện đánh dấu mọi thứ là nghiêm trọng để ép đường chen lên trước mặt bạn thì không đủ điều kiện.

Thông báo cũng bị giữ lại theo cách tương tự khi một cửa sổ đang ở chế độ toàn màn hình trên màn hình đó, vì vậy một trò chơi hay một video sẽ không bị gián đoạn.

Tuy nhiên, không có gì bị mất. Đưa vài thông báo cuối cùng trở lại màn hình, dù có bị giữ lại hay không, bằng `Super + Shift + Alt + ,`. Lịch sử được giữ trong một ngày.

## Mẩu nhắc bằng phím tắt

### Ngày & Giờ

`Super + Ctrl + Alt + T`

![Một mẩu nhắc hiển thị thứ, giờ, ngày và số tuần](images/notice-datetime.webp)

### Thời tiết

`Super + Ctrl + Alt + W`

![Một mẩu nhắc thời tiết với nhiệt độ hiện tại, gió, độ ẩm và dự báo ba ngày](images/notice-weather.webp)

Vị trí được phát hiện từ địa chỉ IP của bạn, thường là đủ gần, nhưng không phải lúc nào cũng vậy. Bạn có thể ghim nó xuống bằng `omarchy weather location --set Malibu`, hoặc chính xác về nó bằng cách thêm tọa độ: `omarchy weather location --set Malibu 34.0259,-118.7798`. Chạy `omarchy weather location` riêng lẻ để xem nó nghĩ bạn đang ở đâu, và `--clear` để quay lại chế độ phát hiện tự động.

Đơn vị (°C hoặc °F) tuân theo quốc gia của địa điểm đã ghim khi một địa điểm được lưu, và việc chọn một gợi ý tìm kiếm sẽ lưu quốc gia của nó cho bạn. Từ terminal, hãy truyền mã quốc gia hai chữ cái: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` giữ Melbourne ở °C ngay cả khi ngôn ngữ hệ thống của bạn là tiếng Anh Mỹ. Khi không có quốc gia đã lưu, đơn vị tuân theo quốc gia mà dịch vụ thời tiết báo cáo, sau đó là ngôn ngữ và định dạng của hệ thống của bạn.

### Pin

`Super + Ctrl + Alt + B`

![Một mẩu nhắc hiển thị phần trăm pin, thời gian đến khi sạc đầy và mức tiêu thụ điện](images/notice-battery.webp)
