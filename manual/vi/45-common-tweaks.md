# Các tinh chỉnh phổ biến

Đây là những thay đổi nhỏ mà mọi người thường thực hiện nhất đối với giao diện của Omarchy. Để biết các tệp cấu hình nằm ở đâu và chúng hoạt động như thế nào, hãy xem [các tệp cấu hình](44-dotfiles.md).

Thỉnh thoảng, một bản cập nhật hệ thống buộc phải khôi phục một tệp cấu hình về trạng thái gốc. Nếu điều này xảy ra, các thay đổi của bạn không bị mất, mà được đưa vào một tệp `.bak.<timestamp>` ngay bên cạnh tệp gốc.

Nếu bạn làm hỏng điều gì đó, bạn có thể khôi phục từng tệp cấu hình riêng lẻ qua _Update > Config_ trong menu Omarchy (`Super + Space`). Nếu bạn _thực sự_ làm hỏng tất cả, hãy xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

### Luôn hiển thị tất cả biểu tượng khay hệ thống

Theo mặc định, các biểu tượng khay hệ thống, như Dropbox, 1Password hoặc Steam, được ẩn sau mũi tên mở rộng khay trên thanh trên cùng, và sẽ hiện ra khi bạn di chuột qua nó. Nếu bạn muốn chúng luôn lộ ra, hãy nhấp chuột phải vào mũi tên mở rộng để mở trình quản lý biểu tượng khay, rồi ghim các biểu tượng bạn muốn giữ luôn hiển thị. Bạn cũng có thể ẩn những biểu tượng bạn không bao giờ muốn thấy.

### Bo tròn góc cửa sổ

Thiết kế mặc định của Omarchy là các góc vuông, nhưng nếu bạn thích làm mềm điều đó đi một chút, hãy chọn _Appearance > Windows > Corners > Rounded_ trong menu Omarchy, hoặc chạy `omarchy hyprland corners rounded`. _Theme_ sẽ quay lại bất cứ thứ gì theme sử dụng.

Để tự chọn bán kính, hãy giữ nguyên _Theme_ (`omarchy hyprland corners theme`), vì Rounded và Sharp tải sau tệp cấu hình của bạn và ghi đè lên nó. Sau đó bỏ ghi chú phần rounding trong `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Xóa khoảng hở giữa các cửa sổ

Trên màn hình laptop, một số người thích không lãng phí bất kỳ pixel nào cho khoảng hở giữa các cửa sổ (hoặc thậm chí là thanh trên cùng, thứ bạn có thể bật/tắt bằng `Super + Shift + Space`). Tắt tất cả khoảng hở và viền bằng _Appearance > Windows > Gaps Off_ trong menu Omarchy, hoặc `Super + Shift + Backspace`. Chúng sẽ ở trạng thái tắt cho đến khi bạn bật lại.

### Làm mọi thứ dễ nhìn hơn

Omarchy có một vài cài đặt dành cho những lúc màn hình khó đọc hoặc quá rối mắt:

- **Phóng to toàn bộ màn hình.** `Super + Ctrl + Z` phóng to tại nơi con trỏ đang ở, và khung nhìn sẽ đi theo con trỏ khi bạn di chuyển. Nhấn lại để phóng to hơn nữa, và `Super + Ctrl + Alt + Z` để thu nhỏ trở lại hoàn toàn.
- **Chữ to hơn ở mọi nơi.** Bảng hiển thị trên thanh trên cùng có một cài đặt cỡ chữ giúp phóng to chữ trong các menu và bảng của chính Omarchy, trong các ứng dụng và trong terminal, mà không làm mọi thứ khác to lên. `omarchy display text size 16` thực hiện việc này từ terminal, và `omarchy display text size reset` sẽ quay lại như cũ.
- **Mọi thứ đều to hơn.** `Super + /` tăng từng bước tỷ lệ hiển thị và `Super + Alt + /` giảm từng bước. Xem [màn hình](34-monitors.md).
- **Không chuyển động.** _Appearance > Animations Off_ trong menu Omarchy tắt hiệu ứng động, làm mờ và bóng đổ.
- **Cửa sổ đặc.** _Appearance > Windows > Opacity > Opaque_ ngăn bất cứ thứ gì hiện xuyên qua phía sau thứ bạn đang đọc.
- **Đọc thay vì gõ phím.** Giữ `Right Alt` và nói. Xem [đọc chính tả](15-text-extraction-dictation.md).

Omarchy không đi kèm trình đọc màn hình, bàn phím trên màn hình hay phím dính.
