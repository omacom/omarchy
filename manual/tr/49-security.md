# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İş_ yapmak için kullanabileceğiniz bir işletim sistemi olmalı; bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açmamalıdır. Kutudan çıkar çıkmaz, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Mevcut Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Disk parolanız, bilgisayarınız kaybolur veya çalınırsa dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme, paketlendiği anda kullanılabilir olur. `omarchy update` komutunu çalıştırın ve düzeltme sizde olsun.
- **Yazılımlarınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımlarınız nereden geliyor](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizdir: parolalarınız, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri önyüklemede sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Güncelle > Parola_ ikisini birlikte değiştirir, böylece aynı kalırlar. Mevcut sürücü parolasını, ardından yeni parolayı sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Güncelle > Parola_'yı tekrar çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Bir bilgisayarı paylaşma

_Kurulum > Kullanıcılar > Ekle_, bir başkasına bilgisayarınızda bir hesap verir. Herkes kendi parolasını seçer ve kim olduğunuzu söylemek için gereken tek şey o paroladır: bilgisayar başladığında sizinkini yazın ve sizin masaüstünüz açılır, onlarınkini yazın ve onlarınki açılır. Oturum açma ekranı da aynı şekilde çalışır.

Kişiyi değiştirmek için ekranı kilitleyin ve parolalarını yazmalarını sağlayın. Masaüstünüz onlarınkinin arkasında açık kalır ve siz onlarınkini kilitleyip kendinizinkini yazdığınızda bıraktığınız gibi geri gelir. Üst çubuğun sağ ucundaki kişiler simgesi kimin oturum açtığını ve herkesin dosyalarının ne kadar yer kapladığını gösterir; orada birini seçmek ekranı sizin için kilitler. Kapatma veya yeniden başlatma, başka biri hâlâ oturum açmışsa sizi uyarır.

- **Yöneticiler** sistemi değiştirebilir ve kişi ekleyebilir veya silebilir. **Standart** kullanıcılar yapamaz.
- Her parola diğer herkesinkinden farklı olmalıdır. Bir yönetici, _Kurulum > Kullanıcılar_ altında herkes için yeni bir parola ayarlayabilir. Standart kullanıcılar kendi parolalarını _Güncelle > Parola_ altında değiştirir; ancak bilgisayar şifreliyse bunu bir yönetici yapar.
- Şifreli bir bilgisayarda her kişinin parolası diski açar, bu yüzden disk yalnızca bunların en zayıfı kadar güvenlidir. Hesaplar günlük kullanımda insanları birbirinin dosyalarından uzak tutar, ancak diski açabilen ve nasıl yapılacağını bilen biri üzerindeki her şeyi okuyabilir, bu yüzden bir bilgisayarı güvendiğiniz kişilerle paylaşın.
- Disk Lock (aşağıda) tek kişi için çalışır. İkinci bir kişi eklemek, kurtarma anahtarıyla birlikte onu kapatır.
- Birini sildiğinizde parolası diski açmayı bırakır. Dosyalarını saklayabilirsiniz; bunlar daha sonra sizin olur.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz, en sık da bir AI ajanı sizin için uzun bir sistem çalışması yaparken. _Kurulum > Güvenlik > Parolasız Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Bir uyarı simgesi, çoğu temada kırmızı, tüm süre boyunca üst çubuktaki diğer göstergelerin yanında durur. Parolasız sudo'yu kapatmak için ona tıklayın veya komutu tekrar çalıştırın. Bir terminalden bu, `omarchy security passwordless sudo` komutudur.

Komut bir yetkilendirme veya temizleme hatası bildirirse, tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Disk Lock

TPM 2.0 güvenlik çipine sahip bir bilgisayarda, _Kurulum > Güvenlik > Disk Lock_ şifreli diskinizi bu bilgisayara bağlar. Başlangıçta hâlâ aynı disk parolasını yazarsınız, ancak bu yalnızca çiple birlikte çalışır, bu yüzden diski çıkaran veya kopyalayan biri onu yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde normalde bunu kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Onu açmak, diskte zaten yoksa size bir kurtarma anahtarı verir. Bunu parola yöneticinize kaydedin: çip ooit sıfırlanır veya değiştirilirse diski açar. Kapatmak için Disk Lock'u tekrar seçin; bunu diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce yapmalısınız. Bir terminalde `omarchy security tpm` aynı şeyi yapar.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir ajana teslim ettiğiniz bir makine. _Kurulum > Güvenlik > Parolasız Oturum Açma_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne yerleştirir, böylece makine doğrudan masaüstünüze önyüklenir. Uykudan veya boşta bir ekrandan uyanmak da sizden parolanızı sormayı bırakır, bu yüzden yalnızca ekranı kendiniz kilitlediğinizde sorulur. Siz o simgeye tıklayana veya kapatmak için tekrar çalıştırana kadar, üst çubukta bir uyarı simgesiyle açık kalır; kapatmak anahtarı diskten kaldırır.

Açıkken şifreleme artık makineyi onu alan birine karşı korumaz: anahtar onunla birlikte seyahat eder. Yalnızca ihtiyacınız olduğu süre boyunca açın. (Bu tür makinelerin gözetimsiz kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan bu yana çoğu dizüstü bilgisayara yerleşik olan güvenlik çipi TPM'ye sahip her bilgisayar, o çipe bağlı kendi SSH anahtarına sahip olabilir. Bilgisayarlarınız arasında gizli hiçbir şey asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek, bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir tane oluşturur.

Anahtar, bir parola veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka bir yerde kullanılamaz. Bu bilgisayarda sizin olarak çalışan bir program, çalışırken onu hâlâ kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH ikisi de bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Bir parolayla kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için SSH menüsünde Publish ve Revoke'u göstermek amacıyla `gh auth login` ile oturum açın.

1. Her bilgisayarda _Kurulum > Güvenlik > SSH > Anahtarı GitHub'a Yayınla_'yı seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemeniz için GitHub'un sayfasını açar. Bilgisayarın adıyla başlıklandırın, böylece onları ayırt edebilirsiniz. Bu aynı zamanda SSH üzerinden `git push` yapmanızı sağlar.
2. Oturum açmak istediğiniz bir bilgisayarda _Kurulum > Güvenlik > SSH > Oturum Açmalara İzin Ver_'i seçin ve anahtarlarınızı GitHub'dan almayı seçin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Kurulum > Güvenlik > SSH > Anahtarları GitHub'dan Senkronize Et_'i seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayınlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlar olduğu gibi bırakılır. Her hesap GitHub hesap ID'sine sabitlenir, bu yüzden başka biri kullanıcı adınızı ooit ele geçirirse senkronizasyon, onların anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Kurulum > Güvenlik > SSH > Anahtarı GitHub'da İptal Et_'i seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsiniz; ardından 3. adımdaki gibi senkronize edin. GitHub hesabınızdaki son anahtarı silerseniz senkronizasyon, sizi dışarıda bırakmak yerine reddeder, bu yüzden `~/.ssh/authorized_keys` içindeki `github:` satırını elle kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa senkronizasyon, GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlı anahtarlarınızı korurken senkronizasyonu durdurmak için o yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmamış anahtarları kaldırır. Yalnızca diğer bilgisayarlarınıza oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki senkronizasyon onun erişimini kaldırır.

## SSH ajanı

TPM'li bir bilgisayarda Omarchy, kutudan çıkar çıkmaz bir SSH ajanı çalıştırır: bu bilgisayarın anahtarını tutan TPM ajanı. `ssh-add` ile eklediğiniz diğer anahtarlar, arkasındaki OpenSSH'in kendi ajanına gider, böylece tek bir ajan ikisine de hizmet eder ve bir anahtarın parolasını oturum başına bir kez yazarsınız.

Daha eski gcr ajanını daha önce kurduysanız Omarchy onu olduğu gibi bıraktı. Taşınmak için _Kurulum > Güvenlik > SSH > TPM'ye Geç_'i seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'i gcr'ye gönderiyorsa, o satırı TPM ajanına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açmadan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'i bu bilgisayarın anahtarının yanından geçirir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM ajanının 1Password'ün anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden bir adres alma dahil, UFW'nin standart izinleri |
| Docker konteynerlerinden DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**, siz _Kurulum > Güvenlik > SSH > Oturum Açmalara İzin Ver_ aracılığıyla açana kadar; bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmaları kapatır ve ancak o zaman port 22'yi açar (kaba kuvvete karşı hız sınırlıdır). Aynı menüdeki _Oturum Açmaları Durdur_ onu tekrar kapatır.
- **Docker kazara dünyaya port açamaz.** Omarchy, konteynerlerinizin açıkta kalmasını önlemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımlarınız nereden geliyor

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) paketlere ve kendi Omarchy Paket Deposu'na güvenir. Yerleşik tarayıcı ve editör kurulumcuları da bu depoları kullanır. _Yükle > AUR_ kullanarak AUR'dan hâlâ yazılım kurabilirsiniz.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch aynası) Cloudflare'in CDN'inde, onun DDoS korumasının arkasında barındırılır; bu, onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığınız bir makineyi devretme

