# Mạng

Để kết nối Wi-Fi, hãy nhấp vào biểu tượng mạng trong [thanh trên cùng](09-the-top-bar.md) hoặc nhấn `Super + Ctrl + N`. Bảng đó quét các mạng Wi-Fi, hiển thị cường độ tín hiệu và kết nối. Ethernet thì chẳng cần làm gì cả: cắm vào là hoạt động.

Nếu bạn muốn ở trong terminal hơn, `nmtui` cung cấp cho bạn các điều khiển tương tự, và cũng có một nhóm lệnh `omarchy network` nữa, được trình bày [bên dưới](#networking-from-the-terminal). Đằng sau tất cả là NetworkManager, dịch vụ mạng tiêu chuẩn của Linux.

## Đăng nhập vào Wi-Fi của khách sạn và sân bay

Khách sạn, sân bay và quán cà phê thường cho phép bạn tham gia mạng Wi-Fi của họ nhưng chặn internet cho đến khi bạn đã đăng nhập hoặc chấp nhận các điều khoản của họ trên một trang web. Omarchy sẽ nhận biết khi một mạng làm điều này.

1. Kết nối vào mạng như bình thường từ bảng mạng (`Super + Ctrl + N`).
2. Mạng được đánh dấu là _Sign-in required_, và bảng hiển thị nút _Sign into network_. Hãy nhấp vào nút đó.
3. Trang đăng nhập của mạng sẽ mở trong một cửa sổ nổi nhỏ. Đăng nhập hoặc chấp nhận các điều khoản.
4. Cửa sổ sẽ tự đóng khi bạn đã trực tuyến.

Nếu bạn dùng nút thoát [Tailscale](#tailscale), Omarchy sẽ tạm dừng nó trong khi bạn đăng nhập, vì trang đăng nhập không thể truy cập được qua đường hầm, và bật lại đúng nút thoát đó khi bạn đã trực tuyến. Một thông báo sẽ cho bạn biết khi nó thực hiện cả hai việc.

Nếu bảng hiển thị _Limited internet access_ thì thay vào đó, mạng không có trang đăng nhập nào để cung cấp. Mạng đã kết nối, nhưng internet đằng sau nó không phản hồi.

## Chia sẻ Wi-Fi của bạn

Thay vì đọc to một mật khẩu dài, hãy chạy _Setup > Network > QR Code_ trong menu của Omarchy (`Super + Space`) trong khi bạn đang dùng Wi-Fi. Thao tác đó hiển thị một mã QR trên màn hình mà bất kỳ camera điện thoại nào cũng có thể quét để tham gia. Đó là một trong những thứ bạn sẽ dùng nhiều hơn bạn nghĩ một khi bạn biết nó ở đó.

Nếu bạn thực sự cần chính mật khẩu, `omarchy network password <interface>` sẽ in nó ra.

## Wi-Fi của nơi làm việc và trường đại học

Đối với eduroam hoặc Wi-Fi nơi làm việc, hãy làm theo hướng dẫn thiết lập cho Linux của tổ chức của bạn. Sử dụng hồ sơ kết nối mà nó cung cấp, hoặc cấu hình phương thức xác thực, chứng chỉ đáng tin cậy và tên máy chủ mà nó chỉ định trong NetworkManager.

Bảng mạng của Omarchy và lệnh Wi-Fi của nó có thể tạo hồ sơ PEAP/MSCHAPv2 từ tên người dùng và cụm mật khẩu. Cả hai đều để trống cài đặt chứng chỉ máy chủ, vì vậy máy tính của bạn không thể xác minh mạng thuộc về tổ chức của bạn.

## Các mạng ẩn

Một mạng không phát tên của nó sẽ không xuất hiện trong danh sách, vì vậy bạn tham gia theo tên từ terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Nếu được nhắc, hãy nhập mật khẩu Wi-Fi. NetworkManager sẽ lưu kết nối cho lần sau.

## IP tĩnh trên Ethernet

Ethernet nhận địa chỉ của nó tự động. Nếu bạn cần một địa chỉ cố định, chẳng hạn cho một máy chủ hoặc một mạng không có DHCP, hãy đặt nó từ terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` khôi phục định địa chỉ tự động, và `omarchy network ethernet status` hiển thị tốc độ liên kết và địa chỉ hiện tại. Nếu bạn đặt DNS bằng `--dns`, hồ sơ có dây sẽ giữ cài đặt đó. Để khôi phục DNS tự động trên toàn hệ thống, hãy chọn _Setup > Network > DNS > DHCP_.

## Mạng từ terminal

Mọi thứ bảng mạng làm đều có một lệnh, đó cũng là thứ agent của bạn sử dụng:

| Lệnh | Nó làm gì |
| --- | --- |
| `omarchy network wifi status` | Radio, kết nối, tín hiệu, băng tần và IP |
| `omarchy network wifi list --rescan` | Các mạng lân cận (`--known` cho các mạng đã lưu) |
| `omarchy network wifi connect <ssid>` | Tham gia một mạng |
| `omarchy network wifi disconnect` | Rời khỏi mạng hiện tại |
| `omarchy network wifi forget <ssid>` | Xóa một mạng đã lưu |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Các giao diện có dây, tốc độ liên kết và IP |
| `omarchy network ethernet static`, `dhcp` | Địa chỉ cố định hoặc tự động |

Thêm `--json` vào hầu hết các lệnh trong số đó để có đầu ra mà một script có thể đọc.

## DNS

Omarchy sử dụng bất kỳ DNS nào mạng của bạn cấp qua DHCP. Bạn có thể ghi đè điều đó cho toàn bộ máy trong _Setup > Network > DNS_, nơi Cloudflare và Google chỉ cách một cú nhấp chuột. Chọn _Custom_ để nhập các máy chủ của riêng bạn.

Từ terminal, `omarchy dns` in ra nhà cung cấp hiện tại và `omarchy dns Cloudflare` đặt một nhà cung cấp.

## Gắn chặt băng tần Wi-Fi

Nếu router của bạn đặt 2.4GHz, 5GHz và 6GHz trên cùng một tên mạng, laptop của bạn đôi khi sẽ bám vào băng tần chậm. `omarchy network band` hiển thị bạn đang ở băng tần nào, và `omarchy network band 5` gắn chặt vào băng tần đó. Dùng `auto` để để nó lựa chọn lại.

Điều này gắn chặt băng tần chứ không phải một điểm truy cập cụ thể, vì vậy bạn vẫn chuyển vùng bình thường giữa các AP.

## Tốc độ nhanh đến mức nào?

_Trigger > Speed Test > Network Speed Test_ đo tốc độ tải lên và tải xuống thực tế của bạn bằng một cặp đồng hồ đo. Từ terminal nó là `omarchy network speedtest down` hoặc `up`. Nó đo với dịch vụ của chính Omarchy và chỉ tính các lần truyền kiểm tra của chính nó, vì vậy các lượt tải xuống khác đang chạy cùng lúc có thể làm chậm kết quả nhưng không được cộng vào đó. (Có một kiểm tra tốc độ đĩa nằm cạnh nó trong menu đó, nếu bạn đang đo điểm nghẽn còn lại.)

## Đổi tên máy tính của bạn

Tên máy tính của bạn là thứ các máy khác nhìn thấy trên mạng và trong Tailscale. Bạn đã chọn nó trong khi thiết lập, và bạn thay đổi nó bằng _Setup > Network > Hostname_ trong menu của Omarchy, hoặc `omarchy setup hostname workshop` trong terminal.

Một tên có thể dùng chữ cái, số và dấu gạch nối, tối đa 63 ký tự, và không thể bắt đầu hoặc kết thúc bằng dấu gạch nối.

## Tường lửa

Tường lửa được bật theo mặc định và chặn tất cả lưu lượng đến, với một ngoại lệ: cổng 53317, vì vậy LocalSend file sharing (xem [GUI](20-guis.md)) hoạt động ngay lập tức.

SSH, để đăng nhập vào máy này từ xa, tắt cho đến khi bạn bật nó bằng _Setup > Security > SSH > Allow SSH Logins_, thao tác này khởi động dịch vụ, mở cổng 22 được giới hạn tốc độ chống brute force, và ủy quyền một khóa. Docker cũng bị khóa chặt, vì vậy các container không thể vô tình phơi bày mình ra thế giới. Xem [bảo mật](49-security.md#the-firewall) để biết toàn bộ câu chuyện.

## Tailscale

[Tailscale](https://tailscale.com/) là một mesh VPN giúp việc tiếp cận tất cả máy tính và máy chủ của bạn qua internet trở nên đơn giản và an toàn. Cài đặt nó bằng _Install > Service > Tailscale_.

Điều đó cung cấp cho bạn một bảng Tailscale trong thanh trên cùng, bảng này kết nối và ngắt kết nối tailnet của bạn (tên Tailscale gọi mạng riêng các máy của bạn), chuyển đổi tài khoản và chọn một nút thoát. Cả máy của chính bạn và các vùng Mullvad đều xuất hiện trong danh sách đó.

Bảng cũng duyệt các máy của bạn, và đó là nơi Taildrop, tính năng gửi tệp của Tailscale, nằm:

| Phím | Trên máy đã chọn |
| --- | --- |
| `s` | Gửi tệp cho nó |
| `c` | Sao chép IP của nó |
| `n` | Sao chép tên của nó |
| `d` | Sao chép tên DNS đầy đủ của nó |

Tương đương trong terminal là `omarchy tailscale send <machine> [file...]`. Các tệp gửi cho bạn sẽ tự động đến `~/Downloads`, và thông báo báo tin tệp đến sẽ chờ cho đến khi bạn nhấp để mở nó hoặc loại bỏ nó, vì vậy một tệp xuất hiện trong khi bạn vắng mặt vẫn ở đó khi bạn quay lại.

Việc cài đặt nó cũng thêm một ứng dụng web cho bảng điều khiển quản trị Tailscale.

### Tiếp cận một tailnet khác

Tailscale chỉ ở trên một tailnet tại một thời điểm, vì vậy việc tiếp cận các máy ở nơi làm việc từ tailnet tại nhà của bạn có nghĩa là phải chuyển qua chuyển lại. Một cầu nối giúp bạn khỏi phải làm điều đó. Chọn kết nối còn lại trong bảng Tailscale và nhấn `b` (hoặc nút cầu nối của nó), đăng nhập vào nó trong trình duyệt, và các máy của nó trả lời qua ssh tại `<machine>.<tailnet>.local` trong khi Tailscale vẫn ở nguyên vị trí:

```
ssh server.example.com.local
```

Điều đó bao gồm mọi thứ đi qua ssh, như git, rsync, scp và các terminal từ xa. Các remote Git như `https://server.example.com/app.git` cũng hoạt động, trên cổng tiêu chuẩn. Các trang web của nó mở trong Chromium, Chrome và Brave bằng tên riêng của chúng, như `https://server.example.com` hoặc tên `ts.net` của máy, một khi trình duyệt khởi động lại sau khi tạo cầu nối, điều mà Omarchy đề nghị làm cho bạn. Trong khi cầu nối ngừng hoạt động, các trang đó kết nối trực tiếp, vì vậy chúng vẫn mở khi chính Tailscale ở trên tailnet đó. Cầu nối xuất hiện trong tailnet còn lại dưới dạng một máy của riêng nó, được đặt tên theo máy này với `-bridge` ở cuối, và nó khởi động lại tại mỗi lần đăng nhập cho đến khi bạn nhấn `b` một lần nữa. Thao tác đó đăng xuất nó, điều này để nó trong danh sách máy của tailnet còn lại dưới dạng ngoại tuyến cho đến khi ai đó xóa nó trong bảng điều khiển quản trị. Các máy của nó cũng xuất hiện dưới Machines trong bảng, theo tên ssh tiếp cận chúng, và Taildrop hoạt động với các thiết bị của chính bạn ở đó theo cả hai chiều: gửi tệp cho chúng từ bảng, và những gì chúng gửi cho cầu nối sẽ đến `~/Downloads` như bất kỳ tệp nào khác. Tương đương trong terminal là `omarchy tailscale bridge add|remove|list`.

## Các VPN khác

Tailscale và NordVPN có trình cài đặt trong _Install > Service_ (xem [các ứng dụng và dịch vụ thương mại](22-commercial-apps-services.md)). Đối với VPN mà nhà tuyển dụng hoặc nhà cung cấp của bạn giao cho bạn dưới dạng tệp cấu hình, bạn sử dụng NetworkManager trực tiếp từ terminal. Bảng mạng không liệt kê các kết nối VPN, vì vậy việc bật và tắt chúng cũng diễn ra ở đó.

**WireGuard** không cần cài đặt gì. Với tệp `.conf` bạn được cấp:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Kết nối được đặt tên theo tệp. NetworkManager bật kết nối tự động cho đường hầm đã nhập. Đối với một kết nối bạn muốn khởi động bằng tay, chạy `nmcli connection modify work connection.autoconnect no`. Giữ tệp cấu hình gốc ở nơi riêng tư vì nó chứa khóa riêng của bạn.

**OpenVPN** cần plugin của NetworkManager trước, plugin này không được cài sẵn:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` nhắc nhập tên người dùng và mật khẩu nếu VPN muốn chúng. `nmtui` cũng có thể bật hoặc tắt một trong hai loại, trong _Activate a connection_.

## Khi nó ngừng hoạt động

Trước khi khởi động lại, hãy thử khởi động lại riêng phần gây lỗi: _Update > Hardware > Wi-Fi_ trong menu của Omarchy. Xem [khắc phục sự cố](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Để kiểm tra xem phần cứng Wi-Fi và Bluetooth có hoạt động chút nào không, hãy chạy `omarchy rollcall`. Xem [tất cả phần cứng của tôi có đang hoạt động không?](50-troubleshooting.md#is-all-my-hardware-working).
