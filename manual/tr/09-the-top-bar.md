# Üst Çubuk

Ekranınızın üst kısmındaki şerit, üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, o şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük gliflerin ne yaptığını bilmeye değer.

Üst çubuk, Omarchy kabuğunun bir parçasıdır; menüyü, bildirimleri, ses seviyesi ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek programdır. Bu yüzden her şeyle mükemmel şekilde tema uyumu gösterir ve bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde neler var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Merkez:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan gelen simgeler), klavye düzeni, agents, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun sol tarafı: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun merkezi: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağ tarafı: tepsi, ardından agents, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağ tarafta, resminin gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera widget'ı görünür.
- Shure MV7+ mikrofonu takılıyken sağ tarafta bir Shure MV7+ widget'ı görünür.

## Etrafta tıklama

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya da yanıt verir. İnsanların kaçırdığı kısım burasıdır: sağ ve orta düğmeler, pek çok güzel şeyin saklandığı yerdir.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma alanları | O çalışma alanını bu monitörde odakla | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses seviyesi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses seviyesi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Agents | Agents paneli | Ajanınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için chevron'a sağ tıklayın | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya widget'ı (şu anda çalan şey, kayan bir parça ve sanatçı bilgisiyle) ve mikrofon widget'ı, ikisi de yerleşik olsalar da varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi onları ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir panel açar; bu, bir araç ipucu yerine kaydırıcılar, listeler ve klavye navigasyonu içeren düzgün bir açılır penceredir. Her birinin bir kısayolu da vardır, bu yüzden asla 16 piksellik bir glifi hedeflemek zorunda kalmazsınız:

| Kısayol | Panel |
| --- | --- |
| `Super + Ctrl + A` | Ses |
| `Super + Ctrl + N` | Ağ |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Güç |
| `Super + Ctrl + Alt + D` | Takvim |
| `Super + Ctrl + Alt + E` | Dünya saati |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Sağ bölümdeki n'inci paneli aç/kapat |

Bluetooth, Ses, Ekran ve Güç ayrıca Omarchy menüsünde _Setup > Hardware_ altında, Wi-Fi ise _Setup > Network_ altında bulunur; her biri, simgesi çubukta olduğu sürece.

Paneller salt okunur göstergeler değildir. Asıl işi gerçekten yaptığınız yerlerdir:

- **Ses** bir ana ses seviyesi kaydırıcısına, bir çıkış cihazı seçicisine ve uygulama başına bir karıştırıcıya sahiptir, böylece geri kalanına dokunmadan o tek tarayıcı sekmesini kısabilirsiniz.
- **Ağ** Wi-Fi için tarama yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize olanak tanır.
- **Bluetooth** cihazlarınızı bağlanma/bağlantıyı kesme ve pil seviyeleriyle listeler. Yeni bir cihaz eşleştirme, [ses ve Bluetooth](#sound-and-bluetooth) altında ele alınmıştır.
- **Güç** pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatteki pil seviyesini ve güçte geçirilen süreyi, ekran açık sürenizin yanında grafikle gösterir (bir saatin üzerine gelerek ne kullandığını görün). Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için bir defaya mahsus %100'e kadar tam doldurmayla birlikte) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** her seferinde bir ekranı parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekranda, altındaki bir harita hepsini göreli boyutlarında gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ile Mirror arasında değiştirin. Daha fazlası için [monitörler](34-monitors.md) bölümüne bakın.
- **Saat** ISO hafta numaraları ve ay adımıyla bir aylık ızgara açar.
- **Dünya saati** şehir başına, hava durumuyla ve gününün nasıl gittiğiyle birlikte bir satır tutar. Arama, saat dilimleri kadar kasabaları da bulur; bu yüzden Fort Lauderdale, New York değil, Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, ona tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat diliminde bir yer seçin, sistem saati de oraya taşınır; bu, seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz isimler veya yüzlerini de getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar ve kendi paneli olmadığı için tepsiyi atlar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

Eşleşen hizmeti _Install > Service_ bölümünden yüklediğinizde üst çubukta iki widget daha görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md) bölümüne bakın.

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü, yani internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz ve Mullvad bölgelerinin ikisi de o listede görünür).

