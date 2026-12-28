# Các công cụ phát triển

Omarchy được làm ra để lập trình. Chương này trình bày các trình soạn thảo, môi trường ngôn ngữ, Docker và các công cụ Git đã được cài sẵn hoặc chỉ cách một lựa chọn trong menu Omarchy.

## Các trình soạn thảo thay thế

Omarchy đi kèm với [Plain](20-guis.md#plain) làm trình soạn thảo mặc định trên các bản cài đặt mới và [Neovim](30-neovim.md) được cài sẵn, nhưng nếu bạn muốn thứ gì đó phổ biến và quen thuộc hơn một chút, hãy mở menu Omarchy (`Super + Space`) và xem các lựa chọn trong _Install > Editor_: VSCode, Grok Build (trước đây là Cursor), Zed, Sublime Text, Helix, Vim và Emacs.

Nếu bạn không tìm thấy thứ mình đang tìm, hãy kiểm tra _Install > Package_ để xem có gói Arch nào cho nó không, và nếu không, hãy thử _Install > AUR_ để kiểm tra AUR, Arch User Repository chứa các gói do cộng đồng tạo ra. Xem [các gói khác](17-other-packages.md).

Trình soạn thảo `vi` gốc cũng có sẵn ngay từ đầu. Chạy `vi filename` để sửa một tệp trong terminal.

Tính năng khớp theme được cung cấp cho `VSCode`, `Grok Build`, `VSCodium` và `Helix`.

Bạn có thể đặt trình soạn thảo mặc định trên toàn hệ thống trong _Setup > Defaults > Editor_.

## Môi trường

Omarchy hỗ trợ thiết lập hàng loạt môi trường phát triển thông qua mục _Install > Development_ của menu Omarchy (`Super + Space`). Tất nhiên bạn sẽ tìm thấy _Ruby on Rails_, nhưng cũng có cả ba runtime chính cho JavaScript (Node.js, Bun, Deno), cũng như các framework PHP phổ biến như Laravel và Symfony. Ồ, và còn có Go, Rust, Python, Java, Elixir (với Phoenix), .NET, OCaml, Zig, Clojure và Scala nữa. Lựa chọn rất phong phú!

Phần lớn các môi trường này được quản lý bởi [Mise](https://mise.jdx.dev/). Đó là một công cụ cho phép bạn cài đặt và chạy nhiều phiên bản của một ngôn ngữ lập trình trên cùng một máy. Nó giống như rbenv hoặc rvm cho Ruby hoặc virtualenv cho Python, nhưng hoạt động cho nhiều môi trường khác nhau.

Để tự cài đặt, chẳng hạn, Ruby, bạn sẽ chạy `mise use -g ruby`, lệnh này sẽ vừa cài đặt Ruby vừa đặt nó làm mặc định toàn cục. Hoặc, nếu dự án của bạn có tệp `.ruby-version`, bạn chỉ cần chạy `mise i` trong thư mục gốc của dự án đó.

Mise chỉ quản lý các runtime bạn thiết lập từ _Install > Development_ hoặc tự thiết lập bằng `mise use`; Omarchy không tự cài đặt bất cứ thứ gì thông qua nó. `omarchy update` cập nhật chúng cùng với phần còn lại của Omarchy, và alias `mup` chỉ cập nhật các công cụ do Mise quản lý.

## Các công cụ CLI được cài sẵn

`uv`, Node.js và `playwright-cli` (để các agent điều khiển trình duyệt, sử dụng Chrome đã cài đặt) được cài đặt dưới dạng các gói, và `omarchy update` giữ chúng luôn cập nhật cùng với phần còn lại của hệ thống. [Hunk](https://github.com/modem-dev/hunk) cùng các CLI của GitHub, Basecamp, Cloudflare và HEY chỉ cách một lựa chọn trong _Install > CLI_, và [các coding agent](32-ai.md) trong _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) hầu như không cần giới thiệu. Nó cho phép bạn chạy các container cô lập, và Omarchy cài đặt mọi thứ cần thiết để chạy nó tốt, bao gồm chính Docker và [Docker Compose](https://docs.docker.com/compose/).

Trên dòng lệnh, bạn chạy Docker bằng `sudo`: `sudo docker ps`, `sudo docker compose up`. Các công cụ đồ họa giao tiếp với Docker, như [Windows VM](24-windows-vm.md), sẽ yêu cầu ủy quyền khi cần.

Đó là vì theo mặc định, người dùng của bạn *không* thuộc nhóm `docker`. Nhóm đó về cơ bản là root không cần mật khẩu: bất cứ thứ gì thuộc nhóm đó đều có thể `docker run -v /:/host` và chiếm quyền kiểm soát máy, vì vậy một script hoặc dependency lậu duy nhất chạy dưới quyền của bạn nếu không sẽ chỉ cách root một lệnh duy nhất.

Nếu bạn muốn tiện lợi chạy Docker mà không cần `sudo` và hiểu rõ sự đánh đổi, hãy bật nó từ _Setup > Security > Sudoless Docker_ (hoặc chạy `omarchy security sudoless docker`), lệnh này sẽ thêm bạn vào nhóm `docker` sau một cảnh báo. Sau đó `docker` thuần và alias `d` sẽ hoạt động mà không cần `sudo`.

Bạn có thể thiết lập các cơ sở dữ liệu phổ biến cho phát triển cục bộ trong Docker bằng _Install > Development > Docker DB_ trong menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) là `gh`, để làm việc với các repository, issue và pull request từ terminal. _Setup > Git_ cài đặt nó khi bạn chọn đăng nhập vào GitHub tại đó: nó mở trang token mới của GitHub với tên máy tính của bạn và các scope phù hợp đã được điền sẵn, vì vậy bạn chỉ cần tạo token và dán lại. Hoặc cài đặt riêng nó từ _Install > CLI > GitHub_. Sau đó `gh repo clone org/repo` sẽ clone một repository; chạy `gh --help` để khám phá các lệnh của nó.

[Lazygit](29-tuis.md#lazygit) được cài sẵn để làm việc với chính Git.
