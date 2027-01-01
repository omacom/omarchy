# Câu hỏi thường gặp

Câu trả lời ngắn gọn cho những câu hỏi mọi người thường hỏi trong vài tuần đầu tiên, kèm liên kết đến chương có đầy đủ câu chuyện. Nếu có gì đó bị hỏng chứ không phải chưa biết, hãy xem [Khắc phục sự cố](50-troubleshooting.md).

## Ngày đầu tiên

### Làm thế nào để mở menu hoặc khởi chạy một ứng dụng?

Nhấn `Super + Space`. Thao tác đó mở menu Omarchy, cũng là trình khởi chạy ứng dụng: bắt đầu gõ tên của một ứng dụng và nhấn `Enter`. `Super + Alt + Space` hiển thị mọi ứng dụng dưới dạng lưới. Xem [cửa sổ và không gian làm việc](08-navigation.md).

### Làm thế nào để đóng một cửa sổ?

`Super + W`. Xem [cửa sổ và không gian làm việc](08-navigation.md) để biết cách di chuyển, thay đổi kích thước và phần còn lại.

### Làm thế nào để xem tất cả các phím tắt?

`Super + K` hiển thị tất cả các phím tắt chính trên màn hình. Xem [phím tắt](10-hotkeys.md) để biết tài liệu tham khảo đầy đủ.

### Làm thế nào để cài đặt một ứng dụng?

Chọn _Cài đặt > Gói_ trong menu Omarchy và gõ tên của nó. Nếu nó không có ở đó, hãy thử _Cài đặt > AUR_. Xem [cài đặt và gỡ bỏ phần mềm](17-other-packages.md).

### Làm thế nào để loại bỏ tất cả phần mềm thừa?

Nếu bạn không muốn các chương trình như Obsidian hoặc LibreOffice hoặc bất kỳ thứ gì khác được cài sẵn, bạn có thể gỡ bỏ chúng rất dễ dàng:

- **Mỗi lần một gói:** chạy _Gỡ bỏ > Gói_ để xem mọi gói đã được cài đặt. Chọn bất kỳ gói nào bạn muốn gỡ bỏ bằng `Tab`, sau đó gỡ bỏ mọi thứ bạn đã chọn bằng `Return`.
- **Ứng dụng web:** dùng _Gỡ bỏ > Ứng dụng web_ để gỡ bỏ bất kỳ ứng dụng web cài sẵn nào bạn không muốn.
- **Mọi thứ cùng một lúc:** chạy _Gỡ bỏ > Các ứng dụng cài sẵn_ để quét sạch tất cả các phần bổ sung được cài sẵn (ứng dụng web, TUI và các ứng dụng tùy chọn) trong một lần. Các phím tắt đã khởi chạy chúng sẽ biến mất cùng với chúng, vì vậy bạn sẽ còn lại một bảng phím tắt sạch sẽ để điền bằng các phím tắt của riêng bạn trong _Thiết lập > Bàn phím > Phím tắt_.

### Làm thế nào để hoàn tác một bản cập nhật bị lỗi?

Khởi động lại vào snapshot mà Omarchy đã chụp trước khi cập nhật. Xem [các snapshot hệ thống](48-system-snapshots.md).

### Làm thế nào để thay đổi mật khẩu của tôi?

