# Mga Web App

Ang web app ay isang website na nasa sarili nitong window na walang frame, na may sarili nitong entry sa Omarchy menu at apps grid at, kung gusto mo, sarili nitong hotkey. Para itong app, pero ang browser mo ang nasa ilalim nito. May kasamang set ng mga ito ang Omarchy, at puwede kang magdagdag ng kahit anong site.

## Pagdagdag ng sarili mo

Magdagdag ng web app gamit ang _Install > Web App_ sa Omarchy menu (`Super + Space`). Hihingin nito sa iyo ang pangalan ng app, ang URL ng app, at ang URL ng icon, kung hindi nito makuha ang icon mula mismo sa site. Makakakuha ka ng magagandang PNG icon para sa maraming sikat na web app sa [Dashboard Icons](https://dashboardicons.com).

Makukuha mo ito pagkatapos sa pamamagitan ng Omarchy menu (`Super + Space`). Para bigyan ito ng hotkey, o baguhin ang isa sa mga umiiral na, pumunta sa _Setup > Keyboard > Keybindings_.

Kung gusto mong mag-alis ng web app, pumunta lang sa _Remove > Web App_ sa Omarchy menu.

Dalawang bagay na dapat malaman:

- Pinakamainam na mag-log in muna sa lahat ng account mo gamit ang isang regular na browser bago gamitin ang mga web app. Hindi gumagana nang maayos ang window na walang frame sa 1Password, kaya mas madali kung naka-log in ka na.
- Kapag nasa isang web app ka, puwede mong kopyahin ang kasalukuyang URL sa clipboard gamit ang `Alt + Shift + L`.

## Ang mga web app na kasama nang naka-install

| Web app | Hotkey | Ano ito |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para sa isang bagong email) | Isang serbisyo ng email na mahusay na alternatibo para sa mga taong sawa na sa Gmail, Outlook, o Apple Mail. Gawa ito ng [37signals](https://37signals.com/), kung saan nagsimula ang Omarchy |
| HEY Calendar | `Super + Shift + C` | Ang kalendaryong kasama ng HEY |
| [Basecamp](https://basecamp.com/) | Omarchy menu | Isang serbisyo ng project management na tumutulong sa maliliit na team na kumilos nang mas mabilis, na nasa isang lugar ang lahat sa halip na halu-halo ng Trello, Slack, Asana, Notion, o kung ano pa. Gawa rin ng 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Ang pinakasikat na AI chat bot sa mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chat bot ng xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Isa sa pinakasikat na serbisyo ng pagmemensahe sa mundo. Nagbubukas ito gamit ang WhatsApp Slim extension ng Omarchy, na ginagawa itong sumunod sa tema mo at tinutupi ang listahan ng chat kapag makitid ang window |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | Omarchy menu | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para sa isang bagong post) | Kung saan unang lumalabas ang balita |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Ang pinakasikat na platform ng video sa mundo |
| [Netflix](https://www.netflix.com/) | Omarchy menu | Kasama sa mga bagong install |
| [Zoom](https://zoom.us/) | Omarchy menu | Ang pinakasikat na sistema ng video chat na ginagamit sa US. Ibinabalot ng Omarchy ang web client ng Zoom, at direktang nagbubukas dito ang mga link ng Zoom meeting. Puwedeng magdaos ng 40-minutong meeting nang walang bayad na account |
| [Discord](https://discord.com/) | Omarchy menu | Kung saan tumatambay ang karamihan sa mga komunidad ng gaming at open source, kabilang ang [sarili ng Omarchy](https://discord.gg/tXFUdasqhY) |

Isa ring web app ang [Spotify](22-commercial-apps-services.md#spotify), sa `Super + Shift + M`. Pinapalitan ng edisyong China ang mga serbisyong hindi gumagana sa mainland China ng mga lokal; tingnan ang [paglulunsad ng mga app](10-hotkeys.md#launching-apps).

## Mga Microsoft app

Piliin ang _Install > Service > Microsoft_ para idagdag ang Outlook, Word, Excel, PowerPoint, Teams, at OneDrive bilang mga web app. May sarili nitong launcher ang bawat app at direktang nagbubukas, gamit ang mga komersyal na Microsoft 365 URL at ang umiiral mong browser profile. Nagbubukas ang mga ito sa parehong mga window na walang frame tulad ng iba pang web app ng Omarchy; hindi nila ini-install ang hiwalay na Teams for Linux client.

Alisin ang bundle gamit ang _Remove > Service > Microsoft_, o alisin ang mga indibidwal na app gamit ang _Remove > Web App_. Puwede mo ring i-install lang ang mga app na gusto mo sa pamamagitan ng _Install > Web App_.

### Iba pang Microsoft cloud at work profile

Para sa isang government o sovereign cloud, i-edit ang URL sa linyang `Exec=` sa naaangkop na launcher sa ilalim ng `~/.local/share/applications/`, tulad ng `Microsoft Teams.desktop`, gamit ang URL na ibinigay ng organisasyon mo. Isulat ang anumang literal na `%` sa linyang iyon bilang `%%`. Magkakabisa ang mga pagbabago sa susunod na paglulunsad. Kapag pinatakbo mo ulit ang bundle installer, papalitan nito ang mga launcher nito ng mga default na URL.

Para manatiling hiwalay ang mga work sign-in, magdagdag ng browser data directory sa linyang `Exec=` ng bawat launcher:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Palitan ang halimbawang directory ng isang absolute path na gusto mo at gamitin ang parehong path para sa lahat ng anim na launcher para magbahagi ng mga work sign-in sa pagitan ng mga ito. Ginagamit ng mga web app ang napiling suportadong browser ng Omarchy, at bumabalik sa Chrome, pagkatapos ay Chromium, kapag hindi suportado ang default na browser.
