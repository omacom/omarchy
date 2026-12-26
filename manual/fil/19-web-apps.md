# Mga Web App

Ang web app ay isang website sa sarili nitong window na walang frame, na may sarili nitong entry sa menu ng Omarchy at grid ng mga app at, kung gusto mo, sarili nitong hotkey. Parang app ang pakiramdam nito, pero browser mo ang nasa ilalim. May kasamang set ng mga ito ang Omarchy, at maaari mong idagdag ang anumang site.

## Pagdaragdag ng sarili mo

Magdagdag ng web app gamit ang _Install > Web App_ sa menu ng Omarchy (`Super + Space`). Hihingin nito sa iyo ang pangalan ng app, ang URL ng app, at ang URL ng icon, kung hindi nito makuha ang icon mula sa site mismo. Makakakuha ka ng magagandang PNG icon para sa maraming sikat na web app sa [Dashboard Icons](https://dashboardicons.com).

Mapupuntahan mo ito pagkatapos sa pamamagitan ng menu ng Omarchy (`Super + Space`). Para bigyan ito ng hotkey, o baguhin ang isa sa mga umiiral na, pumunta sa _Setup > Keyboard > Keybindings_.

Kung gusto mong mag-alis ng web app, pumunta lang sa _Remove > Web App_ sa menu ng Omarchy.

Dalawang bagay na dapat malaman:

- Pinakamainam na mag-log in sa lahat ng account mo gamit ang regular na browser bago gamitin ang mga web app. Hindi gumagana nang maayos ang window na walang frame sa 1Password, kaya mas madali kung naka-log in ka na.
- Kapag nasa web app ka, maaari mong kopyahin ang kasalukuyang URL papunta sa clipboard gamit ang `Alt + Shift + L`.

## Ang mga web app na kasamang naka-install

| Web app | Hotkey | Ano ito |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` para sa bagong email) | Isang serbisyo sa email na mahusay na alternatibo para sa mga taong sawa na sa Gmail, Outlook, o Apple Mail. Ginawa ito ng [37signals](https://37signals.com/), kung saan nagmula ang Omarchy |
| HEY Calendar | `Super + Shift + C` | Ang kalendaryong kasama ng HEY |
| [Basecamp](https://basecamp.com/) | Menu ng Omarchy | Isang serbisyo sa pamamahala ng proyekto na tumutulong sa maliliit na team na kumilos nang mas mabilis, na nasa iisang lugar ang lahat sa halip na halo-halo ng Trello, Slack, Asana, Notion, o kung ano pa man. Ginawa rin ng 37signals |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | Ang pinakasikat na AI chat bot sa mundo |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | Chat bot ng xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | Isa sa pinakasikat na serbisyo sa pagmemensahe sa mundo. Bumubukas ito gamit ang WhatsApp Slim extension ng Omarchy, na nagpapasunod dito sa tema mo at tumitiklop sa listahan ng chat kapag makitid ang window |
| Google Maps | `Super + Shift + S` | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` para sa bagong post) | Kung saan unang lumalabas ang mga balita |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | Ang pinakasikat na platform ng video sa mundo |
| [Netflix](https://www.netflix.com/) | Menu ng Omarchy | Kasama sa mga bagong install |
| [Zoom](https://zoom.us/) | Menu ng Omarchy | Ang pinakasikat na sistema ng video chat na ginagamit sa US. Binalot ng Omarchy ang web client ng Zoom, at direktang bumubukas dito ang mga link ng Zoom meeting. Maaaring magsagawa ng 40 minutong meeting nang walang bayad na account |
| [Discord](https://discord.com/) | Menu ng Omarchy | Kung saan tumatambay ang karamihan sa mga komunidad ng gaming at open source, kabilang ang [sarili ng Omarchy](https://discord.gg/tXFUdasqhY) |

Web app din ang [Spotify](22-commercial-apps-services.md#spotify), sa `Super + Shift + M`. Pinapalitan ng China edition ng mga lokal na serbisyo ang mga serbisyong hindi gumagana sa mainland China; tingnan ang [paglulunsad ng mga app](10-hotkeys.md#launching-apps).

## Mga Google app

May kasamang launcher na _Google Services_ sa menu ng Omarchy ang mga bagong install. Buksan ito at mapapalitan ito ng mga web app sa ibaba.

Piliin ang _Install > Service > Google_ para idagdag ang Gmail, Calendar, Contacts, Docs, Drive, Meet, Messages, Photos, Sheets, at Slides bilang mga web app. Alisin ang bundle gamit ang _Remove > Service > Google_, o alisin ang mga indibidwal na app gamit ang _Remove > Web App_. Iniiwan ng _Remove > Preinstalls_ ang bundle sa lugar nito.

Dalawa sa mga ito ang may hotkey, na nagbubukas sa site kahit na-install mo man o hindi ang bundle: `Super + Shift + Ctrl + G` para sa Messages at `Super + Shift + P` para sa Photos.

## Mga Microsoft app

Piliin ang _Install > Service > Microsoft_ para idagdag ang Outlook, Word, Excel, PowerPoint, Teams, at OneDrive bilang mga web app. May sarili nitong launcher ang bawat app at direktang bumubukas, gamit ang mga komersyal na Microsoft 365 URL at ang umiiral mong profile sa browser. Bumubukas ang mga ito sa parehong window na walang frame gaya ng iba pang web app ng Omarchy; hindi nila ini-install ang hiwalay na Teams for Linux client.

Alisin ang bundle gamit ang _Remove > Service > Microsoft_, o alisin ang mga indibidwal na app gamit ang _Remove > Web App_. Maaari mo ring i-install lang ang mga app na gusto mo sa pamamagitan ng _Install > Web App_.

### Iba pang Microsoft cloud at mga work profile

Para sa government o sovereign cloud, i-edit ang URL sa linyang `Exec=` sa kaugnay na launcher sa ilalim ng `~/.local/share/applications/`, gaya ng `Microsoft Teams.desktop`, gamit ang URL na ibinigay ng organisasyon mo. Isulat ang anumang literal na `%` sa linyang iyon bilang `%%`. Magkakabisa ang mga pagbabago sa susunod na paglulunsad. Kapag pinatakbo mo ulit ang installer ng bundle, papalitan nito ang mga launcher nito ng mga default na URL.

Para manatiling hiwalay ang mga pag-sign in sa trabaho, magdagdag ng directory ng data ng browser sa linyang `Exec=` ng bawat launcher:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

Palitan ang halimbawang directory ng absolute path na gusto mo at gamitin ang parehong path para sa lahat ng anim na launcher para magbahagi ang mga ito ng mga pag-sign in sa trabaho. Ginagamit ng mga web app ang napiling sinusuportahang browser ng Omarchy, at bumabalik sa Chrome, pagkatapos ay sa Chromium, kapag hindi sinusuportahan ang default na browser.
