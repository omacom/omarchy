# Kusakinisha na Kuondoa Programu

Omarchy imejengwa juu ya Arch, ambayo ina utajiri wa ajabu wa programu zilizofungashwa na tayari kusakinishwa. Kuna vyanzo viwili: hazina rasmi za Arch, na Arch User Repository (AUR), ambapo jamii hufungasha karibu kila kitu kingine.

Kila kitu hupitia menyu ya Omarchy (`Super + Space`):

| Unachotaka | Menyu | Terminal |
| --- | --- | --- |
| Kusakinisha kifurushi rasmi | _Sakinisha > Kifurushi_ | `omarchy pkg add [package]` |
| Kusakinisha kutoka AUR | _Sakinisha > AUR_ | |
| Kuondoa kifurushi | _Ondoa > Kifurushi_ | `omarchy pkg drop [package]` |

Kila kiingilio cha menyu hufungua orodha ya vifurushi na huichuja kwa upekuzi wa haraka unapoandika. Ili kuondoa programu unayoiona kwenye gridi ya programu, kuna njia ya haraka zaidi: tazama [kuondoa programu](#uninstalling-an-app). Kuondoa kifurushi pia huondoa faili za usanidi wa mfumo mzima zilizosakinishwa nacho na vitegemezi vyovyote vilivyosakinishwa kiotomatiki ambavyo hakuna kifurushi kingine kinavihitaji. Mipangilio yako binafsi ya kifurushi hicho, iliyo kwenye saraka yako ya nyumbani, hubaki.

Kumbuka tu kwamba AUR haijakaguliwa na timu ya Arch. Ni kama RubyGems au npm. Mtu yeyote anaweza kupakia.

Menyu ya _Sakinisha_ pia ina visakinishi vya kubofya mara moja kwa chaguo za kawaida, vilivyowekwa ili viendane na Omarchy: tazama [vivinjari](18-browsers.md), [zana za uundaji](31-development-tools.md), [AI](32-ai.md), [programu na huduma za kibiashara](22-commercial-apps-services.md), [programu za wavuti](19-web-apps.md), na [michezo](23-gaming.md). Ili kuondoa programu zilizokuja na Omarchy, tazama [Maswali Yanayoulizwa Mara kwa Mara](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy haiweki Flatpak kuanzia mwanzo, kwa sababu karibu kila kitu tayari ni kifurushi cha Arch au AUR, na hivyo huwekwa kisasa na sasisho lile lile la mfumo mzima. Lakini baadhi ya programu huja tu kama Flatpak, na kuiongeza huchukua amri moja:

```
omarchy install flatpak
```

Baada ya hapo, `flatpak install` hufanya kazi kama inavyofanya kwingineko, na programu huonekana kwenye menyu ya Omarchy na kwenye gridi ya programu kando ya kila kitu kingine. Haziguswi na sasisho za Omarchy yenyewe, kwa hiyo endesha `flatpak update` mwenyewe mara kwa mara. NVIDIA GeForce NOW, iliyo chini ya _Sakinisha > Michezo_, huja kama Flatpak na inakuwekea hii.

## AppImages

AppImage ni faili moja ambayo ndiyo programu nzima. Hakuna cha kusakinisha: ifanye iweze kutekelezeka na uiendeshe.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ikilalamika kuhusu FUSE, iendeshe na `--appimage-extract-and-run` iliyoongezwa, au sakinisha kipande kinachokosekana kwa `omarchy pkg add fuse2`.

Haitaonekana kwenye menyu ya Omarchy au kwenye gridi ya programu, na hujisasisha yenyewe au haisasishwi kabisa. Ikiwa programu hiyo hiyo ipo kwenye AUR, hiyo kwa kawaida ndiyo njia bora zaidi.

## Kuondoa programu

Njia ya haraka zaidi ya kuondoa programu ni kutoka kwenye gridi ya programu (`Super + Alt + Space`): bofya kulia programu, au ichague na ubonyeze `Delete`. Hiyo hufanya kazi iwe ilitoka kwenye kifurushi, Flatpak, au ni mojawapo ya [programu zako za wavuti](19-web-apps.md).

Kila kitu unachosakinisha kupitia menyu ya _Sakinisha_ kina kiingilio kinacholingana chini ya _Ondoa_, na _Ondoa > Kifurushi_ hushughulikia chochote kingine. Kuondoa programu huomba nenosiri lako na hukujulisha inapokuwa imekwenda.
