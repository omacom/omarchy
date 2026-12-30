# Yaygın İnce Ayarlar

Bunlar, insanların Omarchy'nin görünümünde en sık yaptığı küçük değişikliklerdir. Yapılandırma dosyalarının nerede bulunduğunu ve nasıl çalıştığını öğrenmek için bkz. [yapılandırma dosyaları](44-dotfiles.md).

Zaman zaman bir sistem güncellemesinin bir yapılandırmayı özgün durumuna döndürmesi gerekir. Bu olursa değişiklikleriniz kaybolmaz, ama özgün dosyanın yanındaki bir `.bak.<timestamp>` dosyasına konur.

Bir şeyleri berbat ederseniz, Omarchy menüsünde (`Super + Space`) _Update > Config_ üzerinden tek bir yapılandırmayı geri yükleyebilirsiniz. Her şeyi _gerçekten_ berbat ederseniz bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

### Tüm tepsi simgelerini her zaman gösterin

Varsayılan olarak, Dropbox, 1Password veya Steam gibi tepsi simgeleri, üst çubuktaki tepsi genişletme okunun arkasında gizlidir; üzerine geldiğinizde ok bunları gösterir. Bunların her zaman açıkta olmasını isterseniz, tepsi simgesi yöneticisini açmak için genişletme okuna sağ tıklayın, ardından görünür tutmak istediğiniz simgeleri sabitleyin. Hiç görmek istemediklerinizi de gizleyebilirsiniz.

### Yuvarlatılmış pencere köşeleri

Omarchy'nin varsayılan tasarımı köşeli köşelerden oluşur, ama bunu biraz yumuşatmak isterseniz Omarchy menüsünde _Appearance > Windows > Corners > Rounded_ seçeneğini seçin ya da `omarchy hyprland corners rounded` komutunu çalıştırın. _Theme_, temanın kullandığı her neyse ona geri döner.

Kendi yarıçapınızı seçmek için _Theme_ (`omarchy hyprland corners theme`) seçeneğinde kalın, çünkü Rounded ve Sharp yapılandırmanızdan sonra yüklenir ve onu geçersiz kılar. Ardından `~/.config/hypr/looknfeel.lua` içinde rounding satırının başındaki açıklama işaretini kaldırın:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Pencere boşluklarını kaldırın

Dizüstü bilgisayar ekranlarında bazı insanlar pencere boşluklarına (hatta `Super + Shift + Space` ile kapatıp açabileceğiniz bir üst çubuğa) tek bir piksel bile harcamamayı tercih eder. Omarchy menüsünde _Appearance > Windows > Gaps Off_ ile ya da `Super + Shift + Backspace` ile tüm boşlukları ve kenarlıkları kapatın. Siz geri açana kadar kapalı kalırlar.

### Görmeyi kolaylaştırın

Ekranın okunması zorlaştığında ya da çok kalabalık göründüğünde Omarchy'nin kullanabileceğiniz bir avuç ayarı vardır:

- **Tüm ekranı yakınlaştırın.** `Super + Ctrl + Z`, işaretçinin olduğu yere yakınlaştırır ve siz hareket ettikçe görünüm işaretçiyi izler. Daha fazla yakınlaştırmak için tekrar basın; tamamen uzaklaşmak için `Super + Ctrl + Alt + Z` tuşlarına basın.
- **Her yerde daha büyük metin.** Üst çubuktaki ekran panelinde, her şeyi büyütmeden Omarchy'nin kendi menü ve panellerindeki, uygulamalardaki ve terminallerdeki metni ölçeklendiren bir metin boyutu ayarı vardır. `omarchy display text size 16` bunu bir terminalden yapar, `omarchy display text size reset` ise geri döndürür.
- **Her şeyi büyütün.** `Super + /` ekran ölçeklendirmesini bir kademe artırır, `Super + Alt + /` ise bir kademe azaltır. Bkz. [monitörler](34-monitors.md).
- **Hareket yok.** Omarchy menüsündeki _Appearance > Animations Off_, animasyonları, bulanıklığı ve gölgeleri kapatır.
- **Saydam olmayan pencereler.** _Appearance > Windows > Opacity > Opaque_, okuduğunuz şeyin arkasından hiçbir şeyin görünmesini engeller.
- **Yazmak yerine dikte edin.** `Right Alt` tuşunu basılı tutun ve konuşun. Bkz. [dikte](15-text-extraction-dictation.md).

Omarchy bir ekran okuyucu, bir ekran klavyesi veya yapışkan tuşlarla birlikte gelmez.
