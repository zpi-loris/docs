#import "@local/zpi_report:0.1.1": zpi_report
#show: zpi_report.with(
  title: [Bezprzewodowy system IoT do monitoringu \ parametrów środowiskowych i
    nadzoru \ upraw rolniczych  bazujących na technologii LoRa],
  acronym: "loris",
  edition: "2026",
  project-logo: image("assets/loris_logo.png", width: 2cm),
  zpi-day-logo: image("assets/zpi-day-logo.png", width: 2cm),
  affiliation: [Wydział Informatyki i Telekomunikacji, Politechnika Wrocławska],
  lang: "pl",
  abstract: [Jednym z głównych problemów nadzoru i automatyzacji upraw
    rolniczych jest ograniczona możliwość komunikacji oraz brak dostępu do
    zasilania na rozległych połaciach terenu. Problem ten można rozwiązać z
    wykorzystaniem nowoczesnych technologii, opartych na technice modulacji LoRa,
    która niewielkim kosztem energetycznym pozwala na przesyłanie danych na
    dalekie dystanse. W tym celu, wspierając się otwartym oprogramowaniem,
    wytworzyliśmy gotowy do użytku system, obejmujący swym zakresem pełną ścieżkę
    komunikacji w standardzie LoRaWAN: od urządzeń końcowych, przez bramki,
    serwer, aż po aplikację kliencką oraz jej interfejs. Efektem wytworzonego
    systemu jest udostępnienie możliwości monitorowania oraz automatyzacji na
    dużych dystansach (ok. 5 km), co pozwala na efektywniejszą kontrolę nad
    uprawami oraz oszczędność czasu i środków. System jest otwarty oraz
    agnostyczny względem urządzeń końcowych, co pozwala na jego wykorzystanie w
    rozmaitych obszarach - nie tylko w rolnictwie.],
  authors: (
    "Wojciech Burda",
    "Tomasz Gadziński",
    "Jan Kubów",
    "Karol Wołkowski",
  ),
  mentor: "dr inż. Piotr Jóźwiak",
)
#show link: underline

= Wstęp

Nadzór i automatyzacja upraw rolniczych wymagają stałego dostępu do danych z
terenu, takich jak wilgotność gleby, temperatura czy stan urządzeń
nawadniających. Pola zajmują jednak rozległe obszary, na których zwykle nie ma
ani infrastruktury sieciowej, ani zasilania. W efekcie kontrola upraw często
opiera się na osobistej inspekcji terenu, co pochłania czas i środki, a reakcja
na zmiany warunków bywa spóźniona.

Popularne technologie bezprzewodowe nie rozwiązują tego problemu w pełni. Wi-Fi
i Bluetooth mają zasięg ograniczony do kilkudziesięciu metrów, a sieci
komórkowe wymagają abonamentu i zużywają więcej energii, co utrudnia zasilanie
urządzeń z baterii lub niewielkiego panelu słonecznego. Odpowiedzią na te
ograniczenia jest modulacja LoRa, która umożliwia przesyłanie niewielkich
ilości danych na duże odległości przy bardzo niskim poborze energii. Na jej
bazie powstał protokół LoRaWAN, opisujący całą ścieżkę komunikacji: od urządzeń
końcowych, przez bramki, serwer sieciowy i aplikacyjny aż po platformę IoT.

Celem projektu było opracowanie systemu opartego na LoRaWAN i otwartym
oprogramowaniu, który:
- umożliwi monitorowanie i sterowanie urządzeniami na dystansie ok. 3 km w
  obszarze niezabudowanym, co pozwoli na automatyzację części pracy wykonywanej
  przez rolnika,
- urządzenia końcowe będą działać przy niskim zużyciu energii, co pozwoli na
  wdrożenie ich na obszarach bez zasilania sieciowego,
- będzie niezależne od typu urządzeń końcowych, co pozwoli na wykorzystanie go
  także poza rolnictwem.


= Prace związane z tematem
Dostępne na rynku systemy zdalnej rozproszonej automatyki opierają się w
większości na technologiach krótkodystansowych (np. Bluetooth LE, ZigBee) lub
energochłonnych (np. 5G, WiFi), które do działania wymagają odpowiedniej
infrastruktury i stałego źródła zasilania. Rozwiązaniem umożliwiającym
połączenie energooszczędności z długodystansowym transferem danych jest
technologia radiowa LoRa oraz oparty na niej protokół komunikacyjny LoRaWAN.
Alternatywne technologie LPWAN (ang. _Low-Power Wide-Area Network_), jak np.
NB-IoT i LTE-M wymagają stałych opłat abonamentowych, ponieważ oparte są na
sieci komórkowej. Z kolei komercyjne platformy automatyzacji dla rolnictwa (np.
_iMETOS_, _Libelium_) to rozwiązania drogie, zamknięte i skupione na pasywnej
telemetrii.

