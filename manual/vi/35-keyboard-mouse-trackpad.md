# Bàn phím, Chuột, Trackpad

Bố cục bàn phím và ngôn ngữ nhập được chọn từ menu Omarchy (`Super + Space`), trong _Thiết lập > Bàn phím_. Mọi thứ chi tiết hơn, như tốc độ lặp phím, độ nhạy của con trỏ, cuộn tự nhiên và cử chỉ trackpad, được đặt trong _Thiết lập > Phần cứng > Thiết bị nhập_, mục này sẽ mở cài đặt thiết bị nhập của bạn trong trình soạn thảo. Bất cứ thứ gì bạn đặt ở đó sẽ thay thế các giá trị mặc định của Omarchy.

## Bố cục bàn phím

Chọn các bố cục bạn dùng để gõ, chẳng hạn như tiếng Anh và tiếng Pháp, trong _Thiết lập > Bàn phím > Bố cục_. Các lựa chọn này giống hệt những lựa chọn mà trình cài đặt đã đưa ra. Khi có nhiều hơn một bố cục, hãy nhấn `Super + I` để chuyển qua từng bố cục và `Super + Shift + I` để quay lại, hoặc dùng chỉ báo bàn phím xuất hiện ở phía bên phải của thanh trên cùng.

## Tinh chỉnh bàn phím, chuột và trackpad

