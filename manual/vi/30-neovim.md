# Neovim

[Neovim](https://neovim.io/) là một trình soạn thảo văn bản điều khiển bằng bàn phím chạy trong terminal. Nó không phải là trình soạn thảo mặc định trên các bản cài đặt mới (đó là [Plain](20-guis.md#plain)), nhưng nó được cài sẵn với một thiết lập hoàn chỉnh, gói `omarchy-nvim`, đã được tinh chỉnh đầy tâm huyết để phô diễn những gì tốt nhất có thể làm được ngay từ đầu. Mà bạn không cần phải viết lấy một dòng cấu hình nào! Nó được xây dựng trên [LazyVim](https://www.lazyvim.org/), một bản phân phối gồm các plugin và cấu hình của Neovim. Nó tuyệt lắm.

Neovim là một bản hiện thực hiện đại của [trình soạn thảo vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) do Bill Joy tạo ra từ tận năm 1976. Nó là một trình soạn thảo theo chế độ, trong đó chế độ chèn và chế độ lệnh được tách riêng, và nó gần như là một siêu năng lực một khi bạn học được dù chỉ một phần nhỏ trong bộ lệnh phím vô cùng phong phú của nó. Nhưng đường học của nó cũng dốc ra trò đấy!

## Khởi động Neovim

Thường thì cách dễ nhất để dùng Neovim là điều khiển nó từ terminal bằng cách di chuyển đến thư mục bạn muốn làm việc và gõ `n`. `n` là bí danh của `nvim`, lệnh này sẽ mở thư mục hiện tại theo mặc định. Bạn có thể mở một tệp duy nhất bằng `n myfile.txt`.

`Super + Shift + N` khởi chạy trình soạn thảo mặc định của bạn, vốn là Plain trên các bản cài đặt mới. Hãy chọn Neovim trong _Setup > Defaults > Editor_ để thay vào đó nó khởi chạy Neovim.

## Học vim

Nếu bạn hoàn toàn mới với cách soạn thảo kiểu vim, tôi khuyên bạn nên xem [loạt video Vim As Your Editor của ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) trên YouTube. Loạt video đó sẽ dạy bạn những điều cơ bản. Chỉ cần biết rằng, không giống như các trình soạn thảo phổ thông quen thuộc hơn, bạn sẽ mất nhiều thời gian hơn để đạt được mức thành thạo cơ bản với vim. Nhưng một khi đã làm được, phần thưởng cũng lớn hơn.

Nếu bạn muốn nắm được ngôn ngữ vim cơ bản, tôi đã viết về [cú pháp ba phần](https://world.hey.com/dhh/wonderful-vi-a1d034d3) và cách tung ra những chiêu kết hợp cực chất đó!

Neovim về cơ bản có thể tùy chỉnh vô hạn. Nếu bạn thực sự muốn chơi tới bến, bạn có thể tự tạo cấu hình Neovim của riêng mình từ đầu. Có một khóa học tuyệt vời từ [Typecraft về thiết lập Neovim từ đầu](https://www.youtube.com/watch?v=zHTeCSVAFNY). Và [ThePrimeagen cũng có một khóa như vậy](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Kiến thức cơ bản về LazyVim

Tôi sẽ không dạy bạn vim trong phần giới thiệu ngắn này, nhưng tôi có thể chỉ cho bạn một vài điều cơ bản về LazyVim, và cách di chuyển trong đó.

Trước tiên, Neovim có khái niệm phím leader. Đó về cơ bản là cổng vào mọi lệnh. LazyVim đã đặt phím đó là `Space`. Vì vậy, bạn chỉ cần nhấn phím đó, chờ một giây, và bạn sẽ thấy một loạt tùy chọn được giải thích ngay tại chỗ.

Dưới đây là một số lệnh cơ bản mà tôi dùng suốt:

- `Space Space` - Tìm mờ bất kỳ tệp nào trong thư mục hiện tại.
- `Space S G` - Tìm kiếm trong tất cả các tệp bằng grep với bản xem trước.
- `Space E` - Bật/tắt cây tệp.
- `Ctrl + W W` - Nhảy qua lại giữa cây tệp và trình soạn thảo.
- `Shift + H` - Di chuyển sang trái giữa các tab đang mở (vim gọi chúng là buffer).
- `Shift + L` - Di chuyển sang phải giữa các tab đang mở.
- `Space B D` - Đóng một tab.
- `Space B O` - Đóng tất cả các tab khác ngoại trừ tab hiện tại.
- `Space G G` - Khởi chạy LazyGit trong một khung nổi từ thư mục hiện tại.
- `Space U W` - Bật/tắt xuống dòng mềm.

Khi bạn đang ở trong cây tệp (`Space E` để hiện nó, `Ctrl + W W` để nhảy qua đó), bạn có thể thêm một tệp mới bằng `a` hoặc một thư mục mới bằng `A`. Nhấn `?` khi đang ở trong cây để xem tất cả các lệnh.

Bạn có thể xem tất cả các lệnh có thể dùng trên [trang LazyVim Keymaps](https://www.lazyvim.org/keymaps), và những lệnh ở trên cũng có trong tài liệu tham khảo [phím tắt](10-hotkeys.md#neovim-w-lazyvim).

## Dùng Neovim để sửa bằng sudo

Nếu bạn cần sửa các tệp mà bạn chỉ có thể thay đổi với tư cách quản trị viên (root), hãy chạy `sudoedit /etc/sudoers.d/00-sudo-only-file`. Lệnh này mở trình soạn thảo mặc định của bạn, vì vậy hãy đặt Neovim trong _Setup > Defaults > Editor_ nếu bạn muốn dùng nó ở đó với tất cả các plugin của mình.
