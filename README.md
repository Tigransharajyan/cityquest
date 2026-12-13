# CityQuest — բացահայտիր Երևանը

**Խումբ 4 · Մոբայլ տեխնոլոգիաների կիրառում**

CityQuest-ը մոբայլ հավելված է, որն օգնում է բացահայտել Երևանի հետաքրքիր
վայրերը, ծանոթանալ դրանց պատմությանը և քաղաքը ճանաչել խաղային
առաջադրանքների միջոցով։ Հավելվածը գրված է Flutter-ով (Dart) և աշխատում է
առանց ինտերնետի. բոլոր տվյալները, լուսանկարները և տառատեսակները
ներառված են հավելվածի մեջ։

## Ֆունկցիաներ

| Էկրան | Ինչ է անում |
|---|---|
| **Վայրեր** | Բոլոր 17 վայրերի ցանկը, որոնում ըստ անվան, նկարագրության և հասցեի, ֆիլտր ըստ կատեգորիայի, «Օրվա վայրը» (ամեն օր՝ նոր վայր) |
| **Կատեգորիաներ** | 5 կատեգորիա (Հուշարձաններ, Թանգարաններ, Այգիներ, Սրբավայրեր, Մշակույթ)՝ յուրաքանչյուրի վայրերի ցանկով |
| **Վայրի էջ** | Լուսանկար, կարճ և ընդարձակ նկարագրություն, տարեթիվ, աշխատաժամ, մուտքի գին, հասցե՝ «Բացել քարտեզում» կոճակով, հետաքրքիր փաստեր, կապված առաջադրանքներ, լուսանկարի հեղինակը |
| **Ընտրյալներ** | Սրտիկով նշված վայրերը. սահեցնելով հեռացնել, «Վերադարձնել» կոճակով չեղարկել |
| **Առաջադրանքներ** | 5 երթուղի (ընդհանուր 190 միավոր)։ Յուրաքանչյուր կանգառում հարց է վայրի մասին. սխալ պատասխանից հետո հայտնվում է հուշում, ճիշտ պատասխանը բացում է հաջորդ կանգառը։ Միավորներ, մակարդակներ (Սկսնակ → Երևանի գիտակ) |
| **Հավելվածի մասին** | Օգտագործված տեխնոլոգիաները և բոլոր աղբյուրների ու հեղինակների նշումը |

Ընտրյալները և առաջադրանքների առաջընթացը պահպանվում են սարքում և չեն
կորչում հավելվածը փակելիս։

## Տեխնոլոգիաներ և գրադարաններ

