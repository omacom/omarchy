# Mga Background

Bawat tema ay may sariling hanay ng mga background. Pindutin ang `Super + Ctrl + W` para pumili sa mga para sa kasalukuyan mong tema. Ang temang walang sariling background ay binibigyan ng isang iginuhit mula sa mga kulay nito: ang logo ng Omarchy sa accent color ng tema sa background color nito.

## Pagdagdag ng sarili mo

Ang mga karagdagang background ay iniingatan kada tema, kaya ang idinagdag mo ay lalabas lamang kasama ng temang pinagdagdagan mo nito. Para magdagdag ng isa:

1. Pumunta sa _Install > Style > Background_ sa Omarchy menu (`Super + Space`). Bubuksan nito ang folder kung saan nakaimbak ang mga background para sa kasalukuyan mong tema.
2. Pindutin ang `Super + Shift + F` para magbukas ng isa pang file manager, hanapin ang background mo, at kopyahin ito papunta roon.
3. Pindutin ang `Super + Ctrl + W`, at kasama na ito sa mga pagpipilian.

Ang pagdagdag ng sarili mo sa temang dati ay wala nito ay pumapalit sa iginuhit na logo background.

Makakahanap ka ng napakalaking koleksyon ng magagandang piniling background sa [dharmx/walls](https://github.com/dharmx/walls).

## Mga video background

Maaari ring maging video ang mga background bukod sa mga still. Maglagay ng `mp4`, `m4v`, `mov`, `webm`, `mkv`, o `avi` file sa parehong folder at lalabas ito kasama ng mga larawan.

Pinapatugtog ang mga video ng OWE wallpaper engine. Dine-decode nito ang video nang isang beses para sa lahat ng monitor, pinapatugtog ang tunog nito sa pamamagitan ng default na audio output, at itinitigil ang playback tuwing walang nakakakita rito. Mas malaki pa rin nang malaki ang konsumo sa kuryente ng video wallpaper kaysa sa still.

Nagpapakita ang lock screen ng still frame ng video background, sa parehong paraan ng pagpapakita nito ng still frame ng animated na GIF.

## Mga intro at loop

Maaaring bigyan ng tema ang isang still background ng dalawang uri ng kasamang video. Hindi lumalabas ang alinman sa mga ito sa background picker.

| | Intro | Loop |
| --- | --- | --- |
| Ano ito | Isang maikling video na pinapatugtog nang isang beses, pagkatapos ay bumabalik sa still | Isang tahimik na bersyon ng parehong larawan na patuloy na gumagalaw, ipinapakita kapalit ng still |
| File para sa `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kailan ito pinapatugtog | Sa boot, kapag lumilipat sa temang napili ang background na iyon, at kapag pinipili ang background na iyon. Hindi kapag nire-refresh ang isang tema. | Sa lahat ng oras, pagkatapos ng intro kung mayroon. Kapag nasa baterya, ang still ang ipinapakita sa halip, at bumabalik ang loop kapag nakasaksak ka na ulit. |

Ang pagpili sa _Appearance > Animations Off_ ay nagpapatay sa mga intro at loop, at ginagawa ito ng Omarchy bilang default sa virtual machine. Para patayin lamang ang mga intro, patakbuhin ang `omarchy theme bg intro toggle`.
