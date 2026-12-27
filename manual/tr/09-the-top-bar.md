# Üst Çubuk

Ekranınızın üst kısmındaki şerit, üst çubuktur. Çalışma alanlarınızı, saati ve sesin, ağın, pilin ve geri kalanının durumunu gösterir ve üzerindeki her simge, bunları değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda duran tek parçasıdır, bu yüzden o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden diğer her şeyle mükemmel biçimde temalanır ve bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde neler var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamaların simgeleri), klavye düzeni, agent'lar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından agent'lar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda ortaya çıkar:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, görüntüsünün gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera widget'ı görünür.
- O mikrofon takılıyken sağda bir Shure MV7+ widget'ı görünür.

## Tıklama işleri

Neredeyse her widget sol, sağ ve orta tuşla tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burasıdır: iyi şeylerin çoğu sağ ve orta düğmelerde saklanır.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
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

Bu tablodaki her şey üst çubuğunuzda kutudan çıktığı hâliyle bulunmaz. Medya widget'ı (şu anda çalanı, kayan parça ve sanatçı bilgisiyle birlikte) ve mikrofon widget'ı, ikisi de yerleşiktir ama varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir panel açar; bu, bir araç ipucu değil, kaydırıcıları, listeleri ve klavye gezintisi olan düzgün bir açılır penceredir. Her birinin bir de kısayol tuşu vardır, bu yüzden asla 16 piksellik bir simgeyi hedeflemek zorunda kalmazsınız:

| Kısayol tuşu | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Sağ bölümdeki n'inci paneli aç/kapat |

Bluetooth, Audio, Display ve Power, simgeleri çubukta olduğu sürece her biri Omarchy menüsünde _Setup > Hardware_ altında, Wi-Fi ise _Setup > Network_ altında da bulunur.

Paneller birer gösterge değildir. İşinizi gerçekten yaptığınız yerlerdir:

- **Ses** içinde bir ana ses düzeyi kaydırıcısı, bir çıkış aygıtı seçici ve uygulama başına bir mikser vardır, böylece geri kalanına dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ**, Wi-Fi taraması yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth**, aygıtlarınızı bağlanma/bağlantıyı kesme ve pil düzeyleriyle listeler. Yeni bir aygıt eşleştirme, [ses ve Bluetooth](#sound-and-bluetooth) altında anlatılmıştır.
- **Güç**, pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil düzeyini ve güçte geçen süreyi (hangi saatte ne kullanıldığını görmek için o saatin üzerine gelin) ekran açık sürenizle yan yana grafikler. Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tamamlama seçeneğiyle) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran**, bir seferde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekran olduğunda, aşağıdaki bir harita hepsini göreli boyutlarında gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ile Mirror arasında değiştirin. Daha fazlası için [monitörler](34-monitors.md) bölümüne bakın.
- **Saat**, ISO hafta numaraları ve ay adımıyla bir ay ızgarası açar.
- **Dünya saati**, her şehir için hava durumu ve gününün nasıl geçtiğiyle birlikte bir satır tutar. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, New York değil Fort Lauderdale'dir. En üstteki satır yanlış şehri adlandırıyorsa, tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat diliminde bir yer seçerseniz, sistem saati de oraya taşınır; bu, seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz isimler veya yüzlerini de getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: ok tuşları hareket eder, `Return` etkinleştirir, `Tab` komşu panele adım atar ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar ve kendisine ait paneli olmadığı için tepsiyi atlar. Bu yüzden sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

_Ekle > Hizmet_ içinden eşleşen hizmeti kurduktan sonra üst çubukta iki widget daha görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md) bölümüne bakın.

**Tailscale** paneli, tailnet'inize (Tailscale'in makinelerinizden yaptığı özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü, yani internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz de Mullvad bölgeleri de o listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken, `s` ona Taildrop, yani Tailscale'in dosya aktarımı üzerinden dosya gönderir; bu, bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz, her makine satırında bir de gönder düğmesi vardır. Terminalden aynı işlem `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ](36-networking.md) bölümüne bakın.

**Dropbox** paneli oturum açmayı yönetir, ne kadar depolama kullandığınızı gösterir ve yakın zamanda eşitlenen dosyaları listeler.

İki hizmetten birini kaldırmak, widget'ını üst çubuktan da geri alır.

## Ses ve Bluetooth

İki panel, duyduğunuz ve sizi duyan her şeyi kapsar: `Super + Ctrl + A` ile Audio ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklık, hoparlör, fare ve klavyeleri bağlama

1. Aygıtı eşleştirme moduna sokun. Bu genellikle bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. `Super + Ctrl + B` ile Bluetooth panelini açın. Açılır açılmaz tarama yapar. Bluetooth kapalıysa, önce panelden açın.
3. Aygıtı _AVAILABLE_ altında bulun ve _Pair_ düğmesine basın.

Bu kadar. Aygıt yukarı, _CONNECTED_ kısmına taşınır ve bundan sonra yakında açıldığında kendiliğinden yeniden bağlanır. Uzakta olduğu süre boyunca panelde _PAIRED_ altında kalır; orada onu elle _Connect_ ile bağlayabilir, _Disconnect_ ile bağlantısını kesebilir veya baştan başlamak için _Forget_ ile unutabilirsiniz.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde çıkış olarak onları seçin.

### Sesin nereden çıkacağını ve nereye gireceğini seçme

Ses panelinin üç kısmı vardır:

- _OUTPUT_ içinde ses düzeyi ve sesin gidebileceği her yer vardır: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Her şeyi, zaten çalmakta olanlar da dahil, oraya göndermek için birine tıklayın. Gürültü engellemeli AirPods'lar burada pillerini ve üç dinleme modunu da gösterir: _Noiseless_ dünyayı dışarıda bırakır, _Adaptive_ ona uyum sağlar ve _Transparent_ içeri alır.
- _INPUT_ mikrofonlar için aynısını yapar.
- _SOURCES_, şu anda ses çıkaran her uygulamayı kendi ses düzeyiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesinin veya bir oyunun sesini kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses düzeyi ve sessize alma tuşları beklediğiniz şeyi yapar ve ses açma veya kapamayla birlikte `Alt` daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar; bu, hoparlörler ile kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth açık mı ve ne bağlı |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalarda hatırlanır |
| `omarchy bluetooth scan` | Yakındaki aygıtları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Ad veya adresle bir aygıtı eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı şeyler |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses düzeyi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sesini aç |

Ses veya Bluetooth tamamen çalışmayı durdurursa, [sorun giderme](50-troubleshooting.md) bölümüne bakın.

## Göstergeler

Ortadaki küçük küme, göstergeler widget'ıdır. Bunlar, açtığınız modlara ait durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kalma, ayrıca parolasız sudo veya [parolasız oturum açma](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod aktifken yanar, aksi hâlde ortadan çekilirler. Hemen yanlarına, etkin olmayanların oturacağı yere gelin; onlar soluk biçimde belirir, böylece kısayol tuşunu bilmeden birine tıklayıp açabilirsiniz. Etkin birine tıklamak onu geri kapatır. Biri daha yalnızca durum içindir: gliff üzerinden bu makineye birisi bağlıyken uzak oturum kırmızı yanar. Modların kendileri [açma/kapama düğmeleri](16-toggles-idle-screensaver.md) içinde anlatılmıştır.

[Omarchy Dictation](15-text-extraction-dictation.md) dinlerken çubukta bir mikrofon görünür. Kaydı durdurmak ve metni yapıştırmak için tıklayın.

Her zaman görünür olmalarını tercih ederseniz, [yapılandırma dosyası](#the-config-file) içindeki `omarchy.indicators` girdisinde `alwaysShow` değerini `true` olarak ayarlayın. Yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ınız olabilir, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmanız gerekmez. Fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun ortası civarındaki boş bir alanı tutun ve başka bir ekran kenarına doğru sürükleyin; çubuk oraya taşınır. Sol, sağ, üst veya alt; hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli biçimlere döner). Tıklayıp basılı tutmak da aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Aynı boş alana çift sol tıklamak, çubuk arka planını şeffaftan cam gibi olana ve opağa döngüyle değiştirir.
- **Bir widget'ı taşıyın.** Yeniden sıralamak veya başka bir bölüme atmak için bir widget'ı sürükleyin. Diğer widget'lar, ineceği yerde yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalanmış kalır ve iki yanındaki widget'lar onun kenarlarına asılır. Bir widget'ı sürüklerken kutu bir dış hat olarak görünür ya da boşken çubuk boyunca bir çizgi olarak; içine veya yanına bırakabilirsiniz. Bir bırakma kutunun içine denk gelecek olduğunda, kutu widget'ı alacak şekilde büyür.

Etrafta olmasını istediğiniz ama her zaman görünmesini istemediğiniz bir widget, tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Uygulama simgelerinden sonra orada durur, çekmece göründüğünde ortaya çıkar ve paneli açıkken çekmecesini açık tutar. Geri koymak için çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Appearance > Menu Bar_ içinde konum bulunur ve _Background_ çubuğun nasıl çizileceğini seçer: _Opaque_, _Glassy_ (saydam, arkasındaki bulanıklaştırılmış) veya _Clear_.

Aynı şeylerin komutları da vardır; [dotfiles](44-dotfiles.md) kurulumu için istediğiniz budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her widget'ı kimliğiyle yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bir görev çubuğu veya bir menü çubuğu

Geldiğiniz bilgisayardaki gibi çalışan bir çubuk için, yerleşmiş ama varsayılan olarak kapalı üç widget daha vardır. Üstte veya alttaki bir çubukta görünürler.

| Widget | Nedir | Nasıl açılır |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlığa göre. Odaklamak için birine tıklayın veya içinde olduğunuzu simge durumuna küçültmek için; orta tıklama onu kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde olduğunuz uygulama ve pencereleri için menüler ve Omarchy menüsü çubukta olmadığında sistem için bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş bellek | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu, simge durumuna küçültülmüş pencereleri de geri getirir. İkisi de yokken, kapalı bir dock bir pencere simge durumuna küçültülmüşken ortaya çıkar.

Omarchy menüsü, logosunun yanında Start gibi bir kelime taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatıp geri açar. Paneller ve kısayol tuşları çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Menüde _Appearance > Menu Bar > Hide_ altında da bulunur.

## Yapılandırma dosyası

Bunların hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kırpılmış bir sürümü:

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

Her widget, beş yerleşim dizisinden birindeki bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur. Ayrı bir ayarlar dosyası ve bir `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçeceği değer) ve `verticalFormat` değerlerinin hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanına asılır; hava durumu ve güncelleme rozeti gelip giderken saat tam ortada böyle kalır. `center` içine birden fazla widget koyarsanız birlikte ortalanırlar; boş bırakırsanız, `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduktan sonra, geçerli olan odur**. Bir şeyi özelleştirene kadar kabuk, Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, dosya sizin olur. Omarchy varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda kendiliğinden görünmez. `omarchy bar defaults`, temiz bir sayfa istediğinizde birlikte gelen yerleşimi geri koyar.

Aynı dosya, boşta kalma zamanlamalarınızı da üst düzeyde, `bar` anahtarının dışında tutar. [boşta kalma](16-toggles-idle-screensaver.md#idle) bölümüne bakın.