Projekt _loris_ wyróżnia się na tle istniejących rozwiązań połączeniem
niskokosztowej, otwartej architektury opartej na LoRaWAN z dwukierunkową
automatyką opartą na silniku reguł sterowanym zdarzeniami. System umożliwia
zdalne sterowanie elementami wykonawczymi, np.: jazami, śluzami, elektrozaworami
i pompami, w oparciu o zbierane dane.

== Technologie

Do budowy oprogramowania urządzeń i frameworku wykorzystano system czasu rzeczywistego Zephyr. Backend platformy
IoT zbudowano z wykorzystaniem ASP.NET Core, klienta webowego oparto na React oraz
TypeScript, a klienta CLI napisano w języku Python. Jako serwer sieciowy i aplikacyjny
LoRaWAN wybrano ChirpStack, wykorzystując typowe wdrożenie z brokerem MQTT oraz
bramką opartą na MQTT Forwarder dostarczanym przez projekt. W celu
minimalizacji czasu transmisji zdefiniowano autorski protokół oparty na
formacie Protobuf@viotti2022benchmark.

#let logos = ()
#for file in read("assets/technologies/index").trim("\n").split("\n") {
  let filename = file.split("/").at(-1)
  let label = filename.split(".").slice(0, -1).join(".")

  logos.push(
    stack(dir: ttb, spacing: 4pt)[
      #align(center + horizon)[
        #image(file, width: 100%, height: 2.5em, fit: "contain")
      ]
      #text(size: 0.8em)[
        #align(center)[#label]
      ]
    ],
  )
}

#let cols = 8

#stack(
  dir: ttb,
  ..logos
    .chunks(cols)
    .map(row => align(center)[
      #grid(
        columns: (100% / cols,) * row.len(),
        inset: (x: 1pt, y: 4pt),
        ..row,
      )
    ]),
)


== Główne założenia i ograniczenia projektowe
Protokół LoRaWAN w Europie wykorzystuje nielicencjonowane pasmo radiowe 868
MHz@lorawan_spec. Zgodnie z prawem urządzenia mogą nadawać tylko przez
1% czasu swojego działania, a przekazywanie wiadomości zwrotnych jest ograniczone
tylko do wyznaczonych okresów po transmisji urządzenia.

Założono zasięg transmisji do 3 km na terenie otwartym przy braku dostępu do
sieci energetycznej -- urządzenia końcowe mogą wykorzystywać tryby głębokiego
uśpienia oraz być przez długi czas zasilane bateryjnie.

Zależności Platformy IoT ograniczono do minimum. Założono, że istnieje na rynku
potrzeba wdrażania systemów coraz bliżej źródła danych (model _Edge
computing_). Architekturę rozwiązania w notacji C4 przedstawia
@architektura[diagram]. Nasze rozwiązanie umożliwia zintegrowanie platformy,
serwera ChirpStack oraz bramki na jednym urządzeniu fizycznym minimalizując
zależności sieciowe.

System jest otwarty i pozwala na prostą rozbudowę poprzez wytwarzanie
dodatkowych urządzeń brzegowych dostosowanych do konkretnych potrzeb
użytkowników.

#figure(
  caption: [Diagram kontenerów systemu _loris_],
  supplement: [Diagram],
  image(
    "assets/diagram_kontenerów_loris.svg",
    width: 96%,
  ),
)<architektura>

#pagebreak()
= Rezultaty

== Automatyzacje

System umożliwia automatyzowanie działania urządzeń brzegowych. Reguły
zapisywane są w języku YAML i aplikowane poprzez klienta CLI lub interfejs
webowy. Automatyzacje składają się z list wyzwalaczy, dodatkowych warunków oraz
akcji. Przykładowa reguła została przedstawiona na @automatyzacja[listingu].
Zaimplementowano szczegółową walidację która sprawdza poprawność nazw urządzeń
oraz wartości określanych przy funkcjach i czujnikach. Klient webowy dba
również o poprawność składni YAML.

