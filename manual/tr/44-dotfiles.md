# Yapılandırma Dosyaları (Dotfiles)

Omarchy ile ilgili neredeyse her şey düz metin dosyalarında ayarlanır ve kurulumunuzu değiştirmek bunlardan birini düzenlemek anlamına gelir. Linux'ta bunlara dotfiles denir, çünkü adları noktayla başlayan gizli klasörlerde bulunurlar. Bilmeniz gereken iki yer var:

- `~/.config` sizin dosyalarınızı, kendi değişiklikleriniz için tutar. Güncellemeler bunlara dokunmaz, ancak nadiren bir güncelleme bir yapılandırmayı orijinaline geri yüklemek zorunda kalır ve o zaman sizin sürümünüz yanında `.bak.<timestamp>` dosyası olarak saklanır.
- `/usr/share/omarchy` Omarchy'nin kendi varsayılanlarını tutar. Bunları düzenlemeyin: Omarchy paketine aittirler, bu yüzden değişiklikleriniz bir sonraki güncellemede basitçe üzerine yazılır. Bir varsayılanı değiştirmek için bunun yerine değerini `~/.config` içinde geçersiz kılın.

En kolay giriş yolu Omarchy menüsüdür (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ ve _Setup > Config > [file]_ temel yapılandırmaları düzenleyicinizde açar (yeni kurulumlarda Plain, 4.6'dan önce kurulmuş makinelerde Neovim; bunu _Setup > Defaults > Editor_ altında değiştirin). Bir dosyayı bu şekilde düzenlediğinizde, yeniden başlatılması gereken her şey düzenleyiciyi kapattığınızda sizin için yeniden başlatılır.

### Temel dosyalar

| Dosya | Amaç |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ana Hyprland yapılandırması. Omarchy varsayılanlarını ve aşağıdaki geçersiz kılma dosyalarınızı yükler. [Hyprland yapılandırmaları hakkında daha fazla bilgi edinin](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Kendi kısayol tuşlarınız ve varsayılanların geçersiz kılmaları. |
| `~/.config/hypr/monitors.lua` | Monitör panelinin kapsamadığı monitör ayarları; döndürme, ekstra modlar veya bir monitörü kapalı tutma gibi. |
| `~/.config/hypr/input.lua` | Klavye düzeninizi, farenizi ve dokunmatik yüzey ayarlarınızı kontrol eder. |
| `~/.config/hypr/looknfeel.lua` | Boşlukları, kenarlıkları, animasyonları ve görünümün geri kalanını kontrol eder. |
| `~/.config/hypr/autostart.lua` | Oturumla birlikte başlatılan ekstra işlemleri kontrol eder. |
| `~/.config/omarchy/shell.json` | Omarchy kabuğunu kontrol eder: çubuk konumu, düzen ve widget'lar, ayrıca ekran koruyucu, kilit ve boşta kalma süreleri. |
| `~/.config/foot/foot.ini` | Terminalinizi kontrol eder (foot varsayılandır). |
| `~/.XCompose` | Hızlı erişim emojinizi ve ad/e-posta otomatik tamamlamanızı tanımlar. Değişiklik yaptıktan sonra `omarchy restart xcompose` çalıştırmayı unutmayın. |

Sonunda kendi kurulumunuzu ince ayarlamak için çok sayıda değişiklik yaparsanız, tüm bu dotfiles dosyalarını yedeklemek iyi bir fikirdir. [Stow bunu yapmanın harika bir yoludur](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Varsayılanlara sıfırlama

Yapılandırmanızı berbat ederseniz, hafiften sert olana doğru üç düzey geri alma vardır:

| Ne | Nasıl | Ne yapar |
| --- | --- | --- |
| Bir yapılandırma | Omarchy menüsünde _Update > Config_ | Seçtiğiniz yapılandırmayı Omarchy'nin varsayılanına sıfırlar |
| Tüm yapılandırmalar | `omarchy reinstall configs` | Her yapılandırmayı varsayılana sıfırlar |
| Yapılandırmalar ve paketler | `omarchy reinstall` | Tüm varsayılan Omarchy paketlerini yeniden kurar, sizi kararlı kanala alır (Apple Silicon'da edge), çok yeni olan paketleri eski sürüme düşürür ve tüm yapılandırma dosyalarını sıfırlar |

Üçü de sıfırladıkları yapılandırmalardaki kendi değişikliklerinizin üzerine yazar, bu yüzden saklamak istediğiniz her şeyi önce kopyalayın.

Sorun kendi düzenlemelerinizden değil de bir güncellemeden kaynaklandıysa, bunun yerine [bir anlık görüntüye geri dönün](48-system-snapshots.md).

### Bir kısayol tuşunu değiştirme

Varsayılan kısayol tuşları gibi neredeyse her varsayılanı `~/.config` içinden değiştirebilirsiniz. Örneğin [Obsidian](https://obsidian.md/) yerine [Joplin](https://joplinapp.org/) koymak için `~/.config/hypr/bindings.lua` dosyasını düzenleyin (`omarchy pkg add joplin-bin` ile kurun):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`, yerine yenisini eklemeden önce mevcut bağlamayı kaldırır. Başlatma yardımcıları ve bağlama seçenekleri dahil olmak üzere `o.bind` ile aynı argümanları alır. Bağlama eklemek için `o.bind` kullanın veya yerine yenisini koymadan birini kaldırmak için `hl.unbind` kullanın.

### Kendi uygulamalarınızı oturumla birlikte başlatma

Her giriş yaptığınızda bir şeyin çalışmasını istiyorsanız, örneğin bir senkronizasyon arka plan programı, bir sohbet uygulaması veya kendi betiğiniz, onu `~/.config/hypr/autostart.lua` içine koyun:

```lua
o.launch_on_start("my-service")
```

Bu, komutu oturumun bir parçası olarak başlatır, böylece tekrar çıkış yaptığınızda düzgün şekilde temizlenir.

### Kendi kabuk dışa aktarımlarınızı, işlevlerinizi ve takma adlarınızı ekleme

Omarchy bir sürü ergonomik takma ad ve yararlı işlevle birlikte gelir, ancak kendinizinkileri eklemek istemeniz çok yaygındır. Takma adları, işlevleri ve dışa aktarımları `~/.bashrc` içine ekleyin. Bu dosyanın üzerine güncellemelerde yazılmaz. Omarchy varsayılanlarından herhangi birini değiştirmek isterseniz, bunu burada da güvenle yapabilirsiniz.

### Masaüstü için ortam değişkenleri ayarlama

Grafik uygulamalar dahil tüm masaüstünün görmesi gereken değişkenler, `~/.config/uwsm/env.d/` altındaki dosyalara aittir. Omarchy oturum yardımcısı, Hyprland'i başlatmadan önce bu Bash dosyalarını okur. Bunları düzenlerken çalışan bir terminali açık tutun. Bir geçersiz kılmayı devre dışı bırakmak için onu `env.d` dışına taşıyın. Bir değişiklik girişi engellerse [giriş kurtarma](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) bölümüne bakın.

### Kendi menü girişlerinizi ekleme

Omarchy menüsü (`Super + Space`), `~/.config/omarchy/extensions/omarchy-menu.jsonc` düzenlenerek kendi satırlarınızla genişletilebilir. Girişler noktalı bir id ile anahtarlanır ve onları ağaca yerleştiren şey id'dir, bu yüzden `personal` kök menüde görünür ve `personal.notes` onun içinde görünür:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mevcut bir id'yi yeniden kullanırsanız yeni bir satır eklemek yerine o satırı geçersiz kılarsınız. Dosya, kullanılabilir tüm alanlar yorum olarak belgelenmiş şekilde gelir.

### Sistem olaylarında betikler çalıştırma

Omarchy birkaç anda kancaları tetikler ve kendi betiklerinizi bunlara asabilirsiniz. Bunlar `~/.config/omarchy/hooks/<event>.d/` içinde yaşar, her olay için bir dizin vardır ve orada `.sample` ile bitmeyen her dosya, olay gerçekleştiğinde bash ile, sizin kullanıcınız olarak çalışır:

| Olay | Ne zaman çalışır |
| ----- | ------------ |
| `post-boot` | Masaüstü başladıktan hemen sonra |
| `post-update` | `omarchy update` işleminin sonuna yakın, paketler, geçişler ve hizmet yeniden başlatmalarından sonra, mise araçları güncellenmeden önce |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket yapılandırmasını yeniden senkronize ettikten sonra, paketleri güncellemeden önce; bir kanal değişimi bunu aynı yenileme adımı sırasında çalıştırır |
| `theme-set` | Bir tema değişikliğinden sonra (tema adı `$1` içinde) |
| `font-set` | Bir yazı tipi değişikliğinden sonra (yazı tipi adı `$1` içinde) |
| `battery-low` | Pil azaldığında (yüzde `$1` içinde) |

Bu dizinlerin her biri zaten bir kancanın şeklini gösteren bir `.sample` dosyası tutar. Çalışır hale getirmek için addaki `.sample` kısmını kaldırın. Başka bir yerde yazdığınız bir betiği kurmak için, onu içeri kopyalayan ve çalıştırılabilir yapan `omarchy hook install post-boot ~/my-hook` komutunu kullanın.

Paket kancaları için iki not:

- `pre-refresh-pacman`, paket işleminden önce çalıştığı için özel depoların veya `IgnorePkg` satırlarının ait olduğu yerdir.
- `sudo` kullanan bir kanca parolanızı tekrar sormaz: `post-update`, `omarchy update` işleminin sudo yetkisi hâlâ tazeyken çalışır ve `pre-refresh-pacman`, `omarchy refresh pacman` sudo'yu kendisi kullandıktan hemen sonra çalışır.

### Omarchy'nin kendisini kurcalama

Bak, bu senin bilgisayarın. Onunla ne istersen yapabilirsin. Ama dahili Omarchy dosyalarını değiştirmekte ısrar ediyorsan, `/usr/share/omarchy` dizinini düzenleme. Bunun yerine _Update > Channel > Dev_ yoluyla dev kanalına geç. Bu, Omarchy'yi `~/omarchy` içindeki kaynak kodun bir git kopyasına bağlar ve bunu gönlünce değiştirmekte özgürsün. Burada sana ne yapacağını söyleyecek kimse yok!
