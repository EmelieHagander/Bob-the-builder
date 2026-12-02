# Vad behöver Bob visa?

**Arbetsunderlag för mobilens gränssnitt · 1 december 2026.** Tabellerna visar föreslagen prioritet och önskade resultat i nästa prototyp. Läs en rad för den person och situation du skissar för.

## Så prioriterar vi

Bobs främsta mål är att en person utan byggkunskap kan gå från idé till genomfört bygge. Det andra är att människor med olika erfarenhet kan genomföra ett större bygge tillsammans över flera dagar. I båda resorna behöver deltagaren hitta rätt underlag vid rätt steg. Både ägaren och Bob ska kunna lägga det där. [Produktmandatet och de fem utfallen](user-stories.md#product-mandate--2026-09-24)

| Prioritet i den aktuella vyn | Vad får plats? |
| --- | --- |
| **Först** | Det personen behöver för att kunna göra rätt här och nu. För snickaren kan det vara dagens ritning och besked om att material saknas. För matansvarig är det vald lunch, antal gäster och kostbehov. |
| **Nära till hands** | Det som hjälper personen att välja eller fortsätta. Exempel är projektbyte, alternativ skiss, foton och övriga arbetsområden. På ägarens projektöversikt ligger projektbyte och beslut som väntar först. |
| **På begäran** | Fördjupning som historik, tidigare versioner och beräkningsunderlag. Om två källor ger olika mått syns skillnaden redan där beslutet tas. |

Fasen påverkar vad som lyfts fram. Ett rum hör till byggnaden och kan återkomma i flera projekt. Ett arbetsområde, som VVS, kan omfatta flera rum och ha ett annat skede än resten av projektet. Ett litet projekt kan börja med en idé och ett foto. [Begrepp](domain-dictionary.md) · [Fasernas betydelse i gränssnittet](project-phase-ui.md#2-ui-principles)

## Från användarberättelse till vy

Numren hänvisar till BOB-US i [användarberättelserna](user-stories.md). **Rita två hela flöden först.** Följ ett foto till ett genomfört och dokumenterat byggsteg. Följ en inbjudan till en bemannad byggdag med mat. Prioritera en bruten överlämning framför att finslipa ett enskilt kort.

### Från idé till färdigt bygge

| Situation | Visa först | Handling och synligt resultat |
| --- | --- | --- |
| Ägaren återkommer till flera projekt · 005, 054, 057, 059 | Igenkännbar projektbild, namn och vad som väntar. Skilj ”Bob behöver ditt val” från ”Kim mäter på lördag”. | Öppna frågan, svara och se svaret i rätt projekt. Gemensamma anslag har sin egen mottagarkrets. |
| En nybörjare börjar eller behöver mäta · 001–002, 006–008, 011, 055 | Plats för idé och foto. Vid ett saknat mått visas rummet, måttets ändpunkter och om värdet är uppskattat. | Lämna ett mått. Ägaren kan granska vem som mätte vad. Originalritningen finns kvar som egen källa. |
| Ägaren väljer vad som ska byggas · 012–019 | Nuläge och föreslagen förändring, gärna i samma vy. Visa vilket alternativ och vilka mått ritningen gäller. | Välj eller be om en ändring. Det valda förslaget går att öppna från arbetssteget. |
| Ägaren eller Bob lägger bilden där den behövs · 003–004, 035, 050–051, 056 | Aktuellt steg, underlagets syfte och version. Ägaren kan välja ett befintligt foto, lägga till ett nytt eller be Bob skapa underlag. | Deltagaren öppnar och förstorar bilden från uppgiften och kan återvända till samma steg. Efter omladdning finns kopplingen kvar. |
| Någon ska handla eller kapa · 009–010, 020–027 | Vad bygget behöver, vad som redan finns och vad som återstår att köpa. På kaplistan syns delnummer och tillhörande ritning. | Bocka av ett inköp eller en kapad del. Översikten visar vad som återstår när någon återkommer. |
| Arbetet är gjort eller verkligheten har ändrats · 036, 049–053 | Vad som faktiskt utfördes, foto, kvarvarande kontroll och berörda steg. | Rapportera resultat eller rätta ett mått. Berörda ritningar och uppgifter går att hitta, även nästa byggdag. |

### När flera bygger tillsammans

| Situation | Visa först | Handling och synligt resultat |
| --- | --- | --- |
| Ägaren bemannar en byggdag · 028–029, 032–033, 038–043, 046–047 | Vald dag, vilka som kommer, vilken kompetens som saknas och vad som kan starta. | Be någon leda ett moment. Visa skillnad mellan skickad förfrågan och bekräftad bemanning. |
| En erfaren deltagare eller ny hjälpare anländer · 030–037, 044–045, 058 | Den som har en uppgift ser var, med vem, ritning och startbesked. Den som kommer för första gången ser ett lämpligt ledigt jobb och vem som möter upp. | Deltagaren kan öppna instruktionen eller be om hjälp och sedan rapportera arbetet. Ansvarig ser vad som blev gjort. |
| Matansvarig förbereder lunch · 040, 048 | Vald byggdag och måltid, bekräftade gäster, kostbehov och återstående matinköp. | Efter återbud syns vilka portioner och inköp som behöver justeras för just den lunchen. |

## Så provar vi att det håller

Använd de fyra befintliga [användarresorna](user-stories.md#cross-epic-end-to-end-stories) för att välja vad som ska testas. Börja med två personer på varsin mobil och ge dem ett mål utan att nämna knappnamn.

1. **Testa överlämningen.** Kim får uppdraget ”lämna nya mått för toaletten nere”. Ägaren får ”visa vilket mått du skulle använda för toaletten och varför”. Följ första trycket, var någon tvekar och om ägaren kan förklara måttets ursprung efter omladdning.
2. **Byt dag och roll.** Öppna söndagens byggdag medan lördag fortfarande ligger närmast. Låt en erfaren handledare som anmält lunch lämna återbud. Kan ägaren se luckan i bemanningen, hjälparen om det finns en ersättare och matansvarig vilka söndagsportioner som påverkas? Lördagens plan ska fortfarande stämma.
3. **Prova ett avbrott.** Avbryt när ett foto har sparats men ännu inte kopplats till steget. Personen ska kunna förstå vad som lyckades, försöka igen och hitta en enda sparad bild på rätt steg.

För menyn räcker ett enkelt **trädtest**. Visa bara menynamnen och be personen hitta söndagens matinköp eller ritningen till sin uppgift. Prova sedan samma mål i den klickbara vyn. Då kan vi skilja problem med namnen från problem med bild, placering och knappar.

Anteckna per försök **klarade själv / behövde hjälp / fastnade**, första felvalet och vad nästa person faktiskt såg. Fel projekt, dag, måttkälla eller ritningsversion väger tyngre än ett extra tryck. Jämför menyförslagen när vi sett var någon tappar bort sig. [Workshopanteckningar och belagda fynd](ui-index.md#boningshuset-navigation-workshop-2026-11-30)

## Testutfall 1 december 2026

### Den valda byggdagen tappas i Bob

Vi provade två byggdagar i appkoden. Lördagen hade en deltagare, uppgiften **Mät** och ingen som behövde glutenfritt. Söndagen hade två deltagare, uppgiften **Måla** och en som behövde glutenfritt.

| Från söndagens byggdag | Vad deltagaren såg |
| --- | --- |
| Öppna byggdagen | Rätt datum och söndagens målningsuppgift. |
| Öppna **Mina uppgifter** | Lördagens mätning låg först. Söndagens målning hamnade bland övriga öppna uppgifter. |
| Öppna **Mat och allergier** | Båda dagarnas luncher syntes. Sammanfattningen visade lördagens enda gäst och räknade samtidigt in söndagens glutenfria portion. |

**Prioritera dagvalet.** Låt byggdagen följa med när någon öppnar sina uppgifter eller sin lunch. Räkna antal gäster och kostbehov från anmälningarna till just den dagen. Godkänt om söndagens två gäster och en glutenfri portion visas från söndagens byggdag, och lördagen fortfarande visar en gäst och noll glutenfria. [Byggdagens länkar](https://github.com/EmelieHagander/Bob-the-builder/blob/bfbc079e7e26aaf19892db25052ba40584ef8f6c/src/pages/EventDetail.tsx#L158-L169) · [Beräkning av kostbehov](https://github.com/EmelieHagander/Bob-the-builder/blob/bfbc079e7e26aaf19892db25052ba40584ef8f6c/src/data/databaseCore.ts#L2144-L2154)

### Vad som hände i mobilprototypen

| Försök | Utfall | Vad det betyder för gränssnittet |
| --- | --- | --- |
| Kim lämnar mått för toaletten nere. Ägaren granskar och laddar om. | Rätt rum gick att nå direkt. Ägaren såg Kims testmått och mätplats, och godkännandet låg kvar. Rumsbilden saknade ritningens namn och version. | Behåll genvägen från uppgiften. Visa vilket underlag Kim använde och låt ägaren jämföra med skissen. |
| Matansvarig prickar av en glutenfri portion. Kim byter sedan till glutenfritt. | Portionsplanen ändrades från fem vanliga och en glutenfri till fyra och två. Inköpen visade ändå **Alla varor är köpta**. | Behåll köpt antal. När behovet växer ska listan här visa **1 portion kvar att köpa**. |
| Kim lämnar återbud. Ägaren och matansvarig öppnar sina vyer. | Ägaren såg att VVS saknade ansvarig och lunchen minskade från sex till fem portioner. Kim kunde fortfarande öppna mätuppgiften som sin och skicka in en ny rapport. | Visa att ansvaret har lämnats tillbaka även hos Kim. |
| Pricka av och ångra i kaplistan, projektets inköp och den gemensamma inköpslistan. Lämna vyn och ladda om. | Samtliga tre listor behöll rätt rader och antal. | Behåll avprickningen och det synliga antalet som återstår. |
| Ägaren väljer entréförslag A, går hem och fortsätter med våningssängen. | Rätt projekt öppnades i båda fallen och entrévalet sparades. På arbetsbänken stod ändå **Granska entréförslaget**, fast raden under sa **Förslag A valt** och projektnamnet hade försvunnit. | Låt rubriken följa beslutet. Visa **Väntar på ditt val** före svaret och **Förslag A valt** efteråt. Behåll projektnamnet i båda lägena. |

### Om ett foto avbryts

Vi valde ett foto till ett byggsteg och tryckte **Spara** igen i samma dialog efter ett simulerat avbrott. Klienten gav det andra försöket ett nytt bild-id. Utfallet berodde på när avbrottet kom.

| När avbrottet kom | Efter andra trycket på Spara |
| --- | --- |
| Innan filen hade sparats | En bildfil och två bildposter. Den första posten låg kvar som ofullständig. |
| När filen redan hade sparats men innan uppladdningen hann bekräftas | Två byteidentiska filer i testlagringen. Båda försöken angav samma byggsteg. En bildpost var färdig och en stod kvar som ofullständig. |

**Prova igen så här.** Samma valda fil ska kunna sparas igen efter båda sorternas avbrott. Efter omladdning ska deltagaren hitta ett foto på rätt steg och ägaren se att uppladdningen är klar. [Formulärets sparknapp](https://github.com/EmelieHagander/Bob-the-builder/blob/bfbc079e7e26aaf19892db25052ba40584ef8f6c/src/components/ProjectImages.tsx#L60-L65) · [Hantering av bild-id](https://github.com/EmelieHagander/Bob-the-builder/blob/bfbc079e7e26aaf19892db25052ba40584ef8f6c/src/data/projectFiles.ts#L107-L130)

**Så testades det.** Mobilprototypen (`2121216`) provades i Chrome och med isolerade meny- och formulärtester. Mått, inköp och anmälningar var fiktiva. Ägare och deltagare kunde dela tillstånd i samma webbläsare. Med separat lagring såg ägaren enbart de gamla skissmåtten. Två personer på varsin telefon och deras spontana menyval återstår att prova. Prototypen har bara lördagen i matvyn. Tvådagarsfallet och fotoförsöken kördes därför separat mot Bobs klientkod (`bfbc079`) med simulerade data och lagring.

## Första projektet från foto och egna ord

**1 december 2026 · Mockup v4 · BOB-US-001 · Utfallet blev stopp efter projektskapandet.** En nybörjare vill få plats att leka i barnrummet genom att bygga en våningssäng. Hon vill visa rummet och komma igång innan hon vet vilka mått som behövs. Det här prövar första steget mot Bobs främsta mål, från idé till genomfört bygge utan förkunskaper. [Användarberättelsen och de fyra acceptanskriterierna](user-stories.md#bob-us-001--start-a-project-from-photos-and-plain-language)

| Försök i Chrome | Vad gick att se? |
| --- | --- |
| Öppna **Prova utan projekt → Skapa första projektet**. | Starten frågade ”Vad vill du bygga?”. Nästa vy hade ett enda fält, **Projektnamn**. Meningen ”Jag vill bygga en våningssäng och få plats att leka på golvet” gick att spara där. |
| Visa Bob hur rummet ser ut och be om hjälp i samma projekt. | Projektet visade sin titel, kvittensen och **Mina projekt**. Det saknades en plats för ett nulägesfoto eller ett meddelande till Bob. **Från Bob** visade de befintliga exempelprojekten. Fotovägen via registret hörde till våningssängens redan förberedda byggsteg. |
| Lämna projektet, ladda om listan och öppna det igen. | Titeln fanns kvar. Användaren kom tillbaka till samma kvittens. |

Ett foto gick aldrig att lämna i det nya projektet. Därför återstår att prova om originalet bevaras, om Bob använder bilden och målet tillsammans och om han lämnar okända mått öppna. Testet kördes i en lokal kopia av den publicerade prototypen (`800aa31`) med fiktiva projektuppgifter.

**Prioritera nästa projektsida.** Öppna det nyskapade projektet med **Vad vill du bygga?**, plats för ett nulägesfoto och **Skicka till Bob**. Vid återkomst ska idén, fotot och Bobs nästa steg ligga tillsammans. Appkoden har redan ett idéfält som öppnar ett utkast och en projektchatt som kan skicka text och bilder tillsammans. De granskades i källkod. [Projektstarten](../src/components/ProjectStart.tsx) · [Projektchatten](../src/components/AskBob.tsx)

**Godkänt vid omtest** när ägaren kan beskriva målet, skicka ett foto och öppna samma original efter omladdning. Bob ska kunna hjälpa utifrån den sparade idén och ge ett begripligt nästa steg. Om ett mått behövs ska han kunna be om just det och låta värdet stå öppet tills någon har mätt.

### Omtest i mockup v5 · US-001

I [den privata mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site) räcker ett projektnamn för att börja. Ägaren kan välja byggnad senare, skriva målet med egna ord och välja vilka foton som följer med vid **Skicka till Bob**. Foton som väljs bort finns kvar i projektets galleri. Vyn **Från Bob** visar vilket projekt som väntar på ägarens svar.

**Testat i webbläsare den 1 december 2026.** Ett namngivet våningssängsprojekt skapades utan byggnad eller mått. Idén och fotoavvalet fanns kvar efter omladdning. När provfotot valdes igen och idén skickades gick det att öppna samma original från projektet, svara på frågan om sängens placering och koppla Boningshuset i efterhand. Ett separat regressionstest kontrollerade att senare tillagda foton lämnar det skickade bildurvalet intakt. Bob visar ett exempelsvar och mockupen sparar ändringar i den egna webbläsaren.

## Nuläge och ändrat mål i samma projekt

**US-002 · Test i mockup v5, 1 december 2026 · Delvis uppfylld.** En ägare visar barnrummet för Bob. Skrivbordet står vid fönstret. Hon vill först ha våningssängen längs långväggen och ändrar sig sedan till kortväggen för att kunna öppna fönstret. Testet kördes i Chrome i en kopia av den publicerade mockupen (`c26f296`) med ett provfoto och en befintlig förslagsskiss. [Berättelse och acceptanskriterier](user-stories.md#bob-us-002--keep-current-state-separate-from-desired-state)

| Försök | Vad ägaren såg |
| --- | --- |
| Lägg in ett foto av nuläget och en ritad målbild. | Båda låg under **Nulägesfoton** vid uppladdningen. **Bifoga till Bob** gick att ändra för varje bild. Bildens syfte gick inte att ändra. |
| Beskriv både rummet och önskemålet med egna ord. | Observationen om skrivbordet och önskemålet om långväggen hamnade tillsammans under **Ditt mål**. Bob visade en exempelfråga om vad som behöver gå att öppna vid sängen. |
| Be att få sängen längs kortväggen och ladda om. | Kortväggen syntes under **Ditt svar**, medan **Ditt mål** fortfarande angav långväggen. Originalen fanns kvar och provfotot gick att öppna i galleriet. |

En separat komponentkörning med simulerad lagring gav samma bildklassning för en monteringsanvisning. Entréexemplet visade ett mönster att återanvända. Där går det att skilja befintlig veranda från streckad föreslagen ytterkant även efter ett ägarbeslut. Någon ny AI-bild genererades inte i provet. Hur en genererad skiss märks och hålls skild från utfört arbete återstår att verifiera.

**Föreslagen UI-ändring.** Behåll fri projektstart och det skickade originalmeddelandet. Låt det aktuella målet kunna ändras på projektsidan. Visa observationen under **Så ser det ut i dag** och gällande önskemål under **Det vill du göra**. Ett foto som tas för att visa rummet får nuläge som förval. På bilder och anteckningar ska ägaren kunna se och korrigera syftet, exempelvis nuläge, förslag eller bygginstruktion. Bildens syfte och vilka bilder som bifogas till Bob är oberoende val. Ett uttryckligt val av ett förslag hör till lösningsbeslutet. Det gör inte skissen till dokumentation av genomfört arbete. [Underlagens befintliga syften](media-and-steps.md#image-lifecycle-and-recovery) · [Förval utifrån var en bild läggs till](../src/components/ProjectImages.tsx)

**Godkänt vid omtest** när ägaren direkt efter återbesök kan peka ut vad som finns vid fönstret, vilken vägg som gäller nu och vilket underlag som visar förslaget. En bygginstruktion ska gå att känna igen vid sitt arbetssteg. Det första meddelandet och ursprungsfotot ska fortfarande gå att öppna.

## Omtest av US-001–003 i mockup v6

**1 december 2026.** Vi följde ett nytt våningssängsprojekt genom start, målbyte och återbesök. Alla tre UI-flöden gick att slutföra i den privata mockupen. Vi provade också den befintliga våningssängens bilder från planeringen och byggsteget. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site)

| Användarberättelse | Vad omtestet visade |
| --- | --- |
| US-001 · Börja med foto och egna ord | Det räckte med ett projektnamn. Ett fritt utkast med ett provfoto och en skiss gick att lämna och öppna igen. Ägaren valde bort skissen från meddelandet och skickade fotot. Originalet öppnades senare från **Tidigare samtal**. Skissen låg kvar i projektet. |
| US-002 · Skilj nuläget från det vi vill bygga | Skrivbordet vid fönstret syntes under **Så ser det ut i dag**. Efter ett uttryckligt byte från långvägg till kortvägg visade **Det vill du göra** kortväggen. Originalmeddelandet och det första målet fanns kvar efter omladdning. En bygginstruktion gick att spara som anteckning. Äldre projekt fick också den nya sammanfattningen när de öppnades. |
| US-003 · Hitta projektets bilder och ritningar | Biblioteket fanns före och efter första meddelandet. Bilderna visade sitt syfte. I det befintliga projektet samlades den historiska ritningen, nulägesskissen, placeringsförslaget, principritningen och sparade stegbilder. Ett original som sparats på **Förbered delarna** gick att återfinna därifrån och från projektbiblioteket efter omladdning. |

**Två beslut som fungerar tillsammans.** Bildens syfte går att ändra oberoende av vilka bilder ägaren skickar till Bob. En långväggsskiss ligger kvar bland projektets förslag när ägaren vill prova kortväggen. Historiken visar hur projektet började och projektsidan visar vad som gäller nu.

**Kontroll av husets äldre underlag.** Ett särskilt test med ”På ritningen från 1977 finns det ett fönster där” fångade en felklassning. Efter korrigering hålls den uppgiften utanför dagens observationer. Ägaren kan ändra syftet på en anteckning och redigera aktuellt mål på projektsidan.

**Så verifierades det.** Testet i Chrome och de isolerade komponenttesterna kördes mot publicerad källversion `6146fc2` med fiktiva uppgifter. Komponenttesterna jämförde originalbytes, skilde två projekt med samma namn åt och följde stegbilden in i deltagarvyn. Bobs svar och exempelskiss är lokala demonstrationer. Testet av stegkoppling gäller det befintliga byggsteget. Egna steg och arbetsområden i ett nystartat projekt, verklig AI-tolkning och synk mellan två telefoner ligger utanför omtestet.

## Bildkopplingar och äldre ritningar i mockup v7

**1 december 2026.** Vi körde om US-001–003 och provade två fall där v6 behövde ändras. Den privata mockupen använder fortfarande webbläsarens lokala lagring.

| Situation | Vad vi verifierade |
| --- | --- |
| US-003 · Samma foto behövs på två ställen i ett eget projekt | Ägaren skapade arbetsområdet **Snickeri i barnrummet** och steget **Prova sängens placering**. Från steget gick det att välja ett befintligt nulägesfoto. I biblioteket under **Används i** gick det att lägga till området och ta bort bara stegkopplingen. Efter omladdning var steget tomt och originalet gick fortfarande att öppna från området. |
| US-002 · En gammal ritning beskriver både ett fönster och en dörr | Två uppgifter i samma mening om 1977 års ritning hamnade under **Anteckningar**. En ny mening om var skrivbordet står i dag hamnade under **Så ser det ut i dag**. Hela ursprungsmeddelandet fanns kvar efter omladdning. I ett separat test av ett äldre projekt behöll en anteckning som ägaren själv hade korrigerat sin klassning. |

Båda exemplen provades i Chrome. Automatiska tester verifierade också att arbetssteg med samma namn går att skilja åt genom sitt område, att bilder stannar i rätt projekt och att det går att försöka igen efter en misslyckad sparning. De tidigare testerna för fri projektstart, ändrat mål och återbesök till bilderna gick igenom. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-004 · Rätt bild där arbetet görs

**Delvis uppfylld i mockup v7 · 1 december 2026.** Vi gav Kim uppgiften att hitta ritningen till **Förbered delarna** och öppna originalet utan att leta i projektbiblioteket. Vi följde även ett eget projekt från ägarens planering till deltagarens byggdag. [Användarberättelsen](user-stories.md#bob-us-004--show-the-right-image-where-the-work-happens)

| Försök | Utfall i mockupen |
| --- | --- |
| Öppna våningssängens instruktion utan extra foton | Ägaren såg **Ritning A** vid **Förbered delarna**. Deltagaren öppnade **Fler arbetssteg** från sin byggdag och fick beskedet **Inga bilder kopplade till steget ännu**. Ägarens guide och deltagarens bildlista använder olika underlag. |
| Öppna uppladdade stegbilder och komma tillbaka | Två uttryckligen kopplade original gick att öppna från deltagarens bildlista efter omladdning. Deras sparade innehåll stämde och återlänken ledde till rätt byggdag. |
| Återanvänd samma bild i ett eget projekt | Ägaren såg två underlag på ett plansteg och återanvände ett på nästa steg. Inget av stegen gick att nå som Kims tilldelade uppgift. Direktlänken öppnade ägarens redigerbara vy. |
| Öppna underlag från helgens tilldelade uppgifter | På lördagen visade **Mät toaletten nere** en källmärkt rumsskiss direkt, utan möjlighet att öppna originalet där. På söndagen hade **Måla barnrummet** en länk till rummets plan. Någon vald målbild visades inte vid målningsinstruktionen. |
| Simulera att ett kopplat original försvinner | Deltagaren såg fortfarande **Kopplad till steget** utan förklaring eller möjlighet att försöka igen. Det andra originalet gick att öppna. |

**Föreslagen ändring.** På **Min uppgift**, visa den bild som hör till den aktuella instruktionen intill instruktionstexten. Låt ett tryck öppna originalet och låt stängning återgå till samma instruktion. Om fler bilder behövs kan de ligga som små bildval. Behåll bildens syfte och original från projektbiblioteket. Rums- och områdesbilder kan visas sekundärt. Om originalet saknas ska det framgå vid just den bilden. Bob har redan mönstret för uppgiftens instruktion och ett separat utrymme för sammanhang i deltagarvyn. [Uppgiftsvyn](../src/pages/TaskDetail.tsx) · [Bildvalet](../src/components/GuideVisuals.tsx) · [Volontärvyn](../src/pages/VolunteerProject.tsx)

**Godkänt vid omtest** när Kim kan gå från **Min byggdag** till en tilldelad uppgift i ett eget projekt, öppna rätt original vid instruktionen och fortsätta där efter omladdning. Prova även två uppgifter som delar en bild, att en koppling tas bort från den ena och att en saknad bild kan skiljas från ett steg som aldrig haft någon bild.

**Testunderlag.** Genomgång i Chrome av ägarens och deltagarens vyer samt isolerade komponenttester mot källversion `ca69cb5`, med simulerad lokal lagring för bland annat saknad originalfil. Behörighet och synk mellan verkliga personer på olika telefoner återstår att prova.

## US-004 · Omtest från Kims byggdag

**Uppfylld i den privata mockupen · v8.** Ägaren tilldelade Kim **Prova sängens placering** på söndagen, skrev en instruktion och valde vilken av två projektbilder som skulle visas först. På Kims byggdag syntes projekt och arbetsområde vid uppgiften. Instruktionen, förslagsskissen och det mindre nulägesfotot gick att hitta direkt. Vi öppnade originalet och återkom till samma uppgift efter omladdning. I Chrome på 390 px bredd fick huvudbilden plats utan sidledsskroll.

| Omtest | Vad deltagaren såg |
| --- | --- |
| Våningssängens **Förbered delarna** | Samma **Ritning A** som i ägarens guide även utan extra foton. Uppladdade stegbilder fanns som mindre bildval. |
| Två uppgifter med samma bild | Att ta bort den ena kopplingen påverkade bara den uppgiften. Originalet kunde öppnas från den andra efter omladdning. Saknade bilddata gav ett eget besked och **Försök igen** på den berörda bilden. |
| Helgens uppgifter | På lördagen kunde Kim läsa WC-skissen i originalstorlek, panorera och stänga den på samma uppgift. Skissens källa och ungefärliga mått fanns kvar. På söndagen syntes den målbild ägaren faktiskt hade valt för målningen. Utan ett val visade uppgiften att en målbild saknades. |
| Ny dag eller återbud | En gammal länk gav ingen åtkomst till en återlämnad eller flyttad uppgifts bilder. Återanmälan återtilldelade inte uppgiften automatiskt. |

**Omfattning.** Genomgång i Chrome och komponenttester på källversion `18bd976` med lokalt sparade underlag. På 390 px bredd gick WC-ritningen från 336 till 713 px när originalstorlek valdes. Testerna jämförde originalfiler och provade avbruten sparning. Deltagarrollen är simulerad i samma webbläsare. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-005 · Fortsätta efter ett uppehåll

**Delvis uppfylld i mockup v8.** Vi lämnade två projekt, öppnade appen igen med samma lokala lagring och följde **Fortsätt** från arbetsbänken. Entrévalet, Kims godkända mått och mätplats, projektfotot samt avprickningar i inköps- och kaplistorna gick att hitta igen. [Användarberättelsen](user-stories.md#bob-us-005--return-later-without-losing-the-project-story)

| Perspektiv | Vad som hände | Föreslagen ändring |
| --- | --- | --- |
| Enkelhet | Efter kapning öppnade **Fortsätt med våningssängen** det gamla placeringsförslaget. Aktuell byggstatus fanns under **Förhandsvisa byggläget**. | Länka tillbaka till senaste relevanta arbetsläge i det projektet. Ett besök i byggguiden ska inte ensamt ändra projektets formella fas. |
| Måluppfyllelse | Efter ”Jag vet inte om fönstret går att öppna. Jag behöver mäta först.” visade Bob **Svar lämnat**. Att mätningen återstod syntes först i samtalshistoriken. Även boningshusets översikt bad om båda toalettmåtten efter att nedervåningens mått godkänts. | Visa vad som återstår utifrån sparade uppgifter. Låt ägaren rätta eller avsluta en öppen punkt. Projektets sammanfattning ska följa aktuella beslut och mått. |
| Stil och igenkänning | Exempelprojektet hade en bild på **Fortsätt**. Ett eget projekt med ett sparat nulägesfoto fick ett kort med enbart text. | Använd en igenkännbar projektbild, projektnamnet och en konkret nästa handling på befintligt kort. Behåll **Från Bob** som ingång till meddelanden i andra projekt. |

**Godkänt vid omtest** när ägaren kan återvända efter projektbyte, känna igen rätt projekt och med ett tryck öppna den påbörjade uppgiften eller den kvarstående frågan. Prova även när det saknas ett foto och när en öppen fråga hör till ett annat projekt. Verklig synk mellan telefoner och längre tids lagring återstår att verifiera.

## US-005 · Omtest av återbesöket

**Godkänt i mockup v9.** Ägaren kan byta projekt, öppna appen igen och fortsätta med ett tryck. En öppen punkt i ett annat projekt går att nå från **Från Bob**.

| När ägaren kommer tillbaka | Verifierat i omtestet |
| --- | --- |
| Våningssängens kapning pågår | **Fortsätt** och **Mina projekt** öppnade kaplistan direkt. P01 och P03 var avprickade och P02 återstod. Inköp gick också att återuppta. Ett besök i byggguiden ändrade inte projektets fas. |
| Ägaren har svarat att fönstret behöver mätas | **Kvar att göra** visade ”Mät för att se om fönstret går att öppna.” Ägaren kunde rätta, avsluta och återöppna punkten. Originalsvaret låg kvar i samtalet. Ett redan uppmätt fönster skapade ingen ny uppgift. |
| Bara toaletten nere har godkända mått | Husöversikten visade **Godkända mått nere · Fältmått saknas uppe**. Det gick att öppna det godkända måttet med källa och mätplats. |
| Ägaren växlar mellan egna projekt | **Fortsätt** använde projektets sparade originalfoto. Ett projekt utan foto visade namn och nästa handling. Projekt med samma namn behöll sina egna arbetssteg. |

**Testat** i Chrome på mobilbredd (375 px tillgänglig innehållsbredd) och i sju automatiserade återbesöksscenarier. Ett tidigare sparat v8-svar gick att återuppta och förblev avslutat efter nästa omladdning. Tidigare kontroller för US-001–004 passerade också. Mockupen sparar i samma webbläsare. Synk mellan enheter och längre tids lagring återstår att verifiera. Källversion `e572823`. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-006 · Be om underlaget som saknas

**Delvis uppfylld i mockup v9.** Som projektägare frågade vi om ett 180 cm högt skåp får plats under balken i hallen. Höjden där skåpet ska stå var okänd. Vi provade uppskattning och uppmätt värde i två separata testprojekt. Siffrorna är testdata. [Användarberättelsen](user-stories.md#bob-us-006--ask-for-missing-evidence-instead-of-guessing)

| Situation | Observerat i v9 | Vad UI:t behöver visa |
| --- | --- | --- |
| Ägaren vill veta om höjden räcker | Bob frågade vilken del av platsen ägaren ville börja med. Varken det saknade höjdmåttet eller ändpunkterna framgick. | En konkret begäran i **Nästa steg**: ”Mät från färdigt golv till balkens undersida där skåpet ska stå i hallen.” |
| Ägaren svarar ”cirka 190 cm” och anger att måttet är en gissning | **Svaret är lämnat till Bob** visades. Ingen aktiv mätfråga syntes. Bob gav inget felaktigt passformsbesked. | Behåll uppskattningen med sin källa och visa att höjden behöver mätas för att bedöma passformen. Låt frågan fortsätta synas vid återbesök. |
| Ägaren lämnar 1 845 mm med plats och ändpunkter | Svaret fanns i **Tidigare samtal** efter återbesök, medan **Så ser det ut i dag** fortfarande visade ”Nuläge saknas”. | Ta emot värdet direkt på frågan, visa det som ägarens fältmått på rätt plats och återknyt till höjdfrågan. |
| Ägaren kompletterar en öppen punkt med ett foto | Originalfilen gick att öppna i rätt projekt. Punkten saknade koppling till bilden och kunde markeras klar utan att något underlag lämnats. | Låt ägaren välja ett befintligt foto eller ta ett nytt på en fråga där en bild hjälper. En avprickning kan avsluta en påminnelse och ett mätvärde behöver en källa. |

**Det som redan fungerar.** För toaletten nere bad deltagarvyn om längd och bredd i millimeter mellan färdiga väggytor samt mätplats. En ofullständig rapport fick ett konkret felmeddelande. Den fullständiga rapporten kom till rätt rum för ägarens granskning. Toaletten uppe behöll sin tidigare status. Samma arbetssätt kan användas för en enskild fråga i ett eget projekt.

**Prioritering inför omtest.** Återanvänd **Kvar att göra**, projektets bilder och **Fortsätt** från US-003–005. Visa en primär handling för det underlag som behövs. Behåll den enkla projektstarten från US-001. En uppskattning får bära en preliminär skiss, medan beslut som kräver ett uppmätt värde förblir öppna. [Projektets fakta och källor](project-facts.md)

**Testomfattning.** Hallskåpet provades i Chrome på 375 px innehållsbredd. Ett separat beteendetest av mockupens kod prövade en bokhylla i kontoret, fotokopplingen och WC-rapporten med simulerad lokal lagring. Källversion `e572823`. Bobs svar i mockupen är lokala exempelsvar. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-006 · Omtest av saknade underlag

**Godkänt i mockup v10 för de provade mått- och fotofrågorna.** Ägaren kan gå från sitt första meddelande till en konkret begäran i **Kvar att göra**, lämna underlaget där och återvända till resultatet via **Fortsätt**.

| Prov | Resultat |
| --- | --- |
| Hallskåpet, 180 cm högt | Bob bad om höjden från färdigt golv till balkens undersida där skåpet ska stå i hallen. Ägarens tidigare uppskattning på cirka 190 cm stod kvar som uppskattning. Mätfrågan syntes på arbetsbänken. |
| Fältmått och rättelse | Ägarens 184,5 cm gav 1 845 mm i hallens nuläge med källa och ändpunkter. Skillnaden blev 45 mm på höjden. Vid rättelse till 190 cm uppskattat försvann beskedet om marginal, frågan öppnades på nytt och det tidigare måttet fanns i historiken. |
| Otillräckligt underlag | Ett foto, ett mått från ett annat rum och måttet på själva skåpet lämnade den fria höjden öppen. Kontrollfall med intervall och negativa tal gav inget passformsbesked. |
| Fönsterkarmens foto | Ett eget original kunde läggas till direkt på frågan, öppnas igen och väljas från projektets bilder. Att ta bort sista kopplingen öppnade fotofrågan på nytt. Originalet fanns kvar i galleriet. |
| Återbesök och äldre projekt | De två lokala hallskåpsprojekten från v9 gick att öppna i Chrome. Uppskattning och uppmätt värde återfick rätt status utan att ägaren behövde skriva om sitt tidigare svar. |

**Verifierat 2 december 2026.** Klicktest i Chrome med 375 px tillgänglig bredd. Kompletterande beteendetester täckte sparfel och nytt försök, originalfiler i två projekt, en vanlig påminnelse från US-005 och nedre toalettens rapport och granskning. Källversion `afad762`. Mockupen använder lokala exempelsvar och sparar i webbläsaren. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-007 · Spara mått med källa

**Delvis uppfylld i mockup v10.** En ägare kunde rätta en uppgift i hallskåpets mätfråga och hitta den tidigare enheten och källtypen igen. Två försök gav fel passformsbesked. I det ena ändrades vem som stod bakom måttet. I det andra flyttades måttet till en annan plats i rummet. [Användarberättelsen](user-stories.md#bob-us-007--store-measurements-with-provenance)

| Prov | Observerat i v10 | Prioritet inför omtest |
| --- | --- | --- |
| Leverantörens ritning anger 1 845 mm under en balk. Skåpet är 1 800 mm högt. | Svaret ”Enligt leverantörens ritning är det uppmätt till 1 845 mm från färdigt golv till balkens undersida” gav **Ägarens fältmått** och **45 mm till godo**. Ett separat prov med ”Snickaren mätte …” tillskrev också ägaren måttet. | **Först.** Bevara källan och vem som mätte. Visa en eventuell marginal från ritningen som en dokumentuppgift. Låt frågan om dagens fria höjd stå öppen tills ett fältmått för platsen finns. |
| Ägaren flyttar den tänkta placeringen från balken vid ytterdörren till balken vid fönstret i samma hall. | Måttet 1 845 mm vid dörren återanvändes vid fönstret. För ett 1 980 mm högt skåp visade Bob **135 mm saknas** trots att den platsens höjd var okänd. | **Först.** Bind måttet till objektet, platsen och ändpunkterna. Behåll mätningen vid dörren och be om höjden vid fönstret. |
| Ägaren vill spara skåpets produktbredd (600 mm), öppningens fotouppskattning (cirka 60 cm) och sedan öppningens fältmått (587 mm). | I det egna köksprojektet hamnade de två första uppgifterna under **Anteckningar** med **Syfte saknas**. Fältmåttet återfanns i **Tidigare samtal**. Efter återbesök visade projektets nuläge fortfarande **Nuläge saknas**. | Erbjud **Lägg till mått** från projektets nuläge eller arbetsområde även innan Bob frågar. Skåpet och öppningen ska ha var sin mätpost. Bara öppningens uppskattning ersätts när den mäts om. |
| En ägare ersätter en fotouppskattning med ett fältmått och återvänder. | För hallens höjd visades uppskattat och uppmätt som olika källtyper. Föregående värde och ursprunglig enhet gick att läsa under **Tidigare mått**. Vilket foto uppskattningen byggde på framgick bara av samtalet. Efter byte till en ny mätfråga i kontoret låg hallens äldre revision kvar i lagringen men syntes inte längre i historiken. | Länka historiken från själva måttet. Varje version behöver behålla sitt värde, sin enhet, sin källbeskrivning och eventuell källbild även när projektets nästa fråga ändras. |

**Samspel med tidigare beslut.** Behåll **Lämna mått** som kortaste vägen från US-006. Låt den och **Lägg till mått** använda Bobs befintliga måttregister. Det har stöd för uppmätt, enligt specifikation, uppskattat och okänt, valfri källbild och versionshistorik. Ett okänt mått har inget siffervärde. Barnrummets jämförelse mellan originalritning och fältmått visar redan båda källorna sida vid sida i mockupen. [Måttregistret](project-facts.md#canonical-records-and-history) · [Befintligt formulär på main](https://github.com/EmelieHagander/Bob-the-builder/blob/main/src/pages/ProjectFacts.tsx#L187-L201)

**Testomfattning.** Genomgång i Chrome på 375 px innehållsbredd samt kompletterande beteendetester i mockup v10, källversion `afad762`. Köks- och hallmåtten ovan är lokala testvärden. Jämförelsen med huvudappen bygger på dess kod och dokumentation.

## US-007 · Omtest av mått och källor

**Godkänt i mockup v11 för de provade flödena.** Från **Så ser det ut i dag** eller ett arbetsområde kan ägaren välja **Lägg till mått** redan innan den första frågan till Bob. **Lämna mått** på en fråga skriver till samma mätpost. Varje version behåller värde, ursprunglig enhet, källa och eventuell källbild. **Okänt** går att spara utan siffra.

| Prov | Resultat |
| --- | --- |
| Hallskåpet och leverantörens ritning | I det sparade v10-projektet visas 1 845 mm med källan **Leverantörens ritning**. Bob ber fortfarande om höjden på plats. Ett separat svar där snickaren uttryckligen mätt behåller snickaren som uppgiftslämnare. |
| Två balkar i hallen | Ett fältmått vid ytterdörren ger bara besked om skåpets höjd där. Att flytta skåpet till fönstret öppnar en egen fråga. Återgång till en säkert identifierad plats hittar dess tidigare mått. Ett äldre mått som lika gärna kan gälla endera balken finns kvar med **Mätplatsen är oklar** tills ägaren väljer rätt. |
| Köksöppningen | Skåpets 600 mm från produktbladet och öppningens fotouppskattning på 60 cm sparades som två mätposter. Ett fältmått på 587 mm uppdaterade öppningen. Under **Tidigare mått** gick det att öppna originalfotot bakom uppskattningen. Produktbredden stod kvar på 600 mm. |
| Återbesök och samtidiga ändringar | Ett områdesanknutet mått gick att spara som **Okänt**. Ett gammalt formulär eller fritextsvar från en annan flik kunde inte ge en ny balk det gamla måttet. Sparfel gav möjlighet till nytt försök. Tidigare revisioner gick att nå efter målbyte. |

**Provades 2 december 2026.** De två sparade hallprojekten, kökets register och områdets okända mått klicktestades i Chrome på mobilbredd. Kompletterande tester täckte källtilldelning, originalfiler, äldre data, samtidiga ändringar och arbetsflödena från US-001–006, inklusive barnrummets jämförelse och nedre toalettens rapport. Källversion `b152017`. Testvärdena sparas i mockupens webbläsare. [Öppna mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/)

## US-008 · Mätlista inför nästa ritning eller beräkning

**Delvis uppfylld i mockup v11.** Ägaren kan spara ett enskilt mått och återanvända det för samma mätplats. När ägaren ber om en viss ritning eller beräkning framgår det fortfarande inte vilka mått som krävs för just den leveransen, vilka som är valfria och vad som återstår. [Användarberättelsen](user-stories.md#bob-us-008--give-me-the-measurement-checklist-for-the-next-deliverable)

| Prov | Observerat i v11 |
| --- | --- |
| Hallskåp vid ytterdörren, måttsatt frontvy | Jag sparade 1 845 mm från färdigt golv till balkens undersida innan jag bad om ritningen. I frågan ”Vilka mått behöver du för det valda förslaget?” tolkades slutet av **behöver** som platsordet **över**. Bob lade till ”över du för det valda förslaget” i mätplatsen och bad mig välja den sparade höjden igen. Efter mitt val visades 45 mm till godo för det 1 800 mm höga skåpet. |
| Samma skåp och plats, byte till kaplista | Målet ändrades till kaplista. Nästa besked gällde fortfarande bara de 45 millimetrarna i höjd. I ett kompletterande prov stod nischens uppskattade bredd på 90 cm kvar i registret. Projektet visade varken om bredden behövde verifieras för leveransen eller hur många mått som återstod. |
| Entrén, valt förslag A | Under **Ritning och underlag** fanns karmbredden 980 mm och beskedet att dörrens placering behöver mätas. Ägaren kunde öppna förslaget eller be om ändring. Ritningsvyn angav inga mätpunkter och erbjöd ingen väg att lämna måttet. [Entréns ritning i mockupen](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/#entreritning) |

**Prioritering inför omtest**

1. Visa en rad på projektet och den valda ritningen, exempelvis **Förslag A · 1 mått kvar till entréritningen**. Tryck öppnar obligatoriska mått med plats och ändpunkter. Visa **Lämna mått** på den första öppna raden. Lägg valfria mått under **Bra att ha**, utanför antalet som återstår.
2. Låt varje rad använda mätposten och källan från US-007. Ett tillräckligt fältmått på rätt plats räknas direkt. En ritningsuppgift kan räcka för en produktdimension medan dagens fria öppning kan kräva en kontroll på plats. Rätta tolkningen av **behöver** och prova även en verklig platsfras som **över dörren**.
3. Spara en rad i taget och visa nästa öppna rad via **Fortsätt** vid återbesök. Vid byte av förslag, placering eller leverans bedöms behoven på nytt. När alla obligatoriska värden finns kan Bob visa **Måtten för ritningen är klara**. Ritningens egen granskning och status följer därefter sitt vanliga flöde.

**Samspel med tidigare beslut.** En primär handling i **Kvar att göra** räcker även för fler mått. Huvudappens ritningsflöde bedömer redan varje krav, dess källor och om det blockerar leveransen. Dagens projektvy för ritningsbeställningar visar blockerande luckor och länkar till projektets eller områdets måttregister. Den föreslagna listan kan använda bedömningen och öppna rätt mätpost direkt. [Underlag för ritningsbeställningar](cad-adapter.md#drawing-intake-and-complements--september-29-contract) · [Dagens projektvy på main](https://github.com/EmelieHagander/Bob-the-builder/blob/main/src/components/DrawingRequests.tsx#L22-L37)

**Testomfattning.** Klicktest i Chrome på 375 px innehållsbredd med ett eget hallprojekt och det valda entréförslaget, 2 december 2026. Kompletterande beteendetester täckte en köksritning, byte av mätplats och återbesök efter omladdning. Källversion `b152017`. Siffrorna för hallskåpet och nischen är testvärden. Huvudappens ritningsflöde granskades i kod och dokumentation.

## US-008 · Omtest av mätlistan

**Godkänt i mockup v12 för de provade leveranserna.** Projektet och entréritningen visar vad som återstår för den valda leveransen. Varje mätpunkt anger plats och ändpunkter och kan sparas separat. Arbetsbänkens **Fortsätt** återöppnar listan. **Klara mått** visar källorna och **Bra att ha** samlar de valfria måtten.

| Prov | Resultat |
| --- | --- |
| Förslag A, entréritning | Dörrkarmens dokumenterade ytterbredd på 980 mm räknades direkt. För dörrens placering visades ändpunkterna från fasadens vänstra ytterhörn sett utifrån till dörrkarmens vänstra ytterkant. En uppskattning på 310 mm lämnade en obligatorisk rad öppen. Fältmåttet 322 mm avslutade den. Uppskattningen fanns kvar i historiken och den valfria karmhöjden kunde lämnas tom. |
| Hallskåpet, frontvy | I det sparade projektet från v11 återanvändes fältmåttet 1 845 mm vid ytterdörren när ägaren frågade ”Vilka mått behöver du för det valda förslaget?”. Nischens fria bredd återstod och djupet låg under **Bra att ha**. I mobilprovet gav 892 mm uppmätt bredd klart mätunderlag för frontvyn. |
| Samma skåp, kaplista | När ägaren bad om en kaplista för samma skåp följde rätt plats och båda kända måtten med. Djup och skivtjocklek blev obligatoriska. Efter ett fältmått på 480 mm för djupet och en omladdning ledde **Fortsätt** direkt till skivtjockleken. |
| Byten och rättelser | Byte av mätplats, flera korta byten av leverans, lösningsval A/B och formulär från en gammal flik testades i modellen. Två möjliga källposter krävde ett uttryckligt val. Om ett fältmått rättades till okänt öppnades raden igen. En tillhörande uppgift eller bild kunde fortfarande följas upp separat. |

**Verifierat 2 december 2026.** Klicktest i Chrome på 375 px innehållsbredd för entrén och hallskåpet. Beteendetester omfattade även skillnaden mellan **behöver** och **över dörren**, kökets monteringsritning, en avgränsad beräkning av nettoväggyta och tidigare arbetsflöden från US-001–007. Källversion `aa08f0c`. Exemplen använder lokala testvärden. Färdiga mått avser underlaget för nästa leverans. [Öppna entréns ritning](https://bob-boningshuset-prototyp.emelie569197.chatgpt.site/#entreritning)
