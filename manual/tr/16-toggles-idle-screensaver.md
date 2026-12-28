# Geçişler, Boşta Kalma ve Ekran Koruyucu

Günlük olarak değiştirdiğiniz şeylerin çoğu aslında bir ayar değildir. Bir saatliğine açıp sonra tekrar kapattığınız bir moddur: gece geç saatlere kadar çalışırken gece ışığı, sunum yaparken rahatsız etme, bir şey izlerken uyanık kalma. Omarchy bunlara geçişler diyor ve hepsi aynı şekilde çalışıyor: bir kısayol tuşu, bir menü girişi ve bir komut, hepsi aynı anahtara basıyor.

Bu bölüm, uzaklaştığınızda ne olduğunu da kapsıyor: ekran koruyucu, boşta kilidi ve kilit ekranı.

### Geçiş menüsü

`Super + Ctrl + O`, _Trigger > Toggle_ menüsünü doğrudan açar ya da oraya Omarchy menüsünden (`Super + Space`) yürüyerek gidebilirsiniz. Masaüstünün nasıl göründüğüne dair anahtarlar, onun yanında, _Appearance_ altında yer alır.

Terminalden, aynı anahtarlar `omarchy toggle <thing>` şeklindedir. Grubun tamamını görmek için `omarchy toggle` komutunu tek başına çalıştırın.

| Geçiş | Kısayol tuşu | Komut |
| ------ | ------ | ------- |
| Gece ışığı | — | `omarchy toggle nightlight` |
| Bildirimleri sustur | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyanık kal (boşta kilidi yok) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Çökme yakalama | — | `omarchy toggle crash-capture` |
| Ekran koruyucu | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) tema senkronizasyonu | — | `omarchy toggle theme sync` |
| Üst çubuk | `Super + Shift + Space` | `omarchy toggle bar` |
| Tam ekran masaüstü (çubuk yok, boşluk yok) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasyonlar, bulanıklık ve gölgeler | — | `omarchy toggle animations` |
| Dokunmatik yüzey | `Touchpad Toggle` tuşu | `omarchy device touchpad` |
| Dokunmatik ekran | — | `omarchy device touchscreen` |
| Askıya alma | — | `omarchy toggle suspend` |
| Hibrit GPU | — | `omarchy device gpu hybrid` |

Dokunmatik yüzey, dokunmatik ekran ve hibrit GPU anahtarları, Toggle altında değil, _Trigger > Hardware_ (`Super + Ctrl + H`) altında yer alır, çünkü bunlar yalnızca o donanıma gerçekten sahipseniz görünür. Kapattığınız bir dokunmatik yüzey ya da dokunmatik ekran, yeniden başlatmadan sonra da kapalı kalır.

_Appearance_, üst çubuğu (_Menu Bar_ altında) ve animasyonları barındırır; ayrıca `omarchy toggle` komutu olmayan ama aynı şekilde davranan birkaç şeyi de içerir: üst çubuktaki pil yüzdesi, varsayılan çalışma alanı düzeni ve _Windows_ altında, pencere boşlukları (`Super + Shift + Backspace`) ve 1 pencerelik kare en boy oranı (`Super + Ctrl + Backspace`).

Masaüstünün çizecek bir GPU'su olmadığında ve bunun yerine CPU üzerinde çizmesi gerektiğinde, örneğin GPU'su henüz desteklenmeyen Mac'lerde, çoğu sanal makinede ya da bir grafik sürücüsü yüklenemediğinde, Omarchy o oturum için animasyonları, bulanıklığı ve gölgeleri kapatır ve bunu size bir kez bildirimle söyler. _Appearance > Animations On_ bunları geri getirir ve Omarchy bunu sonraki oturumlar için de hatırlar.

Bir geçişi bir betikten kontrol etmek için, çıkış koduyla yanıt veren `omarchy toggle enabled` komutunu kullanın:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Çoğu geçiş, `~/.local/state/omarchy/toggles/` altında bir bayrak dosyasıdır. Bayraklar kapalı durum için adlandırılır (`screensaver-off`, `suspend-off`, `bar-off`), bu yüzden varlıkları özelliğin devre dışı olduğu anlamına gelir.

### Üst çubuktaki göstergeler