#figure(
  caption: [Przykładowa reguła automatyzacji zapisana w formacie YAML],
  ```yaml
  - id: 7c1e4b2a-9d53-4f0a-b8e6-2a41c9d7f315
    name: Uruchom pompę na krytyczną wilgotność gleby
    triggers:
      - sensor:
          device: Plant monitor
          sensor: Soil moisture sensor
          crossed: 15
          top-bottom: true
    conditions:
      - time:
          after: "08:00"
          before: "20:00"
    actions:
      - device-call:
          device: Plant irigator
          function: Water pump on for n seconds
          value: 900
      - http:
          post: https://ntfy.sh/loris-demo
          text: Wilgotność gleby spadła poniżej 15%.
          headers:
            - header: Title
              value: Uruchomiono pompy
  ```,
)<automatyzacja>

=== Akcje
W ramach akcji możliwe jest uruchamianie funkcji urządzeń brzegowych
(aktuatorów), a także integracja z innymi systemami poprzez zapytania HTTP (np.
powiadomienia push HTTP). Wszystkie akcje z listy są uruchamiane jednocześnie, a
powodzenie każdej z nich jest zapisywane w dzienniku.

=== Wyzwalacze
Każdy z listy może niezależnie od innych uruchomić automatyzację. Dostępne są wyzwalacze
oparte na:
- danych z czujników ("nowa wartość", "zmiana w przedziale", "przekroczenie
  progu"),
- zmianach czasu ("o określonej godzinie").

=== Dodatkowe warunki
Możliwa jest budowa złożonej logiki biznesowej za pomocą dodatkowych
warunków. Każdy z listy musi zostać spełniony, aby automatyzacja zakończyła się
sukcesem -- uruchomieniem akcji. Dostępne są warunki oparte na:
- danych z czujników, tj. ostatnich znanych wartościach odczytów ("w przedziale", "(nie)równa $x$"),
- okresach czasu ("przed" i/lub "po" określonej godzinie, zakresy dzień/noc).

== Urządzenia końcowe
W ramach projektu wytworzony został framework do tworzenia oprogramowania dla
urządzeń końcowych zgodnego z pełnym systemem _loris_. Framework oparty jest na
systemie operacyjnym czasu rzeczywistego *Zephyr*, rozwijanego pod patronatem The
Linux Foundation.

Wybór Zephyra jako środowiska, w którym powstanie oprogramowanie urządzeń
końcowych podyktowany był wymogiem wielowątkowości oraz nadawania priorytetów
poszczególnym zadaniom (co pozwoliło na priorytetyzowanie zadań krytycznych,
szczególnie ważnych w komunikacji bezprzewodowej). Dodatkowo Zephyr oferuje
wiele gotowych modułów, które można zintegrować z własnym projektem. W ten
sposób we frameworku _loris_ wykorzystany został m.in. moduł protokołu LoRaWAN.
Istotną zaletą Zephyra jest także jego ugruntowana pozycja na rynku embedded
jako jednego z najbezpieczniejszych i najbardziej niezawodnych systemów czasu
rzeczywistego@zephyr_turns_10.

=== Framework
W trakcie pisania oprogramowania urządzeń końcowych wyspecjalizowanych dla
zastosowań rolniczych, podjęliśmy decyzję, aby wytworzyć framework, który
pozwoli na stosunkowo prostą integrację dowolnych urządzeń końcowych z pełnym
systemem _loris_. W ten sposób nasz system stał się de facto agnostyczny
względem urządzeń końcowych i zastosowań w świecie rzeczywistym, co pozwala na
jego wszechstronne wykorzystanie.

Aby zintegrować własne urządzenie z systemem _loris_ należy skorzystać z
zaledwie trzech funkcji udostępnianych przez API frameworku i wypełnić je
zgodnie z przeznaczeniem własnego urządzenia.

Na szerokości pasma całego systemu komunikacja odbywa się za pomocą Protobufa
-- bardzo _lekkiego_ formatu danych, pozwalającego na serializację
ustrukturyzowanych danych @protobuf_docs. Wywołując API, framework
automatycznie serializuje dane do typu Protobuf, po czym przesyła je dalej,
wykorzystując do tego dalekosiężną technologię radiową *LoRa* oraz protokół
LoRaWAN.

=== Przykłady urządzeń końcowych
Aby w pełni przetestować wdrożenie projektu, przygotowane zostały trzy
przykładowe jednostki końcowe. Demonstrują one najważniejsze możliwości systemu
oraz ogólny sposób integracji urządzeń z jego pozostałymi elementami. Do każdej
z nich wykonane zostały schematy elektroniczne oraz przykładowe aplikacje w
systemie Zephyr, dzięki czemu mogą również służyć jako wzorce wytwarzania
własnych urządzeń dla potencjalnych użytkowników systemu.

==== Monitor roślin
Celem tego urządzenia jest monitorowanie parametrów środowiskowych roślin, aby
na ich podstawie system mógł podejmować decyzje, jak np. automatyzacja
podlewania.

Urządzenie udostępnia dane z następujących podzespołów:
- czujnika temperatury otoczenia,
- sondy temperatury gleby,
- czujnika wilgotności gleby.

Dodatkowo, układ zapewnia poniższe elementy wykonawcze, które mogą być sterowane
przez serwer automatyzacji i służyć m.in. do alarmowania wizualnego i
dźwiękowego:
- LEDy w kolorach: zielonym, żółtym i czerwonym,
- brzęczek.

W celu zabezpieczenia urządzenia została również wytworzona obudowa w
technologii druku 3D.
#align(center)[
  #figure(caption: [Monitor roślin bez pokrywy (po lewej); w pełnej obudowie (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/monitor_bez_pokrywy.webp"), image("assets/monitor.webp"),
    )
  ]<obudowa_monitor>
]

