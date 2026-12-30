# Üst Çubuk

Ekranının üstü boyunca uzanan şerit üst çubuktur. Çalışma alanlarını, saati ve sesin, ağın, pilin ve geri kalan her şeyin durumunu gösterir ve üzerindeki her simge, bu şeyleri değiştirdiğin bir panel açar. Masaüstünün her zaman ekranda duran tek parçasıdır, bu yüzden bütün o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, Omarchy shell'in bir parçasıdır; menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek programın. Bu yüzden diğer her şeyle kusursuz şekilde uyumlu temalanır ve bu yüzden bir panel, yeni bir uygulama başlamak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubukta üç bölüm vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan gelen simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen ya da giriş yöntemi yapılandırdıysan görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi varsa görünür.
- Web kameran kullanımdayken sağda, resmine ait gamma, kontrast ve doygunluk ayarlarıyla birlikte bir kamera bileşeni görünür.
- O mikrofon takılıyken sağda bir Shure MV7+ bileşeni görünür.

## Tıklamalar

Neredeyse her bileşen sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya da yanıt verir. İnsanların kaçırdığı kısım burasıdır: iyi şeylerin çoğu sağ ve orta düğmelerde saklıdır.

| Bileşen | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma alanları | O çalışma alanına bu monitörde odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimi arasında geçiş yap | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava durumu | Tahmin açılır penceresi | Hava durumunun tamamını bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Kablosuz bağlantıyı aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini göster/gizle | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanını başlat | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gel | Yönetmek için ok simgesine sağ tıkla | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

