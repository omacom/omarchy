# Yapılandırma Dosyaları (Dotfiles)

Omarchy hakkındaki neredeyse her şey düz metin dosyalarında ayarlanır ve kurulumunuzu değiştirmek bunlardan birini düzenlemek demektir. Linux'ta bunlara dotfiles denir, çünkü adları noktayla başlayan gizli klasörlerde bulunurlar. Bilmeniz gereken iki yer var:

- `~/.config` dosyalarınızı, sizin değişiklikleriniz için barındırır. Güncellemeler bunlara dokunmaz; bir güncellemenin bir yapılandırmayı orijinaline geri yüklemesi gereken nadir durumlar dışında, o durumda da sizin sürümünüz yanında bir `.bak.<timestamp>` dosyası olarak saklanır.
- `/usr/share/omarchy` Omarchy'nin kendi varsayılanlarını barındırır. Bunları düzenlemeyin: bunlar Omarchy paketine aittir, bu yüzden değişikliklerinizin bir sonraki güncellemede basitçe üzerine yazılır. Bir varsayılanı değiştirmek için bunun yerine onun değerini `~/.config` içinde geçersiz kılın.

İçeri girmenin en kolay yolu Omarchy menüsüdür (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ ve _Setup > Config > [file]_ temel yapılandırmaları düzenleyicinizde açar (yeni kurulumlarda Plain, 4.6'dan önce kurulmuş makinelerde Neovim; bunu _Setup > Defaults > Editor_ altında değiştirin). Bir dosyayı bu şekilde düzenlediğinizde, yeniden başlatılması gereken her şey siz düzenleyiciyi kapattığınızda sizin için yeniden başlatılır.

### Temel dosyalar

| Dosya | Amaç |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ana Hyprland yapılandırması. Omarchy varsayılanlarını artı aşağıdaki geçersiz kılma dosyalarınızı yükler. [Hyprland yapılandırmaları hakkında daha fazla bilgi edinin](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Kendi kısayol tuşlarınız ve varsayılanları geçersiz kılmalarınız. |
| `~/.config/hypr/monitors.lua` | Döndürme, ekstra modlar veya bir monitörü kapalı tutma gibi monitör panelinin kapsamadığı monitör ayarları. |
| `~/.config/hypr/input.lua` | Klavye düzeninizi, fare ve dokunmatik yüzey ayarlarınızı kontrol eder. |
| `~/.config/hypr/looknfeel.lua` | Boşlukları, kenarlıkları, animasyonları ve görünümün geri kalanını kontrol eder. |
| `~/.config/hypr/autostart.lua` | Oturumla birlikte başlatılan ekstra işlemleri kontrol eder. |
| `~/.config/omarchy/shell.json` | Omarchy shell'ini kontrol eder: çubuk konumu, yerleşim ve widget'lar, artı ekran koruyucu, kilit ve boşta kalma zamanlamaları. |
| `~/.config/foot/foot.ini` | Terminalinizi kontrol eder (foot varsayılandır). |
| `~/.XCompose` | Hızlı erişim emojinizi ve ad/e-posta otomatik tamamlamanızı tanımlar. Değişiklik yaptıktan sonra `omarchy restart xcompose` çalıştırmayı unutmayın. |

Kendi kurulumunuzda ince ayar yapmak için çok fazla değişiklik yaparsanız, tüm bu dotfiles'ı yedeklemek iyi bir fikirdir. [Stow bunu yapmanın harika bir yoludur](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Varsayılanlara sıfırlama

Yapılandırmanızı berbat ederseniz, hafiften şiddetliye doğru üç geri alma düzeyi vardır:

| Ne | Nasıl | Ne yapar |
| --- | --- | --- |
| Bir yapılandırma | Omarchy menüsünde _Update > Config_ | Seçtiğiniz yapılandırmayı Omarchy varsayılanına sıfırlar |
| Tüm yapılandırmalar | `omarchy reinstall configs` | Her yapılandırmayı varsayılana sıfırlar |
| Yapılandırmalar ve paketler | `omarchy reinstall` | Tüm varsayılan Omarchy paketlerini yeniden kurar, sizi kararlı kanala alır (Apple Silicon'da edge), çok yeni olan tüm paketlerin sürümünü düşürür ve tüm yapılandırma dosyalarını sıfırlar |

Üçü de sıfırladıkları yapılandırmalardaki kendi değişikliklerinizin üzerine yazar, bu yüzden saklamak istediğiniz her şeyi önce kopyalayın.

Sorun kendi düzenlemelerinizden değil de bir güncellemeden kaynaklandıysa, bunun yerine [bir anlık görüntüye geri dönün](48-system-snapshots.md).

### Bir kısayol tuşunu değiştirme

Varsayılan kısayol tuşları gibi neredeyse her varsayılanı `~/.config` içinden değiştirebilirsiniz. Örneğin [Obsidian](https://obsidian.md/) yerine [Joplin](https://joplinapp.org/) koymak için `~/.config/hypr/bindings.lua` dosyasını düzenleyin (`omarchy pkg add joplin-bin` ile kurun):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` yerine yenisini eklemeden önce mevcut bağlamayı kaldırır. Başlatma yardımcıları ve bağlama seçenekleri dahil `o.bind` ile aynı argümanları alır. Bir bağlama eklemek için `o.bind` kullanın ya da bir bağlamayı yerine yenisini koymadan kaldırmak için `hl.unbind` kullanın.

### Kendi uygulamalarınızı oturumla başlatma

Her oturum açışınızda çalışmasını istediğiniz bir şey varsa, örneğin bir senkronizasyon arka plan hizmeti, bir sohbet uygulaması veya kendi betiğiniz, onu `~/.config/hypr/autostart.lua` içine koyun:

```lua
o.launch_on_start("my-service")
```

Bu, komutu oturumun bir parçası olarak başlatır, böylece tekrar oturumu kapattığınızda düzgün şekilde temizlenir.

### Kendi shell dışa aktarmalarınızı, işlevlerinizi ve takma adlarınızı ekleme

Omarchy bir sürü ergonomik takma ad ve yardımcı işlevle gelir, ancak kendinizinkileri eklemek istemeniz çok yaygındır. Takma adları, işlevleri ve dışa aktarmaları `~/.bashrc` içine ekleyin. Bu dosyanın güncellemelerde üzerine yazılmaz. Omarchy varsayılanlarından herhangi birini değiştirmek isterseniz, bunu burada da güvenle yapabilirsiniz.

### Masaüstü için ortam değişkenleri ayarlama

Sadece terminalinizin değil tüm masaüstünün görmesi gereken değişkenler, `~/.config/uwsm/env.d/` altındaki dosyalara aittir (UWSM masaüstünü başlatan oturum yöneticisidir). Bu dosyalar masaüstünüz başlamadan önce çalışır, bu yüzden birindeki bir shell hatası sizi oturum açma ekranına geri gönderebilir. Bunları düzenlerken çalışan bir terminali açık tutun. Bir geçersiz kılmayı devre dışı bırakmak için onu `env.d` dışına taşıyın. Bir değişiklik oturum açmayı engellerse bkz. [oturum açma kurtarma](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen).

### Kendi menü girdilerinizi ekleme

Omarchy menüsü (`Super + Space`), `~/.config/omarchy/extensions/omarchy-menu.jsonc` düzenlenerek kendi satırlarınızla genişletilebilir. Girdiler noktalı bir id ile anahtarlanır ve onları ağaca yerleştiren şey id'dir, bu yüzden `personal` kök menüde görünür ve `personal.notes` onun içinde görünür:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mevcut bir id'yi yeniden kullanırsanız yeni bir satır eklemek yerine o satırı geçersiz kılarsınız. Dosya, kullanılabilir tüm alanlar yorumlar olarak belgelenmiş şekilde gelir.

### Sistem olaylarında betik çalıştırma

Omarchy birkaç anda hook'lar ateşler ve kendi betiklerinizi bunlara bağlayabilirsiniz. Bunlar `~/.config/omarchy/hooks/<event>.d/` içinde bulunur, her olay için bir dizin vardır ve orada `.sample` ile bitmeyen her dosya olay gerçekleştiğinde bash ile, sizin kullanıcınız olarak çalışır:

| Olay | Ne zaman çalışır |
| ----- | ------------ |
| `post-boot` | Masaüstü başladıktan hemen sonra |
| `post-update` | `omarchy update` işleminin sonuna yakın, paketler, geçişler ve hizmet yeniden başlatmalarından sonra, mise araçları güncellenmeden önce |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket yapılandırmasını yeniden senkronize ettikten sonra, paketleri güncellemeden önce; bir kanal değişimi bunu o aynı yenileme adımı sırasında çalıştırır |
| `theme-set` | Bir tema değişikliğinden sonra (tema adı `$1` içinde) |
| `font-set` | Bir yazı tipi değişikliğinden sonra (yazı tipi adı `$1` içinde) |
| `battery-low` | Pil azaldığında (yüzde `$1` içinde) |

Bu dizinlerin her biri zaten bir hook'un şeklini gösteren bir `.sample` dosyası barındırır. Onu işe koymak için adından `.sample` kısmını atın. Başka bir yerde yazdığınız bir betiği kurmak için `omarchy hook install post-boot ~/my-hook` kullanın; bu onu içeri kopyalar ve çalıştırılabilir yapar.

Paket hook'ları için iki not:

- `pre-refresh-pacman`, paket işleminden önce çalıştığı için özel depoların veya `IgnorePkg` satırlarının ait olduğu yerdir.
- `sudo` kullanan bir hook sizden tekrar parolanızı istemez: `post-update`, `omarchy update` işleminin sudo yetkisi hâlâ tazeyken çalışır ve `pre-refresh-pacman`, `omarchy refresh pacman` sudo'yu kendisi kullandıktan hemen sonra çalışır.

### Omarchy'nin kendisini kurcalama

Bakın, bu sizin bilgisayarınız. Onunla istediğiniz her şeyi yapabilirsiniz. Ancak dahili Omarchy dosyalarını değiştirmekte ısrar ederseniz, `/usr/share/omarchy` düzenlemeyin. Bunun yerine _Update > Channel > Dev_ yoluyla dev kanalına geçin. Bu, Omarchy'yi `~/omarchy` içindeki kaynak kodunun bir git checkout'una bağlar ve bunu gönlünüzce değiştirmekte özgürsünüz. Burada size ne yapacağınızı söyleyecek kimse yok!
