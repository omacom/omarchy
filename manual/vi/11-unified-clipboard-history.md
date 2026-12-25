# Bảng tạm

Omarchy cung cấp cho bạn một bộ phím tắt bảng tạm dùng được (gần như) ở mọi nơi, bao gồm cả terminal, cùng với một lịch sử bảng tạm lưu giữ cả văn bản và hình ảnh.

| Phím tắt | Chức năng |
| ------- | ----------- |
| `Super + A` | Chọn tất cả |
| `Super + C` | Sao chép |
| `Super + X` | Cắt |
| `Super + V` | Dán |
| `Super + Ctrl + V` | Lịch sử bảng tạm |

Thông thường trên Linux, bạn cần `Ctrl + Shift + C/V` để sao chép và dán trong terminal và `Ctrl + C/V` để làm việc đó ở mọi nơi khác. Thật khó làm quen với điều đó đối với bất kỳ ai không sinh ra và lớn lên cùng Linux! Việc chuyển đổi từ Super sang Ctrl cũng vậy, nếu bạn chuyển đến từ Mac. Các phím tắt hợp nhất giải quyết cả hai vấn đề.

Dùng `Super + A`, sau đó `Super + C` để sao chép mọi thứ trong một trường văn bản đang được tập trung hoặc ứng dụng khác có hỗ trợ `Ctrl + A`. Trong terminal, `Ctrl + A` di chuyển đến đầu dòng lệnh thay vì chọn văn bản của nó.

_Lưu ý rằng hầu hết [các tác nhân lập trình](32-ai.md) sẽ dùng `Ctrl + V` để dán hình ảnh, nhưng dùng `Super + V` để dán văn bản._

### Lịch sử bảng tạm

`Super + Ctrl + V` mở lịch sử bảng tạm, được cung cấp bởi Omarchy shell và hoạt động cho cả văn bản và hình ảnh.

| Phím | Chức năng |
| --- | --- |
| `Return` | Dán mục đó thẳng vào ứng dụng bạn đang ở trước đó |
| `Shift + Return` | Chỉ sao chép nó vào bảng tạm |
| `Alt + Return` | Mở nó |
| `Delete` | Xóa nó khỏi lịch sử |
| `Shift + Delete` | Xóa toàn bộ lịch sử |

![Lịch sử bảng tạm liệt kê các bản sao gần đây cùng với bản xem trước của mục đã chọn](images/clipboard-history.webp)

Bạn cũng có thể tìm kiếm trong lịch sử chỉ bằng cách bắt đầu gõ:

![Lịch sử bảng tạm được thu hẹp còn một mục bằng cách gõ "reminder"](images/clipboard-history-search.webp)
