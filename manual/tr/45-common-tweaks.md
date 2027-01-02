# Sık Yapılan İnce Ayarlar

Bunlar, insanların Omarchy'de en sık yaptığı küçük değişikliklerdir. Yapılandırma dosyalarının nerede bulunduğunu ve nasıl çalıştığını öğrenmek için bkz. [yapılandırma dosyaları](44-dotfiles.md).

Bazen bir sistem güncellemesinin bir yapılandırmayı özgün hâline geri getirmesi gerekir. Bu olursa değişiklikleriniz kaybolmaz, ancak orijinal dosyanın yanındaki bir `.bak.<timestamp>` dosyasına konur.

Bir şeyleri berbat ederseniz Omarchy menüsündeki (`Super + Space`) _Güncelle > Yapılandırma_ seçeneğiyle tek bir yapılandırmayı geri yükleyebilirsiniz. Her şeyi _gerçekten_ berbat ederseniz bkz. [varsayılanlara sıfırlama](44-dotfiles.md#resetting-to-the-defaults).

### Tüm tepsi simgelerini her zaman açıkta tutma

Varsayılan olarak Dropbox, 1Password veya Steam gibi tepsi simgeleri, üst çubuktaki tepsi genişletme okunun arkasında gizlenir ve okun üzerine geldiğinizde ortaya çıkar. Bunları her zaman açıkta tutmak isterseniz tepsi simgesi yöneticisini açmak için genişletme okuna sağ tıklayın, ardından görünür tutmak istediğiniz simgeleri sabitleyin. Hiç görmek istemediklerinizi de gizleyebilirsiniz.

### Yuvarlatılmış pencere köşeleri

Omarchy'nin varsayılan tasarımı kare köşelerdir, ancak bunu biraz yumuşatmayı seviyorsanız Omarchy menüsünde _Görünüm > Pencereler > Köşeler > Yuvarlatılmış_ seçeneğini seçin veya `omarchy hyprland corners rounded` komutunu çalıştırın. _Tema_, temanın kullandığı ayara geri döner.

Kendi yarıçapınızı seçmek için _Tema_ ayarında kalın (`omarchy hyprland corners theme`), çünkü Yuvarlatılmış ve Keskin, yapılandırmanızdan sonra yüklenir ve onu geçersiz kılar. Ardından `~/.config/hypr/looknfeel.lua` içinde rounding satırının yorumunu kaldırın:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Pencere boşluklarını kaldırma

Dizüstü bilgisayar ekranlarında bazı kişiler, pencere boşluklarına (veya `Super + Shift + Space` ile kapatabileceğiniz bir üst çubuğa bile) hiç piksel harcamamayı tercih eder. Omarchy menüsündeki _Görünüm > Pencereler > Boşluklar Kapalı_ seçeneğiyle veya `Super + Shift + Backspace` ile tüm boşlukları ve kenarlıkları kapatın. Siz yeniden açana kadar kapalı kalırlar.

### Görmeyi kolaylaştırma

Ekranın okunması zorlaştığında veya ekran çok kalabalık olduğunda Omarchy'de birkaç ayar vardır:

- **Tüm ekranı yakınlaştırma.** `Super + Ctrl + Z`, işaretçinin olduğu yeri yakınlaştırır ve siz hareket ettikçe görünüm işaretçiyi izler. Daha fazlası için tekrar basın; tamamen uzaklaşmak için `Super + Ctrl + Alt + Z` tuşlarına basın.
- **Her yerde daha büyük metin.** Üst çubuktaki ekran panelinde, her şeyi büyütmeden Omarchy'nin kendi menülerinde ve panellerinde, uygulamalarda ve terminallerde metni ölçeklendiren bir metin boyutu ayarı vardır. `omarchy display text size 16` bunu bir terminalden yapar ve `omarchy display text size reset` geri getirir.
- **Her şey daha büyük.** `Super + /`, ekran ölçeklendirmesini bir kademe artırır ve `Super + Alt + /` bir kademe azaltır. Bkz. [monitörler](34-monitors.md).
- **Hareket yok.** Omarchy menüsündeki _Görünüm > Animasyonlar Kapalı_, animasyonları, bulanıklığı ve gölgeleri kapatır.
- **Opak pencereler.** _Görünüm > Pencereler > Opaklık > Opak_, okuduğunuz şeyin arkasından herhangi bir şeyin görünmesini engeller.
- **Yazmak yerine dikte.** `Right Alt` tuşunu basılı tutun ve konuşun. Bkz. [dikte](15-text-extraction-dictation.md).

Omarchy bir ekran okuyucu, ekran klavyesi veya yapışkan tuşlarla birlikte gelmez.

### Dil ve bölge

Omarchy, omarchy.org ile aynı küme olan 50 dili konuşur ve varsayılan dil İngilizcedir. Değiştirmek için Omarchy menüsünü açıp _Kurulum > Bölge > Dil_ yoluna gidin veya bir terminalde `omarchy language <code>` komutunu çalıştırın (`omarchy language list` kodları gösterir). Menü, masaüstü ve Omarchy'nin kendi bildirimleri dili hemen değiştirir ve sonrasında açtığınız her uygulama da bunu izler. Zaten açık olan uygulamalar, onları yeniden başlattığınızda geçiş yapar.

![Omarchy menüsünün İngilizce, Katalanca, Yunanca, Lehçe ve Sinhala arasında geçiş yapması](images/language-menu.webp)

Dili koruyup tarihleri, saatleri, sayıları, parayı, birimleri ve kâğıt boyutlarını başka bir bölgenin yaptığı gibi yazmak için (örneğin Avrupa tarihleri ve 24 saatlik saatle İngilizce), her seçimin bir örnek gösterdiği _Kurulum > Bölge > Biçimler_ altında bir bölge seçin veya `omarchy region formats <code>` komutunu çalıştırın (`omarchy region formats list` kodları gösterir). _Dille aynı_, dilin kendi biçimlerine geri döner. Bir dil değişimi gibi, sonrasında açtığınız uygulamalara ulaşır.

Omarchy iki sürüm hâlinde gelir. Çin sürümünde Omarchy'nin Çin aynaları (güncellemelerin indirildiği sunucular) ve engellenen uygulamaların yerine Çin anakarasında çalışan uygulamalar, kısayollarıyla birlikte bulunur. Küresel sürüm, diğer her şeydir. Yükleyici, Çin anakarası saat diliminden Çin sürümünü seçer.

Geçiş yapmak için _Kurulum > Bölge > Sürüm_ altında _Çin_ veya _Küresel_ seçeneğini seçin ya da `omarchy region set cn` veya `omarchy region set global` komutunu çalıştırın. Bu, sürümün uygulamalarını ve kısayollarını ekler ve sistemi aynalarından hemen günceller; npm, pip ve Go gibi geliştirici araçları, bir sonraki yeniden başlatmanızdan sonra bunu izler.