#pagebreak()
==== Irygator roślin
Główną odpowiedzialnością tego urządzenia jest irygacja roślin za pomocą pompy
perystaltycznej w sposób zautomatyzowany przez system. Jego praca jest ściśle
powiązana z monitorem roślin -- na podstawie mierzonych przez niego warunków
środowiskowych silnik automatyzacji podejmuje decyzje o podlewaniu.

Układ udostępnia tylko stan pompy i zapewnia jedynie możliwość uruchomienia jej
na określony czas. Do urządzenia, podobnie jak w przypadku monitora, również
została zaprojektowana obudowa.

#align(center)[
  #figure(caption: [Irygotar bez pokrywy (po lewej); w pełnej obudowie (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/irygator_bez_pokrywy.webp"), image("assets/irygator.webp"),
    )
  ]<obudowa_irygatora>
]

==== Inteligentny paszownik
Prototyp inteligentnego paszownika odpowiada za dozowanie paszy lub dowolnego
innego pożywienia za pomocą silnika serwo wpiętego w mechanizm wirnika
łopatkowego. Urządzenie zostało wyposażone również w wagę, która wskazuje ile
pożywienia znajduje się na punkcie żywienia.

#align(center)[
  #figure(caption: [Paszownik z zewnątrz (po lewej); Układ elektroniczny (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/paszownik.webp", height: 35%), image("assets/paszownik_uklad.webp", height: 35%),
    )
  ]
]

== Bramka LoRaWAN
Jednym z kluczowych elementów zaprojektowanych w ramach projektu jest bramka
LoRaWAN oparta na otwartoźródłowym oprogramowaniu ChirpStack działająca na
komputerze jednopłytkowym RaspberryPi 5. Aby umożliwić pracę z technologią
radiową LoRa do komputera dołączony został moduł WM1302 firmy Seeed Studio
oparty na chipie Semtech SX1302.

Do obsługi bramki zostały wytworzone obrazy Docker oraz skrypty wdrażające, aby
umożlwić szybkie i powtarzalne uruchamianie pełnego środowiska bramki. Składa
się ono przede wszystkim z oprogramowania ChirpStack MQTT Forwarder oraz
ChirpStack Concentratord@chirpstack_docs.

Dodatkowo, w celach wdrożeniowych, została zaprojektowana i wydrukowana w
technologii 3D obudowa do komputera bramki. Autorski projekt uwzględnia potrzeby
komunikacji radiowej LoRa oraz systemu GPS wykorzystywanego przez
LoRaWAN@lorawan_spec.

#align(center)[
  #figure(caption: [Bramka bez pokrywy (po lewej); bramka w pełnej obudowie (po
    prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/bramka_bez_pokrywy.webp"), image("assets/bramka.webp"),
    )
  ]<obudowa_bramki>
]

// TODO: wymyślić lepszą nazwę
== Platforma IoT

Dostęp do funkcjonalności platformy zapewniają dwie aplikacje klienckie: interfejs
wiersza poleceń oraz graficzny interfejs webowy. Oba klienty umożliwiają
zarządzanie urządzeniami końcowymi i automatyzacjami oraz uruchamianie elementów
wykonawczych. Klient webowy zapewnia dodatkowo z poziomu przeglądarki graficzną
prezentację pomiarów w postaci wykresów.

