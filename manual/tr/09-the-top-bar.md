# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bu şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden her şeyle mükemmel bir tema uyumu sağlar ve bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde neler var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyi olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, görüntüsünün gamma, kontrast ve doygunluk ayarlarıyla bir kamera widget'ı görünür.
- Shure MV7+ widget'ı, o mikrofon takılıyken sağda görünür.

## Etrafta tıklamak

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım budur: iyi şeylerin çoğu sağ ve orta düğmelerde saklanır.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava Durumu | Hava tahmini açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · Kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · Kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · Kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için chevron üzerinde sağ tık | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya widget'ı (şu anda çalan, kayan parça ve sanatçı bilgisiyle) ve mikrofon widget'ı, ikisi de yerleşiktir ancak varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında açıklandığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir panel açar; bu, bir araç ipucu yerine kaydırıcılar, listeler ve klavye gezintisi olan düzgün bir açılır penceredir. Her birinin bir kısayolu da vardır, böylece 16 piksellik bir simgeyi hedeflemek zorunda asla kalmazsınız:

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

Paneller salt gösterge değildir. Bir şeyi gerçekten yaptığınız yerlerdir:

- **Ses**, bir ana ses kaydırıcısına, bir çıkış cihazı seçiciye ve uygulama bazında mikser özelliğine sahiptir, böylece diğer her şeye dokunmadan o tek tarayıcı sekmesini kısabilirsiniz.
- **Ağ**, Wi-Fi tarar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcı seçmenize olanak tanır.
- **Bluetooth**, cihazlarınızı bağlanma/bağlantı kesme ve pil seviyeleriyle listeler. Yeni bir cihaz eşleştirme, [ses ve Bluetooth](#sound-and-bluetooth) altında ele alınmıştır.
- **Güç**, pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil seviyesini ve güçte geçen süreyi, ekran açık sürenizin yanında grafikle gösterir (bir saatin üzerine gelerek ne kullandığını görün). Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tam doldurmayla) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran**, her seferinde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla gösterir. Birden fazla ekranla, aşağıdaki bir harita hepsini görece boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ile Mirror arasında değiştirin. Daha fazlası için [monitörler](34-monitors.md) sayfasına bakın.
- **Saat**, ISO hafta numaraları ve ay geçişleriyle aylık bir ızgara açar.
- **Dünya saati**, her şehir için hava durumuyla ve gününün nasıl geçtiğiyle bir satır tutar. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, Fort Lauderdale'dir, New York değildir. Üstteki satır yanlış şehri söylüyorsa, ona tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat dilimindeki bir yeri seçerseniz sistem saati de oraya taşınır; bu, seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: sade isimler veya yüzlerini de getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar; tepsiyi, kendi paneli olmadığı için atlar. Böylece numara, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İlgili hizmeti _Install > Service_ üzerinden kurduktan sonra üst çubukta iki widget daha görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md) sayfasına bakın.

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir exit node, yani internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz ve Mullvad bölgeleri de bu listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken, `s` ona Tailscale'in dosya aktarımı olan Taildrop üzerinden dosya gönderir; bu, bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c`, makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönderme düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ](36-networking.md) sayfasına bakın.

**Dropbox** paneli giriş işlemini yönetir, ne kadar depolama kullandığınızı gösterir ve yakın zamanda eşitlenen dosyaları listeler.

Herhangi bir hizmeti kaldırmak, widget'ını üst çubuktan geri alır.

## Ses ve Bluetooth

İki panel, ne duyduğunuz ve neyin sizi duyduğu hakkındaki her şeyi kapsar: `Super + Ctrl + A` ile Ses ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklık, hoparlör, fare ve klavye bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. `Super + Ctrl + B` ile Bluetooth panelini açın. Açılır açılmaz tarar. Bluetooth kapalıysa, önce panelde açın.
3. Cihazı _AVAILABLE_ altında bulun ve _Pair_'e tıklayın.

İşte bu kadar. Cihaz _CONNECTED_ bölümüne taşınır ve bundan sonra yakınlarda açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _PAIRED_ altında kalır; orada elle _Connect_ yapabilir, _Disconnect_ yapabilir veya baştan başlamak için _Forget_ yapabilirsiniz.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde onları çıkış olarak seçin.

### Sesin nereden çıkıp nereye gireceğini seçme

