# Yaygın İnce Ayarlar

Bunlar, insanların Omarchy'nin görünümünde en sık yaptığı küçük değişikliklerdir. Yapılandırma dosyalarının nerede bulunduğunu ve nasıl çalıştığını öğrenmek için bkz. [yapılandırma dosyaları](44-dotfiles.md).

Bazen bir sistem güncellemesinin bir yapılandırmayı özgün durumuna geri yüklemesi gerekir. Bu olursa değişiklikleriniz kaybolmaz, özgünün yanına konan bir `.bak.<timestamp>` dosyasına taşınır.

Bir şeyi berbat ederseniz, Omarchy menüsündeki (`Super + Space`) _Güncelle > Yapılandırma_ yoluyla tek bir yapılandırmayı geri yükleyebilirsiniz. Her şeyi *gerçekten* berbat ederseniz bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

### Tüm tepsi simgelerini her zaman göster

Varsayılan olarak Dropbox, 1Password veya Steam gibi tepsi simgeleri, üst çubuktaki tepsi genişletme okunun arkasında gizlenir; bu ok, üzerine geldiğinizde onları gösterir. Onları her zaman açıkta tutmak isterseniz, tepsi simgesi yöneticisini açmak için genişletme okuna sağ tıklayın, ardından görünür tutmak istediğiniz simgeleri sabitleyin. Hiç görmek istemediklerinizi de gizleyebilirsiniz.

### Yuvarlatılmış pencere köşeleri

Omarchy'nin varsayılan tasarımı kare köşelerden oluşur, ancak bunu biraz yumuşatmayı seviyorsanız Omarchy menüsünde _Görünüm > Pencereler > Pencere Köşeleri > Yuvarlatılmış Köşeler_ seçeneğini seçin veya `omarchy hyprland corners rounded` komutunu çalıştırın. _Tema Köşeleri_, temanın kullandığı ayara geri döner.

Kendi yarıçapınızı seçmek için _Tema Köşeleri_ (`omarchy hyprland corners theme`) ayarında kalın, çünkü Yuvarlatılmış ve Keskin seçenekleri yapılandırmanızdan sonra yüklenir ve onu geçersiz kılar. Ardından `~/.config/hypr/looknfeel.lua` içinde rounding ayarının yorumunu kaldırın:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Pencere boşluklarını kaldırma

Dizüstü bilgisayar ekranlarında bazı kişiler, pencere boşluklarına (hatta `Super + Shift + Space` ile açıp kapatabileceğiniz üst çubuğa) tek bir piksel bile harcamamayı tercih eder. Omarchy menüsünde _Görünüm > Pencereler > Pencere Boşluklarını Kapat_ seçeneğiyle veya `Super + Shift + Backspace` ile tüm boşlukları ve kenarlıkları kapatın. Siz yeniden açana kadar kapalı kalırlar.

### Görmeyi kolaylaştırma

Omarchy'de ekranın okunması zor veya fazla kalabalık olduğu durumlar için bir avuç ayar vardır:

- **Tüm ekranı yakınlaştırma.** `Super + Ctrl + Z`, işaretçinin olduğu yeri yakınlaştırır ve siz hareket ettikçe görünüm işaretçiyi takip eder. Daha fazlası için tekrar basın, tamamen uzaklaşmak için de `Super + Ctrl + Alt + Z` tuşlarına basın.
- **Her yerde daha büyük metin.** Üst çubuktaki ekran panelinde, başka her şeyi büyütmeden Omarchy'nin kendi menü ve panellerindeki, uygulamalardaki ve terminallerdeki metni ölçeklendiren bir metin boyutu ayarı vardır. `omarchy display text size 16` bunu bir terminalden yapar, `omarchy display text size reset` ise geri alır.
- **Her şeyi büyütme.** `Super + /` ekran ölçeklendirmesini artırır, `Super + Alt + /` ise azaltır. Bkz. [monitörler](34-monitors.md).
- **Hareket yok.** Omarchy menüsündeki _Görünüm > Animasyonları Kapat_ seçeneği animasyonları, bulanıklığı ve gölgeleri kapatır.
- **Opak pencereler.** _Görünüm > Pencereler > Pencere Opaklığı > Opak Pencereler_, okuduğunuz şeyin arkasından hiçbir şeyin görünmesini engeller.
- **Yazmak yerine dikte.** `Right Alt` tuşunu basılı tutun ve konuşun. Bkz. [dikte](15-text-extraction-dictation.md).

Omarchy bir ekran okuyucu, ekran klavyesi veya yapışkan tuşlarla birlikte gelmez.