Ayrıca makinelerinize de göz atar. Biri seçiliyken `s`, dosyaları Taildrop üzerinden, yani Tailscale'in dosya aktarımı üzerinden ona gönderir; bu, bir dosyayı telefonunuza veya başka bir dizüstü bilgisayarınıza taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ](36-networking.md) bölümüne bakın.

**Dropbox** paneli girişi yönetir, ne kadar depolama alanınızı kullandığınızı gösterir ve yakın zamanda senkronize edilen dosyaları listeler.

Her iki hizmeti kaldırmak da widget'ını üst çubuktan geri çıkarır.

## Ses ve Bluetooth

İki panel, duyduğunuz ve sizi duyan her şeyi kapsar: `Super + Ctrl + A` üzerindeki Ses ve `Super + Ctrl + B` üzerindeki Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarama yapar. Bluetooth kapalıysa önce panelde açın.
3. Cihazı _AVAILABLE_ altında bulun ve _Pair_'e basın.

Bu kadar. Cihaz yukarı, _CONNECTED_ bölümüne taşınır ve bundan sonra yakında açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _PAIRED_ altında kalır; orada elle _Connect_ yapabilir, _Disconnect_ yapabilir veya baştan başlamak için _Forget_ yapabilirsiniz.

Ses, kulaklık bağlandıktan sonra dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde çıkış olarak onları seçin.

### Sesin nereden çıkıp nereye gireceğini seçme

Ses panelinin üç bölümü vardır:

- _OUTPUT_, ses seviyesine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Halihazırda çalanlar da dahil her şeyi oraya göndermek için birine tıklayın. Gürültü engelleyici AirPods da burada pillerini ve üç dinleme modunu gösterir: _Noiseless_ dünyayı engeller, _Adaptive_ ona uyum sağlar ve _Transparent_ onu içeri alır.
- _INPUT_ mikrofonlar için aynı şeyi yapar.
- _SOURCES_, şu anda ses çıkaran her uygulamayı kendi ses seviyesiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesini veya bir oyunu kısabilirsiniz. Yalnızca bir şey çalınırken görünür.

Klavyede ses seviyesi ve sessize alma tuşları beklediğiniz gibi çalışır ve ses yukarı veya aşağı ile birlikte `Alt`, daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar; bu, hoparlörler ile kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth'un açık olup olmadığı ve neyin bağlı olduğu |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar arasında hatırlanır |
| `omarchy bluetooth scan` | Yakındaki cihazları arayın |
| `omarchy bluetooth pair "AirPods Pro"` | Bir cihazı adı veya adresiyle eşleştirin, güvenin ve bağlanın |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı |
| `omarchy audio output switch` | Sonraki çıkışa geçin |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses seviyesi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize alın veya sessizden çıkarın |

Ses veya Bluetooth tamamen çalışmayı durdurursa, [sorun giderme](50-troubleshooting.md) bölümüne bakın.

## Göstergeler

Merkezdeki küçük küme, göstergeler widget'ıdır. Bunlar, açtığınız modlar için durum glifleridir: rahatsız etmeyin, gece ışığı, kuyruktaki bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kalma; ayrıca şifresiz sudo veya [şifresiz oturum açma](49-security.md#passwordless-login) açıkken, çoğu temada kırmızı olan uyarılar. Mod aktifken yanarlar, aksi halde kenarda dururlar. Hemen yanlarına, aktif olmayanların oturacağı yere gelin; onlar soluk şekilde belirir, böylece kısayolunu bilmeden açmak için birine tıklayabilirsiniz. Aktif birine tıklamak onu tekrar kapatır. Bir tanesi daha yalnızca durum içindir: birisi gliff üzerinden bu makineye bağlıyken bir uzaktan oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) bölümünde ele alınmıştır.

