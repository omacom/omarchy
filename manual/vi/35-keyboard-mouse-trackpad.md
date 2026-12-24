# Bàn phím, Chuột, Bàn di chuột

Bố cục bàn phím và ngôn ngữ nhập được chọn từ menu Omarchy (`Super + Space`), trong _Setup > Keyboard_. Mọi thứ chi tiết hơn, như tốc độ lặp phím, độ nhạy con trỏ, cuộn tự nhiên và cử chỉ bàn di chuột, được đặt trong _Setup > Input_, nơi mở cài đặt thiết bị nhập của bạn trong trình soạn thảo. Bất cứ thứ gì bạn đặt ở đó sẽ thay thế mặc định của Omarchy.

## Bố cục bàn phím

Chọn các bố cục bạn dùng để gõ, chẳng hạn như tiếng Anh và tiếng Pháp, trong _Setup > Keyboard > Layouts_. Các lựa chọn cũng chính là những lựa chọn mà trình cài đặt đã đưa ra. Khi có nhiều hơn một bố cục, nhấn `Super + I` để chuyển lần lượt qua chúng và `Super + Shift + I` để quay lại, hoặc dùng chỉ báo bàn phím xuất hiện ở bên phải thanh trên cùng.

## Tinh chỉnh bàn phím, chuột và bàn di chuột

Hyprland cho phép bạn cấu hình mọi thiết bị nhập của mình rất chi tiết. Bạn có thể thay đổi tốc độ lặp phím cho nhanh siêu thanh hoặc khiến bàn di chuột dùng cuộn tự nhiên. Đây là ví dụ về những gì cần đặt trong _Setup > Input_:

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

