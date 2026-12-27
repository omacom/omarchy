# Üst Çubuk

Ekranınızın üst kısmındaki şerit üst çubuktur. Çalışma alanlarınızı, saati ve ses, ağ, pil ve geri kalanının durumunu gösterir ve üzerindeki her simge, bunları değiştirdiğiniz bir panel açar. Masaüstünün her zaman ekranda olan tek parçasıdır, bu yüzden o küçük simgelerin ne işe yaradığını bilmeye değer.

Üst çubuk, menüyü, bildirimleri, ses ve parlaklık açılır pencerelerini ve kilit ekranını da çizen tek program olan Omarchy kabuğunun bir parçasıdır. Bu yüzden her şeyle mükemmel şekilde temalanır ve bu yüzden bir panel, yeni bir uygulama başlatmak yerine anında açılır.

## Varsayılan olarak üzerinde neler var

Üst çubuğun üç bölümü vardır:

- **Sol:** Omarchy logosu (Omarchy menüsünü açar) ve çalışma alanı göstergeleri.
- **Merkez:** durum [göstergeleri](#indicators), saat, Elsewhen (bir dünya saati), hava durumu ve bir Omarchy güncelleme rozeti.
- **Sağ:** sistem tepsisi (çalışan uygulamalardan simgeler), klavye düzeni, ajanlar, bluetooth, ses, ağ, ekran ve güç.

![Üst çubuğun solu: Omarchy logosu ve çalışma alanı numaraları](images/top-bar-left.webp)
![Üst çubuğun merkezi: durum göstergeleri, saat, dünya saati ve hava durumu](images/top-bar-center.webp)

![Üst çubuğun sağı: tepsi, ardından ajanlar, bluetooth, ses, ekran, ağ ve güç](images/top-bar-right.webp)

Bunlardan birkaçı yalnızca söyleyecek bir şeyleri olduğunda görünür:

- Klavye düzeni yalnızca birden fazla düzen veya giriş yöntemi yapılandırdıysanız görünür.
- Güncelleme rozeti yalnızca bekleyen bir Omarchy güncellemesi olduğunda görünür.
- Web kameranız kullanılırken sağda, resminin gama, kontrast ve doygunluk ayarlarıyla birlikte bir kamera parçacığı görünür.
- O mikrofon takılıyken sağda bir Shure MV7+ parçacığı görünür.

## Etrafta tıklama

Neredeyse her parçacık sol, sağ ve orta tıklamada bir şey yapar ve birkaçı kaydırmaya yanıt verir. İnsanların kaçırdığı kısım budur: iyi şeylerin çoğu sağ ve orta düğmelerde gizlidir.

| Parçacık | Sol | Sağ | Orta / kaydırma |
| --- | --- | --- | --- |
| Menü | Omarchy menüsü | Yeni terminal | — |
| Çalışma Alanları | Bu monitörde o çalışma alanına odaklan | — | Kaydırma: sonraki/önceki çalışma alanı |
| Saat | Takvim açılır penceresi | Etiket biçimini değiştir | Orta: saat dilimi seçici |
| Dünya saati | Dünya saati paneli | Yenile | Orta: yenile |
| Hava durumu | Tahmin açılır penceresi | Tam hava durumunu bildirim olarak göster | Orta: yenile |
| Ses | Ses paneli | Sessize al | Orta: panel · kaydırma: ses düzeyi |
| Mikrofon | Mikrofonu sessize al | — | Orta: ses paneli · kaydırma: giriş ses düzeyi |
| Ağ | Ağ paneli | — | — |
| Bluetooth | Bluetooth paneli | Radyoyu aç/kapat | — |
| Ekran | Ekran paneli | — | Kaydırma: parlaklık |
| Güç | Güç paneli | Pil yüzdesini aç/kapat | — |
| Medya | Oynat/duraklat | Kapak resmi açılır penceresi | Orta: sonraki · kaydırma: önceki/sonraki |
| Ajanlar | Ajanlar paneli | Ajanınızı başlat | Orta: kullanımı yenile |
| Tepsi | Çekmeceyi göstermek için üzerine gel | Yönetmek için köşe işaretine sağ tıkla | — |
| Omarchy güncellemesi | Güncellemeyi çalıştır | — | — |

Bu tablodaki her şey kutudan çıktığı haliyle üst çubuğunuzda değildir. Medya parçacığı (şu anda çalan şey, kayan parça ve sanatçı bilgisiyle birlikte) ve mikrofon parçacığı, her ikisi de yerleşiktir ancak varsayılan olarak kapalıdır. İsterseniz, [çubuğu yeniden düzenleme](#rearranging-the-bar) altında açıklandığı gibi ekleyin.

## Paneller

Üst çubuktaki bir simgeye tıklamak, bir araç ipucu yerine kaydırıcılar, listeler ve klavye gezintisi içeren düzgün bir açılır pencere olan bir panel açar. Her birinin bir kısayolu da vardır, böylece 16 piksellik bir simgeye nişan almak zorunda kalmazsınız:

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

Bluetooth, Ses, Ekran ve Güç, _Kurulum > Donanım_ altında Omarchy menüsünde de bulunur ve Wi-Fi, simgesi çubukta olduğu sürece _Kurulum > Ağ_ altındadır.

Paneller yalnızca bilgi göstergeleri değildir. Bir şeyi gerçekten yaptığınız yerdir:

- **Ses** içinde ana ses kaydırıcısı, bir çıkış cihazı seçici ve uygulama başına bir karıştırıcı bulunur, böylece geri kalanına dokunmadan o tek tarayıcı sekmesinin sesini kısabilirsiniz.
- **Ağ** Wi-Fi için tarama yapar, sinyal gücünü gösterir, bağlanır ve bir DNS sağlayıcısı seçmenize olanak tanır.
- **Bluetooth** cihazlarınızı bağlanma/bağlantıyı kesme ve pil düzeyleriyle listeler. Yeni bir cihaz eşleştirme [ses ve Bluetooth](#sound-and-bluetooth) altında ele alınmıştır.
- **Güç** pilinizin şarjını, boyutunu ve sağlığını ve son uykunun ne kadar pil kullandığını gösterir. Son 24 saatin pil düzeyini ve güçte geçen süreyi (bir saatin üzerine gelerek ne kullandığını görebilirsiniz), ekran açık sürenizle birlikte grafik halinde gösterir. Ayrıca pili korumak için şarjı sınırlar (seyahat ettiğiniz zamanlar için tek seferlik %100'e tam doldurmayla) ve güç profillerini değiştirir (pil ve AC için ayrı bir seçimi hatırlar).
- **Ekran** her seferinde bir ekranı, parlaklığı, metin boyutu, ölçeği, çözünürlüğü ve yenileme hızıyla birlikte gösterir. Birden fazla ekranda, aşağıdaki bir harita hepsini göreli boyutlarında gösterir: düzenlemek için birini diğerinin yanına sürükleyin, döndürmek için birine sağ tıklayın veya tüm kurulumu Extend ile Mirror arasında değiştirin. Daha fazlası için bkz. [monitörler](34-monitors.md).
- **Saat** ISO hafta numaraları ve ay adımlamasıyla bir ay ızgarası açar.
- **Dünya saati** şehir başına bir satır tutar, hava durumu ve gününün nasıl geçtiğiyle birlikte. Arama, saat dilimlerinin yanı sıra kasabaları da bulur, böylece Fort Lauderdale, New York değil Fort Lauderdale'dir. Üstteki satır yanlış şehri adlandırıyorsa, tıklayın ve nerede olduğunuzu söyleyin. Başka bir saat dilimindeki bir yer seçerseniz sistem saati de oraya taşınır, bu da seyahat ederken kullanışlıdır. Bir şehrin üzerine gelin ve orada kimin yaşadığını söylemek için kişi düğmesine tıklayın: düz isimler veya yüzlerini de getirmek için `@` GitHub kullanıcı adları.

Her panel, farenin yanı sıra klavyeyi de kabul eder: ok tuşları hareket eder, `Return` etkinleştirir, `Tab` komşu panele geçer ve `Esc` kapatır.

`Super + Ctrl + 1-9`, tepsinin kendi paneli olmadığı için onu atlayarak, sağ bölümdeki panelleri soldan sağa sayar. Böylece sayı, işaret edeceğiniz simgeyle eşleşir.

### Tailscale ve Dropbox

Üst çubukta iki parçacık daha, yalnızca eşleşen hizmeti _Yükle > Hizmet_ bölümünden yüklediğinizde görünür ve ikisi de durum bildirmekten fazlasını yapar. Hizmetlerin kendileri için bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md).

**Tailscale** paneli tailnet'inize (Tailscale'in makinelerinizden oluşturduğu özel ağ) bağlanır ve bağlantısını keser, hesaplar arasında geçiş yapar ve bir çıkış düğümü, internet trafiğinizin üzerinden çıktığı bir makine seçer (kendi makineleriniz ve Mullvad bölgelerinin ikisi de o listede görünür).

Ayrıca makinelerinize göz atar. Biri seçiliyken, `s` ona Taildrop, yani Tailscale'in dosya aktarımı üzerinden dosya gönderir, bu da bir dosyayı telefonunuza veya başka bir dizüstü bilgisayara taşımanın en hızlı yoludur. `c` makinenin IP'sini, `n` adını ve `d` tam DNS adını kopyalar. Tıklamayı tercih ederseniz her makine satırında bir gönder düğmesi de vardır. Terminalden aynı şey `omarchy tailscale send <machine> [file...]` şeklindedir. Daha fazlası için bkz. [ağ](36-networking.md).

**Dropbox** paneli oturum açmayı yönetir, ne kadar depolama kullandığınızı gösterir ve yakın zamanda eşitlenen dosyaları listeler.

Hizmetlerden birini kaldırmak, parçacığını üst çubuktan geri alır.

## Ses ve Bluetooth

İki panel, duyduklarınız ve sizi duyanlar hakkındaki her şeyi kapsar: `Super + Ctrl + A` ile Ses ve `Super + Ctrl + B` ile Bluetooth. İkisi de üst çubuktaki simgelerinden açılır.

### Bluetooth kulaklıkları, hoparlörleri, fareleri ve klavyeleri bağlama

1. Cihazı eşleştirme moduna alın. Bu genellikle, bir ışık yanıp sönene kadar güç veya Bluetooth düğmesine uzun basmaktır.
2. Bluetooth panelini `Super + Ctrl + B` ile açın. Açılır açılmaz tarar. Bluetooth kapalıysa, önce panelde açın.
3. Cihazı _KULLANILABİLİR_ altında bulun ve _Eşleştir_ düğmesine basın.

İşte bu kadar. Cihaz _BAĞLI_ bölümüne taşınır ve bundan sonra yakında açıldığında kendiliğinden yeniden bağlanır. Uzaktayken panelde _EŞLEŞTİRİLDİ_ altında kalır, burada elle _Bağlan_abilir, _Bağlantıyı Kes_ebilir veya baştan başlamak için _Unut_abilirsiniz.

Kulaklıklar bağlandıktan sonra ses dizüstü bilgisayardan gelmeye devam ederse, Ses panelinde bunları çıkış olarak seçin.

### Sesin nereden çıkacağını ve nereye gireceğini seçme

Ses panelinin üç bölümü vardır:

- _ÇIKIŞ_ içinde ses düzeyi ve sesin gidebileceği her yer bulunur: dizüstü bilgisayar hoparlörleri, kulaklıklar, HDMI üzerinden bir monitör, bir Bluetooth hoparlörü. Her şeyi oraya göndermek için birine tıklayın, zaten çalanlar dahil. Gürültü engellemeli AirPods burada pillerini ve üç dinleme modunu da gösterir: _Gürültüsüz_ dünyayı dışarıda bırakır, _Uyarlanabilir_ ona uyum sağlar ve _Şeffaf_ içeri alır.
- _GİRİŞ_ mikrofonlar için aynısını yapar.
- _KAYNAKLAR_ şu anda ses çıkaran her uygulamayı kendi ses düzeyiyle listeler, böylece geri kalanına dokunmadan bir tarayıcı sekmesini veya bir oyunu kısabilirsiniz. Yalnızca bir şey çalarken görünür.

Klavyede, ses ve sessize alma tuşları beklediğiniz şeyi yapar ve `Alt` ile ses açma veya kısma daha ince adımlarla hareket eder. `Shift + Mute` sonraki çıkışa atlar, bu da hoparlörler ile kulaklıklar arasında geçiş yapmanın hızlı yoludur. Mikrofon sessize alma tuşu mikrofonu sessize alır.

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

Merkezdeki küçük küme göstergeler parçacığıdır. Bunlar, açtığınız modlar için durum simgeleridir: rahatsız etme, gece ışığı, sıraya alınmış bir [hatırlatıcı](13-reminders.md), etkin bir ekran kaydı ve uyanık kal, ayrıca parolasız sudo veya [parolasız oturum açma](49-security.md#passwordless-login) açıkken kırmızı uyarılar. Mod etkin olduğunda yanarlar ve aksi halde göz önünden uzak dururlar. Hemen yanlarında, etkin olmayanların duracağı yerde üzerine gelin, onlar soluk şekilde belirir, böylece kısayolunu bilmeden birini açmak için tıklayabilirsiniz. Etkin birine tıklamak onu geri kapatır. Bir tane daha yalnızca durum içindir: biri gliff üzerinden bu makineye bağlıyken bir uzak oturum kırmızı yanar. Modların kendileri [geçişler](16-toggles-idle-screensaver.md) içinde ele alınmıştır.

Bunların her zaman görünür olmasını tercih ederseniz, [yapılandırma dosyasında](#the-config-file) `omarchy.indicators` girişinde `alwaysShow` değerini `true` olarak ayarlayın. Ve yalnızca bazılarını önemsiyorsanız, istediklerinizi `items` içinde listeleyin: `["Dnd", "Reminder", "NightLight"]`. Birden fazla göstergeler parçacığına sahip olabilirsiniz, böylece farklı bölümler farklı alt kümeler gösterebilir.

## Çubuğu yeniden düzenleme

Bir şeyleri taşımak için bir yapılandırma dosyası açmak zorunda değilsiniz. Fareyle yaparsınız:

- **Çubuğu taşıyın.** Merkezin etrafındaki boş bir çubuk parçasını tutun ve başka bir ekran kenarına doğru sürükleyin, çubuk oraya taşınır. Sol, sağ, üst veya alt, hepsi çalışır ve her parçacık uyum sağlar (dikey çubuklar yalnızca simge içeren kompakt biçimlere geri döner). Tıklayıp basılı tutmak da aynı sürüklemeyi başlatır.
- **Arka planını değiştirin.** Aynı boş alana çift sol tıklamak, çubuk arka planını şeffaftan camsıya, oradan opak olana doğru değiştirir.
- **Bir parçacığı taşıyın.** Sırasını değiştirmek veya başka bir bölüme atmak için herhangi bir parçacığı sürükleyin. Diğer parçacıklar, parçacığın konacağı yerde yer açmak için ayrılır.

Çubuğun ortası bir kutudur: içindeki her şey tek bir grup olarak ortalanmış kalır ve iki yanındaki parçacıklar onun kenarlarından sarkar. Bir parçacığı sürüklerken kutu bir ana hat olarak görünür veya boşken çubuk boyunca bir çizgi olarak görünür ve içine veya yanına bırakabilirsiniz. Bir bırakma kutuya denk gelecekse, kutu parçacığı içine almak için büyür.

Etrafta olmasını istediğiniz ancak her zaman görünür olmasını istemediğiniz bir parçacık tepsinin çekmecesine girebilir: onu tepsinin üzerine sürükleyin, çekmece onu almak için açılır. Orada uygulama simgelerinden sonra durur, çekmece her göründüğünde görünür ve paneli açıkken çekmecesini açık tutar. Geri koymak için onu çekmeceden çıkarıp çubuğun üzerine sürükleyin.

Bir menüden seçmeyi tercih ederseniz, _Görünüm > Menü Çubuğu_ konumu içerir ve _Arka Plan_ çubuğun nasıl çizileceğini seçer: _Opak_, _Camsı_ (arkası bulanıklaştırılmış şekilde saydam) veya _Şeffaf_.

Aynı şeylerin komutları vardır, bu da bir [dotfiles](44-dotfiles.md) kurulumu için isteyeceğiniz şeydir:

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

Geldiğiniz bilgisayardaki gibi çalışan bir çubuk için üç parçacık daha yerleşiktir ve varsayılan olarak kapalıdır. Üstte veya altta bir çubukta görünürler.

| Parçacık | Nedir | Açma |
| --- | --- | --- |
| Pencere listesi | Çalışma alanının pencereleri, simge ve başlığa göre. Odaklamak için birine tıklayın veya içinde olduğunuzu simge durumuna küçültmek için tıklayın; orta tıklama kapatır | `omarchy plugin enable omarchy.window-list` |
| Menü çubuğu | İçinde bulunduğunuz uygulama ve pencereleri için menüler ve Omarchy menüsü çubukta olmadığında sistem için bir menü | `omarchy plugin enable omarchy.menu-bar` |
| Ekran başlığı | Omarchy sürümü ve boş bellek | `omarchy plugin enable omarchy.screen-title` |

Pencere listesi ve menü çubuğu, simge durumuna küçültülmüş pencereleri de geri getirir. İkisi de yoksa, kapalı olan bir dock, bir pencere simge durumuna küçültülmüşken ortaya çıkar.

Omarchy menüsü, logosunun yanında Start gibi bir sözcük taşıyabilir:

```bash
omarchy bar set omarchy.menu label Start
```

## Çubuğu gizleme

`Super + Shift + Space`, çubuğu kapatıp geri açar. Paneller ve kısayollar çalışmaya devam eder, yalnızca pikselleri geri alırsınız. Ayrıca menüde _Görünüm > Menü Çubuğu > Gizle_ altında bulunur.

## Yapılandırma dosyası

Hepsi `~/.config/omarchy/shell.json` içinde, `bar` anahtarı altında saklanır. İşte kısaltılmış bir sürümü:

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

Her parçacık, beş düzen dizisinden birindeki bir girdidir ve ayarları o girdinin üzerinde satır içinde durur. Ayrı bir ayar dosyası ve `config` alt nesnesi yoktur. Saatin `format`, `formatAlt` (sağ tıklamanın döngüyle geçtiği) ve `verticalFormat` değerlerinin hepsi tam orada `{ "id": "omarchy.clock" }` üzerinde yaşar.

`center`, çubuğun ortasındaki kutudur: içindeki her şey ekranda tek bir grup olarak ortalanır. `centerBegin` ve `centerEnd`, kutunun iki yanından sarkar, bu da hava durumu ve güncelleme rozeti gelip giderken bile saatin tam merkezde kalmasını sağlar. `center` içine birden fazla parçacık koyarsanız birlikte ortalanırlar; boş bırakırsanız `centerBegin` ve `centerEnd` çubuğun ortasında buluşur.

İçselleştirmeye değer bir kural: **kendi `shell.json` dosyanız olduğunda, geçerli olan odur**. Herhangi bir şeyi özelleştirene kadar, kabuk Omarchy'nin varsayılan dosyasını okur. Bir parçacığı sürüklediğiniz, `omarchy bar` çalıştırdığınız veya dosyayı kendiniz düzenlediğiniz anda, dosya sizindir. Omarchy, varsayılanlarını dosyanıza birleştirmez, bu yüzden gelecek Omarchy sürümlerindeki yeni varsayılan parçacıklar çubuğunuzda otomatik olarak görünmez. Temiz bir sayfa istediğinizde `omarchy bar defaults`, birlikte gelen düzeni geri koyar.

Aynı dosya, boşta kalma zamanlamalarınızı da üst düzeyde, `bar` anahtarının dışında tutar. Bkz. [boşta](16-toggles-idle-screensaver.md#idle).