O tablodaki her şey kutudan çıktığı haliyle üst çubuğunda değildir. Medya bileşeni (o sırada çalan şey, kayan parça ve sanatçı bilgisiyle birlikte) ve mikrofon bileşeni, ikisi de yerleşik olmalarına rağmen varsayılan olarak kapalıdır. İstersen onları [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi ekle.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir paneli açar; bu, bir araç ipucu değil, kaydırıcıları, listeleri ve klavye gezinmesi olan düzgün bir açılır penceredir. Her birinin bir de kısayolu vardır, bu yüzden asla 16 piksellik bir simgeyi hedeflemek zorunda kalmazsın:

| Kısayol | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ses |
| `Super + Ctrl + N` | Ağ |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Güç |
| `Super + Ctrl + Alt + D` | Takvim |
| `Super + Ctrl + Alt + E` | Dünya saati |
| `Super + Ctrl + X` | Ajanlar |
| `Super + Ctrl + 1-9` | Sağ bölümdeki n'inci paneli aç/kapat |

Bluetooth, Ses, Ekran ve Güç, Omarchy menüsünde _Ayarlar > Donanım_ altında da bulunur ve Wi-Fi, simgesi çubukta olduğu sürece _Ayarlar > Ağ_ altındadır.

Paneller salt gösterim değildir. Asıl işi gerçekten yaptığın yerlerdir:

- **Ses** içinde bir ana ses kaydırıcısı, bir çıkış aygıtı seçici ve uygulama başına bir mikser vardır, böylece diğer her şeye dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsin.
- **Ağ**, Wi-Fi taraması yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmene izin verir.
- **Bluetooth**, aygıtlarını bağlantı kurma/bağlantıyı kesme ve pil seviyeleriyle birlikte listeler. Yeni bir aygıtı eşleştirmek [ses ve Bluetooth](#sound-and-bluetooth) altında anlatılmıştır.
- **Güç**, pilinin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil seviyesini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını gör), ekranın açık kaldığı sürenin yanında grafik olarak gösterir. Ayrıca pili korumak için şarjı sınırlar (seyahat ettiğin zamanlar için tek seferlik %100'e tamamlama seçeneğiyle birlikte) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** bir seferde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekranda, aşağıdaki bir harita hepsini görece boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükle, döndürmek için birine sağ tıkla ya da tüm kurulumu Uzat ile Yansıt arasında değiştir. Daha fazlası için bkz. [monitörler](34-monitors.md).
- **Saat**, ISO hafta numaraları ve aylar arasında ilerlemeyle birlikte bir ay ızgarası açar.
- **Dünya saati** şehir başına bir satır tutar, hava durumuyla ve gününün nasıl geçtiğiyle birlikte. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, New York değil, Fort Lauderdale'dir. Üstteki satır yanlış şehri söylüyorsa ona tıkla ve nerede olduğunu söyle. Başka bir saat dilimindeki bir yer seçersen sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gel ve orada kimin yaşadığını söylemek için kişi düğmesine tıkla: sade isimler ya da yüzlerini de beraberinde getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar ve kendisine ait bir paneli olmadığı için tepsiyi atlar. Böylece numara, işaret edeceğin simgeyle eşleşir.

### Tailscale ve Dropbox

_Ayarlar > Kur_ bölümünden eşleşen servisi yüklediğinde üst çubukta iki bileşen daha görünür ve ikisi de durumu bildirmekten fazlasını yapar. Servislerin kendileri için bkz. [ticari uygulamalar ve servisler](22-commercial-apps-services.md).

**Tailscale** paneli, tailnet'ine (Tailscale'in makinelerinden oluşturduğu özel ağ) bağlanır ve bağlantıyı keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü seçer; bu, internet trafiğinin üzerinden çıktığı bir makinedir (kendi makinelerin ve Mullvad bölgelerinin ikisi de o listede görünür).

Ayrıca makinelerine göz atar. Biri seçiliyken `s`, Tailscale'in dosya aktarımı olan Taildrop üzerinden ona dosya gönderir; bu, telefonuna ya da başka bir dizüstü bilgisayara dosya taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih edersen her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için bkz. [ağ](36-networking.md).

**Dropbox** paneli girişi yönetir, ne kadar depolama kullandığını gösterir ve yakın zamanda eşitlenen dosyaları listeler.

Servislerden birini kaldırmak, bileşenini de üst çubuktan geri kaldırır.

## Ses ve Bluetooth

İki panel, duyduğun ve seni duyan her şeyle ilgili her şeyi kapsar: `Super + Ctrl + A` ile Ses ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlamak

1. Aygıtı eşleştirme moduna sok. Bu genellikle, bir ışık yanıp sönene kadar güç ya da Bluetooth düğmesine uzun basmaktır.
2. `Super + Ctrl + B` ile Bluetooth panelini aç. Açılır açılmaz tarama yapar. Bluetooth kapalıysa önce panelde aç.
3. Aygıtı _MEVCUT_ altında bul ve _Eşleştir_ seçeneğine bas.

Hepsi bu kadar. Aygıt _BAĞLI_ bölümüne taşınır ve bundan sonra, yakınlarda açıldığında kendiliğinden yeniden bağlanır. Uzakta olduğu süre boyunca panelde _EŞLEŞTİRİLMİŞ_ altında kalır; orada onu elle _Bağlayabilir_, _Bağlantısını Kesebilir_ ya da baştan başlamak için _Unutabilirsin_.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde çıkışı kulaklık olarak seç.

### Sesin nereden çıkıp nereye gireceğini seçmek

Ses panelinde üç kısım vardır:

- _ÇIKIŞ_, ses seviyesine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklık, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Her şeyi, o sırada çalanlar da dahil, oraya göndermek için birine tıkla. Gürültü engellemeli AirPods'lar burada pilini ve üç dinleme modunu da gösterir: _Gürültüsüz_ dünyayı dışarıda bırakır, _Uyarlanabilir_ ona uyum sağlar ve _Şeffaf_ onu içeri alır.
- _GİRİŞ_ mikrofonlar için aynısını yapar.
- _KAYNAKLAR_, o anda ses çıkaran her uygulamayı kendi ses seviyesiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesinin ya da bir oyunun sesini kısabilirsin. Yalnızca bir şey çalarken görünür.

Klavyede ses ve sessize alma tuşları beklediğin şeyi yapar ve `Alt` ile sesi açma ya da kısma daha ince adımlarla hareket eder. `Shift + Mute` bir sonraki çıkışa atlar; bu, hoparlörler ile kulaklık arasında geçiş yapmanın hızlı yoludur. Mikrofonu sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth açık mı ve ne bağlı |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar arasında hatırlanır |
| `omarchy bluetooth scan` | Yakındaki aygıtları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir aygıtı ismi ya da adresiyle eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı şey |
| `omarchy audio output switch` | Bir sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses seviyesi ya da ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al ya da sesini aç |

Ses ya da Bluetooth tamamen çalışmayı bırakırsa bkz. [sorun giderme](50-troubleshooting.md).

## Göstergeler

Ortadaki küçük küme, göstergeler bileşenidir. Bunlar açtığın modlara ait durum simgeleridir: rahatsız etme, gece ışığı, kuyruğa alınmış bir [hatırlatıcı](13-reminders.md), etkin bir ekran kaydı ve uyanık tutma, artı parolasız sudo ya da [parolasız giriş](49-security.md#passwordless-login) açıkken, çoğu temada kırmızı olan uyarılar. Mod etkin olduğunda yanarlar ve aksi hâlde yoldan çekilirler. Hemen yanlarına, etkin olmayanların oturacağı yere gel; onlar soluk şekilde belirir, böylece kısayolunu bilmeden birine tıklayıp açabilirsin. Etkin birine tıklamak onu geri kapatır. Bir tane daha yalnızca durum içindir: birisi gliff üzerinden bu makineye bağlandığında uzak bir oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) içinde anlatılmıştır.

[Omarchy Dictation](15-text-extraction-dictation.md) dinlerken çubukta bir mikrofon görünür. Kaydı durdurmak ve metni yapıştırmak için ona tıkla.

Her zaman görünür olmalarını tercih edersen, [yapılandırma dosyasındaki](#the-config-file) `omarchy.indicators` girdisinde `alwaysShow` değerini `true` olarak ayarla. Ve yalnızca bazılarını önemsiyorsan, istediklerini `items` içinde listele: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler bileşenine sahip olabilirsin, böylece farklı bölümler farklı alt kümeleri gösterebilir.

## Çubuğu yeniden düzenlemek

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsin. Bunu fareyle yaparsın:

- **Çubuğu taşı.** Çubuğun ortasının etrafındaki boş bir yeri yakala ve başka bir ekran kenarına doğru sürükle, çubuk oraya taşınır. Sol, sağ, üst ya da alt; hepsi çalışır ve her bileşen uyum sağlar (dikey çubuklar kompakt, yalnızca simgeden oluşan biçimlere döner). Tıklayıp basılı tutmak da aynı sürüklemeyi başlatır.
- **Arka planını değiştir.** Çubuğun arka planını şeffaftan camsıdan opağa döndürmek için aynı boş alana çift sol tıkla.
- **Bir bileşeni taşı.** Herhangi bir bileşeni yeniden sıralamak ya da başka bir bölüme atmak için sürükle. Diğer bileşenler, yerleşeceği yerde yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki ne varsa tek bir grup olarak ortalı kalır ve iki yanındaki bileşenler onun kenarlarından sarkar. Bir bileşeni sürüklerken kutu bir ana hat olarak ya da boşken çubuk boyunca bir çizgi olarak görünür ve içine ya da yanına bırakabilirsin. Bir bırakma kutuya yerleşecekse, kutu bileşeni içeri almak için büyür.

Etrafta olmasını istediğin ama her zaman görünmesini istemediğin bir bileşen tepsinin çekmecesine gidebilir: onu tepsinin üzerine sürükle, çekmece onu almak için açılır. Uygulama simgelerinden sonra orada oturur, çekmece ne zaman görünürse görünür ve paneli açıkken çekmecesini açık tutar. Onu geri koymak için tekrar çubuğun üzerine sürükle.

Bir menüden seçmeyi tercih edersen, _Görünüm > Menü Çubuğu_ konumuna sahiptir ve _Arka Plan_, çubuğun nasıl çizileceğini seçer: _Opak_, _Camsı_ (şeffaf, arkasındaki bulanıklaştırılmış) ya da _Şeffaf_.

Aynı şeylerin komutları da vardır; bu, bir [dotfiles](44-dotfiles.md) kurulumu için isteyeceğin şeydir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir bileşeni tamamen eklemek ya da kaldırmak için eklenti komutlarını kullan. `omarchy plugin list`, shell'in bildiği her bileşeni kimliğiyle birlikte yazar ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bir görev çubuğu ya da bir menü çubuğu

Geldiğin bilgisayardakine benzer şekilde çalışan bir çubuk için yerleşik ve varsayılan olarak kapalı üç bileşen daha vardır. Üst ya da alt boyunca bir çubukta görünürler.

| Bileşen | Nedir | Nasıl açılır |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlıkla birlikte. Odaklanmak için birine tıkla ya da içinde olduğun pencereyi küçült; orta tıklama onu kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde olduğun uygulama ve pencerelerine ait menüler ve Omarchy menüsü çubukta olmadığında sisteme ait bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş bellek miktarı | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu ayrıca küçültülmüş pencereleri geri getirir. İkisi de yoksa, kapalı olan bir dock, bir pencere küçültüldüğünde ortaya çıkar.

Omarchy menüsü, logosunun yanında Start gibi bir sözcük taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

Menü ekranın ortasında açılır. Bunun yerine bir başlat menüsünün yaptığı gibi düğmesine yaslanarak açılmasını sağlamak için:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Çubuğu gizlemek

`Super + Shift + Space`, çubuğu kapatır ve geri açar. Paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri alırsın. Ayrıca menüde _Görünüm > Menü Çubuğu > Gizle_ altında da bulunur.

## Yapılandırma dosyası

Hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarının altında saklanır. İşte kırpılmış bir sürümü:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Her bileşen, beş düzen dizisinden birindeki tek bir girdidir ve ayarları o girdinin üzerinde satır içinde durur. Ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın neye geçiş yaptığı) ve `verticalFormat` değerlerinin hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey tek bir grup olarak ekranda ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanından sarkar; bu, hava durumu ve güncelleme rozeti gelip gitse bile saatin tam ortada kalmasını sağlar. `center` içine birden fazla bileşen koyarsan birlikte ortalanırlar; boş bırakırsan `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyan olduğunda, geçerli olan odur**. Hiçbir şeyi özelleştirene kadar shell, Omarchy'nin varsayılan dosyasını okur. Bir bileşeni sürüklediğin, `omarchy bar` çalıştırdığın ya da dosyayı kendin düzenlediğin anda, dosya senin olur. Omarchy varsayılanlarını dosyana birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan bileşenler çubuğunda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğin her an, birlikte gelen düzeni geri koyar.

Aynı dosya ayrıca, `bar` anahtarının dışında, üst seviyede boşta kalma sürelerini de tutar. Bkz. [boşta kalma](16-toggles-idle-screensaver.md#idle).