Hyprland cho phép bạn cấu hình mọi thiết bị nhập của mình với độ chi tiết rất cao. Bạn có thể thay đổi tốc độ lặp phím cho nhanh đến mức siêu thanh hoặc khiến trackpad dùng cuộn tự nhiên. Đây là một ví dụ về những gì cần đặt trong _Thiết lập > Phần cứng > Thiết bị nhập_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Bạn có thể [xem tất cả các tùy chọn nhập liệu](https://wiki.hypr.land/Configuring/Basics/Variables/#input) trên wiki của Hyprland.

### Phím compose

CapsLock hoạt động như một phím Caps Lock bình thường, và `Shift + CapsLock` là phím compose, phím bắt đầu [các emoji nhanh](10-hotkeys.md#quick-emojis) và [các hoàn thiện khác](10-hotkeys.md#quick-completions). Nếu bạn muốn đặt phím compose ở nơi khác, hãy thay thế `omarchy:shift_caps_compose` trong `kb_options`. Ví dụ, đoạn này chuyển phím compose sang Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Dùng Alt làm Super

Trên một số bàn phím, việc dùng phím Windows hoặc Cmd làm Super không thuận tiện. Bạn có thể hoán đổi nó với Alt bằng thay đổi này:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Phím chức năng

Hàng trên cùng của bàn phím laptop gửi các phím media (âm lượng, độ sáng và những thứ tương tự) theo mặc định, và giữ `Fn` sẽ cho F1-F12. `Fn + Esc` khóa nó theo chiều ngược lại cho đến khi bạn nhấn lại.

Hầu hết các bàn phím tự ghi nhớ khóa đó. Laptop ASUS và các bàn phím kiểu Apple để việc này cho Linux, hệ điều hành sẽ khởi động chúng ở các phím media mỗi lần khởi động. Để chúng khởi động ở F1-F12 thay vào đó, hãy chạy `omarchy device keyboard toprow fnkeys` (và `omarchy device keyboard toprow mediakeys` để quay lại). Trên một số laptop, thay đổi có hiệu lực sau khi khởi động lại. Các máy Apple Silicon Mac giữ cài đặt riêng của chúng.

## Cử chỉ trackpad

Vuốt trên trackpad để di chuyển quanh desktop:

| Cử chỉ | Hành động |
| --- | --- |
| Ba ngón sang trái / phải | Workspace trước / tiếp theo, bao gồm cả các workspace trống |
| Ba ngón lên | Bật/tắt bảng điều khiển AI |
| Ba ngón xuống | Mở menu Omarchy |
| Bốn ngón sang trái / phải | Di chuyển cửa sổ đang hoạt động sang workspace trước / tiếp theo |
| Bốn ngón xuống | Bật/tắt toàn màn hình |

Để thay đổi một cử chỉ, hãy hủy đặt nó trong _Thiết lập > Phần cứng > Thiết bị nhập_ trước khi thêm [cử chỉ touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) của riêng bạn, vì Hyprland sẽ không chấp nhận hai cử chỉ trên cùng số ngón và cùng hướng:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Để tắt tất cả các cử chỉ của Omarchy, hãy đặt `omarchy_default_gestures = false` gần đầu `~/.config/hypr/hyprland.lua`, trước khi các giá trị mặc định của Omarchy được tải.

Trên các laptop Dell XPS có touchpad xúc giác, bạn cũng có thể đặt lực nhấn ở mức thấp, trung bình hoặc cao trong _Trigger > Phần cứng > Touchpad Haptics_.

## Gõ tiếng Trung, tiếng Nhật và tiếng Hàn

Các ngôn ngữ này được gõ thông qua một phương thức nhập: bạn gõ âm hoặc nét trên một bàn phím thông thường, và phương thức nhập biến chúng thành ký tự. Omarchy thiết lập sẵn một phương thức cho bạn và cấp cho mọi ngôn ngữ cùng các phím tắt chuyển đổi.

### Thiết lập

Khi cài đặt, hãy chọn tiếng Nhật, tiếng Hàn, tiếng Trung (Giản thể, Pinyin), Đài Loan (Zhuyin) hoặc Hồng Kông (Cangjie) khi trình cài đặt hỏi về bàn phím của bạn. Omarchy tự động cấu hình bàn phím và phương thức nhập tương ứng, kể cả trong quá trình thiết lập ngoại tuyến ở lần khởi động đầu tiên.

| Lựa chọn trong trình cài đặt | Phương thức nhập |
| --- | --- |
| Tiếng Nhật | Mozc |
| Tiếng Nhật (bàn phím Mỹ) | Mozc với bố cục bàn phím Mỹ |
| Tiếng Hàn | Hangul hai bộ tiêu chuẩn |
| Tiếng Trung (Giản thể, Pinyin) | Pinyin |
| Đài Loan (Zhuyin) | Chewing, theo cách bố trí Zhuyin tiêu chuẩn của nó |
| Hồng Kông (Cangjie) | Cangjie, với các dạng ký tự Hồng Kông |

Sau khi cài đặt, hãy thêm hoặc loại bỏ các phương thức nhập trong _Thiết lập > Bàn phím > Phương thức nhập_. Giống như _Bố cục_, bộ chọn mở bên trong menu Omarchy với các lựa chọn hiện tại của bạn đã được đánh dấu. Nhấp hoặc nhấn `Enter` để bật/tắt một lựa chọn, và mỗi thay đổi có hiệu lực ngay lập tức. Bỏ chọn một phương thức nhập sẽ loại bỏ nó khỏi chu trình mà không gỡ cài đặt nó, và bố cục bàn phím vẫn khả dụng.

Việc chọn một ngôn ngữ nhập không thay đổi ngôn ngữ desktop. Ngược lại, việc chọn tiếng Nhật, tiếng Hàn hoặc tiếng Trung trong _Thiết lập > Vùng > Ngôn ngữ_ sẽ thêm phương thức nhập của nó khi bạn chưa có phương thức nào.

### Chuyển đổi trong khi bạn gõ

Việc gõ bắt đầu ở chế độ Latin.

| Phím | Tác dụng của nó |
| --- | --- |
| `Super + I` | Chuyển sang phương thức nhập hoặc bố cục bàn phím tiếp theo |
| `Super + Shift + I` | Chuyển ngược lại, vì vậy với ba mục đã cấu hình, bạn có thể di chuyển giữa hai mục kề nhau |
| Chạm `Shift` một mình | Thoát khỏi một phương thức nhập như Pinyin để sang chữ Latin, và quay lại ở lần chạm tiếp theo, giống cách Sogou, Microsoft Pinyin và macOS hoạt động. `Shift` cộng với một chữ cái vẫn gõ ra chữ hoa. |
| 全角/半角 (bàn phím tiếng Nhật) | Bật/tắt nhập liệu tiếng Nhật |
| 変換 / 無変換 (bàn phím tiếng Nhật) | Bật / tắt nhập liệu tiếng Nhật |
| 한/영 (tiếng Hàn) | Bật và tắt Hangul |
| 한자 (tiếng Hàn) | Chuyển đổi sang Hanja |

Với tiếng Hàn, 한/영 và 한자 hoạt động dù bàn phím của bạn có các phím chuyên dụng hay gửi Right Alt và Right Ctrl cho chúng, như nhiều laptop vẫn làm. Vì vậy Right Alt và Right Ctrl ở đó không phải là các phím bổ trợ thuần túy, và tính năng đọc chính tả thay vào đó bật/tắt bằng `Alt + Space`.

Chỉ báo bàn phím xuất hiện ở phía bên phải của thanh trên cùng khi bạn có nhiều hơn một bố cục bàn phím hoặc phương thức nhập. Nhấp vào nó để chuyển ngôn ngữ nhập; tiếng Nhật hiển thị あ cho hiragana. Nếu bạn cũng có nhiều bố cục bàn phím, hãy nhấp chuột phải vào chỉ báo để chuyển qua lại giữa các bố cục đó.

Để chọn giữa các lựa chọn ký tự tiếng Nhật, hãy chuyển sang tiếng Nhật, gõ một từ như `nihongo`, rồi nhấn `Space` hai lần. Nhấn `Enter` để chấp nhận lựa chọn của bạn.

### Điều cần biết

- Các phím Hangul, Zhuyin và Cangjie giữ ở vị trí tiêu chuẩn của chúng ngay cả khi bạn gõ chữ Latin bằng Dvorak, Colemak hoặc AZERTY. Nếu phím của bạn không như vậy, vì bạn đã thêm Hangul hoặc Chewing trên một phiên bản Omarchy cũ hơn, hãy bỏ chọn và chọn lại nó trong _Thiết lập > Bàn phím > Phương thức nhập_ để chuyển các phím của nó tới đó. Omarchy sẽ không động đến một bộ gõ mà bạn đã dùng để gõ.
- `Ctrl + Space` vẫn khả dụng cho Tmux và Herdr, và `Shift + CapsLock` vẫn là phím compose.
- `Super + I` hoạt động cùng với bất kỳ phím chuyển đổi Fcitx nào bạn đã dùng, và các phím chuyển đổi tùy chỉnh của bạn được giữ nguyên. Bạn có thể ghi đè phím tắt này trong _Thiết lập > Bàn phím > Phím tắt_.
- Quick, Boshiamy và Array đi kèm cùng gói với Cangjie và xuất hiện trong bộ chọn _Phương thức nhập_.
- Cả phương thức nhập và phím compose đều chạy trên dịch vụ [Fcitx5](https://fcitx-im.org/) đã đang chạy trong mọi phiên. Đối với các bố cục hoặc phím của bộ gõ thay thế, hãy cài đặt công cụ cài đặt của nó bằng `omarchy pkg add fcitx5-configtool` và khởi chạy nó từ terminal.

### Từ terminal

`omarchy setup keyboard` và `omarchy setup input` mở cùng các bộ chọn như menu. Để thêm trực tiếp một ngôn ngữ, hãy dùng `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` hoặc `cangjie5`.
