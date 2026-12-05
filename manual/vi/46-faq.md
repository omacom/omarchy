# FAQ

### Làm cách nào để chuyển đổi giữa các bố cục bàn phím?

Chọn các bố cục bạn muốn trong _Thiết lập > Bàn phím > Đầu vào bàn phím_ trong menu của Omarchy, sau đó nhấn `Super + I` để chuyển lần lượt qua từng bố cục, và `Super + Shift + I` để quay lại. Thanh bar sẽ hiển thị bố cục hiện tại của bạn khi bạn có nhiều hơn một bố cục, và bạn cũng có thể nhấp vào đó để chuyển đổi. Xem thêm tại [Bàn phím, Chuột, Trackpad](34-keyboard-mouse-trackpad.md).

### Làm cách nào để đổi định dạng đồng hồ sang 12 giờ?

Nhấp chuột phải vào đồng hồ trên thanh bar để chuyển lần lượt qua các định dạng phổ biến, bao gồm cả các định dạng 12 giờ. Bạn cũng có thể đặt định dạng trực tiếp:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Thiết lập này sẽ hiển thị Chủ Nhật 10:55 AM.

### Làm cách nào để thay đổi múi giờ của tôi?

Chạy _Thiết lập > Khu vực > Múi giờ_ trong menu của Omarchy và chọn từ danh sách. Nếu múi giờ đã đúng nhưng đồng hồ tự nó bị trôi, _Cập nhật > Thời gian_ sẽ khởi động lại việc đồng bộ hóa thời gian cho bạn.

### Làm cách nào để thay đổi DNS của tôi, chia sẻ Wi-Fi của tôi, hoặc kiểm tra tốc độ kết nối của tôi?

Tất cả những thứ đó đều nằm ở [kết nối mạng](35-networking.md).

### Làm cách nào để kiểm tra ổ đĩa của tôi nhanh đến mức nào?

_Kích hoạt > Kiểm tra tốc độ > Kiểm tra tốc độ ổ đĩa_ đo tốc độ đọc và ghi trực tiếp trên ổ đĩa của bạn, hoặc `omarchy disk speedtest` từ terminal.

### Làm cách nào để thêm máy in?

Việc in ấn đã được thiết lập và sẵn sàng hoạt động ngay từ đầu, và bạn tự thêm từng máy in từ _Cài đặt in_ trong trình khởi chạy ứng dụng (`Super + Alt + Space`).

Chọn _Thêm_, và chờ một lúc để nó tìm kiếm: máy in cắm qua USB, và hầu hết các máy in mạng, đều sẽ được tìm thấy cho bạn. Nếu máy in của bạn không có trong danh sách, chọn _Máy in mạng > Internet Printing Protocol (ipp)_ và nhập địa chỉ của nó — màn hình của chính máy in hoặc trang web của nó sẽ cho bạn biết địa chỉ đó là gì, thường là dạng như `192.168.1.50` với hàng đợi là `ipp/print`. Sau đó _Tiếp_ sẽ đề xuất một driver, trong đó máy in hiện đại hoạt động tốt nhất với hồ sơ _IPP Everywhere_ không cần driver và máy in cũ hơn thì muốn driver riêng của model đó.

Nhấp chuột phải vào một máy in và chọn _Đặt làm mặc định_ để chọn máy in nào các ứng dụng của bạn sẽ dùng đầu tiên, và _Thuộc tính_ để đặt kích thước giấy, in hai mặt và chất lượng.

Tính năng tự động khám phá, nơi các máy in trên mạng xuất hiện mà không cần thêm, tạm thời bị tắt trong khi nó đang được làm lại, đó là lý do bước đầu tiên ở trên là việc của bạn thay vì tự động. In ra tệp PDF hoạt động mà không cần bất kỳ máy in nào.

### Làm cách nào để thay đổi nơi lưu ảnh chụp màn hình hoặc bản ghi màn hình?

Ảnh chụp màn hình đã lưu theo mặc định sẽ vào `~/Pictures/Screenshots`. Để dùng một thư mục khác, thêm dòng này vào một tệp dưới `~/.config/uwsm/env.d/` (chẳng hạn như `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Bạn có thể làm tương tự cho các bản ghi màn hình bằng cách dùng `OMARCHY_SCREENRECORD_DIR`.

Omasnap tự động tạo thư mục ảnh chụp màn hình của nó. Hãy tự tạo thư mục bản ghi màn hình, sau đó khởi động lại Omarchy để bất kỳ thay đổi môi trường nào trong hai thay đổi trên có hiệu lực.

### Làm cách nào để loa + webcam hoạt động trên Apple Studio Display của tôi?

Bạn sẽ nghĩ rằng chỉ cần cắm USB C là mọi thứ sẽ hoạt động, nhưng tiếc là không phải vậy. Giải pháp tôi đã tìm ra để làm cho nó hoạt động đáng tin cậy là dùng [cáp WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Sau đó loa và webcam hoạt động ngon lành.

Hãy nhớ rằng bạn có điều khiển độ sáng tích hợp sẵn trong Omarchy cho các màn hình Apple (cả Studio và XDR) bằng các nút độ sáng bàn phím thông thường.

### Làm cách nào để loại bỏ tất cả phần mềm thừa?

Nếu bạn không muốn các chương trình như Obsidian hay LibreOffice hay bất kỳ thứ gì khác được cài sẵn, bạn có thể gỡ bỏ chúng rất dễ dàng.

Chạy _Gỡ bỏ > Gói_ để xem mọi gói đã được cài đặt. Sau đó bạn có thể chọn bất kỳ gói nào bạn muốn gỡ bỏ bằng phím tab, và bắt đầu gỡ bỏ mọi thứ bạn đã chọn bằng phím return.

Và bạn có thể dùng _Gỡ bỏ > Ứng dụng web_ từ menu của Omarchy để gỡ bỏ bất kỳ ứng dụng web cài sẵn nào bạn không muốn.

Hoặc chạy _Gỡ bỏ > Các mục cài sẵn_ để quét sạch tất cả các phần bổ sung được cài sẵn — các ứng dụng web, các TUI, và các ứng dụng tùy chọn — trong một lần. Các phím tắt đã khởi chạy chúng sẽ biến mất cùng với chúng, vì vậy bạn sẽ còn lại một bảng phím tắt sạch sẽ để điền bằng các phím tắt của riêng bạn trong `~/.config/hypr/bindings.lua`.

---

Đối với các lỗi và các phần bị hỏng, xem [phần Khắc phục sự cố](45-troubleshooting.md).
