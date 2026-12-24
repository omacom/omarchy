# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bu şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden bütün o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden her şeyle kusursuz bir şekilde tema uyumu sağlar ve bu yüzden bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, agent'lar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından agent'lar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi varsa görünür.
- Web kameranız kullanımdayken sağda bir kamera widget'ı görünür; resmine ait gamma, kontrast ve doygunluk ile birlikte.
- O mikrofon takılıyken sağda bir Shure MV7+ widget'ı görünür.

## Etrafta tıklama

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burası: iyi şeylerin çoğu sağ ve orta düğmelerde saklıdır.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | O çalışma alanına bu monitörde odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava Durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses düzeyi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses düzeyi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Agent'lar | Agent'lar paneli | Agent'ınızı başlat | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gel | Yönetmek için köşe işaretine sağ tıkla | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya widget'ı (şu anda ne çalıyor, kayan bir parça ve sanatçı ile birlikte) ve mikrofon widget'ı ikisi de yerleşiktir ancak varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir panel açar; bu, bir araç ipucu yerine kaydırıcılar, listeler ve klavye gezintisi olan düzgün bir açılır penceredir. Her birinin bir kısayolu da vardır, böylece 16 piksellik bir simgeyi hedeflemek zorunda kalmazsınız:

| Kısayol | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ses |
| `Super + Ctrl + N` | Ağ |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Güç |
| `Super + Ctrl + Alt + D` | Takvim |
| `Super + Ctrl + Alt + E` | Dünya saati |
| `Super + Ctrl + X` | Agent'lar |
| `Super + Ctrl + 1-9` | Sağ bölümdeki n'inci paneli aç/kapat |

Bluetooth, Ses, Ekran ve Güç, simgesi çubukta olduğu sürece Omarchy menüsünde _Kurulum > Donanım_ altında da bulunur ve Wi-Fi da _Kurulum > Ağ_ altındadır.

Paneller salt gösterim değildir. Bir şeyi gerçekten yaptığınız yerlerdir:

- **Ses** bir ana ses düzeyi kaydırıcısına, bir çıkış cihazı seçicisine ve uygulama başına bir karıştırıcıya sahiptir, böylece geri kalan her şeye dokunmadan o tek tarayıcı sekmesini kısabilirsiniz.
- **Ağ** Wi-Fi için tarar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth** cihazlarınızı bağlanma/bağlantıyı kesme ve pil düzeyleriyle listeler. Yeni bir tane eşleştirme [ses ve Bluetooth](#sound-and-bluetooth) altında ele alınmıştır.
- **Güç** pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatlik pil düzeyini ve güçte geçen süreyi (ne kullandığını görmek için bir saatin üzerine gelin) ekran açık sürenizle birlikte grafikler. Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tamamlama ile birlikte) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** bir seferde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekranla, aşağıdaki bir harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ve Mirror arasında değiştirin. Daha fazlası için bkz. [monitörler](34-monitors.md).
- **Saat** ISO hafta numaraları ve ay adımlamasıyla bir ay ızgarası açar.
- **Dünya saati** şehir başına bir satır tutar, hava durumu ve gününün nasıl geçtiğiyle birlikte. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, bu yüzden Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat diliminde bir yer seçin ve sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz isimler ya da yüzlerini de beraberinde getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9` panelleri sağ bölümde soldan sağa sayar, kendi paneli olmadığı için tepsiyi atlar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki widget daha üst çubukta yalnızca eşleşen hizmeti _Kur > Hizmet_ menüsünden kurduğunuzda görünür ve ikisi de durumu bildirmekten fazlasını yapar. Hizmetlerin kendileri için bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md).

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü seçer, internet trafiğinizin üzerinden çıktığı bir makine (hem kendi makineleriniz hem de Mullvad bölgeleri o listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken, `s` ona Taildrop, Tailscale'in dosya aktarımı üzerinden dosya gönderir, bu da bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için bkz. [ağ](36-networking.md).

**Dropbox** paneli oturum açmayı yönetir, ne kadar depolama kullandığınızı gösterir ve yakın zamanda senkronize edilmiş dosyaları listeler.

Hizmetlerden birini kaldırmak widget'ını üst çubuktan geri alır.

## Ses ve Bluetooth

İki panel, ne duyduğunuz ve sizi neyin duyduğu hakkındaki her şeyi kapsar: `Super + Ctrl + A` ile Ses ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklık, hoparlör, fare ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. `Super + Ctrl + B` ile Bluetooth panelini açın. Açılır açılmaz tarar. Bluetooth kapalıysa, önce panelde açın.
3. Cihazı _MEVCUT_ altında bulun ve _Eşleştir_'e basın.

Bu kadar. Cihaz _BAĞLI_ kısmına taşınır ve o andan itibaren yakında açıldığında kendiliğinden yeniden bağlanır. Uzakta olduğu sürece panelde _EŞLEŞTİRİLMİŞ_ altında kalır; orada elle _Bağlan_abilir, _Bağlantıyı Kes_ebilir veya baştan başlamak için _Unut_abilirsiniz.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde çıkış olarak onları seçin.

### Sesin nereden çıkacağını ve nereye gireceğini seçme

Ses panelinin üç parçası vardır:

- _ÇIKIŞ_ ses düzeyine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlörü. Her şeyi, zaten çalmakta olanlar dahil, oraya göndermek için birine tıklayın.
- _GİRİŞ_ mikrofonlar için aynısını yapar.
- _KAYNAKLAR_ şu anda ses çıkaran her uygulamayı kendi ses düzeyiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesini veya bir oyunu kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses düzeyi ve sessize alma tuşları beklediğiniz şeyi yapar ve ses açma veya kısmayla birlikte `Alt` daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar, bu da hoparlörler ve kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth açık mı ve ne bağlı |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar arasında hatırlanır |
| `omarchy bluetooth scan` | Yakındaki cihazları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir cihazı adı veya adresiyle eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses düzeyi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sessizden çıkar |

Ses veya Bluetooth tamamen çalışmayı durdurursa, bkz. [sorun giderme](50-troubleshooting.md).

## Göstergeler

Ortadaki küçük küme göstergeler widget'ıdır. Bunlar açtığınız modlara ait durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kalma, ayrıca parolasız sudo veya [parolasız oturum açma](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod aktifken yanarlar ve aksi halde yoldan çekilirler. Hemen yanlarında, inaktif olanların oturacağı yerde üzerine gelin, onlar soluk bir şekilde belirir, böylece kısayolunu bilmeden birine tıklayıp açabilirsiniz. Aktif birine tıklamak onu geri kapatır. Bir tane daha yalnızca durum içindir: birisi bu makineye gliff üzerinden bağlıyken bir uzak oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) içinde ele alınmıştır.

Her zaman görünür olmalarını tercih ederseniz, [yapılandırma dosyasındaki](#the-config-file) `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Şeyleri taşımak için bir yapılandırma dosyası açmanız gerekmez. Bunu fareyle yaparsınız:

