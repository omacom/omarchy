# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bu şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük gliflerin hepsinin ne işe yaradığını bilmeye değer.

Üst çubuk, Omarchy kabuğunun bir parçasıdır; menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek programdır. Bu yüzden her şeyle mükemmel şekilde uyumlu bir temaya sahiptir ve bu yüzden bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Merkez:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, agents, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun merkezi: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından agents, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, resminin gamma, contrast ve saturation değerleriyle birlikte bir kamera widget'ı görünür.
- Shure MV7+ mikrofonu takılıyken sağda bir Shure MV7+ widget'ı görünür.

## Tıklamak

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burasıdır: iyi şeylerin çoğu sağ ve orta düğmelerde saklıdır.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava durumu | Tahmin açılır penceresi | Bildirim olarak tam hava durumu | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesi göstergesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Agents | Agents paneli | Agent'ınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için şevronun üzerinde sağ tıklayın | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

O tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya widget'ı (şu anda neyin çaldığını gösteren, kayan parça ve sanatçı bilgisiyle birlikte) ve mikrofon widget'ı yerleşik olarak gelir, ancak ikisi de varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak, bir araç ipucu yerine kaydırıcılara, listelere ve klavye gezinmesine sahip düzgün bir açılır pencere olan bir panel açar. Her birinin ayrıca bir kısayol tuşu vardır, böylece 16 piksellik bir glifi hedeflemek zorunda hiç kalmazsınız:

| Hotkey | Panel |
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

Bluetooth, Audio, Display ve Power ayrıca Omarchy menüsünde _Setup > Hardware_ altında, Wi-Fi ise _Setup > Network_ altında bulunur ve her biri simgesi çubukta olduğu sürece oradadır.

Paneller okuma göstergeleri değildir. Bir şeyi gerçekten yaptığınız yer onlardır:

