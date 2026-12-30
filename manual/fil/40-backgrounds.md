# Mga Background

Bawat tema ay may kasama nang sariling hanay ng mga background. Pindutin ang `Super + Ctrl + W` para pumili mula sa mga para sa kasalukuyan mong tema. Ang temang walang sariling mga background ay bibigyan ng isa na iginuhit mula sa mga kulay nito: ang logo ng Omarchy sa accent na kulay ng tema sa background na kulay nito.

## Pagdaragdag ng sarili mo

Ang mga karagdagang background ay itinatabi bawat tema, kaya ang idinagdag mo ay lalabas lang kasama ng temang pinagdagdagan mo nito. Para magdagdag ng isa:

1. Pumunta sa _Hitsura > Background > I-install_ sa menu ng Omarchy (`Super + Space`). Ilalabas nito ang folder kung saan nakaimbak ang mga background para sa kasalukuyan mong tema.
2. Pindutin ang `Super + Shift + F` para magsimula ng isa pang file manager, hanapin ang background mo, at ikopya ito papunta roon.
3. Pindutin ang `Super + Ctrl + W`, at kasama na ito sa mga pagpipilian.

Ang pagdaragdag ng sarili mo sa isang temang dati ay wala ay papalitan ang iginuhit na background na logo.

Makakahanap ka ng napakalaking koleksyon ng astig at maingat na piniling mga background sa [dharmx/walls](https://github.com/dharmx/walls).

## Mga video na background

Maaaring mga video rin ang mga background bukod sa mga still. Maglagay ng `mp4`, `m4v`, `mov`, `webm`, `mkv`, o `avi` na file sa parehong folder at lalabas ito kasama ng mga larawan.

Pinapatugtog ang mga video ng OWE wallpaper engine. Minsan lang nito dine-decode ang video para sa lahat ng monitor, pinapatugtog ang tunog nito sa pamamagitan ng default na audio output, at itinitigil ang pag-play tuwing walang nakakakita nito. Mas malaki pa rin nang husto ang konsumo ng kuryente ng isang video na wallpaper kaysa sa isang still.

Nagpapakita ang lock screen ng isang still na frame ng isang video na background, gaya ng pagpapakita nito ng isang still na frame ng isang animated na GIF.

## Mga intro at loop

Maaaring bigyan ng isang tema ang isang still na background ng dalawang uri ng kasamang video. Hindi lumalabas ang alinman sa mga ito sa tagapili ng background.

| | Intro | Loop |
| --- | --- | --- |
| Ano ito | Isang maikling video na pinapatugtog nang minsan, pagkatapos ay bumabalik sa still | Isang tahimik na bersyon ng parehong larawan na patuloy na gumagalaw, ipinapakita kapalit ng still |
| File para sa `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kailan ito pinapatugtog | Sa boot, kapag lumilipat sa isang temang napili ang background na iyon, at kapag pinipili ang background na iyon. Hindi kapag nire-refresh ang isang tema. | Sa lahat ng oras, pagkatapos ng intro kung mayroon. Kapag nasa baterya, ang still ang ipinapakita sa halip, at babalik ang loop sa sandaling isaksak mo ito. |

Ang pagpili sa _Hitsura > I-off ang Mga Animation_ ay mag-o-off sa mga intro at loop, at ginagawa ito ng Omarchy bilang default sa isang virtual machine. Para i-off lang ang mga intro, patakbuhin ang `omarchy theme bg intro toggle`.
