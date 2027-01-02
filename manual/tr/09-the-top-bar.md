# Üst Çubuk

Ekranınızın üst kısmındaki şerit, üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, o şeyleri değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden bütün o küçük gliflerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden her şeyle kusursuz biçimde temalanır ve bu yüzden bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde ne var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Orta:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç. Birden fazla kişi [bilgisayarı paylaştığında](49-security.md#sharing-a-computer), sonunda aralarında geçiş yapmak için bir simge bulunur.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun ortası: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, resminin gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera parçacığı görünür.
- O mikrofon takılıyken sağda bir Shure MV7+ parçacığı görünür.

## Etrafta tıklama

Neredeyse her parçacık sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım burasıdır: iyi şeylerin çoğu sağ ve orta düğmelerde saklanır.

| Parçacık | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | O çalışma alanına bu monitörde odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini döndür | Orta: saat dilimi seçici |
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

O tablodaki her şey kutudan çıktığı hâliyle üst çubuğunuzda değildir. Medya parçacığı (şu anda çalan şey, kayan bir parça ve sanatçıyla birlikte) ve mikrofon parçacığı, ikisi de yerleşik olmasına rağmen varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında anlatıldığı gibi onları ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak bir panel açar; bu, bir araç ipucu yerine kaydırıcılar, listeler ve klavye gezinmesi içeren düzgün bir açılır penceredir. Her birinin bir kısayol tuşu da vardır, böylece 16 piksellik bir glifi hedeflemek zorunda hiç kalmazsınız:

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

Bluetooth, Ses, Ekran ve Güç, Omarchy menüsünde _Kurulum > Donanım_ altında da bulunur ve Wi-Fi, _Kurulum > Ağ_ altında bulunur; her biri, simgesi çubukta olduğu sürece oradadır.

Paneller salt gösterge değildir. O işi gerçekten yaptığınız yer onlardır:

- **Ses**, bir ana ses düzeyi kaydırıcısına, bir çıkış cihazı seçicisine ve uygulama başına bir miksere sahiptir, böylece geri kalan her şeye dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ**, Wi-Fi tarar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize izin verir.
- **Bluetooth**, cihazlarınızı bağlanma/bağlantıyı kesme ve pil düzeyleriyle birlikte listeler. Yeni bir cihaz eşleştirme, [ses ve Bluetooth](#sound-and-bluetooth) altında anlatılmıştır.
- **Güç**, pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil düzeyini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını görün) ekranın açık kaldığı sürenizle yan yana grafik hâlinde sunar. Ayrıca pili korumak için şarjı sınırlar (seyahat edeceğiniz zamanlar için tek seferlik %100'e tamamlama ile) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran**, bir seferde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekran olduğunda, aşağıdaki bir harita hepsini göreli boyutlarıyla gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Genişlet ile Yansıt arasında değiştirin. Daha fazlası için [monitörlere](34-monitors.md) bakın.
- **Saat**, ISO hafta numaraları ve ay adımlamasıyla bir ay ızgarası açar.
- **Dünya saati**, her şehir için hava durumuyla ve gününün nasıl geçtiğiyle birlikte bir satır tutar. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa ona tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat diliminde bir yer seçin, sistem saati de oraya taşınır; bu, seyahat ettiğinizde kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz adlar veya yüzlerini de yanlarında getirmek için `@` GitHub kullanıcı adları.

Her panel fare kadar klavyeyi de kabul eder: ok tuşları hareket eder, `Return` etkinleştirir, `Tab` komşu panele adım atar ve `Esc` kapatır.

`Super + Ctrl + 1-9`, sağ bölümdeki panelleri soldan sağa sayar ve kendi paneli olmadığı için tepsiyi atlar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

İki parçacık daha, eşleşen hizmeti _Yükle > Hizmet_ bölümünden yüklediğinizde üst çubukta görünür ve ikisi de durumu bildirmekten fazlasını yapar. Hizmetlerin kendileri için [ticari uygulamalar ve hizmetlere](22-commercial-apps-services.md) bakın.

**Tailscale** paneli, tailnet'inizi (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlar ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü, yani internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz ve Mullvad bölgeleri, ikisi de o listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken `s`, dosyaları ona Taildrop üzerinden, yani Tailscale'in dosya aktarımı üzerinden gönderir; bu, bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c`, makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için [ağ oluşturmaya](36-networking.md) bakın.

**Dropbox** paneli girişi yönetir, ne kadar depolama kullandığınızı gösterir ve son senkronize edilen dosyaları listeler.

İki hizmetten birini kaldırmak, parçacığını üst çubuktan da geri alır.

## Ses ve Bluetooth

Duyduklarınız ve sizi duyanlar hakkındaki her şeyi iki panel kapsar: `Super + Ctrl + A` ile Ses ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle, bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarar. Bluetooth kapalıysa önce panelde açın.
3. Cihazı _KULLANILABİLİR_ altında bulun ve _Eşleştir_'e basın.

Hepsi bu kadar. Cihaz _BAĞLI_ bölümüne yukarı taşınır ve o andan itibaren yakında açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _EŞLEŞTİRİLDİ_ altında kalır; orada onu elle _Bağlayabilir_, _Bağlantısını kesebilir_ veya baştan başlamak için _Unutabilirsiniz_.

Kulaklıklar bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde onları çıkış olarak seçin.

### Sesin nereden çıkıp nereye gireceğini seçme

Ses panelinin üç bölümü vardır:

- _ÇIKIŞ_, ses düzeyine ve sesin gidebileceği her yere sahiptir: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlör. Her şeyi, zaten çalmakta olanlar da dâhil, oraya göndermek için birine tıklayın. Gürültü engellemeli AirPods'lar burada pillerini ve üç dinleme modunu da gösterir: _Noiseless_ dünyayı dışarıda bırakır, _Adaptive_ ona uyum sağlar ve _Transparent_ onu içeri alır.
- _GİRİŞ_, mikrofonlar için aynısını yapar.
- _KAYNAKLAR_, şu anda ses çıkaran her uygulamayı kendine ait bir ses düzeyiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesinin veya bir oyunun sesini kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede ses düzeyi ve sessize alma tuşları beklediğiniz şeyi yapar ve `Alt` ile ses açma veya kısma daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar; bu, hoparlörler ile kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

### Terminalden

| Komut | Ne yapar |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth'un açık olup olmadığı ve neyin bağlı olduğu |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radyosu, yeniden başlatmalar boyunca hatırlanır |
| `omarchy bluetooth scan` | Yakındaki cihazları ara |
| `omarchy bluetooth pair "AirPods Pro"` | Bir cihazı adına veya adresine göre eşleştir, güven ve bağlan |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panelin düğmeleriyle aynı |
| `omarchy audio output switch` | Sonraki çıkışa atla |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ses düzeyi veya ince adımlar için `+1` ve `-1` |
| `omarchy audio input mute` | Mikrofonu sessize al veya sessizden çıkar |

Ses veya Bluetooth tamamen çalışmayı bırakırsa [sorun gidermeye](50-troubleshooting.md) bakın.

## Göstergeler

Ortadaki küçük küme, göstergeler parçacığıdır. Bunlar, açtığınız modlar için durum glifleridir: rahatsız etme, gece ışığı, kuyruğa alınmış bir [hatırlatıcı](13-reminders.md), aktif bir ekran kaydı ve uyanık kal; ayrıca parolasız sudo veya [parolasız giriş](49-security.md#passwordless-login) açıkken, çoğu temada kırmızı olan uyarılar. Mod aktif olduğunda yanarlar ve aksi hâlde yoldan çekilirler. Tam yanlarına, inaktif olanların oturacağı yere gelin; onlar soluk hâlde belirir, böylece kısayol tuşunu bilmeden birine tıklayıp onu açabilirsiniz. Aktif birine tıklamak onu tekrar kapatır. Bir tane daha yalnızca durum içindir: biri gliff aracılığıyla bu makineye bağlıyken bir uzak oturum kırmızı yanar. Modların kendileri [geçişlerde](16-toggles-idle-screensaver.md) anlatılmıştır.

[Omarchy Dictation](15-text-extraction-dictation.md) dinlerken çubukta bir mikrofon görünür. Kaydı durdurmak ve metni yapıştırmak için ona tıklayın.

Her zaman görünür olmalarını tercih ederseniz, [yapılandırma dosyasındaki](#the-config-file) `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız istediğinizleri `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler parçacığına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeleri gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Bunu fareyle yaparsınız:

- **Çubuğu taşıyın.** Ortadaki boş bir parçasından çubuğu tutun ve başka bir ekran kenarına doğru sürükleyin; çubuk oraya taşınır. Sol, sağ, üst veya alt, hepsi çalışır ve her parçacık uyum sağlar (dikey çubuklar kompakt, yalnızca simgeli biçimlere geri döner). Tıklayıp basılı tutmak aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Çubuğun arka planını şeffaftan camsıya ve opağa döndürmek için aynı boş alana çift sol tıklayın.
- **Bir parçacığı taşıyın.** Yeniden sıralamak veya başka bir bölüme atmak için herhangi bir parçacığı sürükleyin. Diğer parçacıklar, onun ineceği yerde yer açmak için kayarak açılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalanmış kalır ve iki yanındaki parçacıklar onun kenarlarından sarkar. Bir parçacığı sürüklerken kutu bir ana hat olarak veya boş olduğunda çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutunun içine inecek olduğunda, kutu parçacığı içine almak için büyür.

Etrafta olmasını istediğiniz ama her zaman görünür olmasını istemediğiniz bir parçacık, tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Uygulama simgelerinden sonra orada oturur, çekmece ne zaman görünürse görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çubuğun üzerine geri sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Görünüm > Menü Çubuğu_ konumu içerir ve _Arka Plan_, çubuğun nasıl çizileceğini seçer: _Opak_, _Camsı_ (arkasını gösteren, arkasındakiler bulanıklaştırılmış) veya _Şeffaf_.

Aynı şeylerin komutları da vardır; bu, bir [dotfiles](44-dotfiles.md) kurulumu için isteyeceğiniz şeydir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Bir parçacığı tamamen eklemek veya kaldırmak için eklenti komutlarını kullanın. `omarchy plugin list`, kabuğun bildiği her parçacığı kimliğiyle birlikte yazdırır ve ardından:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Bir görev çubuğu veya bir menü çubuğu

Üç parçacık daha yerleşik ve varsayılan olarak kapalıdır; bunlar, geldiğiniz bilgisayardaki gibi çalışan bir çubuk içindir. Üstte veya altta bir çubukta görünürler.

| Parçacık | Nedir | Açma |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlığa göre. Odaklamak için birine tıklayın veya içinde olduğunuzu simge durumuna küçültün; orta tıklama onu kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde olduğunuz uygulama ve pencereleri için menüler ve Omarchy menüsü çubukta olmadığında sistem için bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş olan bellek | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu, simge durumuna küçültülmüş pencereleri de geri getirir. İkisi de olmadan, kapalı bir dock bir pencere simge durumuna küçültülürken dışarı çıkar.

Omarchy menüsü, logosunun yanında Start gibi bir sözcük taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

Menü ekranın ortasında açılır. Bunun yerine, bir başlat menüsünün yaptığı gibi, düğmesine yaslanarak açılmasını sağlamak için:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatır ve geri açar. Paneller ve kısayol tuşları çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Menüde _Görünüm > Menü Çubuğu > Gizle_ altında da bulunur.

## Yapılandırma dosyası

Bunların hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarının altında saklanır. İşte kırpılmış bir sürümü:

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

Her parçacık, beş düzen dizisinden birindeki bir girdidir ve ayarları o girdinin üzerinde satır içinde bulunur. Ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`ı, `formatAlt`ı (sağ tıklamanın döndürdüğü şey) ve `verticalFormat`ı, hepsi tam orada `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd`, kutunun iki yanından sarkar; saat, hava durumu ve güncelleme rozeti gelip gitse bile bu sayede tam ortada kalır. `center` içine birden fazla parçacık koyun, birlikte ortalanırlar; boş bırakın, `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanıza sahip olduğunuzda, geçerli olan odur**. Herhangi bir şeyi özelleştirene kadar kabuk, Omarchy'nin varsayılan dosyasını okur. Bir parçacığı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, o artık sizindir. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecekteki Omarchy sürümlerindeki yeni varsayılan parçacıklar çubuğunuzda otomatik olarak görünmez. `omarchy bar defaults`, temiz bir sayfa istediğinizde gönderilen düzeni geri getirir.

Aynı dosya, boşta kalma zamanlamalarınızı da üst düzeyde, `bar` anahtarının dışında tutar. [boşta kalmaya](16-toggles-idle-screensaver.md#idle) bakın.
