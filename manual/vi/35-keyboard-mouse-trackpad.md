# Bàn phím, Chuột, Trackpad

Bố cục bàn phím và ngôn ngữ nhập liệu được chọn từ menu Omarchy (`Super + Space`), trong _Setup > Keyboard_. Mọi thứ chi tiết hơn, như tốc độ lặp phím, độ nhạy con trỏ, cuộn tự nhiên và cử chỉ trackpad, được đặt trong _Setup > Input_, nơi mở cài đặt nhập liệu của bạn trong trình soạn thảo. Bất cứ thứ gì bạn đặt ở đó sẽ thay thế mặc định của Omarchy.

## Bố cục bàn phím

Chọn các bố cục bạn gõ, chẳng hạn như tiếng Anh và tiếng Pháp, trong _Setup > Keyboard > Keyboard Inputs_. Các lựa chọn giống hệt những lựa chọn mà trình cài đặt đã đưa ra. Khi có nhiều hơn một bố cục, nhấn `Super + I` để chuyển qua từng bố cục và `Super + Shift + I` để quay lại, hoặc dùng chỉ báo bàn phím xuất hiện ở phía bên phải của thanh trên cùng.

## Tinh chỉnh bàn phím, chuột và trackpad

Hyprland cho phép bạn cấu hình mọi thiết bị nhập liệu của mình rất chi tiết. Bạn có thể thay đổi tốc độ lặp phím nhanh đến mức siêu thanh hoặc khiến trackpad dùng cuộn tự nhiên. Đây là ví dụ về những gì cần đặt trong _Setup > Input_:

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