Makinenizi bir başkasına devrediyorsanız yeniden kurmak zorunda değilsiniz. Omarchy menüsünde _Kaldır > Fabrika Sıfırlama_'yı çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve her şey. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesi için hazırdır, bu aynı zamanda şifreliyse sürücünün kilidini açar.

Önce bilinmesi gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika sıfırlaması güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde, orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurmadan ve makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine orijinal önyükleyicisine geri döner, bu yüzden sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayınladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy depo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de onu içerir ve gelecekteki herhangi bir anahtar değişikliği makinenize bu şekilde ulaşır.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın önyükleyiciyi (Omarchy'yi başlatan küçük program) ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyüklemede yüklenemez. Günlük kullanım için buna ihtiyacınız yoktur, ancak [Fortnite](23-gaming.md#fortnite) gibi bazı oyunlar buna ihtiyaç duyar.

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeği (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Kurulum > Güvenlik > Secure Boot_'tur; bu, kurulum boyunca size rehberlik eder ve her yeniden başlatmadan sonra tekrar açılır. O menü öğesi orada değilse Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır. MSI kartlarda, [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki firmware ön ayarını da kontrol edin.

Birkaç adım UEFI ayarlarınızda, eskiden BIOS olarak adlandırılan firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan ona yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar buna izin vermez ve henüz Secure Boot'u kullanamaz.
- **Hâlâ MBR diskli Limine'de misiniz?** Omarchy Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` derse, aşağıdaki adımlar yerine menüyü kullanmalısınız, çünkü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi önyükleme menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız, 3. adıma atlayın. Diğer özel Secure Boot anahtarlarına güveniyorsanız burada durun ve o anahtarları yöneten kişiyle kontrol edin. Onları değiştirmek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve Setup Mode'a girmek için aşağıda firmware'iniz için verilen adımları izleyin. Son değişikliklerinizi kaydedin ve Omarchy'yi önyükleyin.

3. Omarchy'ye geri döndüğünüzde Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi önyüklemeden önce **Secure Boot**'u **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP firmware'i yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot**'u etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda bir **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılsa bile **Maximum Security** olarak ayarlandığından emin olun. BitLocker'ı askıya aldıysanız, devam ettirmeden önce bunu yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

Setup Mode'a girmek için firmware'iniz için verilen adımları kullanın. Diğer markalarda, **tüm** Secure Boot anahtarlarını temizleyen seçeneği seçin. **Restore Factory Keys**'i yalnızca o adımlar gerektirdiğinde seçin. **Reset All Keys** ve **Reset BIOS Defaults**'tan kaçının. Menü adları modeller arasında değişir, bu yüzden seçeneği bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**'u etkinleştirin, ardından **Delete All Keys**. Custom Mode'u açık bırakın. XPS 13 DX13260 gibi InsydeH2O _Security_ menüsüne sahip modellerde **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode**'u etkinleştirin ve **Delete all Keys**'i **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Bir masaüstünde ekran kartı varsa ve sonrasında başlangıçta ekran siyah kalırsa, bunun yerine monitörü anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, **Provision Factory Default Keys**'i kapatın, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır cevabını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > PK Options_: yalnızca **Platform Key (PK)**'yi silin. PK'yi silerken **Enforce Secure Boot**'u olduğu gibi bırakın. Etkilenen firmware'de Secure Boot durumunu Linux'tan gizleyebilecek **Erase all Secure Boot Settings**'ten kaçının. Anahtarları zaten sildiyseniz **Enforce Secure Boot**'u kapatın, **Restore Secure Boot to Factory Settings**'i seçin, ardından kaydedin ve Omarchy'yi bir kez önyükleyin. PK'yi silmek için firmware'e dönün ve Omarchy anahtarlarını kaydedene kadar **Enforce Secure Boot**'u kapalı bırakın. Kaydettikten ve yeniden başlattıktan sonra, Secure Boot kapalı kalırsa UEFI'de **Enforce Secure Boot**'u tekrar açın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarınızı bu bilgisayar dışında bir yere kaydedin. Ardından, herhangi bir UEFI ayarını değiştirmeden önce Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi önyükleme menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot**'u **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız Windows'a önyükleyin ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin inşa ettiği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrolcüleri için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy`'nin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0**'yi (Intel PTT veya AMD fTPM) açın. Bir PCR bank ayarı varsa **SHA-256**'yı seçin. |
| IOMMU kullanılamıyor | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi**'yi açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kaydetme sırasında bir `immutable` anahtar hatası | Mevcut bir firmware anahtarı kaydetmeyi engelliyor olabilir. Yeni anahtarlarla kurulum yapıyorsanız, Setup Mode'a girmek için [firmware'iniz için talimatları](#clearing-secure-boot-keys) izleyin. |
| Kurulum anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode**'u seçin. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi), **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode**'u **Enabled** ve **Delete all Keys**'i **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükleyin ve _Kurulum > Güvenlik > Secure Boot_'u açın. Sunulursa **Secure Boot anahtarlarını yeniden kaydet**'i seçin, ardından **Secure Boot şimdi etkinleştirilsin mi?** sorusunu onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlattıktan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot**'u açın. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullanın. Hata çekirdeği adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Ardından `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika sıfırlaması veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
