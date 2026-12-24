# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bu şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden bütün o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy shell'in bir parçasıdır. Bu yüzden her şeyle kusursuz şekilde tema uyumu gösterir ve bu yüzden bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan gelen simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanımdayken sağda, resminin gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera widget'ı görünür.
- Shure MV7+ mikrofonu takılıyken sağda bir Shure MV7+ widget'ı görünür.

## Etrafta tıklama

Neredeyse her widget sol, sağ ve orta tıklamada bir şey yapar ve birkaç tanesi kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burası: iyi şeylerin çoğu sağ ve orta düğmelerde gizlidir.

| Widget | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döngüyle değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses düzeyi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses düzeyi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlatın | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gelin | Yönetmek için şevron üzerinde sağ tıklayın | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya widget'ı (şu anda çalan şey, kayan bir parça ve sanatçı bilgisiyle birlikte) ve mikrofon widget'ı, ikisi de yerleşik olsalar da varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) bölümünde anlatıldığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak, bir ipucu yerine kaydırıcılar, listeler ve klavye gezintisi içeren düzgün bir açılır pencere olan bir panel açar. Her birinin bir kısayolu da vardır, böylece 16 piksellik bir simgeyi hedeflemek zorunda kalmazsınız:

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
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Paneller salt okunur bilgiler değildir. Bir şeyi gerçekten yaptığınız yerlerdir:

