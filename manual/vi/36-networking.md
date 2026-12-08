# Mạng

Để vào Wi-Fi, hãy nhấp vào biểu tượng mạng trên [thanh trên cùng](09-the-top-bar.md) hoặc nhấn `Super + Ctrl + N`. Bảng đó quét các mạng Wi-Fi, hiển thị cường độ tín hiệu và kết nối. Ethernet thì chẳng cần gì cả: cứ cắm vào là dùng được.

Nếu bạn thích ở lại trong terminal hơn, `nmtui` cho bạn các điều khiển tương tự, và cũng có nhóm lệnh `omarchy network`, được trình bày [bên dưới](#networking-from-the-terminal). Đằng sau tất cả là NetworkManager, dịch vụ mạng Linux tiêu chuẩn.

## Đăng nhập vào Wi-Fi khách sạn và sân bay

Khách sạn, sân bay và quán cà phê thường cho bạn tham gia Wi-Fi của họ nhưng chặn internet cho đến khi bạn đăng nhập hoặc chấp nhận điều khoản của họ trên một trang web. Omarchy nhận ra khi một mạng làm như vậy.

1. Kết nối vào mạng như bình thường từ bảng mạng (`Super + Ctrl + N`).
2. Mạng được đánh dấu _Sign-in required_, và bảng hiển thị nút _Sign into network_. Hãy nhấp vào đó.
3. Trang đăng nhập của mạng mở ra trong một cửa sổ nổi nhỏ. Hãy đăng nhập hoặc chấp nhận các điều khoản.
4. Cửa sổ tự đóng lại khi bạn đã trực tuyến.

Nếu bạn dùng exit node của [Tailscale](#tailscale), Omarchy tạm dừng nó trong lúc bạn đăng nhập, vì không thể tới được trang đăng nhập qua đường hầm, và bật lại đúng exit node đó khi bạn đã trực tuyến. Một thông báo cho bạn biết mỗi lần nó làm cả hai việc này.

Nếu thay vào đó bảng báo _Limited internet access_, mạng không có trang đăng nhập nào để đưa ra. Mạng đã kết nối, nhưng internet phía sau nó không trả lời.

## Chia sẻ Wi-Fi của bạn

Thay vì đọc to một mật khẩu dài, hãy chạy _Setup > Network > QR Code_ trong menu Omarchy (`Super + Space`) trong lúc bạn đang dùng Wi-Fi. Thao tác đó đưa một mã QR lên màn hình mà bất kỳ camera điện thoại nào cũng có thể quét để tham gia. Đây là một trong những thứ bạn sẽ dùng nhiều hơn bạn tưởng một khi đã biết nó có ở đó.

Nếu bạn thực sự cần chính mật khẩu, `omarchy network password <interface>` sẽ in nó ra.

## Wi-Fi nơi làm việc và trường đại học

Đối với eduroam hoặc Wi-Fi nơi làm việc, hãy làm theo hướng dẫn cài đặt Linux của tổ chức của bạn. Dùng hồ sơ kết nối mà tổ chức cung cấp, hoặc cấu hình phương thức xác thực, chứng chỉ đáng tin cậy và tên máy chủ mà tổ chức chỉ định trong NetworkManager.

Bảng mạng của Omarchy và lệnh Wi-Fi của nó có thể tạo một hồ sơ PEAP/MSCHAPv2 từ tên người dùng và cụm mật khẩu. Cả hai đều để trống phần cài đặt chứng chỉ máy chủ, vì vậy máy tính của bạn không thể xác minh mạng thuộc về tổ chức của bạn.

## Mạng ẩn

Một mạng không phát tên của nó sẽ không có trong danh sách, vì vậy bạn tham gia nó theo tên từ terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Nếu được hỏi, hãy nhập mật khẩu Wi-Fi. NetworkManager lưu kết nối cho lần sau.

## IP tĩnh trên Ethernet

Ethernet nhận địa chỉ của nó tự động. Nếu bạn cần một địa chỉ cố định, chẳng hạn cho một máy chủ hoặc một mạng không có DHCP, hãy đặt nó từ terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` khôi phục việc cấp địa chỉ tự động, và `omarchy network ethernet status` hiển thị tốc độ liên kết và địa chỉ hiện tại. Nếu bạn đặt DNS bằng `--dns`, hồ sơ có dây sẽ giữ cài đặt đó. Để khôi phục DNS tự động trên toàn hệ thống, hãy chọn _Setup > Network > DNS > DHCP_.

## Dùng mạng từ terminal

Mọi việc bảng mạng làm đều có một lệnh, và đó cũng là thứ agent của bạn dùng:

| Lệnh | Tác dụng |
| --- | --- |
| `omarchy network wifi status` | Bộ thu phát, kết nối, tín hiệu, băng tần và IP |
| `omarchy network wifi list --rescan` | Các mạng ở gần (`--known` cho các mạng đã lưu) |
| `omarchy network wifi connect <ssid>` | Tham gia một mạng |
| `omarchy network wifi disconnect` | Rời khỏi mạng hiện tại |
| `omarchy network wifi forget <ssid>` | Xóa một mạng đã lưu |
| `omarchy network wifi on`, `off`, `toggle` | Bộ thu phát Wi-Fi |
| `omarchy network ethernet status` | Các giao diện có dây, tốc độ liên kết và IP |
| `omarchy network ethernet static`, `dhcp` | Địa chỉ cố định hoặc tự động |

Thêm `--json` vào hầu hết các lệnh đó để có đầu ra mà script có thể đọc được.

## DNS

Omarchy dùng bất kỳ DNS nào mạng của bạn cấp qua DHCP. Bạn có thể ghi đè điều đó cho toàn bộ máy trong _Setup > Network > DNS_, nơi Cloudflare và Google chỉ cách một cú nhấp. Chọn _Custom_ để tự nhập các máy chủ của bạn.

Từ terminal, `omarchy dns` in ra nhà cung cấp hiện tại và `omarchy dns Cloudflare` đặt một nhà cung cấp.

## Ghim băng tần Wi-Fi

Nếu router của bạn đặt 2.4GHz, 5GHz và 6GHz trên cùng một tên mạng, laptop của bạn đôi khi sẽ bám vào băng tần chậm. `omarchy network band` hiển thị bạn đang ở băng tần nào, và `omarchy network band 5` ghim nó lại. Dùng `auto` để nó tự chọn lại.

Cách này ghim băng tần chứ không phải một điểm truy cập cụ thể, vì vậy bạn vẫn chuyển vùng giữa các AP bình thường.

## Nhanh đến mức nào?

_Trigger > Speed Test > Network Speed Test_ đo tốc độ lên và xuống thực tế của bạn bằng một cặp đồng hồ đo. Từ terminal, lệnh đó là `omarchy network speedtest down` hoặc `up`. Nó đo với dịch vụ của chính Omarchy và chỉ tính các lần truyền kiểm tra của chính nó, vì vậy các lượt tải xuống khác đang chạy cùng lúc có thể làm kết quả chậm đi nhưng không được cộng vào đó. (Có một bài kiểm tra tốc độ đĩa nằm ngay cạnh nó trong menu đó, nếu bạn đang đo điểm nghẽn còn lại.)

## Đổi tên máy tính của bạn

Tên máy tính của bạn là thứ các máy khác nhìn thấy trên mạng và trong Tailscale. Bạn đã chọn nó trong lúc cài đặt, và bạn thay đổi nó bằng _Setup > Network > Hostname_ trong menu Omarchy, hoặc `omarchy setup hostname workshop` trong terminal.

Một cái tên có thể dùng chữ cái, số và dấu gạch nối, tối đa 63 ký tự, và không thể bắt đầu hoặc kết thúc bằng dấu gạch nối.

## Tường lửa

Tường lửa được bật theo mặc định và chặn mọi lưu lượng đến, với một ngoại lệ: cổng 53317, để tính năng chia sẻ tệp LocalSend (xem [GUIs](20-guis.md)) hoạt động ngay từ đầu.

SSH, để đăng nhập từ xa vào máy này, bị tắt cho đến khi bạn bật nó bằng _Setup > Security > SSH > Allow SSH Logins_, thao tác này khởi động dịch vụ, mở cổng 22 với giới hạn tốc độ chống brute force, và cấp quyền cho một khóa. Docker cũng bị khóa chặt, để các container không thể vô tình phơi bày mình ra thế giới. Xem [bảo mật](49-security.md#the-firewall) để biết toàn bộ câu chuyện.

## Tailscale

[Tailscale](https://tailscale.com/) là một mesh VPN giúp việc tiếp cận mọi máy tính và máy chủ của bạn qua internet trở nên đơn giản và an toàn. Cài đặt nó bằng _Install > Service > Tailscale_.

Thao tác đó cho bạn một bảng Tailscale trên thanh trên cùng, bảng này kết nối và ngắt kết nối tailnet của bạn (cách Tailscale gọi mạng riêng các máy của bạn), chuyển tài khoản và chọn một exit node. Cả các máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó.

Bảng này cũng duyệt các máy của bạn, và đó là nơi Taildrop, tính năng gửi tệp của Tailscale, nằm:

| Phím | Trên máy đã chọn |
| --- | --- |
| `s` | Gửi tệp cho nó |
| `c` | Sao chép IP của nó |
| `n` | Sao chép tên của nó |
| `d` | Sao chép tên DNS đầy đủ của nó |

Lệnh tương đương trong terminal là `omarchy tailscale send <machine> [file...]`. Các tệp gửi cho bạn tự động nằm trong `~/Downloads`, và thông báo báo có tệp đến sẽ chờ cho đến khi bạn nhấp vào để mở hoặc bỏ qua nó, vì vậy một tệp xuất hiện trong lúc bạn vắng mặt vẫn còn đó khi bạn quay lại.

Việc cài đặt nó cũng thêm một ứng dụng web cho bảng điều khiển quản trị Tailscale.

## Các VPN khác

Tailscale và NordVPN có trình cài đặt trong _Install > Service_ (xem [ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md)). Đối với một VPN mà chủ lao động hoặc nhà cung cấp của bạn đưa cho bạn dưới dạng tệp cấu hình, bạn dùng NetworkManager trực tiếp từ terminal. Bảng mạng không liệt kê các kết nối VPN, vì vậy việc bật và tắt chúng cũng diễn ra ở đó.

**WireGuard** không cần cài đặt gì. Với tệp `.conf` bạn được cấp:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Kết nối được đặt tên theo tệp. NetworkManager bật kết nối tự động cho đường hầm được nhập vào. Đối với một kết nối bạn muốn tự khởi động bằng tay, hãy chạy `nmcli connection modify work connection.autoconnect no`. Giữ tệp cấu hình gốc ở nơi riêng tư vì nó chứa khóa riêng của bạn.

**OpenVPN** cần plugin của NetworkManager trước, plugin này không được cài sẵn:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` hỏi tên người dùng và mật khẩu nếu VPN cần chúng. `nmtui` cũng có thể bật và tắt một trong hai loại, trong _Activate a connection_.

## Khi mạng ngừng hoạt động

Trước khi khởi động lại, hãy thử tự khởi động lại riêng phần đang gây lỗi: _Update > Hardware > Wi-Fi_ trong menu Omarchy. Xem [xử lý sự cố](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Để kiểm tra phần cứng Wi-Fi và Bluetooth có hoạt động chút nào hay không, hãy chạy `omarchy rollcall`. Xem [toàn bộ phần cứng của tôi có đang hoạt động không?](50-troubleshooting.md#is-all-my-hardware-working).