#figure(
  ```
  usage: loris [-h] {device,devices,automations,validate,apply,users} ...

  Use this tool to communicate with the running loris client.

  positional arguments:
    {device,devices,automations,validate,apply,users}
                          Subcommand help
      device              Device submenu
      devices             List devices
      automations         List automations
      validate            Validate the automation file
      apply               Apply the automation file
      users               Users submenu

  options:
    -h, --help            show this help message and exit
  ```,
  caption: [Lista możliwości klienta CLI],
)
// TODO: tutaj można ewentualnie zamieścić ekran np. ekran aktywnych urządzeń interfejsu webowego jeśli wystarczy miejsca

#pagebreak()
= Wnioski

Zrealizowany projekt pokazał, że w oparciu o protokół LoRaWAN oraz otwarte
oprogramowanie jest możliwe utworzenie kompletnego systemu długodystansowego
monitorowania i sterowania, który obejmuje wszystkie warstwy przepływu danych: od
urządzeń końcowych, przez bramki, serwer sieciowy i aplikacyjny, aż po platformę IoT.

Za najbardziej istotne osiągnięcie zespołu uznajemy połączenie dalekiego zasięgu
z działającą w obu kierunkach automatyką bazującą na silniku reguł sterowanym
zdarzeniami. W testach w terenie otwartym uzyskano zasięg transmisji ponad 5 km,
przekraczający założony na wstępie cel odległości.
@profil_wysokosciowy[Rysunek]. przedstawia profil wysokościowy wykonanego
pomiaru ze strony #link("https://www.ve2dbe.com/rmonline_s.asp").

#align(center)[
  #figure(caption: [Profil wysokościowy pomiaru zasięgu transmisji LoRaWAN na
    odcinku $5.31 "km"$])[
    #image("assets/mapa_testy_zasiegu.jpg")
  ]<profil_wysokosciowy>
]

Zmierzono również natężenie prądu dla układu irygatora roślin. Zmiany natężenia w
czasie przedstawia wykres na @natezenie[rysunku].
#align(center)[
  #figure(caption: [Wykres natężenia prądu w czasie dla irygatora roślin])[
    #image("assets/natezenie_pradu_irygator.png", height: 22%)
  ]<natezenie>
]

Analizowany układ wykorzystuje aktuator, który ze względu na swoją specyfikę
znacząco zwiększa średnie natężenie prądu (widoczne na diagramie poziomy
powyżej 0.8 $"mA"$). Po wykluczeniu z obliczeń
okresów pracy pompy uzyskano średnie natężenie#footnote[Pomiary zostały wykonane
  dla bardzo wysokiej częstotliwości raportowania (co 30 sekund), co powoduje
  znaczące zawyżenie wyniku. Wraz ze zmniejszaniem częstotliwości,
  średnie natężenie maleje logarytmicznie i dąży do poziomu natężenia
  pobieranego przez urządzenie w trybie uśpienia.]:

#linebreak()
$ I_"śr" approx 0.0015"A" approx 1.5 "mA" $



#linebreak()
Przyjmując wykorzystanie niewielkiego akumulatora o pojemnosci $3300 "mAh"$,
przewiduje się następujący czas pracy urządzenia:

#linebreak()
$ (3300 "mAh")/(1.5 "mA") = 2200 "godzin" approx 91 "dni" approx 3 "miesięce" $
#linebreak()

Uzyskane rezultaty potwierdzają, że wytworzony system zapewnia energooszczędne
monitorowanie, sterowanie i automatyzowanie procesów na rozległych obszarach
bez dostępu do infrastruktury sieciowej i energetycznej.

= Kierunki rozwoju
W trakcie tworzeniu projektu dostrzeżono wiele możliwości na dalszy rozwój
systemu. Do najważniejszych z nich należą:
- Umożliwienie zdalnej konfiguracji urządzenia w systemie, w tym interwały
  pomiarów z sensorów, włączanie i wyłączanie poszczególnych funkcjonalności
  urządzenia.
- Integracja systemu z The Things Network.
- Integracja gotowych urządzeń brzegowych od certyfikowanych producentów z
  systemem.
- Aplikacja mobilna z platformą IoT.
- Dalszy rozwój automatyzacji o dodatkowe warunki, wyzwalacze lub akcje, w tym:
  - wyzwalacz czasowy typu CRON,
  - warunki agregujące dane z wielu pomiarów, warunki binarne AND/OR.
- Udostępnienie integracji z innymi systemami poprzez proxy MQTT
- Telemetria czasu rzeczywistego przez WebSockety

#bibliography("bibliography.bib", full: true)


