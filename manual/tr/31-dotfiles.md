# Dotfiles

Omarchy öncelikle `~/.config` içinde yaşayan, dotfiles denen dosyalar üzerinden yapılandırılır. Bunlar, değişiklikleriniz için sizin dosyalarınız sayılır. `/usr/share/omarchy` içinde yaşayan dosyalar Omarchy'nin kendisine aittir ve onlarla oynamamanız gerekir. `/usr/share/omarchy` içinde herhangi bir şeyi değiştirmeniz gerekirse, bunun yerine değeri `~/.config` içinde üzerine yazmalısınız.

Temel yapılandırmalar doğrudan Omarchy menüsünden (`Super + Space`) düzenlenebilir; örneğin _Setup > Keyboard > Keybindings_, _Setup > Input_ ve _Setup > Config > [file]_. Bunu bu şekilde yaptığınızda, yapılandırma düzenlemelerinden sonra yeniden başlatılması gereken herhangi bir işlem, siz düzenleyiciyi kapattıktan sonra otomatik olarak yeniden başlatılır (yeni kurulumlarda Plain, 4.6'dan önce kurulan makinelerde Neovim; bunu _Setup > Defaults > Editor_ üzerinden değiştirin).

İşte `~/.config` içindeki temel dosyaların ve neyi kontrol ettiklerinin bir listesi:

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ana Hyprland yapılandırması. Omarchy varsayılanlarını ve aşağıdaki üzerine yazma dosyalarınızı yükler. [Hyprland yapılandırmaları hakkında daha fazla bilgi edinin](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Kendi tuş atamalarınız ve varsayılanlara yönelik üzerine yazmalarınız. |
| `~/.config/hypr/monitors.lua` | Monitör panelinin kapsamadığı monitör ayarları; döndürme, ekstra modlar veya bir monitörü kapalı tutma gibi. |
| `~/.config/hypr/input.lua` | Klavye düzeninizi, farenizi ve dokunmatik yüzey ayarlarınızı kontrol eder. |
| `~/.config/hypr/looknfeel.lua` | Boşlukları, kenarlıkları, animasyonları ve görünümün geri kalanını kontrol eder. |
| `~/.config/hypr/autostart.lua` | Oturumla birlikte başlatılan ekstra işlemleri kontrol eder. |
| `~/.config/omarchy/shell.json` | Omarchy kabuğunu kontrol eder: çubuk konumu, düzen ve widget'lar, ayrıca ekran koruyucu, kilit ve boşta kalma süreleri. |
| `~/.config/foot/foot.ini` | Terminalinizi kontrol eder (foot varsayılandır). |
| `~/.XCompose` | Hızlı erişim emoji'lerinizi ve ad/e-posta otomatik tamamlamanızı tanımlar. Değişiklik yaptıktan sonra `omarchy-restart-xcompose` çalıştırmayı unutmayın. |

Kendi kurulumunuzu ince ayarlarken çok fazla değişiklik yaparsanız, tüm bu dotfiles dosyalarını yedeklemek iyi bir fikirdir. [Stow bunu yapmanın harika bir yoludur](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Kendi uygulamalarınızı oturumla başlatma

Her oturum açışınızda bir şeyin çalışmasını istiyorsanız — bir senkronizasyon hizmeti, bir sohbet uygulaması, kendi betiğiniz — onu `~/.config/hypr/autostart.lua` içine koyun:

```lua
o.launch_on_start("my-service")
```

Bu, komutu oturumun bir parçası olarak başlatır, böylece tekrar oturumu kapattığınızda düzgün şekilde temizlenir.

### Sistem olaylarında betik çalıştırma

Omarchy birkaç anda hook'ları ateşler ve kendi betiklerinizi bunlara bağlayabilirsiniz. Bunlar `~/.config/omarchy/hooks/<event>.d/` içinde yaşar; her olay için bir dizin vardır ve olay gerçekleştiğinde orada `.sample` ile bitmeyen her dosya bash ile çalışır:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Masaüstü başladıktan hemen sonra |
| `post-update` | `omarchy update` işleminin sonuna doğru, paketler, geçişler ve hizmet yeniden başlatmalarından sonra, mise araçları güncellenmeden önce |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket yapılandırmasını yeniden senkronize ettikten sonra, paketleri güncellemeden önce; bir kanal değişimi bunu aynı yenileme adımı sırasında çalıştırır |
| `theme-set` | Bir tema değişikliğinden sonra (tema adı `$1` içinde) |
| `font-set` | Bir font değişikliğinden sonra (font adı `$1` içinde) |
| `battery-low` | Pil azaldığında (yüzde `$1` içinde) |

`pre-refresh-pacman` hook'u, paket işleminden önce çalıştığı için özel depoların veya `IgnorePkg` satırlarının ait olduğu yerdir. İkisi de sizin kullanıcınız olarak çalışır. `post-update`, `omarchy update` işleminin sudo yetkisi hâlâ tazeyken çalışır, bu yüzden `sudo` kullanan bir hook parolanızı tekrar sormaz; `pre-refresh-pacman`, `omarchy refresh pacman` sudo'yu kendisi kullandıktan hemen sonra çalışır.

Bu dizinlerin her birinde zaten bir hook'un şeklini gösteren bir `.sample` dosyası bulunur — onu çalıştırmak için adından `.sample` kısmını kaldırın. Başka bir yerde yazdığınız bir betiği kurmak için `omarchy hook install post-boot ~/my-hook` kullanın; bu onu içeri kopyalar ve çalıştırılabilir yapar.

### Kendi menü girdilerinizi ekleme

Omarchy menüsü (`Super + Space`), `~/.config/omarchy/extensions/omarchy-menu.jsonc` düzenlenerek kendi satırlarınızla genişletilebilir. Girdiler noktalı bir id ile anahtarlanır ve onları ağaca yerleştiren id'dir; böylece `personal` kök menüde ve `personal.notes` onun içinde görünür:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mevcut bir id'yi yeniden kullanırsanız, yeni bir satır eklemek yerine o satırın üzerine yazarsınız. Dosya, mevcut tüm alanlar yorum olarak belgelenmiş şekilde gelir.

### Kendi kabuk export'larınızı, fonksiyonlarınızı ve alias'larınızı ekleme

Omarchy bir sürü ergonomik alias ve yararlı fonksiyonla gelir, ancak kendi eklemelerinizi istemeniz çok yaygındır. Hem alias'ları, fonksiyonları hem de export'ları `~/.bashrc` içine eklemelisiniz. Bu dosyanın üzerine güncellemelerde yazılmaz. Omarchy varsayılanlarından herhangi birini değiştirmek isterseniz, bunları da buraya güvenle ekleyebilirsiniz.

### Masaüstü için ortam değişkenleri ayarlama

Masaüstü oturumu export'ları `~/.config/uwsm/env.d/` içine aittir. Bu dosyalar masaüstünüz başlamadan önce çalışır, bu yüzden bir kabuk hatası sizi oturum açma ekranına geri gönderebilir. Bunları düzenlerken çalışan bir terminali açık tutun. Bir üzerine yazmayı devre dışı bırakmak için onu `env.d` dışına taşıyın. Bir değişiklik oturum açmayı engellerse bkz. [oturum açma kurtarma](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Dahili Omarchy dosyalarını değiştirme

Bak, bu senin bilgisayarın. Onunla istediğin her şeyi yapabilirsin, ama `/usr/share/omarchy` içindeki dosyalara doğrudan değişiklik yapmamanı tavsiye ederim. Bunlar Omarchy pacman paketine aittir, bu yüzden değişikliklerin bir sonraki güncellemede basitçe üzerine yazılır. Bunun yerine, beğenmediğin varsayılan değerlerin üzerine `~/.config/*` klasöründe yazman çok daha iyi olur.

Bu şekilde neredeyse her şeyi değiştirebilirsin; varsayılan tuş atamaları gibi. Örneğin [Obsidian](https://obsidian.md/) yerine [Joplin](https://joplinapp.org/) koymak için `~/.config/hypr/bindings.lua` dosyasını düzenle ( `omarchy-pkg-add joplin-bin` ile kur):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`, yerine koyduğunu eklemeden önce mevcut bağlamayı kaldırır. Başlatma yardımcıları ve bağlama seçenekleri de dahil olmak üzere `o.bind` ile aynı argümanları alır. Bir bağlama eklemek için `o.bind`, yerine koymadan birini kaldırmak için `hl.unbind` kullanın.

Dahili Omarchy dosyaları üzerinde kurcalamakta ısrar ederseniz, _Update > Channel > Dev_ üzerinden dev kanalına geçin. Bu, Omarchy'yi `~/omarchy` içindeki kaynak kodun bir git kopyasına bağlar; bunu gönlünüzce değiştirmekte özgürsünüz. Burada kimse size ne yapacağınızı söyleyecek değil!

### Yaptığınız değişiklikleri sıfırlama

Yapılandırmaları karmakarışık hâle getirirseniz, bunları Omarchy menüsünde _Update > Config_ üzerinden her zaman varsayılanlara döndürebilirsiniz. Ya da her şeyi sıfırlamak için `omarchy reinstall configs` çalıştırarak.
