# Công cụ phát triển

## Các trình soạn thảo thay thế

Omarchy đi kèm Plain là trình soạn thảo mặc định trên các bản cài đặt mới và [Neovim](https://neovim.io/) được cài sẵn, nhưng nếu bạn muốn thứ gì đó phổ biến và quen thuộc hơn một chút, bạn có thể chạy Omarchy Menu (`Super + Space`) và xem các tùy chọn trong _Install > Editor_. Chúng tôi có VSCode, Cursor, Zed, Sublime Text, Helix, Vim, và Emacs được liệt kê ở đó. Nếu bạn không tìm thấy thứ mình đang tìm, hãy xem _Install > Package_, và kiểm tra xem nó có trong một Arch package nào không (và nếu không, hãy thử _Install > AUR_ để kiểm tra AUR).

Trình soạn thảo `vi` gốc cũng có sẵn ngay từ đầu. Chạy `vi filename` để sửa một file trong terminal.

Việc khớp theme được cung cấp cho `VSCode`, `Cursor`, `VSCodium`, và `Helix`.

Bạn có thể đặt trình soạn thảo mặc định trên toàn hệ thống trong `Setup > Defaults > Editor`.

## Môi trường

Omarchy hỗ trợ thiết lập cả loạt môi trường phát triển thông qua mục _Install > Development_ của Omarchy Menu (`Super + Space`). Tất nhiên bạn sẽ tìm thấy _Ruby on Rails_, nhưng cũng có cả ba runtime chính cho JavaScript (Node.js, Bun, Deno), cũng như các framework PHP phổ biến như Laravel và Symfony. Ồ, và còn có Go, Rust, Python, Java, Elixir (với Phoenix), .NET, OCaml, Zig, Clojure, và Scala nữa. Lựa chọn rất phong phú!

Phần lớn các môi trường này được quản lý bởi [Mise](https://mise.jdx.dev/). Đó là một công cụ cho phép bạn cài đặt và chạy nhiều phiên bản của một ngôn ngữ lập trình trên cùng một máy. Nó giống như rbenv hoặc rvm cho Ruby hoặc virtualenv cho Python, nhưng nó hoạt động cho nhiều môi trường khác nhau.

Để cài đặt, chẳng hạn, Ruby, bạn sẽ chạy `mise use -g ruby`, lệnh này sẽ vừa cài đặt Ruby vừa đặt nó làm mặc định toàn cục. Hoặc, nếu dự án của bạn có một file .ruby-version, bạn có thể chỉ cần chạy `mise i` trong thư mục gốc của dự án đó.

## Các công cụ CLI được cài sẵn

`uv`, Node.js, và `playwright-cli` (để các agent điều khiển một trình duyệt, bằng Chrome đã cài đặt) được cài đặt dưới dạng các package, và `omarchy update` giữ chúng luôn cập nhật cùng với phần còn lại của hệ thống. [Hunk](https://github.com/modem-dev/hunk) và các CLI của GitHub, Basecamp, Cloudflare và HEY chỉ cách một lần chọn trong _Install > CLI_, và [các agent lập trình](17-ai.md) trong _Install > AI > CLI_.

mise chỉ quản lý các runtime bạn thiết lập từ _Install > Development_; Omarchy tự nó không cài đặt gì thông qua nó. Chạy `omarchy update` để cập nhật chúng cùng với phần còn lại của Omarchy; alias `mup` chỉ cập nhật các công cụ được mise quản lý. Để thêm một công cụ khác vào cấu hình của riêng bạn, hãy dùng `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) hầu như không cần giới thiệu. Nó cho phép bạn chạy các container tách biệt, và Omarchy cài đặt mọi thứ cần thiết để chạy nó thật tốt, bao gồm chính Docker và [Docker Compose](https://docs.docker.com/compose/).

Theo mặc định, người dùng của bạn *không* nằm trong group `docker`. Group đó thực tế là root không cần mật khẩu — bất cứ thứ gì trong đó đều có thể `docker run -v /:/host` và chiếm quyền điều khiển máy — vì vậy một script hoặc dependency nguy hại duy nhất chạy dưới quyền của bạn nếu không sẽ chỉ cách root một lệnh. Vì vậy trên dòng lệnh bạn chạy Docker bằng `sudo` (`sudo docker ps`, `sudo docker compose up`), và các công cụ đồ họa giao tiếp với daemon — Windows VM — sẽ yêu cầu ủy quyền khi chúng cần. Nếu bạn muốn lấy lại sự tiện lợi của thiết lập không cần group và hiểu rõ sự đánh đổi, hãy bật nó từ **Setup > Security > Sudoless Docker** (hoặc chạy `omarchy-setup-security-sudoless-docker`), thao tác này sẽ thêm bạn vào group `docker` sau một cảnh báo; sau đó `docker` thông thường và alias `d` hoạt động mà không cần `sudo` trở lại.

Bạn có thể thiết lập các cơ sở dữ liệu phổ biến cho phát triển cục bộ trong Docker bằng _Install > Development > Docker DB_ trong Omarchy menu.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) là `gh`, để làm việc với các repository, issue, và pull request từ terminal. _Setup > Git_ cài đặt nó khi bạn chọn đăng nhập vào GitHub ở đó: nó mở trang token mới của GitHub với tên máy tính của bạn và các scope phù hợp đã được điền sẵn, vì vậy bạn chỉ cần tạo token và dán lại. Hoặc cài đặt nó riêng từ _Install > CLI > GitHub_. Sau đó `gh repo clone org/repo` clone một repository; chạy `gh --help` để khám phá các lệnh của nó.

[Lazygit](https://github.com/jesseduffield/lazygit) được cài sẵn để làm việc với chính Git.