_Cập nhật > Mật khẩu_ trong menu Omarchy thay đổi mật khẩu đăng nhập của bạn và mật khẩu ổ đĩa cùng nhau. Xem [bảo mật](49-security.md#changing-your-passwords).

### Làm thế nào để chạy Omarchy bên cạnh Windows?

Xem [khởi động kép với Windows](04-dual-boot-install.md). Để thay vào đó chạy Windows bên trong Omarchy, hãy xem [Windows VM](24-windows-vm.md).

## Bàn phím, đồng hồ và khu vực

### Làm thế nào để chuyển đổi giữa các bố cục bàn phím?

Chọn các bố cục bạn muốn trong _Thiết lập > Bàn phím > Bố cục_ trong menu Omarchy, sau đó nhấn `Super + I` để chuyển qua chúng, và `Super + Shift + I` để quay lại. Thanh trên cùng hiển thị bố cục hiện tại của bạn khi bạn có nhiều hơn một bố cục, và bạn cũng có thể nhấp vào nó để chuyển đổi. Xem [Bàn phím, Chuột, Trackpad](35-keyboard-mouse-trackpad.md).

### Làm thế nào để thay đổi định dạng đồng hồ sang 12 giờ?

Nhấp chuột phải vào đồng hồ ở thanh trên cùng để chuyển qua các định dạng phổ biến, bao gồm các định dạng 12 giờ. Bạn cũng có thể đặt định dạng trực tiếp:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Điều này sẽ hiển thị Chủ nhật 10:55 AM.

### Làm thế nào để thay đổi múi giờ của tôi?

Chạy _Thiết lập > Khu vực > Múi giờ_ trong menu Omarchy và chọn từ danh sách. Khi bạn di chuyển, Omarchy nhận thấy giờ địa phương khác và đề nghị chuyển đổi. Nếu múi giờ đúng nhưng chính đồng hồ bị lệch, _Cập nhật > Thời gian_ sẽ khởi động lại quá trình đồng bộ hóa thời gian cho bạn.

## Mạng và ổ đĩa

### Làm thế nào để thay đổi DNS, chia sẻ Wi-Fi, hoặc kiểm tra tốc độ kết nối của tôi?

DNS nằm trong _Thiết lập > Mạng > DNS_, _Thiết lập > Mạng > QR Code_ hiển thị một mã mà điện thoại có thể quét để tham gia Wi-Fi của bạn, và _Kích hoạt > Kiểm tra tốc độ > Mạng_ đo kết nối của bạn. Xem [mạng](36-networking.md).

### Làm thế nào để kiểm tra ổ đĩa của tôi nhanh đến mức nào?

_Kích hoạt > Kiểm tra tốc độ > Ổ đĩa_ đo tốc độ đọc và ghi trực tiếp trên ổ đĩa của bạn, hoặc `omarchy disk speedtest` từ terminal.

## Máy in và màn hình

### Làm thế nào để thêm một máy in?

Việc in ấn đã được thiết lập và chạy ngay khi mở hộp, nhưng các máy in trên mạng không tự xuất hiện, vì vậy bạn tự thêm từng máy một:

1. Mở _Cài đặt in_ từ lưới ứng dụng (`Super + Alt + Space`).
2. Chọn _Thêm_, và chờ một lát để nó tìm kiếm. Một máy in được cắm qua USB, và hầu hết các máy in mạng, sẽ được tìm thấy cho bạn.
3. Nếu máy của bạn không có trong danh sách, hãy chọn _Máy in mạng > Internet Printing Protocol (ipp)_ và nhập địa chỉ của nó. Màn hình riêng của máy in hoặc trang web của nó sẽ cho bạn biết địa chỉ đó là gì, thường là thứ gì đó như `192.168.1.50` với hàng đợi là `ipp/print`.
4. Chọn _Tiếp tục_ và chọn một driver. Một máy in hiện đại hoạt động tốt nhất trên hồ sơ _IPP Everywhere_ không cần driver, và một máy in cũ hơn muốn driver riêng của model đó.

Nhấp chuột phải vào một máy in và chọn _Đặt làm mặc định_ để chọn máy nào ứng dụng của bạn sẽ dùng đầu tiên, và _Thuộc tính_ để đặt kích thước giấy, in hai mặt và chất lượng.

In ra tệp PDF hoạt động mà không cần bất kỳ máy in nào.

### Làm thế nào để loa + webcam hoạt động trên Apple Studio Display của tôi?

Bạn sẽ nghĩ rằng tất cả chỉ cần cắm USB-C là hoạt động, nhưng tiếc là không phải vậy. Giải pháp tôi thấy giúp nó hoạt động đáng tin cậy là dùng [cáp WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sau đó loa và webcam hoạt động ngon lành.

Điều khiển độ sáng cho màn hình Apple (cả Studio và XDR) được tích hợp sẵn, trên các phím độ sáng bàn phím thông thường. Xem [màn hình](34-monitors.md#apple-displays).

## Tệp

### Làm thế nào để thay đổi nơi lưu ảnh chụp màn hình hoặc bản ghi màn hình?

Ảnh chụp màn hình đã lưu mặc định đi đến `~/Pictures/Screenshots`. Để dùng một thư mục khác, hãy thêm điều này vào một tệp trong `~/.config/uwsm/env.d/` (như `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Bạn có thể làm tương tự cho bản ghi màn hình bằng `OMARCHY_SCREENRECORD_DIR`.

Omasnap, công cụ chụp màn hình, tự động tạo thư mục ảnh chụp màn hình của nó. Hãy tự tạo thư mục ghi màn hình, sau đó khởi động lại Omarchy để một trong hai thay đổi có hiệu lực.
