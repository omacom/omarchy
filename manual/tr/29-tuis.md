# Terminal Uygulamaları

TUI (terminal kullanıcı arayüzü), terminalin içinde çalışan ve klavyeden yönetilen tam ekran bir uygulamadır. Omarchy bunlara yaslanıyor çünkü hızlılar, temanızı takip ediyorlar ve SSH üzerinden de aynı şekilde çalışıyorlar. Bunlar kurulu gelenler.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit), GitHub Desktop uygulaması gibi bir şeye keyifli bir alternatif ve terminalin içinde çalışıyor.

Onu doğrudan, Git tarafından yönetilen herhangi bir dizine gidip `lazygit` çalıştırarak çalıştırabilirsiniz. Ya da onu, `Space G G` ile başlatılabildiği [Neovim](30-neovim.md) içinde çalıştırabilirsiniz.

`Tab` kullanarak farklı paneller arasında geziniyorsunuz. Files panelinde, `Space` kullanarak dosyaları staging için seçiyorsunuz ve ardından `c` kullanarak yeni bir commit oluşturabiliyorsunuz. `?` kullanarak kullanılabilir tüm komutları görebilirsiniz.

## Btop

[Btop](https://github.com/aristocratos/btop), bellek, CPU, disk ve ağ kullanımını gösteren güzel bir kaynak yöneticisi. Ayrıca tüm aktif süreçleri listeliyor ve onları yönetmenize izin veriyor.

Omarchy ona Activity Monitor (Windows'tan geliyorsanız Task Manager) diyor ve onu uygulama başlatıcıdan ya da `Super + Shift + T` tuşlarına basarak başlatıyorsunuz. Yüzen bir pencere olarak açılıyor, onu `Super + T` ile döşeyebilirsiniz.

## Herdr

[Herdr](https://herdr.dev), kodlama [ajanlarını](32-ai.md) çalıştırmak için yapılmış bir terminal çalışma alanı yöneticisi. Size çalışma alanları, sekmeler ve paneller veriyor ve hepsini, [Tmux](25-terminal.md#tmux) gibi, daha sonra ayrılıp geri gelebileceğiniz kalıcı bir oturumda çalışır halde tutuyor.

Onu (ya da mevcut oturumunuza yeniden bağlanmayı) uygulama başlatıcıdan ya da `Super + Ctrl + Return` ile başlatıyorsunuz. Omarchy, Tmux yapılandırmasını yansıtan bir Herdr yapılandırmasıyla geliyor, bu yüzden önek tuşu burada da `Ctrl + Space`. `Super + Ctrl + K` ile tüm kısayol tuşlarına göz atabilirsiniz.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch), kernel sürümü, uptime, tema, CPU, bellek ve daha fazlası gibi sistem bilgilerini gösteriyor. Popüler neofetch aracının halefi.

Omarchy bunu Omarchy menüsünde (`Super + Space`) _System > About_ olarak paketledi.

## Cliamp

[Cliamp](https://www.cliamp.stream/), Winamp 2.x'ten ilham alan, lo-fi ritimleri için yerleşik radyo istasyonlarıyla tamamlanmış retro bir terminal müzik çalar. Onu `Super + Shift + Alt + M` ile ya da Omarchy menüsünde _Apps_ altında başlatın. Tuşların tam listesi için `?` tuşuna basın.

## Peki ya Wi-Fi ve Bluetooth?

Wi-Fi ve Bluetooth için TUI'lar bulamayacaksınız. Bu işler [üst çubuktaki](09-the-top-bar.md#the-panels) panellere ait. Ağları görmek ve bağlanmak için üst çubuktaki Wi-Fi simgesine tıklayın (ya da `Super + Ctrl + N` tuşlarına basın), cihazları eşleştirmek ve bağlamak için Bluetooth simgesine tıklayın (ya da `Super + Ctrl + B` tuşlarına basın). Daha fazlası için bkz. [ağ](36-networking.md).

## Kendinizinkini ekleme

Herhangi bir terminal programı tam uygulama muamelesi görebilir. Omarchy menüsünde (`Super + Space`) _Install > TUI_ kısmına gidin, ona bir ad, bir başlatma komutu, bir pencere stili ve bir simge verin, herhangi bir başka uygulama gibi uygulama başlatıcıda görünecektir. Onu _Remove > TUI_ altında tekrar kaldırabilirsiniz.
