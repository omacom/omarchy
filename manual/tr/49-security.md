# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Hayatta_ _Gerçek İşler_ yapmak için kullanabileceğiniz bir işletim sistemi olacak şekilde tasarlanmıştır; öyle ki bir dizüstü bilgisayarı kaybetmek bir güvenlik acil durumuna yol açamaz. Kutudan çıktığı haliyle, sizin hiçbir şey kurmanıza gerek kalmadan:

- **Güncel Omarchy ISO'su sisteminizi ve dosyalarınızı şifreler.** Standart Linux disk şifrelemesi olan LUKS'u kullanır. Bilgisayarınız kaybolur veya çalınırsa disk parolanız dosyalarınızı korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açıktır.** Bir ev ağının ihtiyaç duyduğu az şey dışında gelen tüm trafik engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızlı gelir.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, sürekli güncellenen bir dağıtımdır, bu yüzden herhangi bir güvenlik açığına yönelik bir düzeltme paketlendiği anda kullanılabilir olur. `omarchy update` komutunu çalıştırın, düzeltme sizde olur.
- **Yazılımınız kısa bir kaynak listesinden gelir.** Bkz. [yazılımınızın nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinizle ilgilidir: parolalarınız, makinenin bunları ne zaman soracağı, bir makineyi nasıl devredeceğiniz ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarınızı değiştirme

Şifreli bir kurulumda iki parola vardır: biri açılışta sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Önce mevcut sürücü parolasını, sonra yenisini sorar, sürücününkini değiştirir ve ardından oturum açma parolanızı buna uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanızı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ öğesini tekrar çalıştırın. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanızı buna ayarlar.
- Başka bir şifreli sürücünün parolasını değiştirmek için bir terminalde `omarchy drive password` komutunu çalıştırın.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersiniz; en sık da bir AI agent sizin için uzun bir sistem işi yaparken. _Setup > Security > Passwordless Sudo_ bunu açar ve siz kapatana kadar, yeniden başlatmalar arasında da açık kalır. Çoğu temada kırmızı olan bir uyarı simgesi, tüm süre boyunca üst çubuktaki diğer göstergelerin yanında durur. Parolasız sudo'yu kapatmak için bu simgeye tıklayın veya komutu tekrar çalıştırın. Bir terminalden komut şudur: `omarchy security passwordless sudo`.

Komut bir yetkilendirme veya temizleme hatası bildirirse tekrar denemeden önce bunu çözün: bir hata, parolasız sudo'nun kapalı olduğu anlamına gelmez.

Bu konuda gözünüz açık olsun: açıkken, kullanıcınız olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele budur ve bütün risk de budur.

## Disk kilidi

TPM 2.0 güvenlik çipine sahip bir bilgisayarda _Setup > Security > Disk Lock_, şifreli diskinizi bu bilgisayara bağlar. Başlangıçta yine aynı disk parolasını yazarsınız, ancak bu parola yalnızca çiple birlikte çalışır, bu yüzden diski çıkaran veya kopyalayan biri onu yalnızca parolayla açamaz. Yeni bir kurulum, bilgisayar desteklediğinde normalde bunu kendiliğinden açar, ancak kendiniz hazırladığınız şifreli bir diskte kapalı bırakır.

Bunu açmak size bir kurtarma anahtarı verir; diskte zaten bir tane yoksa. Bunu parola yöneticinize kaydedin: çip bir gün sıfırlanır veya değiştirilirse diski bu anahtar açar. Kapatmak için Disk Lock öğesini tekrar seçin; diski başka bir bilgisayara taşımadan veya anakartı değiştirmeden önce bunu yapmalısınız. Bir terminalde `omarchy security tpm` aynı işi yapar.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a devrettiğiniz bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı açılış görüntüsüne koyar, böylece makine doğrudan masaüstünüze açılır. Uykudan veya boşta kalan bir ekrandan uyanmak da artık parolanızı sormaz, bu yüzden parola yalnızca ekranı kendiniz kilitlediğinizde sorulur. Üst çubukta bir uyarı simgesiyle açık kalır; siz bu simgeye tıklayana veya kapatmak için tekrar çalıştırana kadar, bu da anahtarı diskten kaldırır.

Açıkken, şifreleme makineyi onu alan birine karşı artık korumaz: anahtar makineyle birlikte gider. Yalnızca ihtiyacınız olduğu süre boyunca açın. (Bu tür makinelerin el değmeden kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

2016'dan beri çoğu dizüstü bilgisayara yerleşik olan güvenlik çipi TPM'ye sahip her bilgisayarın, bu çipe bağlı kendisine ait bir SSH anahtarı olabilir. Bilgisayarlarınız arasında gizli hiçbir şey asla kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek, tek bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştırın. İlk seferde bir anahtar oluşturur.

Anahtar bir parola ifadesi veya bir istem olmadan çalışır ve dosyası başka hiçbir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda sizin adınıza çalışan bir program, çalıştığı sürece onu yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH ikisi de bunu kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Bir parola ifadesiyle kendi anahtarınızı getirin.

Anahtarı bilgisayarlarınız arasında kullanmak için `gh auth login` ile oturum açarak SSH menüsünde Publish ve Revoke öğelerinin görünmesini sağlayın.

1. Her bilgisayarda _Setup > Security > SSH > Publish Key to GitHub_ öğesini seçin veya `omarchy security ssh publish` komutunu çalıştırın. Henüz bir anahtar yoksa oluşturur, kopyalar ve eklemeniz için GitHub'ın sayfasını açar. Bilgisayarın adıyla başlık verin, böylece ayırt edebilirsiniz. `git push` işlemini SSH üzerinden yapmanızı sağlayan da budur.
2. Oturum açmak istediğiniz bir bilgisayarda _Setup > Security > SSH > Allow Logins_ öğesini seçin ve anahtarlarınızı GitHub'dan almayı tercih edin.
3. Bir bilgisayar eklediğinizde veya emekliye ayırdığınızda, oturum açtığınız bilgisayarlarda _Setup > Security > SSH > Sync Keys from GitHub_ öğesini seçin (veya `omarchy security ssh sync` komutunu çalıştırın). O zamandan beri yayınlanan anahtarları ekler ve GitHub'dan sildiklerinizi kaldırır. Elle eklediğiniz anahtarlara dokunulmaz. Her hesap, GitHub hesap ID'sine sabitlenir, bu yüzden başka biri bir gün kullanıcı adınızı ele geçirirse, senkronizasyon onun anahtarlarını içeri almak yerine reddeder. Kendi hesabınızı yeniden adlandırdıktan sonra yeni adı senkronize edin.

Bir bilgisayarı emekliye ayırmak veya kaybettiğiniz birinin erişimini kesmek için _Setup > Security > SSH > Revoke Key on GitHub_ öğesini seçin (veya `omarchy security ssh revoke` komutunu çalıştırın). GitHub'daki anahtarlarınızın sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilir, ardından 3. adımdaki gibi senkronize edebilirsiniz. GitHub hesabınızdaki son anahtarı silerseniz, senkronizasyon sizi dışarıda kilitlemek yerine reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasından onun `github:` satırını elle kaldırın.

Senkronize edilmiş bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa, senkronizasyon GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlanmış anahtarlarınızı korurken senkronizasyonu durdurmak için bu yorumu kaldırın.

GitHub, kendisiyle bir yıldır kullanılmamış anahtarları kaldırır. Yalnızca diğer bilgisayarlarınızda oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki senkronizasyon onun erişimini kaldırır.

## SSH aracısı

TPM'ye sahip bir bilgisayarda Omarchy, kutudan çıktığı haliyle bir SSH aracısı çalıştırır: bu bilgisayarın anahtarını tutan TPM aracısı. `ssh-add` ile eklediğiniz diğer anahtarlar, arkasında OpenSSH'nin kendi aracısına gider, böylece tek bir aracı ikisine de hizmet verir ve bir anahtarın parola ifadesini oturum açma başına bir kez yazarsınız.

Daha eski gcr aracısını daha önce kurduysanız, Omarchy onu olduğu gibi bırakmıştır. Geçmek için _Setup > Security > SSH > Switch to TPM_ öğesini seçin, ardından oturumu kapatıp tekrar açın. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config` ssh'yi gcr'ye gönderiyorsa, bu satırı TPM aracısına yöneltir ve eski dosyayı `~/.ssh/config.bak` olarak saklar. gcr'nin anahtarlığınızdan kilidini açtığı bir anahtarın kilidini açmak için her oturum açmadan sonra `ssh-add path/to/private-key` komutunu çalıştırın.

SSH için 1Password kullanıyorsanız, `~/.ssh/config` içindeki `IdentityAgent` satırı ssh'yi bu bilgisayarın anahtarını atlayarak gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için bu satırı kaldırın veya ikisini de tutun: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM aracısının 1Password'ün anahtarlarına da ulaşmasına nasıl izin verileceğini gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen bağlantı | Neden |
| --- | --- |
| Bağlantı noktası 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Çok noktaya yayın DNS (bağlantı noktası 5353) | Yazıcıların ve ağınızdaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarınızın adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinizden bir adres almak da dahil olmak üzere, UFW'nin standart izinleri |
| Docker kapsayıcılarından gelen DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın kapsayıcılarına verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğiniz iki şey daha kilitlidir:

- **SSH kapalıdır**; _Setup > Security > SSH > Allow Logins_ üzerinden açana kadar. Bu, SSH anahtarınızı yetkilendirir, parola ile oturum açmayı kapatır ve ancak ondan sonra 22 numaralı bağlantı noktasını açar (kaba kuvvete karşı hız sınırlı). Aynı menüdeki _Stop Logins_ bunu tekrar kapatır.
- **Docker yanlışlıkla dünyaya bağlantı noktaları açamaz.** Omarchy, kapsayıcılarınızın açığa çıkmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımınız nereden geliyor

Varsayılan olarak Omarchy, yalnızca Arch'ın kendi core/extra/multilib depolarından (ARM makinelerde Arch Linux ARM'ınkilerden) ve kendi Omarchy Package Repository'sinden gelen paketlere güvenir. Yerleşik tarayıcı ve düzenleyici yükleyicileri de bu depoları kullanır. _Install > AUR_ kullanarak AUR'dan yine de yazılım kurabilirsiniz.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch yansısı) Cloudflare'in CDN'sinde, onun DDoS korumasının arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Kullandığınız bir makineyi devretme

Makinenizi başka birine devrediyorsanız, onu yeniden kurmanız gerekmez. Omarchy menüsünde _Remove > Factory Reset_ öğesini çalıştırın, onaylamak için `reset` yazın, sorulursa sürücü şifreleme parolanızı girin ve yeniden başlatın.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığınız tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, ana bilgisayar anahtarları ve her şey. Tekrar açılan şey, ilk açılıştaki kurulum sihirbazıdır; yeni sahibinin kendi adını ve bir parolayı girmesine hazırdır, bu parola aynı zamanda şifreliyse sürücünün de kilidini açar.

Önce bilmeniz gereken üç şey:

- Yükleyicinin aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulmuş makinelerde kullanılabilir.
- Fabrika ayarlarına sıfırlama, güvenli bir silme değildir. Şifresiz bir sürücüde dosyalarınızı siler ve şifreli bir sürücüde orada bulunanları yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi devretmeden önce sürücü üreticisinin güvenli silme prosedürünü kullanın.
- Secure Boot'u açtıysanız, sıfırlamadan önce [kapatın](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine özgün önyükleyicisine geri döner, böylece bir sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğiniz şeyin Omarchy'nin yayınladığı şey olduğunu kontrol edebilirsiniz. Tüm ISO imzaları ve Omarchy deposu paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` anahtarıdır ([openpgp.org'da doğrulayın](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de bunu içerir ve gelecekteki herhangi bir anahtar değişikliğinin makinenize ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsiniz; örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar; örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarınızın Omarchy'yi başlatan küçük program olan önyükleyiciyi ve çekirdeği başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey açılışta yüklenemez. Günlük kullanım için buna ihtiyacınız yoktur, ancak bazı oyunların vardır; örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 çekirdeğine (`linux-omarchy-efi-signed`, örneğin desteklenen Snapdragon dizüstü bilgisayarlar) sahip UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'de, Steam Deck'te veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ öğesidir; kurulum boyunca size yol gösterir ve her yeniden başlatmadan sonra tekrar açılır. Bu menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar, aynı şeyin elle yapılmış halidir. MSI kartlarda ayrıca [Secure Boot'u açma](#turn-on-secure-boot) bölümünün 4. adımındaki donanım yazılımı ön ayarını kontrol edin.

Birkaç adım, eskiden BIOS denen donanım yazılımı kurulum ekranı olan UEFI ayarlarınızda gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğinizi bilin:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Sonra bunların her birini kontrol edin:

- **BitLocker'lı Windows mu?** UEFI ayarlarınızda herhangi bir şey değiştirmeden önce [BitLocker'ı askıya alın](#windows-and-bitlocker).
- **Güncel misiniz?** `omarchy update` komutunu çalıştırın ve sizden isterse yeniden başlatın.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarınızda, bilgisayarınızdaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) açın.
- **Secure Boot anahtarlarını temizleyebilir misiniz?** UEFI ayarlarınız buna izin vermelidir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar buna izin vermez ve Secure Boot'u henüz kullanamaz.
- **Hala bir MBR diskiyle Limine'de misiniz?** Omarchy Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünüzü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan önce durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştırın. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanmanız gerekir, çünkü menü önce bilgisayarınızı Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma gerektirir ve geri alınamaz. Taşıma eski anlık görüntülerinizi siler ve Windows açılış menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarınızın kendi açılış menüsünün Windows'u başlatabildiğinden emin olun.

### Secure Boot'u açma

1. Bilgisayarınızın hazır olup olmadığını kontrol edin.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmıyorsa hazırsınız. Bir sorun bildirirse düzeltin (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü tekrar çalıştırın.

2. Omarchy Secure Boot'u zaten kurduysanız ve anahtarlarını koruduysanız veya anahtarlarınızı `sbctl` ile yönetiyorsanız 3. adıma geçin. Başka özel Secure Boot anahtarlarına güveniyorsanız burada durun ve bu anahtarları yöneten kişiyle kontrol edin. Bunları değiştirmek başka bir işletim sisteminin açılışını durdurabilir. Aksi takdirde, `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve Setup Mode'a girmek için donanım yazılımınıza yönelik aşağıdaki adımları izleyin. Son değişikliklerinizi kaydedin ve Omarchy'yi başlatın.

3. Omarchy'ye geri döndüğünüzde, Secure Boot anahtarlarını kaydedin:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlatın ve Omarchy'yi başlatmadan önce **Secure Boot** öğesini **Enabled** olarak ayarlayın. **Clear All Secure Boot Keys** işleminin hemen ardından ilk açılışta, HP donanım yazılımı yeni kaydedilen anahtarları bir kez silebilir (UEFI'ye doğrudan girerken bile); UEFI hala **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çıkın, bir kez daha kaydedin, ardından UEFI'de **Secure Boot** öğesini etkinleştirin. Diğer modellerde normal şekilde yeniden başlatın.

4. Çoğu bilgisayar bundan sonra Secure Boot'u kendiliğinden açar. Sizinki açmazsa, UEFI ayarlarınızda açın. ASUS kartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın.

   MSI kartlarda, UEFI ayarlarınızda bir **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılmış olsa bile bunun **Maximum Security** olarak ayarlandığından emin olun. Bunu, askıya aldıysanız BitLocker'ı sürdürmeden önce yapın. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan açılış bileşenlerine izin verebilir.

5. Çalıştığını kontrol edin. Her satır `PASS` demelidir:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [tekrar açın](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

Setup Mode'a girmek için donanım yazılımınıza yönelik adımları kullanın. Diğer markalarda, **tüm** Secure Boot anahtarlarını temizleyen seçeneği seçin. **Restore Factory Keys** öğesini yalnızca bu adımlar gerektirdiğinde seçin. **Reset All Keys** ve **Reset BIOS Defaults** öğelerinden kaçının. Menü adları modeller arasında değişir, bu yüzden seçeneği bulamazsanız bilgisayarınızın kılavuzuna bakın.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode** öğesini etkinleştirin, ardından **Delete All Keys** öğesini seçin. Custom Mode'u açık bırakın. InsydeH2O _Security_ menüsüne sahip modellerde (XPS 13 DX13260 gibi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini etkinleştirin ve **Delete all Keys** öğesini **YES** olarak ayarlayın; yeniden başlatmada gösterilen herhangi bir onay kodunu kabul edin. Bkz. [Sorun giderme](#troubleshooting). Masaüstü bilgisayarda ekran kartı varken başlangıçta ekran siyah kalırsa, monitörü bunun yerine anakarta takın. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_ öğesini seçin. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, **Provision Factory Default Keys** öğesini kapatın, ardından _Key Management > Delete All Secure Boot Variables_ öğesini seçin. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Reset to Setup Mode_ öğesini seçin. **Reset without saving** teklif ederse hayır cevabını verin. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode** öğesini **Custom** olarak ayarlayın, ardından _Key Management > Clear Secure Boot Keys_ öğesini seçin. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığınızda onaylayın. |
| **Framework** | _Security > Secure Boot > PK Options_: yalnızca **Platform Key (PK)** öğesini silin. PK'yi silerken **Enforce Secure Boot** öğesini olduğu gibi bırakın. Etkilenen donanım yazılımında Secure Boot durumunu Linux'tan gizleyebilecek olan **Erase all Secure Boot Settings** öğesinden kaçının. Anahtarları zaten sildiyseniz, **Enforce Secure Boot** öğesini kapatın, **Restore Secure Boot to Factory Settings** öğesini seçin, ardından kaydedin ve Omarchy'yi bir kez başlatın. Donanım yazılımına dönerek PK'yi silin ve Omarchy anahtarlarını kaydedene kadar **Enforce Secure Boot** öğesini kapalı bırakın. Kaydedip yeniden başlattıktan sonra, Secure Boot kapalı kalırsa UEFI'de **Enforce Secure Boot** öğesini tekrar açın. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve açılış kurulumu değiştiğinde kurtarma anahtarını talep edebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsanız, Secure Boot'u kurarken onu askıya alın. (Burada askıya almak yeterlidir. Omarchy'yi Windows'un yanına kurmak farklıdır: bunun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce, 48 basamaklı kurtarma anahtarınızı bu bilgisayardan başka bir yere kaydedin. Sonra, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal açın ve şunu çalıştırın:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı tekrar açmaya hazır olduğunuzda, Windows'u bilgisayarınızın kendi açılış menüsünden başlatın ve bunu bir yönetici terminalinde çalıştırın.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapatma

1. Windows'u BitLocker ile kullanıyorsanız, önce [askıya alın](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarınıza yeniden başlatın ve **Secure Boot** öğesini **Disabled** olarak ayarlayın.
3. Omarchy'ye geri döndüğünüzde şunu çalıştırın:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysanız, Windows'a açılış yapın ve [tekrar açın](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri, bilgisayarınızın kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldırın veya Omarchy'nin imzalı sürümüyle değiştirin; örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open`. Xbox kontrol cihazları için `omarchy install gaming xbox-controllers` komutunu çalıştırın. İmzalı sürücüler, `linux-omarchy` çekirdeğinin tek çekirdeğiniz olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarınızda **TPM 2.0** öğesini (Intel PTT veya AMD fTPM) açın. Bir PCR bankası ayarı varsa **SHA-256** öğesini seçin. |
| IOMMU kullanılamaz | UEFI ayarlarınızda **Intel VT-d** veya **AMD-Vi** öğesini açın. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştırın ve yeniden başlatın. |
| Kayıt sırasında bir `immutable` anahtar hatası | Mevcut bir donanım yazılımı anahtarı kaydı engelliyor olabilir. Yeni anahtarlarla kuruyorsanız, Setup Mode'a girmek için [donanım yazılımınıza yönelik talimatları](#clearing-secure-boot-keys) izleyin. |
| Kurulum sizden anahtarları temizlemenizi istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell donanım yazılımında, tüm Secure Boot anahtarlarını temizleyin ve UEFI'de **Audit Mode** öğesini seçin. XPS 13 DX13260 InsydeH2O donanım yazılımında (_Security_ sekmesi), **Secure Boot** öğesini **Enabled**, **Select Secure Mode** öğesini **Audit Mode** olarak ayarlayın, ardından _Expert Key Management_ altında **Custom Mode** öğesini **Enabled** ve **Delete all Keys** öğesini **YES** olarak ayarlayın ve yeniden başlatmada gösterilen onay kodunu kabul edin. Donanım yazılımı Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi başlatın ve _Setup > Security > Secure Boot_ öğesini açın. Sunulursa **Re-enroll Secure Boot keys** öğesini seçin, ardından **Enable Secure Boot now?** öğesini onaylayın ve sihirbazın yeniden başlatma talimatlarını izleyin. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarınızda **Secure Boot** öğesini açın. ASUS kartlarda ayrıca **OS Type** öğesini **Windows UEFI Mode** olarak ayarlayın. |
| Bir `extra signature` hatası | `sbctl sign` gibi başka bir araç, Omarchy'nin açılış dosyalarını yeniden imzalamıştır. `sudo omarchy boot secure status` komutunu çalıştırın ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` komutunu kullanın. Hata çekirdeği adlandırıyorsa, onu `sudo pacman -S linux-omarchy` ile yeniden kurun. Yükleyiciyi adlandırıyorsa, `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştırın. Sonra `sudo omarchy boot rebuild` komutunu çalıştırın. Omarchy'nin dosyalarında `sbctl sign` kullanmayın. |
| Fabrika ayarlarına sıfırlama veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapatın](#turn-off-secure-boot). |
