# Các tinh chỉnh thường gặp

Đây là những thay đổi nhỏ mà mọi người thường thực hiện nhất đối với giao diện của Omarchy. Về vị trí các tệp cấu hình và cách chúng hoạt động, xem [tệp cấu hình](44-dotfiles.md).

Đôi khi một bản cập nhật hệ thống buộc phải khôi phục một cấu hình về trạng thái ban đầu. Nếu điều này xảy ra, các thay đổi của bạn không bị mất, mà được đặt vào một tệp `.bak.<timestamp>` bên cạnh tệp gốc.

Nếu bạn làm hỏng điều gì đó, bạn có thể khôi phục từng cấu hình riêng lẻ qua _Update > Config_ trong menu Omarchy (`Super + Space`). Nếu bạn *thực sự* làm hỏng mọi thứ, xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

### Hiển thị tất cả biểu tượng khay hệ thống mọi lúc

Theo mặc định, các biểu tượng khay hệ thống, như Dropbox, 1Password, hoặc Steam, bị ẩn sau mũi tên mở rộng khay trên thanh trên cùng, mũi tên này sẽ hiển thị chúng khi bạn di chuột lên. Nếu bạn muốn chúng luôn luôn hiển thị, nhấp chuột phải vào mũi tên mở rộng để mở trình quản lý biểu tượng khay, sau đó ghim các biểu tượng bạn muốn giữ hiển thị. Bạn cũng có thể ẩn những biểu tượng bạn không bao giờ muốn thấy.

### Bo tròn góc cửa sổ

Thiết kế mặc định của Omarchy là góc vuông, nhưng nếu bạn thích làm mềm điều đó một chút, chọn _Appearance > Windows > Window Corners > Rounded Corners_ trong menu Omarchy, hoặc chạy `omarchy hyprland corners rounded`. _Theme Corners_ sẽ quay lại bất cứ thứ gì theme sử dụng.

Để chọn bán kính của riêng bạn, hãy giữ ở _Theme Corners_ (`omarchy hyprland corners theme`), vì Rounded và Sharp tải sau cấu hình của bạn và ghi đè lên nó. Sau đó bỏ ghi chú phần rounding trong `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Loại bỏ khoảng trống giữa các cửa sổ

Trên màn hình laptop, một số người thích không lãng phí bất kỳ pixel nào cho khoảng trống giữa các cửa sổ (hoặc thậm chí cho thanh trên cùng, thứ bạn có thể tắt bằng `Super + Shift + Space`). Tắt tất cả khoảng trống và viền bằng _Appearance > Windows > Window Gaps Off_ trong menu Omarchy, hoặc `Super + Shift + Backspace`. Chúng sẽ vẫn tắt cho đến khi bạn bật lại.

### Giúp mọi thứ dễ nhìn hơn

Omarchy có một vài cài đặt dành cho khi màn hình khó đọc hoặc quá rối mắt:

- **Phóng to toàn bộ màn hình.** `Super + Ctrl + Z` phóng to vào vị trí con trỏ, và khung nhìn sẽ đi theo con trỏ khi bạn di chuyển. Nhấn lại để phóng to hơn, và `Super + Ctrl + Alt + Z` để thu nhỏ trở lại hoàn toàn.
- **Chữ lớn hơn ở khắp mọi nơi.** Bảng hiển thị trên thanh trên cùng có cài đặt kích thước chữ giúp phóng to chữ trong các menu và bảng của chính Omarchy, trong các ứng dụng, và trong terminal, mà không làm mọi thứ khác lớn hơn. `omarchy display text size 16` thực hiện việc này từ terminal, và `omarchy display text size reset` sẽ quay lại như cũ.
- **Mọi thứ lớn hơn.** `Super + /` tăng tỷ lệ hiển thị lên và `Super + Alt + /` giảm xuống. Xem [màn hình](34-monitors.md).
- **Không chuyển động.** _Appearance > Animations Off_ trong menu Omarchy tắt hoạt ảnh, hiệu ứng mờ, và bóng đổ.
- **Cửa sổ đặc.** _Appearance > Windows > Window Opacity > Opaque Windows_ ngăn mọi thứ hiển thị xuyên qua phía sau thứ bạn đang đọc.
- **Đọc chính tả thay vì gõ phím.** Giữ `Right Alt` và nói. Xem [đọc chính tả](15-text-extraction-dictation.md).

Omarchy không đi kèm trình đọc màn hình, bàn phím trên màn hình, hay phím dính.
