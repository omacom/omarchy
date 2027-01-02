# Các tinh chỉnh phổ biến

Đây là những thay đổi nhỏ mà người dùng thường thực hiện nhất trên Omarchy. Để biết tệp cấu hình nằm ở đâu và hoạt động như thế nào, xem [tệp cấu hình](44-dotfiles.md).

Đôi khi bản cập nhật hệ thống buộc phải khôi phục một tệp cấu hình về trạng thái ban đầu. Nếu điều đó xảy ra, các thay đổi của bạn không bị mất, mà được lưu vào một tệp `.bak.<timestamp>` ngay bên cạnh tệp gốc.

Nếu bạn làm hỏng thứ gì đó, bạn có thể khôi phục từng tệp cấu hình riêng lẻ qua _Cập nhật > Cấu hình_ trong menu Omarchy (`Super + Space`). Nếu bạn _thực sự_ làm hỏng mọi thứ, xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

### Luôn hiển thị tất cả biểu tượng khay hệ thống

Theo mặc định, các biểu tượng khay hệ thống, như Dropbox, 1Password hoặc Steam, bị ẩn sau mũi tên mở rộng khay trên thanh trên cùng, và sẽ hiện ra khi bạn di chuột lên đó. Nếu muốn chúng luôn lộ ra, nhấp chuột phải vào mũi tên mở rộng để mở trình quản lý biểu tượng khay, rồi ghim những biểu tượng bạn muốn giữ hiển thị. Bạn cũng có thể ẩn những biểu tượng không bao giờ muốn thấy.

### Góc cửa sổ bo tròn

Thiết kế mặc định của Omarchy dùng góc vuông, nhưng nếu muốn làm mềm đi một chút, chọn _Giao diện > Cửa sổ > Góc > Bo tròn_ trong menu Omarchy, hoặc chạy `omarchy hyprland corners rounded`. _Chủ đề_ quay lại bất cứ kiểu nào chủ đề sử dụng.

Để chọn bán kính của riêng bạn, hãy giữ ở _Chủ đề_ (`omarchy hyprland corners theme`), vì Bo tròn và Sắc nét được tải sau tệp cấu hình của bạn và ghi đè lên nó. Sau đó bỏ chú thích phần bo tròn trong `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Loại bỏ khoảng trống giữa các cửa sổ

Trên màn hình laptop, một số người không muốn lãng phí bất kỳ pixel nào cho khoảng trống giữa các cửa sổ (hoặc thậm chí thanh trên cùng, thứ bạn có thể tắt bằng `Super + Shift + Space`). Tắt mọi khoảng trống và viền bằng _Giao diện > Cửa sổ > Tắt khoảng trống_ trong menu Omarchy, hoặc `Super + Shift + Backspace`. Chúng sẽ tắt cho đến khi bạn bật lại.

### Giúp mọi thứ dễ nhìn hơn

Omarchy có một vài cài đặt cho những lúc màn hình khó đọc hoặc quá rối:

- **Thu phóng toàn bộ màn hình.** `Super + Ctrl + Z` phóng to tại vị trí con trỏ, và khung nhìn đi theo con trỏ khi bạn di chuyển. Nhấn lại để phóng to hơn, và `Super + Ctrl + Alt + Z` để thu nhỏ về như cũ.
- **Chữ lớn hơn ở mọi nơi.** Bảng màn hình trên thanh trên cùng có cài đặt cỡ chữ giúp phóng to chữ trong các menu và bảng của chính Omarchy, trong ứng dụng và trong terminal, mà không làm mọi thứ khác lớn theo. `omarchy display text size 16` thực hiện từ terminal, và `omarchy display text size reset` quay lại như cũ.
- **Mọi thứ lớn hơn.** `Super + /` tăng tỷ lệ hiển thị lên một bậc và `Super + Alt + /` giảm xuống một bậc. Xem [màn hình](34-monitors.md).
- **Không chuyển động.** _Giao diện > Tắt hoạt ảnh_ trong menu Omarchy tắt hoạt ảnh, hiệu ứng mờ và bóng đổ.
- **Cửa sổ đặc.** _Giao diện > Cửa sổ > Độ mờ > Đục_ ngăn không cho bất cứ thứ gì hiện xuyên qua phía sau thứ bạn đang đọc.
- **Đọc thay vì gõ.** Giữ `Right Alt` và nói. Xem [đọc chính tả](15-text-extraction-dictation.md).

Omarchy không đi kèm trình đọc màn hình, bàn phím trên màn hình hay phím dính.

### Ngôn ngữ và khu vực

Omarchy hỗ trợ 50 ngôn ngữ, cùng bộ với omarchy.org, và tiếng Anh là mặc định. Để chuyển, mở menu Omarchy và vào _Thiết lập > Khu vực > Ngôn ngữ_, hoặc chạy `omarchy language <code>` trong terminal (`omarchy language list` hiển thị các mã). Menu, màn hình nền và thông báo của chính Omarchy đổi ngôn ngữ ngay lập tức, và mọi ứng dụng bạn mở sau đó cũng làm theo. Các ứng dụng đã mở sẽ chuyển sau khi bạn khởi động lại chúng.

![Menu Omarchy chuyển đổi giữa tiếng Anh, tiếng Catalan, tiếng Hy Lạp, tiếng Ba Lan và tiếng Sinhala](images/language-menu.webp)

Để giữ nguyên ngôn ngữ nhưng viết ngày, giờ, số, tiền, đơn vị và khổ giấy theo cách của một khu vực khác (chẳng hạn tiếng Anh với ngày tháng kiểu châu Âu và đồng hồ 24 giờ), chọn một khu vực trong _Thiết lập > Khu vực > Định dạng_, nơi mỗi lựa chọn đều hiển thị mẫu, hoặc chạy `omarchy region formats <code>` (`omarchy region formats list` hiển thị các mã). _Giống ngôn ngữ_ quay lại định dạng riêng của ngôn ngữ đó. Giống như chuyển ngôn ngữ, nó áp dụng cho các ứng dụng bạn mở sau đó.

Omarchy có hai phiên bản. Phiên bản Trung Quốc có các mirror Trung Quốc của Omarchy (các máy chủ mà bản cập nhật tải xuống từ đó), và các ứng dụng hoạt động tại Trung Quốc đại lục thay cho những ứng dụng bị chặn, cùng với phím tắt của chúng. Phiên bản toàn cầu là mọi thứ còn lại. Trình cài đặt chọn phiên bản Trung Quốc dựa trên múi giờ Trung Quốc đại lục.

Để chuyển, chọn _Trung Quốc_ hoặc _Toàn cầu_ trong _Thiết lập > Khu vực > Phiên bản_, hoặc chạy `omarchy region set cn` hoặc `omarchy region set global`. Nó thêm các ứng dụng và phím tắt của phiên bản đó và cập nhật hệ thống từ các mirror của nó ngay lập tức; các công cụ dành cho nhà phát triển như npm, pip và Go sẽ làm theo sau lần khởi động lại tiếp theo của bạn.