- **Audio**, bir ana ses seviyesi kaydırıcısına, bir çıkış cihazı seçicisine ve uygulama başına mikserine sahiptir, böylece her şeye dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Network** Wi-Fi için tarama yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize olanak tanır.
- **Bluetooth**, cihazlarınızı connect/disconnect ve pil seviyeleriyle birlikte listeler. Yeni bir cihazı eşleştirme [ses ve Bluetooth](#sound-and-bluetooth) altında ele alınmıştır.
- **Power**, pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatlik pil seviyesini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını görebilirsiniz), ekranınızın açık kaldığı süreyle birlikte grafiklendirir. Ayrıca pili korumak için şarjı sınırlar (seyahat ettiğiniz zamanlar için tek seferlik %100'e tamamlama seçeneğiyle birlikte) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçim hatırlar).
- **Display**, bir seferde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekran olduğunda, aşağıdaki bir harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ve Mirror arasında değiştirin. Daha fazlası için bkz. [monitors](34-monitors.md).
- **Clock**, ISO hafta numaraları ve ay adımıyla bir ay ızgarası açar.
- **World clock**, her şehir için bir satır tutar; şehrin hava durumunu ve gününün nasıl geçtiğini gösterir. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, üzerine tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat dilimindeki bir yeri seçerseniz sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz adlar veya yüzlerini de beraberinde getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: ok tuşları hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9`, tepsinin kendi paneli olmadığı için onu atlayarak sağ bölümdeki panelleri soldan sağa sayar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki widget daha, eşleşen hizmeti _Install > Service_ altından kurduğunuzda üst çubukta görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md).

**Tailscale** paneli tailnet'inizi (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlar ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir exit node seçer; bu, internet trafiğinizin üzerinden çıktığı bir makinedir (kendi makineleriniz ve Mullvad bölgeleri de o listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken, `s` dosyaları ona Tailscale'in dosya aktarımı Taildrop üzerinden gönderir, bu da bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönderme düğmesi de vardır. Aynısının terminalden karşılığı `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için bkz. [ağ](36-networking.md).

**Dropbox** paneli girişi yönetir, ne kadar depolama alanınızı kullandığınızı gösterir ve yakın zamanda senkronize edilen dosyaları listeler.

Her iki hizmetten birini kaldırmak, widget'ını üst çubuktan geri alır.

## Ses ve Bluetooth

Duyduklarınız ve sizi duyanlar hakkındaki her şeyi iki panel kapsar: `Super + Ctrl + A` ile Audio ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden de açılır.

### Bluetooth kulaklık, hoparlör, fare ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle bir ışığın yanıp sönmesine kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarama yapar. Bluetooth kapalıysa, önce panelde açın.
3. Cihazı _AVAILABLE_ altında bulun ve _Pair_'e basın.

Bu kadar. Cihaz _CONNECTED_ kısmına taşınır ve bundan sonra yakınlarda açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _PAIRED_ altında kalır; orada onu elle _Connect_ edebilir, _Disconnect_ edebilir veya baştan başlamak için _Forget_ edebilirsiniz.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Audio panelinde onları çıkış olarak seçin.

### Sesin nereden çıkıp nereye gideceğini seçme

Audio panelinin üç kısmı vardır:

- _OUTPUT_, ses seviyesine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlörü. Her şeyi, zaten çalmakta olanlar da dahil, oraya göndermek için birine tıklayın. Gürültü engelleme özelliğine sahip AirPods cihazları burada ayrıca pillerini ve üç dinleme modunu gösterir: _Noiseless_ dünyayı dışarıda bırakır, _Adaptive_ ona uyum sağlar ve _Transparent_ onu içeri alır.
- _INPUT_ mikrofonlar için aynısını yapar.
- _SOURCES_, şu anda ses çıkaran her uygulamayı kendi ses seviyesiyle birlikte listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesinin veya bir oyunun sesini kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses seviyesi ve sessize alma tuşları beklediğiniz şeyi yapar ve ses seviyesi yukarı veya aşağı tuşlarıyla birlikte `Alt` daha ince adımlarla hareket eder. `Shift + Mute` bir sonraki çıkışa atlar, bu da hoparlörler ve kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth'un açık olup olmadığı ve neyin bağlı olduğu |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalarda hatırlanır |
| `omarchy bluetooth scan` | Yakındaki cihazları arayın |
| `omarchy bluetooth pair "AirPods Pro"` | Bir cihazı adına veya adresine göre eşleştirin, güvenin ve bağlayın |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı |
| `omarchy audio output switch` | Sonraki çıkışa atlayın |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses seviyesi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize alın veya sessizden çıkarın |

Ses veya Bluetooth tamamen çalışmayı durdurursa bkz. [sorun giderme](50-troubleshooting.md).

## Göstergeler

Merkezdeki küçük küme göstergeler widget'ıdır. Bunlar, açtığınız modlar için durum glifleridir: do not disturb, night light, kuyruğa alınmış bir [reminder](13-reminders.md), aktif bir ekran kaydı ve stay awake, ayrıca passwordless sudo veya [passwordless login](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod aktif olduğunda yanarlar ve aksi halde yoldan çekilirler. Hemen yanlarında, inaktif olanların oturacağı yere gelin, onlar da soluk şekilde belirir; böylece kısayol tuşunu bilmeden birine tıklayarak açabilirsiniz. Aktif birine tıklamak onu tekrar kapatır. Bir tanesi daha yalnızca durum içindir: birisi gliff üzerinden bu makineye bağlıyken bir uzak oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) içinde ele alınmıştır.

Bunların her zaman görünmesini tercih ederseniz, [yapılandırma dosyası](#the-config-file) içindeki `omarchy.indicators` girdisinde `alwaysShow` değerini `true` olarak ayarlayın. Yalnızca bazıları umurunuzdaysa, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Bunu fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun merkez çevresindeki boş bir kısmını kavrayın ve başka bir ekran kenarına doğru sürükleyin, çubuk oraya taşınır. Sol, sağ, üst veya alt; hepsi çalışır ve her widget uyum sağlar (dikey çubuklar yalnızca simgeden oluşan kompakt biçimlere döner). Bir tıklayıp basılı tutma da aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Çubuğun arka planını clear'dan glassy'ye ve opaque'a döngüyle geçirmek için aynı boş alana çift sol tıklayın.
- **Bir widget'ı taşıyın.** Herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin. Diğer widget'lar, onun varacağı yere yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalanmış kalır ve iki yanındaki widget'lar onun kenarlarına asılır. Bir widget'ı sürüklerken kutu bir ana hat olarak veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya varacaksa, kutu widget'ı içine almak için büyür.

Etrafta olmasını istediğiniz ancak her zaman görünürde olmasını istemediğiniz bir widget tepsinin çekmecesine gidebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece ne zaman görünürse görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Appearance > Menu Bar_ konumunu içerir ve _Background_ çubuğun nasıl çizileceğini seçer: _Opaque_, _Glassy_ (arkasındaki şeyin bulanıklaştırıldığı, saydam) veya _Clear_.

Aynı şeylerin komutları da vardır, [dotfiles](44-dotfiles.md) kurulumu için istediğiniz şey budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için plugin komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her widget'ı id'siyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Çubuğu gizleme

`Super + Shift + Space` çubuğu kapatıp tekrar açar. Paneller ve kısayol tuşları çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Ayrıca menüde _Appearance > Menu Bar > Hide_ altındadır.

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

Her widget, beş layout dizisinden birindeki tek bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur. Ayrı bir ayar dosyası ve bir `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçiş yaptığı şey) ve `verticalFormat` değerlerinin hepsi tam orada `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanına asılır; saatin, hava durumu ve güncelleme rozeti gelip giderken bile tam ortada kalması bu sayededir. `center` içine birden fazla widget koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olur olmaz, sayılan odur**. Herhangi bir şeyi özelleştirene kadar, kabuk Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, o artık sizindir. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecek Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğiniz zaman gönderilen düzeni geri koyar.

Aynı dosya ayrıca idle zamanlamalarınızı `bar` anahtarının dışında, üst seviyede tutar. Bkz. [boşta bekleme](16-toggles-idle-screensaver.md#idle).
