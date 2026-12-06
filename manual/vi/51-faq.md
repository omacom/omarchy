# Câu hỏi thường gặp

Câu trả lời ngắn gọn cho những câu hỏi mọi người thường hỏi trong vài tuần đầu tiên, kèm liên kết tới chương có đầy đủ câu chuyện. Nếu có gì đó bị hỏng chứ không phải chưa biết, hãy xem [Khắc phục sự cố](50-troubleshooting.md).

## Ngày đầu tiên

### Làm cách nào để mở menu hoặc khởi động một ứng dụng?

Nhấn `Super + Space`. Thao tác này mở menu Omarchy, cũng là trình khởi chạy ứng dụng: bắt đầu gõ tên ứng dụng và nhấn `Enter`. `Super + Alt + Space` hiển thị mọi ứng dụng dưới dạng lưới. Xem [cửa sổ và không gian làm việc](08-navigation.md).

### Làm cách nào để đóng một cửa sổ?

`Super + W`. Xem [cửa sổ và không gian làm việc](08-navigation.md) để biết cách di chuyển, đổi kích thước và phần còn lại.

### Làm cách nào để xem tất cả phím tắt?

`Super + K` hiển thị tất cả các phím tắt chính trên màn hình. Xem [phím tắt](10-hotkeys.md) để tham khảo đầy đủ.

### Làm cách nào để cài đặt một ứng dụng?

Chọn _Install > Package_ trong menu Omarchy và gõ tên của ứng dụng. Nếu không có ở đó, hãy thử _Install > AUR_. Xem [cài đặt và gỡ bỏ phần mềm](17-other-packages.md).

### Làm cách nào để loại bỏ tất cả phần mềm thừa?

Nếu bạn không muốn các chương trình như Obsidian hoặc LibreOffice hay bất kỳ phần mềm được cài sẵn nào khác, bạn có thể loại bỏ chúng rất dễ dàng:

- **Từng gói một:** chạy _Remove > Package_ để xem mọi gói đã được cài đặt. Chọn bất kỳ gói nào bạn muốn loại bỏ bằng `Tab`, sau đó loại bỏ mọi gói bạn đã chọn bằng `Return`.
- **Ứng dụng web:** dùng _Remove > Web App_ để loại bỏ bất kỳ ứng dụng web được cài sẵn nào bạn không muốn.
- **Tất cả cùng một lúc:** chạy _Remove > Preinstalls_ để quét sạch tất cả phần mềm bổ sung được cài sẵn (ứng dụng web, TUI và các ứng dụng tùy chọn) trong một lần. Các phím tắt đã khởi chạy chúng cũng sẽ biến mất theo, vì vậy bạn sẽ còn lại một bảng gán phím sạch sẽ để điền các phím của riêng mình vào trong _Setup > Keyboard > Keybindings_.

### Làm cách nào để hoàn tác một bản cập nhật bị lỗi?

Khởi động trở lại vào snapshot mà Omarchy đã chụp trước khi cập nhật. Xem [snapshot hệ thống](48-system-snapshots.md).

### Làm cách nào để thay đổi mật khẩu của tôi?

