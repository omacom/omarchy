# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bunları değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük simgelerin ne yaptığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden her şeyle mükemmel şekilde uyumlu bir temaya sahiptir ve bir panel yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubukta üç bölüm vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, resminin gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera pencere öğesi görünür.
- O mikrofon takılıyken sağda bir Shure MV7+ pencere öğesi görünür.

## Tıklama işlemleri

Neredeyse her pencere öğesi sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. Burası insanların kaçırdığı kısımdır: sağ ve orta düğmeler, iyi şeylerin çoğunun saklandığı yerdir.

| Pencere öğesi | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava Durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için köşe işaretine sağ tıklayın | — |
| Omarchy güncellemesi | Güncellemeyi çalıştırın | — | — |

O tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya pencere öğesi (şu anda ne çaldığı, kayan bir parça ve sanatçıyla birlikte) ve mikrofon pencere öğesinin ikisi de yerleşiktir ancak varsayılan olarak kapalıdır. İsterseniz bunları [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak, bir ipucu yerine kaydırıcılar, listeler ve klavye navigasyonu olan düzgün bir açılır pencere olan bir panel açar. Her birinin bir kısayol tuşu da vardır, böylece asla 16 piksellik bir simgeyi hedeflemek zorunda kalmazsınız:

| Kısayol tuşu | Panel |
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

Bluetooth, Ses, Ekran ve Güç, Omarchy menüsünde _Setup > Hardware_ altında da bulunur ve Wi-Fi, _Setup > Network_ altında bulunur; her biri simgesi çubukta olduğu sürece.

Paneller salt okunur bilgiler değildir. Bir şeyi gerçekten yaptığınız yerlerdir:

- **Ses**, bir ana ses seviyesi kaydırıcısına, bir çıkış aygıtı seçicisine ve uygulama başına bir mikser sahiptir, böylece geri kalanına dokunmadan o tek tarayıcı sekmesini kısabilirsiniz.
- **Ağ**, Wi-Fi tarar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth**, aygıtlarınızı bağlanma/bağlantıyı kesme ve pil seviyeleriyle listeler. Yeni bir cihaz eşleştirmek [ses ve Bluetooth](#sound-and-bluetooth) altında anlatılmıştır.
- **Güç**, pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil seviyesini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını görebilirsiniz), ekran açık sürenizin yanında grafik halinde gösterir. Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tamamlama ile) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran**, her seferinde bir ekran gösterir; parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte. Birden fazla ekranla, aşağıdaki bir harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ve Mirror arasında değiştirin. Daha fazlası için [monitörler](34-monitors.md) bölümüne bakın.
- **Saat**, ISO hafta numaraları ve ay adımlamasıyla bir ay ızgarası açar.
- **Dünya saati**, şehir başına bir satır tutar; hava durumu ve gününün nasıl geçtiğiyle birlikte. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, bu yüzden Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, ona tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat dilimindeki bir yer seçerseniz sistem saati de oraya taşınır, ki bu seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: sade isimler veya yüzlerini de beraberinde getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele adım atar ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar ve kendi paneli olmadığı için tepsiyi atlar. Böylece numara, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

Üst çubukta iki pencere öğesi daha, yalnızca eşleşen hizmeti _Install > Service_ bölümünden kurduğunuzda görünür ve ikisi de durumu bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md) bölümüne bakın.

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantıyı keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü, yani internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz ve Mullvad bölgelerinizin ikisi de o listede görünür).

Aynı zamanda makinelerinize göz atar. Biri seçiliyken, `s` ona Taildrop üzerinden, yani Tailscale'in dosya aktarımı üzerinden dosya gönderir, ki bu bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini kopyalar, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ](36-networking.md) bölümüne bakın.

**Dropbox** paneli oturum açmayı yönetir, ne kadar depolama kullandığınızı gösterir ve yakın zamanda senkronize edilen dosyaları listeler.

Hizmetlerden herhangi birini kaldırmak, pencere öğesini üst çubuktan geri alır.

## Ses ve Bluetooth

Ne duyduğunuz ve neyin sizi duyduğu hakkındaki her şeyi iki panel kapsar: `Super + Ctrl + A` üzerindeki Ses ve `Super + Ctrl + B` üzerindeki Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarar. Bluetooth kapalıysa, önce panelden açın.
3. Cihazı _AVAILABLE_ altında bulun ve _Pair_ düğmesine basın.

Bu kadar. Cihaz _CONNECTED_ bölümüne yukarı taşınır ve bundan sonra yakında açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _PAIRED_ altında kalır; orada onu elle _Connect_ edebilir, _Disconnect_ edebilir veya baştan başlamak için _Forget_ edebilirsiniz.

Kulaklıklar bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde çıkışı olarak onları seçin.

### Sesin nereden çıkacağını ve nereye gireceğini seçme

Ses panelinde üç kısım vardır:

