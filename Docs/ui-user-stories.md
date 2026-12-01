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