Bạn có thể [xem tất cả các tùy chọn thiết bị nhập](https://wiki.hypr.land/Configuring/Basics/Variables/#input) trên wiki Hyprland.

### Phím compose

CapsLock hoạt động như một Caps Lock bình thường, và `Shift + CapsLock` là phím compose, phím bắt đầu [emoji nhanh](10-hotkeys.md#quick-emojis) và [các hoàn thiện nhanh khác](10-hotkeys.md#quick-completions). Nếu bạn muốn đặt phím compose ở nơi khác, hãy thay thế `omarchy:shift_caps_compose` trong `kb_options`. Ví dụ, đoạn này chuyển phím compose sang Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Dùng Alt làm Super

Trên một số bàn phím, dùng phím Windows hoặc Cmd làm Super không tiện. Bạn có thể hoán đổi nó với Alt bằng thay đổi này:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Phím chức năng

Hàng trên cùng của bàn phím laptop gửi các phím media (âm lượng, độ sáng và vân vân) theo mặc định, và giữ `Fn` sẽ cho F1-F12. `Fn + Esc` khóa nó theo chiều ngược lại cho đến khi bạn nhấn lại.

Hầu hết bàn phím tự ghi nhớ khóa đó. Laptop ASUS và bàn phím kiểu Apple để việc này cho Linux, hệ điều hành khởi động chúng ở các phím media mỗi lần khởi động. Để chúng khởi động ở F1-F12 thay vào đó, hãy chạy `omarchy device keyboard toprow fnkeys` (và `omarchy device keyboard toprow mediakeys` để quay lại). Trên một số laptop, thay đổi có hiệu lực sau khi khởi động lại. Máy Mac Apple Silicon giữ cài đặt riêng của chúng.

## Cử chỉ bàn di chuột

Vuốt trên bàn di chuột để di chuyển quanh desktop:

| Cử chỉ | Hành động |
| --- | --- |
| Ba ngón sang trái / phải | Workspace trước / tiếp theo, kể cả các workspace trống |
| Ba ngón lên | Bật/tắt AI console |
| Ba ngón xuống | Mở menu Omarchy |
| Bốn ngón sang trái / phải | Di chuyển cửa sổ đang hoạt động sang workspace trước / tiếp theo |
| Bốn ngón xuống | Bật/tắt toàn màn hình |

Để thay đổi một cử chỉ, hãy hủy đặt nó trong _Setup > Input_ trước khi thêm [cử chỉ bàn di chuột](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/) của riêng bạn, vì Hyprland sẽ không chấp nhận hai cử chỉ trên cùng số ngón và cùng hướng:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Để tắt tất cả cử chỉ của Omarchy, đặt `omarchy_default_gestures = false` gần đầu `~/.config/hypr/hyprland.lua`, trước khi các mặc định của Omarchy được tải.

Trên laptop Dell XPS có bàn di chuột xúc giác, bạn cũng có thể đặt lực nhấn thành low, mid hoặc high trong _Trigger > Hardware > Touchpad Haptics_.

## Gõ tiếng Trung, tiếng Nhật và tiếng Hàn

Các ngôn ngữ này được gõ thông qua một bộ gõ: bạn gõ âm hoặc nét trên bàn phím thông thường, và bộ gõ biến chúng thành ký tự. Omarchy thiết lập sẵn một bộ gõ cho bạn và cho mọi ngôn ngữ cùng phím tắt chuyển đổi.

### Thiết lập

Khi cài đặt, hãy chọn Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin) hoặc Hong Kong (Cangjie) khi trình cài đặt hỏi về bàn phím của bạn. Omarchy tự động cấu hình bàn phím và bộ gõ tương ứng, kể cả trong quá trình thiết lập khởi động lần đầu ngoại tuyến.

| Lựa chọn trong trình cài đặt | Bộ gõ |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc với bố cục bàn phím US |
| Korean | Hangul hai bộ tiêu chuẩn |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, theo cách sắp xếp Zhuyin tiêu chuẩn của nó |
| Hong Kong (Cangjie) | Cangjie, với dạng ký tự Hong Kong |

Sau khi cài đặt, thêm hoặc gỡ bộ gõ trong _Setup > Keyboard > Input Methods_. Giống như _Layouts_, bộ chọn mở bên trong menu Omarchy với các lựa chọn hiện tại của bạn được đánh dấu. Nhấp hoặc nhấn `Enter` để bật/tắt một lựa chọn, và mỗi thay đổi áp dụng ngay lập tức. Bỏ chọn một bộ gõ sẽ loại nó khỏi vòng chuyển đổi mà không gỡ cài đặt nó, và bố cục bàn phím vẫn khả dụng.

Chọn một ngôn ngữ nhập không thay đổi ngôn ngữ desktop. Ngược lại, chọn Japanese, Korean hoặc Chinese trong _Setup > Region > Language_ sẽ thêm bộ gõ của nó khi bạn chưa có bộ gõ nào.

### Chuyển đổi trong khi gõ

Việc gõ bắt đầu ở chế độ Latin.

| Phím | Tác dụng |
| --- | --- |
| `Super + I` | Chuyển sang bộ gõ hoặc bố cục bàn phím tiếp theo |
| `Super + Shift + I` | Chuyển ngược lại, vì vậy với ba lựa chọn đã cấu hình, bạn có thể di chuyển giữa hai lựa chọn kề nhau |
| Chạm `Shift` một mình | Thoát khỏi một bộ gõ như Pinyin để sang chữ Latin, và quay lại ở lần chạm tiếp theo, theo cách Sogou, Microsoft Pinyin và macOS hoạt động. `Shift` cộng một chữ cái vẫn gõ chữ hoa. |
| 全角/半角 (Japanese keyboards) | Bật/tắt nhập tiếng Nhật |
| 変換 / 無変換 (Japanese keyboards) | Bật / tắt nhập tiếng Nhật |
| 한/영 (Korean) | Bật và tắt Hangul |
| 한자 (Korean) | Chuyển đổi sang Hanja |

Với Korean, 한/영 và 한자 hoạt động dù bàn phím của bạn có phím chuyên dụng hay gửi Right Alt và Right Ctrl cho chúng, như nhiều laptop vẫn làm. Vì vậy Right Alt và Right Ctrl không phải là phím bổ trợ thuần túy ở đó, và đọc chính tả bật/tắt bằng `Alt + Space` thay vào đó.

Chỉ báo bàn phím xuất hiện ở bên phải thanh trên cùng khi bạn có nhiều hơn một bố cục bàn phím hoặc bộ gõ. Nhấp vào nó để chuyển ngôn ngữ nhập; Japanese hiển thị あ cho hiragana. Nếu bạn cũng có nhiều bố cục bàn phím, nhấp chuột phải vào chỉ báo để chuyển lần lượt qua chúng.

Để chọn giữa các lựa chọn ký tự tiếng Nhật, chuyển sang Japanese, gõ một từ chẳng hạn như `nihongo`, rồi nhấn `Space` hai lần. Nhấn `Enter` để chấp nhận lựa chọn của bạn.

### Điều cần biết

- Các phím Hangul, Zhuyin và Cangjie giữ nguyên vị trí tiêu chuẩn của chúng ngay cả khi bạn gõ chữ Latin bằng Dvorak, Colemak hoặc AZERTY. Nếu phím của bạn không như vậy, vì bạn đã thêm Hangul hoặc Chewing trên một phiên bản Omarchy cũ hơn, hãy bỏ chọn và chọn lại nó trong _Setup > Keyboard > Input Methods_ để di chuyển các phím của nó đến đó. Omarchy để yên một engine mà bạn đã dùng để gõ.
- `Ctrl + Space` vẫn khả dụng cho Tmux và Herdr, và `Shift + CapsLock` vẫn là phím compose.
- `Super + I` hoạt động bên cạnh bất kỳ phím chuyển đổi Fcitx nào bạn đã dùng, và các phím chuyển đổi tùy chỉnh của bạn được giữ nguyên. Bạn có thể ghi đè phím tắt trong _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy và Array nằm trong cùng gói với Cangjie và xuất hiện trong bộ chọn _Input Methods_.
- Cả bộ gõ và phím compose đều chạy trên dịch vụ [Fcitx5](https://fcitx-im.org/) đã chạy trong mọi phiên. Để có bố cục hoặc phím engine thay thế, hãy cài đặt công cụ cài đặt của nó bằng `omarchy pkg add fcitx5-configtool` và khởi chạy nó từ terminal.

### Từ terminal

`omarchy setup keyboard` và `omarchy setup input` mở cùng các bộ chọn như menu. Để thêm trực tiếp một ngôn ngữ, dùng `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` hoặc `cangjie5`.
