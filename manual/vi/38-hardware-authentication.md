# Xác thực phần cứng

Bạn không cần phải nhập mật khẩu mỗi lần. Omarchy có thể xác thực bạn bằng cảm biến vân tay trên laptop hoặc khóa bảo mật FIDO2. Cả hai đều được thiết lập từ menu Omarchy (`Super + Space`).

| | Vân tay | Khóa FIDO2 |
| --- | --- | --- |
| Mở khóa từ màn hình khóa | Có | Không |
| `sudo` trong terminal | Có | Có |
| Hộp thoại cấp quyền của hệ thống | Có | Có |

### Xác thực bằng vân tay

Chạy _Setup > Security > Fingerprint_ trong menu Omarchy. Thao tác đó mở ra một hình vân tay toàn màn hình sẽ được tô đầy dần khi bạn chạm vào cảm biến. Ở phía sau, Omarchy cài đặt gói vân tay, thu thập vân tay của bạn và xác minh nó.

Từ đó trở đi, bạn có thể dùng vân tay để mở khóa từ màn hình khóa (bạn có thể kích hoạt bằng `Super + Ctrl + L`), vào chế độ sudo và cấp quyền cho các hộp thoại của hệ thống.

Một vài điều cần biết:

- Khi màn hình khóa đã tắt màn hình, cảm biến sẽ nghỉ để tiết kiệm điện, vì vậy hãy đánh thức màn hình bằng bất kỳ phím nào hoặc bàn di chuột trước khi chạm vào cảm biến.
- Khi nắp laptop đóng, lời nhắc vân tay sẽ tự động bị bỏ qua, vì vậy bạn sẽ đến thẳng lời nhắc nhập mật khẩu thay vì phải chờ một cảm biến mà bạn không thể chạm tới.
- Nếu bạn cần làm việc trên bàn phím ngoài không có cảm biến, hãy nhấn `Ctrl + C` khi `sudo` yêu cầu vân tay của bạn.

Gỡ xác thực bằng vân tay bằng _Remove > Security > Fingerprint_.

### Xác thực FIDO2

Nếu bạn đang dùng thiết bị FIDO2, hãy thiết lập nó bằng _Setup > Security > Fido2_. Nó hỗ trợ `sudo` và các hộp thoại cấp quyền của hệ thống, nhưng không hỗ trợ mở khóa máy tính.

Gỡ nó bằng _Remove > Security > Fido2_.