- **Çubuğu taşı.** Çubuğun ortası civarındaki boş bir kısmı tutun ve başka bir ekran kenarına doğru sürükleyin, çubuk oraya taşınır. Sol, sağ, üst veya alt hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt yalnızca simgeli biçimlere döner). Tıklayıp basılı tutmak da aynı sürüklemeyi başlatır.
- **Arka planını değiştir.** Açık renkten camsıya ve opağa doğru çubuğun arka planında döngüyle ilerlemek için aynı boş alana çift sol tıklayın.
- **Bir widget'ı taşı.** Yeniden sıralamak veya başka bir bölüme atmak için herhangi bir widget'ı sürükleyin. Diğer widget'lar, yerleşeceği yerde yer açmak için kayarak ayrılır.

Çubuğun ortası bir kutudur: içinde ne varsa tek bir grup olarak ortalanmış kalır ve iki yanındaki widget'lar kenarlarından sarkar. Bir widget'ı sürüklerken kutu bir ana hat olarak veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya denk gelecekse, kutu widget'ı içine almak için büyür.

Elinizin altında olmasını ama her zaman görünür olmamasını istediğiniz bir widget tepsinin çekmecesine gidebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece ne zaman görünürse görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çekmeceden çıkarıp çubuğun üzerine geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Görünüm > Menü Çubuğu_ konuma sahiptir ve _Arka Plan_ çubuğun nasıl çizileceğini seçer: _Opak_, _Camsı_ (saydam, arkası bulanıklaştırılmış) veya _Şeffaf_.

Aynı şeylerin komutları vardır, bu da bir [dotfiles](44-dotfiles.md) kurulumu için istediğiniz şeydir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list` kabuğun bildiği her widget'ı id'siyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Çubuğu gizleme

`Super + Shift + Space` çubuğu kapatır ve geri açar. Paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Ayrıca menüde _Görünüm > Menü Çubuğu > Gizle_ altındadır.

## Yapılandırma dosyası

Bunların hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kısaltılmış bir sürümü:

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

Her widget beş düzen dizisinden birindeki bir giriştir ve ayarları o girişte satır içinde durur. Ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın neye döngüyle geçtiği) ve `verticalFormat` değerlerinin hepsi orada `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center` çubuğun ortasındaki kutudur: içindeki her şey ekranın ortasında tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanından sarkar, saat böylece hava durumu ve güncelleme rozeti gelip giderken bile tam ortada kalır. `center` içine birden fazla widget koyun, birlikte ortalanırlar; boş bırakın, `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanıza sahip olduğunuzda, geçerli olan odur**. Herhangi bir şeyi özelleştirene kadar kabuk Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, ona sahip olursunuz. Omarchy varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults` temiz bir sayfa istediğiniz her zaman birlikte gelen düzeni geri koyar.

Aynı dosya ayrıca boşta bekleme zamanlamalarınızı `bar` anahtarının dışında, en üst düzeyde tutar. Bkz. [boşta bekleme](16-toggles-idle-screensaver.md#idle).
