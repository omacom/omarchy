# Yapılandırma Dosyaları (Dotfiles)

Omarchy ile ilgili hemen her şey düz metin dosyalarında ayarlanır ve kurulumunuzu değiştirmek bu dosyalardan birini düzenlemek anlamına gelir. Linux'ta bunlara dotfiles denir, çünkü adları noktayla başlayan gizli klasörlerin içinde bulunurlar. Bilmeniz gereken iki yer vardır:

- `~/.config` sizin dosyalarınızı, kendi değişiklikleriniz için tutar. Güncellemeler bunları olduğu gibi bırakır; yalnızca, nadiren, bir güncellemenin bir yapılandırmayı özgün hâline döndürmesi gerektiğinde istisna yapar ve o zaman sizin sürümünüz onun yanında bir `.bak.<timestamp>` dosyası olarak saklanır.
- `/usr/share/omarchy` Omarchy'nin kendi varsayılanlarını tutar. Bunları düzenlemeyin: Omarchy paketine aittirler, bu yüzden değişikliklerinizin üzerine bir sonraki güncellemede öylece yazılır. Bir varsayılanı değiştirmek için bunun yerine onun değerini `~/.config` içinde geçersiz kılın.

En kolay giriş yolu Omarchy menüsüdür (`Super + Space`): _Kurulum > Klavye > Kısayol Tuşları_, _Kurulum > Girdi_ ve _Kurulum > Yapılandırma > [file]_ temel yapılandırmaları düzenleyicinizde açar (yeni kurulumlarda Plain, 4.6'dan önce kurulan makinelerde Neovim; bunu _Kurulum > Varsayılanlar > Düzenleyici_ altından değiştirebilirsiniz). Bir dosyayı bu şekilde düzenlediğinizde, yeniden başlatılması gereken her şey siz düzenleyiciyi kapattığınızda sizin için yeniden başlatılır.

### Temel dosyalar

| Dosya | Amaç |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Ana Hyprland yapılandırması. Omarchy varsayılanlarını artı aşağıdaki geçersiz kılma dosyalarınızı yükler. [Hyprland yapılandırmaları hakkında daha fazla bilgi edinin](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Kendi kısayol tuşlarınız ve varsayılanları geçersiz kılmalarınız. |
| `~/.config/hypr/monitors.lua` | Döndürme, ek modlar veya bir monitörü kapalı tutma gibi, monitör panelinin kapsamadığı monitör ayarları. |
| `~/.config/hypr/input.lua` | Klavye düzeninizi, fare ve izleme dörtgeni ayarlarınızı denetler. |
| `~/.config/hypr/looknfeel.lua` | Boşlukları, kenarlıkları, animasyonları ve görünümün geri kalanını denetler. |
| `~/.config/hypr/autostart.lua` | Oturumla başlatılan ek süreçleri denetler. |
| `~/.config/omarchy/shell.json` | Omarchy kabuğunu denetler: çubuk konumu, düzen ve widget'lar, artı ekran koruyucu, kilit ve boşta kalma süreleri. |
| `~/.config/foot/foot.ini` | Terminalinizi denetler (foot varsayılandır). |
| `~/.XCompose` | Hızlı erişim emoji'lerinizi ve ad ve e-posta otomatik tamamlamanızı tanımlar. Değişiklik yaptıktan sonra `omarchy restart xcompose` komutunu çalıştırdığınızdan emin olun. |

Kendi kurulumunuzu ince ayarlamak için çok fazla değişiklik yaparsanız, tüm bu dotfiles dosyalarını yedeklemek iyi bir fikirdir. [Stow bunu yapmanın harika bir yoludur](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Varsayılanlara sıfırlama

Yapılandırmanızı berbat ederseniz, hafiften şiddetliye doğru üç geri alma düzeyi vardır:

| Ne | Nasıl | Ne yapar |
| --- | --- | --- |
| Bir yapılandırma | Omarchy menüsünde _Güncelle > Yapılandırma_ | Seçtiğiniz yapılandırmayı Omarchy'nin varsayılanına sıfırlar |
| Tüm yapılandırmalar | `omarchy reinstall configs` | Her yapılandırmayı varsayılana sıfırlar |
| Yapılandırmalar ve paketler | `omarchy reinstall` | Tüm varsayılan Omarchy paketlerini yeniden kurar, sizi kararlı kanala geçirir (Apple Silicon üzerinde edge), çok yeni olan tüm paketlerin sürümünü düşürür ve tüm yapılandırma dosyalarını sıfırlar |

Üçü de sıfırladıkları yapılandırmalarda kendi değişikliklerinizin üzerine yazar, bu yüzden saklamak istediğiniz her şeyi önce kopyalayın.

Sorun kendi düzenlemelerinizden değil de bir güncellemeden kaynaklandıysa, bunun yerine [bir anlık görüntüye geri dönün](48-system-snapshots.md).

### Bir kısayol tuşunu değiştirme

Varsayılan kısayol tuşları gibi hemen her varsayılanı `~/.config` içinden değiştirebilirsiniz. Örneğin [Obsidian](https://obsidian.md/) yerine [Joplin](https://joplinapp.org/) koymak için `~/.config/hypr/bindings.lua` dosyasını düzenleyin ( `omarchy pkg add joplin-bin` ile kurun):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind`, yerine yenisini eklemeden önce mevcut bağlamayı kaldırır. Başlatma yardımcıları ve bağlama seçenekleri de dâhil olmak üzere `o.bind` ile aynı argümanları alır. Bir bağlama eklemek için `o.bind` kullanın veya yerine yenisini koymadan birini kaldırmak için `hl.unbind` kullanın.

### Kendi uygulamalarınızı oturumla başlatma

Bir eşitleme arka plan süreci, bir sohbet uygulaması veya kendi betiğiniz gibi, her oturum açışınızda çalışmasını istediğiniz bir şey varsa, onu `~/.config/hypr/autostart.lua` içine koyun:

```lua
o.launch_on_start("my-service")
```

Bu, komutu oturumun bir parçası olarak başlatır, böylece tekrar oturumu kapattığınızda düzgünce temizlenir.

### Kendi kabuk dışa aktarmalarınızı, işlevlerinizi ve takma adlarınızı ekleme

Omarchy bir dizi ergonomik takma ad ve yararlı işlevle birlikte gelir, ancak kendi eklemelerinizi istemeniz çok yaygındır. Takma adları, işlevleri ve dışa aktarmaları `~/.bashrc` içine ekleyin. Bu dosyanın üzerine güncellemelerde yazılmaz. Omarchy varsayılanlarından herhangi birini değiştirmek isterseniz, bunu burada da güvenle yapabilirsiniz.

### Masaüstü için ortam değişkenlerini ayarlama

Grafik uygulamalar da dâhil olmak üzere tüm masaüstünün görmesi gereken değişkenler, `~/.config/uwsm/env.d/` altındaki dosyalara aittir. Omarchy oturum yardımcısı, Hyprland'i başlatmadan önce bu Bash dosyalarını okur. Bunları düzenlerken çalışan bir terminali açık tutun. Bir geçersiz kılmayı devre dışı bırakmak için onu `env.d` dışına taşıyın. Bir değişiklik oturum açmayı engellerse [oturum açma kurtarma](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) bölümüne bakın.

### Kendi menü girdilerinizi ekleme

Omarchy menüsü (`Super + Space`), `~/.config/omarchy/extensions/omarchy-menu.jsonc` dosyasını düzenleyerek kendi satırlarınızla genişletilebilir. Girdiler noktalı bir id ile anahtarlanır ve onları ağaca yerleştiren şey bu id'dir, bu yüzden `personal` kök menüde ve `personal.notes` onun içinde görünür:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Mevcut bir id'yi yeniden kullanırsanız yeni bir satır eklemek yerine o satırı geçersiz kılarsınız. Dosya, kullanılabilir tüm alanlar yorum olarak belgelenmiş hâlde gelir.

### Sistem olaylarında betik çalıştırma

Omarchy birkaç anda kancalar ateşler ve kendi betiklerinizi bunlara bağlayabilirsiniz. Bunlar `~/.config/omarchy/hooks/<event>.d/` içinde, olay başına bir dizin olarak bulunur ve orada `.sample` ile bitmeyen her dosya, olay gerçekleştiğinde sizin kullanıcınız olarak bash ile çalışır:

| Olay | Ne zaman çalışır |
| ----- | ------------ |
| `post-boot` | Masaüstü başladıktan hemen sonra |
| `post-update` | `omarchy update` işleminin sonuna doğru, paketlerden, geçişlerden ve hizmet yeniden başlatmalarından sonra, mise araçları güncellenmeden önce |
| `pre-refresh-pacman` | `omarchy refresh pacman` paket yapılandırmasını yeniden eşitledikten sonra, paketleri güncellemeden önce; bir kanal değişimi bunu aynı yenileme adımında çalıştırır |
| `theme-set` | Bir tema değişikliğinden sonra (tema adı `$1` içinde) |
| `font-set` | Bir yazı tipi değişikliğinden sonra (yazı tipi adı `$1` içinde) |
| `battery-low` | Pil azaldığında (yüzde `$1` içinde) |

Bu dizinlerin her birinde zaten bir kancanın şeklini gösteren bir `.sample` dosyası bulunur. Onu işe koymak için adından `.sample` kısmını çıkarın. Başka bir yerde yazdığınız bir betiği kurmak için `omarchy hook install post-boot ~/my-hook` kullanın; bu, onu içeri kopyalar ve çalıştırılabilir yapar.

Paket kancaları için iki not:

- `pre-refresh-pacman`, özel depoların veya `IgnorePkg` satırlarının ait olduğu yerdir, çünkü paket işleminden önce çalışır.
- `sudo` kullanan bir kanca parolanızı tekrar sormaz: `post-update`, `omarchy update` işleminin sudo yetkilendirmesi hâlâ tazeyken çalışır ve `pre-refresh-pacman`, `omarchy refresh pacman` sudo'yu kendisi kullandıktan hemen sonra çalışır.

### Omarchy'nin kendisini kurcalama

Bak, bu senin bilgisayarın. Onunla ne istersen yapabilirsin. Ama Omarchy'nin iç dosyalarını değiştirmekte ısrar ediyorsan, `/usr/share/omarchy` dizinini düzenleme. Bunun yerine _Güncelle > Kanal > Dev_ yoluyla dev kanalına geç. Bu, Omarchy'yi `~/omarchy` içindeki kaynak kodun bir git çalışma kopyasına bağlar ve bunu gönlünce değiştirmekte özgürsün. Burada sana ne yapacağını söyleyecek kimse yok!
