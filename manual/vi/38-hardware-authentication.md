# Xác thực phần cứng

Bạn không cần phải nhập mật khẩu mỗi lần. Omarchy có thể xác thực bạn bằng cảm biến vân tay của laptop hoặc khóa bảo mật FIDO2. Cả hai đều được thiết lập từ menu Omarchy (`Super + Space`).

| | Vân tay | Khóa FIDO2 |
| --- | --- | --- |
| Mở khóa từ màn hình khóa | Có | Không |
| `sudo` trong terminal | Có | Có |
| Lời nhắc ủy quyền hệ thống | Có | Có |

### Xác thực vân tay

Chạy _Cài đặt > Bảo mật > Vân tay_ trong menu Omarchy. Thao tác đó mở một hình vân tay toàn màn hình sẽ được tô đầy dần khi bạn chạm vào cảm biến. Ở phía sau, Omarchy cài đặt gói vân tay, thu thập dấu vân tay của bạn và xác minh nó.

Từ đó trở đi, bạn có thể dùng vân tay để mở khóa từ màn hình khóa (màn hình khóa mà bạn có thể kích hoạt bằng `Super + Ctrl + L`), vào chế độ sudo và ủy quyền các lời nhắc hệ thống.

Một vài điều cần biết:

- Sau khi màn hình khóa đã tắt màn hình, cảm biến sẽ nghỉ để tiết kiệm điện, vì vậy hãy đánh thức màn hình bằng bất kỳ phím nào hoặc bàn di chuột trước khi chạm vào nó.
- Khi nắp laptop của bạn đóng, lời nhắc vân tay sẽ tự động bị bỏ qua, vì vậy bạn chuyển thẳng đến lời nhắc mật khẩu thay vì phải chờ một cảm biến mà bạn không thể chạm tới.
- Nếu bạn cần làm việc trên một bàn phím ngoài không có cảm biến, hãy nhấn `Ctrl + C` khi `sudo` yêu cầu vân tay của bạn.

Xóa xác thực vân tay bằng _Gỡ bỏ > Bảo mật > Vân tay_.

### Xác thực FIDO2

Nếu bạn đang dùng một thiết bị FIDO2, hãy thiết lập nó bằng _Cài đặt > Bảo mật > Khóa bảo mật_. Nó bao gồm `sudo` và các lời nhắc ủy quyền hệ thống, nhưng không bao gồm việc mở khóa máy tính của bạn.

Xóa nó bằng _Gỡ bỏ > Bảo mật > Khóa bảo mật_.