CapsLock hoạt động như một phím Caps Lock bình thường, và `Shift + CapsLock` là phím compose, phím bắt đầu [emoji nhanh](10-hotkeys.md#quick-emojis) và [các gợi ý hoàn thành khác](10-hotkeys.md#quick-completions). Nếu bạn muốn đặt phím compose ở nơi khác, hãy thay thế `omarchy:shift_caps_compose` trong `kb_options`. Ví dụ, đoạn này chuyển phím compose sang Right Alt:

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

Hàng trên cùng của bàn phím laptop gửi các phím đa phương tiện (âm lượng, độ sáng và vân vân) theo mặc định, và giữ `Fn` sẽ cho F1-F12. `Fn + Esc` khóa nó theo chiều ngược lại cho đến khi bạn nhấn lại.

Hầu hết các bàn phím tự ghi nhớ khóa đó. Laptop ASUS và các bàn phím kiểu Apple để việc này cho Linux, hệ điều hành khởi động chúng ở các phím đa phương tiện mỗi lần khởi động. Để chúng khởi động ở F1-F12 thay vào đó, hãy chạy `omarchy device keyboard toprow fnkeys` (và `omarchy device keyboard toprow mediakeys` để quay lại). Trên một số laptop, nó có hiệu lực sau khi khởi động lại. Các máy Mac Apple Silicon giữ cài đặt riêng của chúng.

## Cử chỉ trackpad

Vuốt trên trackpad để di chuyển quanh desktop:

| Cử chỉ | Thao tác |
| --- | --- |
| Ba ngón sang trái / phải | Workspace trước / tiếp theo, bao gồm cả các workspace trống |
| Ba ngón lên | Bật/tắt bảng điều khiển AI |
| Ba ngón xuống | Mở menu Omarchy |
| Bốn ngón sang trái / phải | Di chuyển cửa sổ đang hoạt động sang workspace trước / tiếp theo |
| Bốn ngón xuống | Bật/tắt toàn màn hình |

Để thay đổi một cử chỉ, hãy hủy đặt nó trong _Setup > Input_ trước khi thêm [cử chỉ trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) của riêng bạn, vì Hyprland sẽ không chấp nhận hai cử chỉ trên cùng số ngón và cùng hướng:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Để tắt tất cả các cử chỉ của Omarchy, hãy đặt `omarchy_default_gestures = false` ở gần đầu của `~/.config/hypr/hyprland.lua`, trước khi các mặc định của Omarchy được tải.

Trên các laptop Dell XPS có touchpad haptic, bạn cũng có thể đặt lực nhấn thành low, mid hoặc high trong _Trigger > Hardware > Touchpad Haptics_.

## Gõ tiếng Trung, tiếng Nhật và tiếng Hàn

Các ngôn ngữ này được gõ thông qua một phương thức nhập liệu: bạn gõ âm hoặc nét trên một bàn phím thông thường, và phương thức nhập liệu biến chúng thành ký tự. Omarchy thiết lập sẵn một phương thức cho bạn và cấp cho mọi ngôn ngữ cùng một phím tắt chuyển đổi.

### Thiết lập

Khi cài đặt, hãy chọn Tiếng Nhật, Tiếng Hàn, Tiếng Trung (Giản thể, Pinyin), Đài Loan (Zhuyin) hoặc Hồng Kông (Cangjie) khi trình cài đặt hỏi về bàn phím của bạn. Omarchy tự động cấu hình bàn phím và phương thức nhập liệu phù hợp, bao gồm cả trong quá trình thiết lập khởi động lần đầu ngoại tuyến.

| Lựa chọn trong trình cài đặt | Phương thức nhập liệu |
| --- | --- |
| Tiếng Nhật | Mozc |
| Tiếng Nhật (bàn phím US) | Mozc với bố cục bàn phím US |
| Tiếng Hàn | Hangul hai bộ tiêu chuẩn |
| Tiếng Trung (Giản thể, Pinyin) | Pinyin |
| Đài Loan (Zhuyin) | Chewing, với cách sắp xếp Zhuyin tiêu chuẩn |
| Hồng Kông (Cangjie) | Cangjie, với dạng chữ Hồng Kông |

Sau khi cài đặt, thêm hoặc xóa các phương thức nhập liệu trong _Setup > Keyboard > Input Methods_. Giống như _Keyboard Inputs_, bộ chọn mở bên trong menu Omarchy với các lựa chọn hiện tại của bạn đã được đánh dấu. Nhấp chuột hoặc nhấn `Enter` để bật/tắt một lựa chọn, và mỗi thay đổi áp dụng ngay lập tức. Bỏ chọn một phương thức nhập liệu sẽ loại nó khỏi chu trình chuyển đổi mà không gỡ cài đặt nó, và bố cục bàn phím vẫn khả dụng.

Chọn một ngôn ngữ nhập liệu không thay đổi ngôn ngữ desktop. Ngược lại, chọn Tiếng Nhật, Tiếng Hàn hoặc Tiếng Trung trong _Setup > Region > Language_ sẽ thêm phương thức nhập liệu của nó khi bạn chưa có phương thức nào.

### Chuyển đổi trong khi gõ

Việc gõ bắt đầu ở chế độ Latin.

| Phím | Tác dụng |
| --- | --- |
| `Super + I` | Chuyển sang phương thức nhập liệu hoặc bố cục bàn phím tiếp theo |
| `Super + Shift + I` | Chuyển ngược lại, vì vậy với ba mục đã cấu hình, bạn có thể di chuyển giữa hai mục kề nhau |
| Chạm `Shift` một mình | Thoát khỏi một phương thức nhập liệu như Pinyin để sang chữ Latin, và quay lại ở lần chạm tiếp theo, giống như cách Sogou, Microsoft Pinyin và macOS hoạt động. `Shift` cộng với một chữ cái vẫn gõ ra chữ hoa. |
| 全角/半角 (bàn phím tiếng Nhật) | Bật/tắt nhập liệu tiếng Nhật |
| 変換 / 無変換 (bàn phím tiếng Nhật) | Bật / tắt nhập liệu tiếng Nhật |
| 한/영 (tiếng Hàn) | Bật và tắt Hangul |
| 한자 (tiếng Hàn) | Chuyển đổi sang Hanja |

Với tiếng Hàn, 한/영 và 한자 hoạt động dù bàn phím của bạn có phím chuyên dụng hay gửi Right Alt và Right Ctrl cho chúng, như nhiều laptop vẫn làm. Vì vậy Right Alt và Right Ctrl không phải là các phím bổ trợ thuần túy ở đó, và tính năng đọc chính tả bật/tắt bằng `Alt + Space` thay vào đó.

Chỉ báo bàn phím xuất hiện ở phía bên phải của thanh trên cùng khi bạn có nhiều hơn một bố cục bàn phím hoặc phương thức nhập liệu. Nhấp vào nó để chuyển đổi ngôn ngữ nhập liệu; tiếng Nhật hiển thị あ cho hiragana. Nếu bạn cũng có nhiều bố cục bàn phím, hãy nhấp chuột phải vào chỉ báo để chuyển qua từng bố cục đó.

Để chọn giữa các lựa chọn ký tự tiếng Nhật, hãy chuyển sang tiếng Nhật, gõ một từ chẳng hạn như `nihongo`, rồi nhấn `Space` hai lần. Nhấn `Enter` để chấp nhận lựa chọn của bạn.

### Điều cần biết

- Các phím Hangul, Zhuyin và Cangjie giữ nguyên vị trí tiêu chuẩn của chúng ngay cả khi bạn gõ chữ Latin bằng Dvorak, Colemak hoặc AZERTY. Nếu phím của bạn không như vậy, vì bạn đã thêm Hangul hoặc Chewing trên một phiên bản Omarchy cũ hơn, hãy bỏ chọn và chọn lại nó trong _Setup > Keyboard > Input Methods_ để dời các phím của nó đến đó. Omarchy để yên một engine mà bạn đã dùng để gõ.
- `Ctrl + Space` vẫn khả dụng cho Tmux và Herdr, và `Shift + CapsLock` vẫn là phím compose.
- `Super + I` hoạt động cùng với bất kỳ phím chuyển đổi Fcitx nào bạn đã dùng, và các phím chuyển đổi tùy chỉnh của bạn được giữ nguyên. Bạn có thể ghi đè phím tắt trong _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy và Array đi kèm trong cùng gói với Cangjie và xuất hiện trong bộ chọn _Input Methods_.
- Cả phương thức nhập liệu và phím compose đều chạy trên dịch vụ [Fcitx5](https://fcitx-im.org/) đã chạy trong mọi phiên. Đối với các bố cục hoặc phím engine thay thế, hãy cài đặt công cụ cài đặt của nó bằng `omarchy pkg add fcitx5-configtool` và khởi chạy nó từ terminal.

### Từ terminal

`omarchy setup keyboard` và `omarchy setup input` mở cùng các bộ chọn như menu. Để thêm trực tiếp một ngôn ngữ, hãy dùng `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` hoặc `cangjie5`.