- **Ses** bir ana ses düzeyi kaydırıcısına, bir çıkış aygıtı seçicisine ve uygulama başına bir mikser sahiptir, böylece diğer her şeye dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ** Wi-Fi için tarama yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth** aygıtlarınızı bağlan/bağlantıyı kes ve pil düzeyleriyle listeler. Yeni bir tane eşleştirme [ses ve Bluetooth](#sound-and-bluetooth) bölümünde ele alınmıştır.
- **Güç** pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil düzeyini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını görebilirsiniz) ekran açık sürenizle birlikte grafikler. Ayrıca pili korumak için şarjı sınırlar (seyahat ettiğiniz zamanlar için tek seferlik %100'e tam doldurmayla birlikte) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** her seferinde bir ekran gösterir; parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte. Birden fazla ekran olduğunda, aşağıdaki bir harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ve Mirror arasında değiştirin. Daha fazlası için [monitörler](34-monitors.md) bölümüne bakın.
- **Saat** ISO hafta numaraları ve ay adım adım ilerlemesiyle bir ay ızgarası açar.
- **Dünya saati** şehir başına bir satır tutar, hava durumu ve gününün nasıl geçtiğiyle birlikte. Arama, kasabaların yanı sıra saat dilimlerini de bulur, bu yüzden Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, üzerine tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat diliminde bir yer seçin, sistem saati de oraya taşınır; seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz isimler veya yüzlerini de getirmek için `@` GitHub tanıtıcıları.

Her panel fare kadar klavyeyi de kabul eder: oklar hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9` sağ bölümdeki panelleri soldan sağa sayar, kendi paneli olmadığı için tepsiyi atlar. Yani numara, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki widget daha, eşleşen hizmeti _Kurulum > Hizmet_ bölümünden kurduğunuzda üst çubukta görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md) bölümüne bakın.

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü seçer; bu, internet trafiğinizin üzerinden çıktığı bir makinedir (kendi makineleriniz ve Mullvad bölgeleri de o listede görünür).

Ayrıca makinelerinize göz atar. Bir tanesi seçiliyken, `s` ona Taildrop, Tailscale'in dosya aktarımı, üzerinden dosyalar gönderir; bu, bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ](36-networking.md) bölümüne bakın.

**Dropbox** paneli girişi yönetir, ne kadar depolama kullandığınızı gösterir ve son senkronize edilen dosyaları listeler.

Hizmetlerden birini kaldırmak, widget'ını üst çubuktan da geri alır.

## Ses ve Bluetooth

İki panel, duyduğunuz ve sizi duyan şeyler hakkındaki her şeyi kapsar: `Super + Ctrl + A` üzerinde Ses ve `Super + Ctrl + B` üzerinde Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlama

1. Aygıtı eşleştirme moduna alın. Bu genellikle bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarama yapar. Bluetooth kapalıysa, önce panelden açın.
3. Aygıtı _MEVCUT_ altında bulun ve _Eşleştir_ düğmesine basın.

Bu kadar. Aygıt _BAĞLI_ bölümüne taşınır ve bundan sonra yakında açıldığında kendiliğinden yeniden bağlanır. Uzakta olduğu süre boyunca panelde _EŞLEŞTİRİLMİŞ_ altında kalır; orada el ile _Bağlan_ düğmesine basabilir, _Bağlantıyı Kes_ ile bağlantısını kesebilir veya baştan başlamak için _Unut_ düğmesine basabilirsiniz.

Kulaklık bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde onları çıkış olarak seçin.

### Sesin nereden çıkacağını ve nereye gireceğini seçme

Ses panelinin üç parçası vardır:

- _ÇIKIŞ_ ses düzeyine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Her şeyi, zaten çalmakta olanlar da dahil, oraya göndermek için birine tıklayın.
- _GİRİŞ_ mikrofonlar için aynısını yapar.
- _KAYNAKLAR_ şu anda ses çıkaran her uygulamayı kendi ses düzeyiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesinin veya bir oyunun sesini kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses düzeyi ve sessize alma tuşları beklediğiniz şeyi yapar ve `Alt` ile ses yukarı veya aşağı daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar; bu, hoparlörler ve kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Command | What it does |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth açık mı ve ne bağlı |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar arasında hatırlanır |
| `omarchy bluetooth scan` | Yakındaki aygıtları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir aygıtı adına veya adresine göre eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı şeyler |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses düzeyi, veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sessizden çıkar |

Ses veya Bluetooth tamamen çalışmayı durdurursa, [sorun giderme](50-troubleshooting.md) bölümüne bakın.

## Göstergeler

Ortadaki küçük küme göstergeler widget'ıdır. Bunlar açtığınız modlar için durum simgeleridir: rahatsız etme, gece ışığı, kuyruğa alınmış bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kal, ayrıca parolasız sudo veya [parolasız giriş](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod aktifken yanarlar, aksi halde yoldan çekilirler. Tam yanlarına, inaktif olanların oturacağı yere gelin, onlar soluk şekilde belirir; böylece kısayolunu bilmeden birine tıklayarak açabilirsiniz. Aktif birine tıklamak onu tekrar kapatır. Bir tanesi daha yalnızca durum içindir: birisi gliff üzerinden bu makineye bağlandığında bir uzak oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) bölümünde ele alınmıştır.

Onların her zaman görünür olmasını tercih ederseniz, [yapılandırma dosyası](#the-config-file) içindeki `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler widget'ına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeleri gösterebilir.

## Çubuğu yeniden düzenleme

Şeyleri taşımak için bir yapılandırma dosyası açmanıza gerek yok. Fareyle yaparsınız:

- **Çubuğu taşıyın.** Çubuğun ortası etrafındaki boş bir alanı tutun ve başka bir ekran kenarına doğru sürükleyin, çubuk oraya taşınır. Sol, sağ, üst veya alt, hepsi çalışır ve her widget uyum sağlar (dikey çubuklar kompakt yalnızca simge biçimlerine geri döner). Tıklayıp basılı tutmak aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Çubuk arka planını şeffaftan camsıya ve opağa döngüyle değiştirmek için aynı boş alana çift sol tıklayın.
- **Bir widget'ı taşıyın.** Herhangi bir widget'ı yeniden sıralamak veya başka bir bölüme atmak için sürükleyin. Diğer widget'lar, ineceği yerde yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalı kalır ve iki yanındaki widget'lar kenarlarından sarkar. Bir widget'ı sürüklerken kutu bir ana hat olarak veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya inecek olduğunda, kutu widget'ı içine alacak şekilde büyür.

Etrafta olmasını istediğiniz ama her zaman görünmesini istemediğiniz bir widget tepsinin çekmecesine gidebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra oturur, çekmece göründüğünde görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için çubuğun üzerine geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Görünüm > Menü Çubuğu_ konum seçeneğine sahiptir ve _Arka Plan_ çubuğun nasıl çizileceğini seçer: _Opak_, _Camsı_ (arkasındakinin bulanıklaştırıldığı saydam) veya _Şeffaf_.

Aynı şeylerin komutları da vardır; bu, bir [dotfiles](44-dotfiles.md) kurulumu için isteyeceğiniz şeydir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir widget'ı tamamen eklemek veya kaldırmak için plugin komutlarını kullanın. `omarchy plugin list` shell'in bildiği her widget'ı kimliğiyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Çubuğu gizleme

`Super + Shift + Space` çubuğu kapatır ve geri açar. Paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Menüde _Görünüm > Menü Çubuğu > Gizle_ altında da vardır.

## Yapılandırma dosyası

Bütün bunlar `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kırpılmış bir sürüm:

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

Her widget, beş düzen dizisinden birindeki tek bir giriştir ve ayarları o giriş üzerinde satır içinde bulunur. Ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği şey) ve `verticalFormat` değerlerinin tamamı tam orada `{ "id": "omarchy.clock" }` üzerinde bulunur.

`center` çubuğun ortasındaki kutudur: içindeki her şey tek bir grup olarak ekranda ortalanır. `centerBegin` ve `centerEnd` kutunun iki yanından sarkar; saat, hava durumu ve güncelleme rozeti gelip giderken bile bu şekilde tam ortada kalır. `center` içine birden fazla widget koyun, birlikte ortalanırlar; boş bırakın, `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduğunda, geçerli olan odur**. Herhangi bir şeyi özelleştirene kadar shell Omarchy'nin varsayılan dosyasını okur. Bir widget'ı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, dosya sizin olur. Omarchy varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecek Omarchy sürümlerindeki yeni varsayılan widget'lar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults` istediğinizde gönderilen düzeni geri getirir ve temiz bir sayfa açar.

Aynı dosya, `bar` anahtarının dışında, üst düzeyde boşta bekleme sürelerinizi de tutar. [boşta bekleme](16-toggles-idle-screensaver.md#idle) bölümüne bakın.