Bir mod açıkken, saatin yanında üst çubuğun ortasında küçük bir simge alırsınız. Modu tekrar kapatmak için ona tıklayın. Her birinin ne anlama geldiği ve bunların nasıl her zaman görünür tutulacağı için [göstergeler](09-the-top-bar.md#indicators) bölümüne bakın.

### Gece ışığı

Gece ışığı ekranı 4000K'ye ısıtır ve tekrar geçiş yaptığınızda 6500K'ye geri döndürür. Geçiş menüsünden (`Super + Ctrl + O`) ya da `omarchy toggle nightlight` ile açıp kapatın. hyprsunset adlı bir program tarafından yürütülür ve zaten çalışmıyorsa geçiş onu sizin için başlatır.

Varsayılan olarak, siz sıcaklık isteyene kadar ekran dokunulmadan kalır. Saate göre geçiş yapmasını tercih ederseniz, _Setup > Config > Hyprsunset_ seçeneğini açın ve profili bir zaman profiliyle değiştirin:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ardından `~/.config/hypr/autostart.lua` dosyasına `o.launch_on_start("hyprsunset")` ekleyerek hyprsunset'i oturum açılırken başlatın. Geçiş tarafından kullanılan 4000K/6500K çifti sabittir, bu yüzden farklı bir sıcaklık isterseniz de gideceğiniz yer _Setup > Config > Hyprsunset_ seçeneğidir.

### Rahatsız etme

`Super + Ctrl + Alt + ,` bildirimleri susturur ve açıkken üst çubukta üstü çizili zil göstergesi yer alır. Hiçbir şey kaybolmaz: susturulan bildirimler geri tutulur ve `Super + Shift + Alt + ,` son birkaçını tekrar ekrana getirir. Nelerin hâlâ geçtiği için [bildirimleri susturma](12-notices.md#silencing-notifications) bölümüne bakın.

### Boşta kalma

Makineyi kullanmayı bıraktığınızda, ekran koruyucu iki buçuk dakika sonra başlar ve ekran beş dakika sonra kilitlenir. Zamanlamalar, `~/.config/omarchy/shell.json` içinde üst düzey bir `idle` bloğudur:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Her iki sayı da birbirinden değil, boşta kaldığınız andan itibaren sayılan saniyelerdir. Yani varsayılanlarla, ekran koruyucu çalışsa da çalışmasa da kilit ekranı beş dakikada devralır. Dosyayı kaydedin ve kabuk yeni zamanlamaları hemen alır.

Ekran koruyucuyu kilit son tarihinden önce kapatırsanız, bu etkinlik olarak sayılır ve bekleyen kilit iptal edilir. Makinenize göz attığınız için kilitli kalmazsınız.

Boşta kalındığında kilitlemeyi tamamen durdurmak için, `Super + Ctrl + I` (ya da `omarchy toggle idle`) uyanık kalmayı açar ve üst çubukta kahve fincanı göstergesi görünür. Uzun bir sunumdan ya da izlemek istediğiniz bir derlemeden önce basmanız gereken budur. Normale dönmek için tekrar basın. Bir betikten ihtiyacınız olursa, `omarchy toggle idle status` geçerli durumu JSON olarak yazdırır.

Bu, güçle değil, kilitleme ve ekran koruyucuyla ilgilidir. Askıya alma ve hazırda bekletmenin kendi kurulumu [sistem uykusu](37-system-sleep.md) içindedir.

### Ekran koruyucu

Omarchy'nin ekran koruyucusu, rastgele metin efektleriyle çalışan ASCII sanatıdır, monitör başına bir örnek. Herhangi bir tuş, tıklama, kaydırma ya da fare hareketi onu kapatır.

Onu _System > Screensaver_ üzerinden isteğe bağlı olarak başlatabilirsiniz (`Super + Esc`, System menüsünü açar); bu, boşta ekran koruyucusunu kapatmış olsanız bile onu zorla açar. Varsayılan olarak kendine ait bir kısayol tuşu yoktur.

`omarchy toggle screensaver`, doğrudan çalışmaktan kilitli duruma geçmeyi tercih ederseniz, boşta olanı kapatan şeydir.

Çizdiği logo, _Appearance > Branding > Screensaver_ altında değiştirmeniz için sizindir. Bir png ya da svg yükleyin ve Omarchy onu ASCII'ye dönüştürür. [markalama](42-branding.md) bölümüne bakın.

Onun adı Terminal Effects'tir ve varsayılandır, ama tek seçenek değildir. Temanızın renklerinde, ışığa doğru yüzen yarı saydam denizanaları için _Appearance > Screensaver_ altında _Medusa_'yı seçin. Birini seçmek onu hemen gösterir.

Listenin altındaki _Install_, bir git deposundan bir tane ekler (`omarchy screensaver install <url>`) ve kendi ekran koruyucularınızdan bazılarına sahip olduğunuzda _Update_ ve _Remove_ görünür. Ya da aracınıza sıfırdan bir tane yaptırın: uçan ekmek kızartma makineleri, bir yıldız alanı ya da sevgiyle hatırladığınız her neyse isteyin ve omarchy-make-screensaver becerisi oradan devam eder. Başka birinin yaptığı bir ekran koruyucu, bir [eklenti](46-shell-plugins.md) gibi makinenizde çalışan koddur, bu yüzden güvendiğiniz kişilerden kurun. Çoğu sanal makine gibi çizecek GPU'su olmayan bir makinede, Omarchy ne seçerseniz seçin Terminal Effects gösterir.

### Kilit ekranı

`Super + Ctrl + L` makineyi kilitler. Bu, Omarchy kabuğundan kilit ekranını çalıştırır, ekranı karartır, parolanızı yanlış alfabede yazmamanız için klavye düzeninizi ilkine sıfırlar ve çalıştırıyorsanız, çıkış yolunda 1Password'ü kilitler.

Kilit ekranı bir parola kabul eder ve bir parmak izi ayarladıysanız onu da kabul eder. Bu ve kimlik doğrulamanın diğer yolları, [donanım kimlik doğrulaması](38-hardware-authentication.md) içinde kapsanır.

`omarchy lock screen layout`, nasıl görüneceğini seçer: yalnızca parola alanı için `field`, üzerinde büyük bir saat için `clock`, köşede küçük bir saat için `corner` ya da sürücünüzün kilidini açan aynı ekran için `splash`. `omarchy lock screen blur off`, duvar kağıdını keskin bırakır ve `omarchy-shell lock preview`, kilitlemeden sonucu gösterir. Bazı temalar kendi kilit ekranını getirir ve bir sonraki temaya geçtiğinizde sizinki geri gelir.