| Անուն | Տարբերակ | Ինչի համար | Լիցենզիա |
|---|---|---|---|
| Flutter SDK | 3.50 | UI ֆրեյմվորք | BSD-3-Clause |
| Dart | 3.14 | Ծրագրավորման լեզու | BSD-3-Clause |
| [material_ui](https://pub.dev/packages/material_ui) | ^1.1.0 | Material Design բաղադրիչներ և հայերեն լոկալիզացիա | BSD-3-Clause |
| [provider](https://pub.dev/packages/provider) | ^6.1.6 | Վիճակի կառավարում (ChangeNotifier) | MIT |
| [shared_preferences](https://pub.dev/packages/shared_preferences) | ^2.5.6 | Ընտրյալների և միավորների պահպանում | BSD-3-Clause |
| [url_launcher](https://pub.dev/packages/url_launcher) | ^6.3.3 | Քարտեզի և հղումների բացում | BSD-3-Clause |
| [flutter_lints](https://pub.dev/packages/flutter_lints) | ^6.0.0 | Կոդի ստատիկ վերլուծություն | BSD-3-Clause |
| flutter_test | SDK | Unit և widget թեստեր | BSD-3-Clause |

## Գործարկում

Անհրաժեշտ է [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.50 կամ ավելի նոր։

```bash
flutter pub get
```

```bash
flutter run
```

Android սարքի կամ էմուլյատորի համար `flutter run`-ը ինքն է ընտրում սարքը։
Առանց սարքի կարելի է գործարկել համակարգչում (`flutter run -d linux`)
կամ բրաուզերում (`flutter run -d chrome`)։

## Թեստեր

```bash
flutter test
```

45 թեստ, որոնք ստուգում են.

- **մոդելները** (`test/models`)՝ JSON-ի ճիշտ ընթերցումը և սխալ տվյալների մերժումը;
- **տվյալների շերտը** (`test/data`)՝ ֆայլերի բեռնումը, սխալների մշակումը և
  իրական `places.json` / `quests.json` ֆայլերի ամբողջականությունը
  (յուրաքանչյուր հարցի վայրը գոյություն ունի, յուրաքանչյուր լուսանկար ունի հեղինակ և լիցենզիա);
- **տրամաբանությունը** (`test/state`)՝ որոնում, ընտրյալներ, առաջադրանքների միավորներ, մակարդակներ;
- **UI-ը** (`test/widget`)՝ ամբողջական սցենարներ. որոնում, ընտրյալներ և չեղարկում,
  առաջադրանքի անցում, բեռնման սխալ և «Կրկին փորձել»։

Կոդի վերլուծություն՝ `flutter analyze` (0 խնդիր)։

## Սխալների մշակում

- Վնասված կամ թերի JSON-ը չի «գցում» հավելվածը. ցուցադրվում է հաղորդագրություն և «Կրկին փորձել» կոճակ։
- Եթե լուսանկարը չի բացվում, ցուցադրվում է կատեգորիայի պատկերակով փոխարինող։
- Եթե սարքի հիշողությունը հասանելի չէ, հավելվածն աշխատում է ժամանակավոր հիշողությամբ։
- Պահված վնասված տվյալները անտեսվում են, հավելվածը սկսում է զրոյից։
- Եթե հղումը հնարավոր չէ բացել (չկա բրաուզեր կամ քարտեզ), ցուցադրվում է հաղորդագրություն։

## Նախագծի կառուցվածք

```
lib/
  main.dart                 մուտքի կետ. հիշողության բացում և հավելվածի գործարկում
  app.dart                  MaterialApp, թեմա, հայերեն լոկալ, provider-ներ
  core/                     ընդհանուր. տեքստեր, գույներ, թեմա, նավիգացիա, հղումներ
  models/                   տվյալների մոդելներ (Place, Quest...) և JSON ընթերցում
  data/                     տվյալների աղբյուր (assets) և պահպանում (shared_preferences)
  state/                    տրամաբանություն. կատալոգ, ընտրյալներ, առաջընթաց, ֆիլտր, մակարդակներ
  widgets/                  բազմակի օգտագործվող վիջեթներ (քարտ, նկար, սրտիկ...)
  screens/
    shell/                  ներքևի նավիգացիա և 4 ներդիր
    home/                   «Վայրեր»
    categories/             «Կատեգորիաներ» և կատեգորիայի էջ
    place_details/          վայրի էջ
    favorites/              «Ընտրյալներ»
    quests/                 «Առաջադրանքներ» և առաջադրանքի անցում
    about/                  «Հավելվածի մասին»
assets/
  data/places.json          17 վայր
  data/quests.json          5 առաջադրանք
  images/places/            լուսանկարներ (Wikimedia Commons)
  fonts/                    Noto Sans Armenian, Noto Sans
test/                       թեստեր
```

Կոդի բոլոր դասերն ու մեթոդները մեկնաբանված են անգլերեն (`@param`, `@return`)։
Հավելվածի բոլոր տեքստերը հավաքված են մեկ ֆայլում՝ `lib/core/strings.dart`։

## Աղբյուրներ և հեղինակներ

### Տեքստեր

Վայրերի նկարագրությունները և փաստերը կազմված են Վիքիպեդիայի
([hy.wikipedia.org](https://hy.wikipedia.org), [en.wikipedia.org](https://en.wikipedia.org))
հոդվածների հիման վրա (CC BY-SA 4.0) և վերաշարադրված են։ Աշխատաժամերը և
մուտքի գները կարող են փոխվել. այցելելուց առաջ ստուգեք պաշտոնական կայքերում։

### Լուսանկարներ

Բոլոր լուսանկարները վերցված են [Wikimedia Commons](https://commons.wikimedia.org)-ից։
Դրանք փոքրացված են մինչև 1280 px լայնություն, այլ փոփոխություն չունեն և
տարածվում են բնօրինակի լիցենզիայով։

| Վայր | Հեղինակ | Լիցենզիա | Աղբյուր |
|---|---|---|---|
| Հանրապետության հրապարակ | Vyacheslav Argenberg | CC BY 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Yerevan,_Republic_Square_of_Yerevan,_Armenia.jpg) |
| Հայաստանի պատմության թանգարան | Alexxx1979 | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Yerevan._Republic_Square._History_Museum_of_Armenia_P8200253_2350.jpg) |
| Օպերայի և բալետի թատրոն | Armenak Margarian | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Exterior_of_Opera_house_of_Yerevan_2019-05-16.jpg) |
| Կասկադ | Marcin Konsek | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:2014_Erywa%C5%84,_Kaskady_(03).jpg) |
| Կարապի լիճ | Armineaghayan | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Swan_lake_with_Yerevan_panorama.jpg) |
| Սիրահարների այգի | GeoO | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Lovers%27_Park,_Yerevan,_Armenia.jpg) |
| Անգլիական այգի | 23artashes | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:English_Park_of_Yerevan_05.jpg) |
| Մատենադարան | Marcin Konsek | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:2014_Erywa%C5%84,_Matenadaran_(18).jpg) |
| Մայր Հայաստան | Alexkom000 | CC BY 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:2025-05-18_Yerevan,_Mother_Armenia_Monument_1.jpg) |
| Ծիծեռնակաբերդ | Matthias Süßen | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Yerevan_Tsitsernakaberd_Armenian_Genocide_Museum_Memorial_msu-2018-3008.jpg) |
| Էրեբունի ամրոց | Marcin Konsek | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:2014_Erywa%C5%84,_Erebuni,_Ruiny_twierdzy_(02).jpg) |
| Սասունցի Դավիթ | Armenak Margarian | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:The_statue_of_David_of_Sasun_25-05-2019.jpg) |
| Սերգեյ Փարաջանովի թանգարան | Eema97 | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Sergei_Parajanov_museum,_Yerevan.jpg) |
| Սուրբ Գրիգոր Լուսավորիչ մայր տաճար | Petar Milošević | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Saint_Gregory_the_Illuminator_Cathedral,_Yerevan_(2026).jpg) |
| Կաթողիկե Սուրբ Աստվածածին | Soghomon Matevosyan | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Yerevan_Katoghike_church_(12).jpg) |
| Կապույտ մզկիթ | Petar Milošević | CC BY-SA 4.0 | [Commons](https://commons.wikimedia.org/wiki/File:Dome_of_Blue_Mosque,_Yerevan,_Armenia.jpg) |
| Վերնիսաժ | Deb Collins | CC BY 2.0 | [Commons](https://commons.wikimedia.org/wiki/File:Vernissage_market,_Yerevan.jpg) |

### Տառատեսակներ և պատկերակներ

- **Noto Sans Armenian**, **Noto Sans** — © The Noto Project Authors,
  [SIL Open Font License 1.1](https://openfontlicense.org) (լիցենզիայի տեքստը՝ `assets/fonts/OFL.txt`)։
- **Material Icons** — © Google, [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)։

### Քարտեզ

«Բացել քարտեզում» կոճակը բացում է [Google Maps](https://www.google.com/maps)-ը վայրի կոորդինատներով։
Քարտեզը հավելվածի մեջ ներառված չէ։