[Omarchy Dictation](15-text-extraction-dictation.md) dinlerken çubukta bir mikrofon görünür. Kaydı durdurmak ve metni yapıştırmak için ona tıklayın.

Bunların her zaman görünmesini tercih ederseniz, [yapılandırma dosyası](#the-config-file) içindeki `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın. Yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ınız olabilir, bu yüzden farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Bunu fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun merkez çevresindeki boş bir alanı tutun ve başka bir ekran kenarına doğru sürükleyin; çubuk oraya taşınır. Sol, sağ, üst veya alt, hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli biçimlere döner). Tıklayıp basılı tutmak aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Aynı boş alana çift sol tıklayarak çubuk arka planını şeffaftan cam gibi görünüme, oradan opağa döngüyle geçirin.
- **Bir widget'ı taşıyın.** Herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin. Diğer widget'lar, ineceği yere yer açmak için kayarak ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey bir grup olarak ortada kalır ve iki yanındaki widget'lar onun kenarlarından sarkar. Bir widget'ı sürüklerken kutu bir dış hat olarak, boşken de çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya inecekse, kutu widget'ı içine almak için büyür.

Çevrede olmasını ama her zaman göz önünde olmamasını istediğiniz bir widget, tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece ne zaman görünürse o da görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çubuğa geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Appearance > Menu Bar_ konumu barındırır ve _Background_, çubuğun nasıl çizileceğini seçer: _Opaque_, _Glassy_ (arkasındakinin bulanıklaştırıldığı, saydam) veya _Clear_.

Aynı şeylerin komutları da vardır; bir [dotfiles](44-dotfiles.md) kurulumu için istediğiniz budur:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her widget'ı id'siyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bir görev çubuğu veya bir menü çubuğu

Üç widget daha, geldiğiniz bilgisayardaki gibi çalışan bir çubuk için yerleşik ve varsayılan olarak kapalıdır. Üstte veya altta bir çubuk üzerinde görünürler.

| Widget | Nedir | Nasıl açılır |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlığa göre. Odaklamak için birine tıklayın veya içinde bulunduğunuzu simge durumuna küçültün; orta tıklama onu kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde bulunduğunuz uygulama ve pencereleri için menüler ve Omarchy menüsü çubukta olmadığında sistem için bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş olan bellek | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu, simge durumuna küçültülmüş pencereleri de geri getirir. İkisi de olmadan, kapalı bir dock, bir pencere simge durumuna küçültülürken ortaya çıkar.

Omarchy menüsü, logosunun yanında Start gibi bir kelime taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatıp tekrar açar. Paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri kazanırsınız. Ayrıca menüde _Appearance > Menu Bar > Hide_ altında da bulunur.

## Yapılandırma dosyası

Tümü `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kırpılmış bir sürümü:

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

Her widget, beş düzen dizisinden birindeki bir giriştir ve ayarları o girdinin üzerinde satır içi olarak durur. Ayrı bir ayarlar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği değer) ve `verticalFormat` ayarlarının hepsi tam orada, `{ "id": "omarchy.clock" }` üzerinde bulunur.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda bir grup olarak merkezlenir. `centerBegin` ve `centerEnd`, kutunun iki yanından sarkar; saatin, hava durumu ve güncelleme rozeti gelip gitse bile tam ortada kalması bu sayededir. `center` içine birden fazla widget koyarsanız birlikte merkezlenirler; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olur olmaz, dikkate alınan odur**. Hiçbir şeyi özelleştirinceye kadar kabuk, Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, o dosya sizin olur. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğinizde birlikte gelen düzeni geri getirir.

Aynı dosya, boşta bekleme sürelerinizi de `bar` anahtarının dışında, üst düzeyde tutar. [idle](16-toggles-idle-screensaver.md#idle) bölümüne bakın.