Ses panelinin üç bölümü vardır:

- _OUTPUT_, ses seviyesine ve sesin gidebileceği her yere sahiptir: dizüstü hoparlörler, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Zaten çalmakta olanlar dahil her şeyi oraya göndermek için birine tıklayın.
- _INPUT_, mikrofonlar için aynı şeyi yapar.
- _SOURCES_, şu anda ses çıkaran her uygulamayı kendi ses seviyesiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesini veya bir oyunu kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses seviyesi ve sessize alma tuşları beklediğiniz şeyi yapar ve `Alt` ile sesi açma veya kısma daha ince adımlarla hareket eder. `Shift + Mute`, sonraki çıkışa atlar; bu, hoparlörler ile kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofonu sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth açık mı ve ne bağlı |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalarda hatırlanır |
| `omarchy bluetooth scan` | Yakındaki cihazları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir cihazı adına veya adresine göre eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Paneldeki düğmelerle aynı |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses seviyesi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sessizden çıkar |

Ses veya Bluetooth tamamen çalışmayı bırakırsa, [sorun giderme](50-troubleshooting.md) sayfasına bakın.

## Göstergeler

Merkezdeki küçük küme, göstergeler widget'ıdır. Bunlar, açtığınız modlar için durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](13-reminders.md), etkin bir ekran kaydı ve uyanık kalma; ayrıca parolasız sudo veya [parolasız giriş](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod etkin olduğunda yanarlar ve aksi halde yoldan çekilirler. Hemen yanlarına, etkin olmayanların oturacağı yere gelin; onlar soluk bir şekilde belirir, böylece kısayolunu bilmeden birine tıklayarak açabilirsiniz. Etkin birine tıklamak onu tekrar kapatır. Biri yalnızca durum içindir: biri gliff üzerinden bu makineye bağlandığında uzaktan bir oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) içinde ele alınmıştır.

Bunların her zaman görünmesini tercih ederseniz, [yapılandırma dosyasındaki](#the-config-file) `omarchy.indicators` girdisinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Bunu fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun ortası çevresindeki boş bir alanı kavrayın ve başka bir ekran kenarına doğru sürükleyin; çubuk oraya taşınır. Sol, sağ, üst veya alt; hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli biçimlere geçer). Tıklayıp basılı tutmak da aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Aynı boş alana çift sol tıklayarak çubuk arka planını şeffaftan camsıya, oradan opak olana döngüyle değiştirin.
- **Bir widget'ı taşıyın.** Herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin. Diğer widget'lar, ineceği yerde yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalanmış kalır ve iki yanındaki widget'lar onun kenarlarından asılır. Bir widget'ı sürüklerken kutu, bir dış çizgi olarak veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakış kutuya inecekse, kutu widget'ı içine almak için büyür.

Etrafta olmasını istediğiniz ama her zaman görünmesini istemediğiniz bir widget tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin; çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece her göründüğünde görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Appearance > Menu Bar_ konum seçeneğine sahiptir ve _Bar Background_, çubuğun nasıl çizileceğini seçer: _Opaque Bar_, _Glassy Bar_ (arkası bulanıklaştırılmış, saydam) veya _Clear Bar_.

Aynı şeylerin komutları da vardır; [dotfiles](44-dotfiles.md) kurulumu için isteyeceğiniz şey budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için plugin komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her widget'ı kimliğiyle yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatır ve tekrar açar. Paneller ve kısayollar çalışmaya devam eder; sadece pikselleri geri alırsınız. Ayrıca menüde _Appearance > Menu Bar > Hide Bar_ altındadır.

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

Her widget, beş düzen dizisinden birindeki bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur. Ayrı bir ayarlar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği) ve `verticalFormat` ayarlarının hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde bulunur.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd`, kutunun iki yanından asılır; hava durumu ve güncelleme rozeti gelip gitse bile saatin tam ortada kalması bu sayede olur. `center` içine birden fazla widget koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduktan sonra, sayılan odur**. Hiçbir şeyi özelleştirene kadar kabuk, Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, sahibi sizsiniz. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğinizde gelen düzeni geri koyar.

Aynı dosya, `bar` anahtarının dışında, üst seviyede boşta kalma zamanlamalarınızı da tutar. [boşta kalma](16-toggles-idle-screensaver.md#idle) sayfasına bakın.