- _OUTPUT_, ses seviyesine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlörü. Her şeyi, zaten çalmakta olanı da dahil, oraya göndermek için birine tıklayın. Gürültü engellemeli AirPods'lar ayrıca burada pillerini ve üç dinleme modunu gösterir: _Noiseless_ dünyayı engeller, _Adaptive_ ona uyum sağlar ve _Transparent_ içeri alır.
- _INPUT_ aynı şeyi mikrofonlar için yapar.
- _SOURCES_, şu anda ses çıkaran her uygulamayı kendi ses seviyesiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesini veya bir oyunu kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede, ses seviyesi ve sessize alma tuşları beklediğiniz şeyi yapar ve ses açma veya kapatma ile birlikte `Alt`, daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar, ki bu hoparlörler ve kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth'un açık olup olmadığı ve neyin bağlı olduğu |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar arasında hatırlanır |
| `omarchy bluetooth scan` | Yakındaki aygıtları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir aygıtı ada veya adrese göre eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı şey |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses seviyesi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sessizden çıkar |

Ses veya Bluetooth tamamen çalışmayı durdurursa, [sorun giderme](50-troubleshooting.md) bölümüne bakın.

## Göstergeler

Ortadaki o küçük küme, göstergeler pencere öğesidir. Bunlar, açtığınız modlar için durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kal, artı parolasız sudo veya [parolasız oturum açma](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod aktifken yanarlar ve aksi halde yoldan çekilirler. Hemen yanlarında, inaktif olanların oturacağı yerde üzerlerine gelin, onlar soluk bir şekilde belirir, böylece kısayol tuşunu bilmeden birine tıklayıp açabilirsiniz. Aktif birine tıklamak onu tekrar kapatır. Bir tanesi yalnızca durum içindir: bir uzak oturum, gliff üzerinden bu makineye biri bağlıyken kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) bölümünde anlatılmıştır.

Bunların her zaman görünür olmasını tercih ederseniz, [yapılandırma dosyası](#the-config-file) içindeki `omarchy.indicators` girdisinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler pencere öğeniz olabilir, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Bunu fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun ortası civarındaki boş bir alanı tutun ve başka bir ekran kenarına doğru sürükleyin, çubuk oraya taşınır. Sol, sağ, üst veya alt; hepsi çalışır ve her pencere öğesi uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli formlara geri döner). Tıklayıp basılı tutmak aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Aynı boş alana çift sol tıklayarak çubuk arka planını şeffaftan camsıya ve opağa döngüyle değiştirin.
- **Bir pencere öğesini taşıyın.** Herhangi bir pencere öğesini yeniden sıralamak veya başka bir bölüme atmak için sürükleyin. Diğer pencere öğeleri, ineceği yerde yer açmak için kayarak ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalı kalır ve iki yanındaki pencere öğeleri onun kenarlarından sarkar. Bir pencere öğesini sürüklerken kutu bir ana hat olarak görünür veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutunun içine ineceği zaman, kutu pencere öğesini içine alacak şekilde büyür.

Etrafta olmasını istediğiniz ancak her zaman görünürde olmasını istemediğiniz bir pencere öğesi tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece ne zaman görünürse görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Appearance > Menu Bar_ konum ayarına sahiptir ve _Background_, çubuğun nasıl çizileceğini seçer: _Opaque_, _Glassy_ (saydam, arkasındaki bulanıklaştırılmış) veya _Clear_.

Aynı şeylerin komutları da vardır, ki bu bir [dotfiles](44-dotfiles.md) kurulumu için isteyeceğiniz şeydir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir pencere öğesini tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her pencere öğesini kimliğiyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bir görev çubuğu veya bir menü çubuğu

Geldiğiniz bilgisayardakine benzer çalışan bir çubuk için üç pencere öğesi daha yerleşiktir ve varsayılan olarak kapalıdır. Bunlar üstte veya altta bir çubukta görünür.

| Pencere öğesi | Nedir | Nasıl açılır |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlığa göre. Odaklamak için birine tıklayın veya içinde olduğunuzu simge durumuna küçültmek için; orta tıklama kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde bulunduğunuz uygulama ve pencereleri için menüler ve Omarchy menüsü çubukta olmadığında sistem için bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş olan bellek | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu, simge durumuna küçültülmüş pencereleri de geri getirir, böylece ikisinden biri açıkken yuvayı kapatıp hâlâ simge durumuna küçültebilirsiniz.

Omarchy menüsü, logosu yanında Start gibi bir sözcük taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatıp tekrar açar. Paneller ve kısayol tuşları çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Bu, menüde _Appearance > Menu Bar > Hide_ altında da bulunur.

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

Her pencere öğesi, beş düzen dizisinden birinde tek bir girdidir ve ayarları o girdinin üzerinde satır içinde durur. Ayrı bir ayarlar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği şey) ve `verticalFormat` ayarlarının hepsi tam orada `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd`, kutunun iki yanından sarkar, ki saat hava durumu ve güncelleme rozeti gelip giderken bile tam ortada böyle kalır. `center` içine birden fazla pencere öğesi koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduğunda, geçerli olan odur**. Herhangi bir şeyi özelleştirene kadar, kabuk Omarchy'nin varsayılan dosyasını okur. Bir pencere öğesini sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, o size aittir. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecek Omarchy sürümlerindeki yeni varsayılan pencere öğeleri çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğinizde gönderildiği haliyle düzeni geri koyar.

Aynı dosya, boşta bekleme sürelerinizi de `bar` anahtarının dışında, en üst düzeyde tutar. [boşta bekleme](16-toggles-idle-screensaver.md#idle) bölümüne bakın.
