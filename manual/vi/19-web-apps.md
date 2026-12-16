# Ứng dụng web

Một ứng dụng web là một trang web trong cửa sổ không khung riêng của nó, với mục riêng trong menu Omarchy và lưới ứng dụng và, nếu bạn muốn, phím tắt riêng của nó. Nó cho cảm giác như một ứng dụng, nhưng bên dưới vẫn là trình duyệt của bạn. Omarchy đi kèm với một loạt ứng dụng như vậy, và bạn có thể thêm bất kỳ trang web nào.

## Thêm ứng dụng của riêng bạn

Thêm một ứng dụng web bằng _Install > Web App_ trong menu Omarchy (`Super + Space`). Nó sẽ hỏi bạn tên ứng dụng, URL của ứng dụng, và URL của biểu tượng, nếu nó không thể lấy biểu tượng từ chính trang web. Bạn có thể lấy các biểu tượng PNG tuyệt vời cho nhiều ứng dụng web phổ biến trên [Dashboard Icons](https://dashboardicons.com).

Sau đó nó sẽ có thể truy cập được qua menu Omarchy (`Super + Space`). Để gán cho nó một phím tắt, hoặc thay đổi một trong các phím tắt hiện có, hãy đi tới _Setup > Keyboard > Keybindings_.

Nếu bạn muốn gỡ bỏ một ứng dụng web, chỉ cần đi tới _Remove > Web App_ trong menu Omarchy.

Hai điều cần biết:

- Tốt nhất là đăng nhập vào tất cả tài khoản của bạn bằng trình duyệt thông thường trước khi dùng các ứng dụng web. Cửa sổ không khung không hoạt động tốt với 1Password, nên sẽ dễ dàng hơn nếu bạn đã đăng nhập sẵn.
- Khi bạn đang ở trong một ứng dụng web, bạn có thể sao chép URL hiện tại vào clipboard bằng `Alt + Shift + L`.

## Các ứng dụng web được cài sẵn

| Ứng dụng web | Phím tắt | Nó là gì |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` cho một email mới) | Một dịch vụ email là lựa chọn thay thế tuyệt vời cho những người đã chán Gmail, Outlook, hoặc Apple Mail. Nó được tạo bởi [37signals](https://37signals.com/), nơi Omarchy ra đời |
| HEY Calendar | `Super + Shift + C` | Lịch đi kèm với HEY |
| [Basecamp](https://basecamp.com/) | Menu Omarchy | Một dịch vụ quản lý dự án giúp các nhóm nhỏ tiến nhanh hơn, với mọi thứ ở một nơi thay vì một mớ hỗn độn Trello, Slack, Asana, Notion, hay bất cứ thứ gì. Cũng được tạo bởi 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Chat bot AI phổ biến nhất thế giới |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chat bot của xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Một trong những dịch vụ nhắn tin phổ biến nhất thế giới. Nó mở với tiện ích mở rộng WhatsApp Slim của Omarchy, giúp nó tuân theo theme của bạn và thu gọn danh sách trò chuyện khi cửa sổ hẹp |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Menu Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` cho một bài đăng mới) | Nơi tin tức bùng nổ |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Nền tảng video phổ biến nhất thế giới |
| [Netflix](https://www.netflix.com/) | Menu Omarchy | Được bao gồm trên các bản cài đặt mới |
| [Zoom](https://zoom.us/) | Menu Omarchy | Hệ thống trò chuyện video phổ biến nhất được dùng ở Mỹ. Omarchy bao bọc web client của Zoom, và các liên kết cuộc họp Zoom mở thẳng vào đó. Có thể tổ chức các cuộc họp 40 phút mà không cần tài khoản trả phí |
| [Discord](https://discord.com/) | Menu Omarchy | Nơi hầu hết các cộng đồng game và mã nguồn mở tụ tập, bao gồm cả [cộng đồng của chính Omarchy](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) cũng là một ứng dụng web, trên `Super + Shift + M`. Phiên bản China thay các dịch vụ không hoạt động ở Trung Quốc đại lục bằng các dịch vụ địa phương; xem [khởi chạy ứng dụng](10-hotkeys.md#launching-apps).

## Các ứng dụng Microsoft

Chọn _Install > Service > Microsoft_ để thêm Outlook, Word, Excel, PowerPoint, Teams, và OneDrive dưới dạng ứng dụng web. Mỗi ứng dụng có launcher riêng và mở trực tiếp, sử dụng các URL Microsoft 365 thương mại và hồ sơ trình duyệt hiện có của bạn. Chúng mở trong cùng các cửa sổ không khung như các ứng dụng web khác của Omarchy; chúng không cài đặt client Teams for Linux riêng biệt.

Gỡ bỏ gói này bằng _Remove > Services > Microsoft_, hoặc gỡ bỏ từng ứng dụng riêng lẻ bằng _Remove > Web App_. Bạn cũng có thể cài đặt chỉ những ứng dụng bạn muốn qua _Install > Web App_.

### Các đám mây Microsoft khác và hồ sơ công việc

Đối với đám mây chính phủ hoặc đám mây chủ quyền, hãy chỉnh sửa URL trên dòng `Exec=` trong launcher liên quan dưới `~/.local/share/applications/`, chẳng hạn như `Microsoft Teams.desktop`, sử dụng URL do tổ chức của bạn cung cấp. Viết bất kỳ dấu `%` theo nghĩa đen nào trong dòng đó dưới dạng `%%`. Các thay đổi áp dụng vào lần khởi chạy tiếp theo. Chạy lại trình cài đặt gói sẽ thay thế các launcher của nó bằng các URL mặc định.

Để giữ các đăng nhập công việc riêng biệt, hãy thêm một thư mục dữ liệu trình duyệt vào dòng `Exec=` của mỗi launcher:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Thay thư mục ví dụ bằng một đường dẫn tuyệt đối do bạn chọn và sử dụng cùng đường dẫn đó cho cả sáu launcher để chia sẻ các đăng nhập công việc giữa chúng. Các ứng dụng web sử dụng trình duyệt được hỗ trợ đã chọn của Omarchy, dự phòng sang Chrome, rồi Chromium, khi trình duyệt mặc định không được hỗ trợ.