_Update > Password_ trong menu Omarchy thay đổi mật khẩu đăng nhập và mật khẩu ổ đĩa của bạn cùng một lúc. Xem [bảo mật](49-security.md#changing-your-passwords).

### Làm cách nào để chạy Omarchy bên cạnh Windows?

Xem [khởi động kép với Windows](04-dual-boot-install.md). Để thay vào đó chạy Windows bên trong Omarchy, hãy xem [Windows VM](24-windows-vm.md).

## Bàn phím, đồng hồ và khu vực

### Làm cách nào để chuyển đổi giữa các bố cục bàn phím?

Chọn các bố cục bạn muốn trong _Setup > Keyboard > Keyboard Inputs_ trong menu Omarchy, sau đó nhấn `Super + I` để chuyển qua chúng, và `Super + Shift + I` để quay lại. Thanh trên cùng hiển thị bố cục hiện tại của bạn khi bạn có nhiều hơn một bố cục, và bạn cũng có thể nhấp vào đó để chuyển đổi. Xem [Bàn phím, Chuột, Bàn di chuột](35-keyboard-mouse-trackpad.md).

### Làm cách nào để thay đổi định dạng đồng hồ sang 12 giờ?

Nhấp chuột phải vào đồng hồ trên thanh trên cùng để chuyển qua các định dạng phổ biến, bao gồm cả các định dạng 12 giờ. Bạn cũng có thể đặt định dạng trực tiếp:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Thao tác này sẽ hiển thị Chủ Nhật 10:55 AM.

### Làm cách nào để thay đổi múi giờ của tôi?

Chạy _Setup > Region > Timezone_ trong menu Omarchy và chọn từ danh sách. Nếu múi giờ đã đúng nhưng bản thân đồng hồ bị lệch, _Update > Time_ sẽ khởi động lại quá trình đồng bộ hóa thời gian cho bạn.

## Mạng và ổ đĩa

### Làm cách nào để thay đổi DNS, chia sẻ Wi-Fi hoặc kiểm tra tốc độ kết nối của tôi?

DNS nằm trong _Setup > Network > DNS_, _Setup > Network > QR Code_ hiển thị một mã mà điện thoại có thể quét để tham gia Wi-Fi của bạn, và _Trigger > Speed Test > Network Speed Test_ đo kết nối của bạn. Xem [mạng](36-networking.md).

### Làm cách nào để kiểm tra ổ đĩa của tôi nhanh đến mức nào?

_Trigger > Speed Test > Disk Speed Test_ đo tốc độ đọc và ghi trực tiếp trên ổ đĩa của bạn, hoặc `omarchy disk speedtest` từ terminal.

## Máy in và màn hình

### Làm cách nào để thêm máy in?

Việc in ấn đã được thiết lập và đang chạy ngay từ đầu, nhưng các máy in trên mạng không tự xuất hiện, vì vậy bạn phải tự thêm từng máy một:

1. Mở _Print Settings_ từ lưới ứng dụng (`Super + Alt + Space`).
2. Chọn _Add_, và cho nó một chút thời gian để tìm kiếm. Một máy in được cắm qua USB, và hầu hết các máy in mạng, đều được tìm thấy cho bạn.
3. Nếu máy in của bạn không nằm trong danh sách, hãy chọn _Network Printer > Internet Printing Protocol (ipp)_ và nhập địa chỉ của nó. Màn hình của chính máy in hoặc trang web của nó sẽ cho bạn biết địa chỉ đó là gì, thường là thứ gì đó như `192.168.1.50` với hàng đợi `ipp/print`.
4. Chọn _Forward_ và chọn một driver. Một máy in hiện đại hoạt động tốt nhất trên cấu hình không cần driver _IPP Everywhere_, và một máy in cũ hơn cần driver riêng của mẫu máy đó.

Nhấp chuột phải vào một máy in và chọn _Set as Default_ để chọn máy in nào ứng dụng của bạn sẽ dùng đầu tiên, và _Properties_ để đặt kích thước giấy, in hai mặt và chất lượng.

In ra tệp PDF hoạt động mà không cần bất kỳ máy in nào.

### Làm cách nào để loa + webcam hoạt động trên Apple Studio Display của tôi?

Bạn sẽ nghĩ rằng tất cả chỉ cần cắm USB-C là hoạt động, nhưng tiếc là không phải vậy. Giải pháp tôi thấy hiệu quả đáng tin cậy là dùng [the WJESOG DisplayPort + USB-A => USB-C cable](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sau đó loa và webcam hoạt động ngon lành.

Điều khiển độ sáng cho màn hình Apple (cả Studio và XDR) đã được tích hợp sẵn, trên các phím độ sáng bàn phím thông thường. Xem [màn hình](34-monitors.md#apple-displays).

## Tệp

### Làm cách nào để thay đổi nơi lưu ảnh chụp màn hình hoặc bản ghi màn hình?

Ảnh chụp màn hình đã lưu theo mặc định đi tới `~/Pictures/Screenshots`. Để dùng một thư mục khác, hãy thêm dòng này vào một tệp trong `~/.config/uwsm/env.d/` (chẳng hạn như `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Bạn có thể làm tương tự cho bản ghi màn hình bằng cách dùng `OMARCHY_SCREENRECORD_DIR`.

Omasnap, công cụ chụp màn hình, tự động tạo thư mục ảnh chụp màn hình của nó. Hãy tự tạo thư mục bản ghi màn hình, sau đó khởi động lại Omarchy để một trong hai thay đổi có hiệu lực.
