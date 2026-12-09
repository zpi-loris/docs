#import "@local/zpi_docs:0.1.1": zpi_docs
#show: zpi_docs.with(
  title: "Bezprzewodowy system IoT do monitoringu parametrów środowiskowych i nadzoru upraw rolniczych bazujących na technologii LoRa ",
  authors: (
    "Wojciech Burda",
    "Tomasz Gadziński",
    "Jan Kubów",
    "Karol Wołkowski",
  ),
  keywords: (
    "rolnictwo",
    "automatyzacja",
    "Internet rzeczy",
    "energooszczędność",
  ),
  mentor: "dr inż. Piotr Jóźwiak",
  year: 2026,
)
#set cite(style: "gb-7714-2015-numeric")
#show link: underline

#let distance_km = 10;

#pdf.attach(
  "assets/api-spec.html",
  mime-type: "text/html",
  description: "Interaktywna specyfikacja API"
)

= Wykaz symboli, oznaczeń i akronimów
#table(
  columns: (auto, auto),
  inset: 5pt,
  align: (left, left),
  [*Akronim*], [*Definicja*],
  [*Framework*],
  [szkielet programistyczny do budowy aplikacji, definiujący
    jej strukturę oraz reguły działania],

  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń],
  [*RTOS*], [z ang. _Real Time Operating System_ -- system czasu rzeczywistego],
  [*Framework*], [szkielet programistyczny do budowy aplikacji, definiujący
  jej strukturę oraz reguły działania],
  [*API*], [Interfejs programistyczny udostępniany przez aplikację do
  integracji z innymi aplikacjami poprzez ustandaryzowany zestaw funkcji],
  [*REST*], [Architektura API (_RESTful API_) wykorzystująca jednorodną,
  bezstanową komunikację przy zachowaniu niezależności klienta od serwera.],
  [*Endpoint*], [Adres URL na którym API otrzymuje zapytania. Najczęściej
  przedstawiany bez prefixu składającego się z protokołu, domeny i portu],
  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń]
)

= Cel i zakres przedsięwzięcia
Celem przedsięwzięcia jest wytworzenie energooszczędnego systemu zdalnej
rozproszonej automatyki wielkoobszarowej. Głównym obszarem jego zastosowań jest
szeroko rozumiany agrobiznes.

Kluczowym elementem końcowego produktu jest umożliwienie użytkownikom
monitorowania odczytów z urządzeń końcowych oraz automatyzacji ich pracy za
pomocą zintegrowanych z nimi elementów wykonawczych. System musi również pozwalać
urządzeniom końcowym na niezawodną i długą pracę, niezależnie od dostępu do
infrastruktury sieciowej oraz energetycznej.

Zakres przedsięwzięcia obejmuje wytworzenie kompletnego systemu, na który
składają się:
- prototypy przykładowych urządzeń końcowych,
- framework do wytwarzania oprogramowania wbudowanego urządzeń końcowych,
- prototyp bramki,
- oprogramowanie serwerowe odpowiedzialne za zbieranie oraz agregację danych i
  logikę automatyzacji,
- aplikacja CLI służąca do zarządzania urządzeniami końcowymi oraz
  regułami automatyzacji,
- graficzny interfejs użytkownika służący do monitorowania pomiarów z czujników
  i konfigurowania reguł automatyzacji.

= Słownik pojęć
#table(
  columns: (auto, auto, auto),
  inset: 5pt,
  align: (left, left, left),
  [*Pojęcie*], [*Synonimy*], [*Definicja*],
  [*LoRa*],
  [],
  [Technika modulacji radiowej, operująca na otwartym paśmie
    868MHz. Warstwa fizyczna protokołu komunikacji LoRaWAN.],

  [*LoRaWAN*], [], [Protokół komunikacji z wykorzystaniem technologii LoRa],
  [*bramka LoRaWAN*],
  [bramka, GW (od ang. _Gateway_)],
  [Urządzenie odpowiedzialne za
    propagację pakietów LoRaWAN oraz obustronną komunikację z urządzeniami
    brzegowymi i serwerem sieciowym.],

  [*Serwer sieciowy*],
  [],
  [Element stosu LoRaWAN odpowiedzialny ze deduplikację i
    odbieranie przychodzących ramek LoRaWAN],

  [*Serwer aplikacji*],
  [],
  [Element w stosie LoRaWAN odpowiedzialny za szyfrowanie i odszyfrowywanie wychodzączych i
    przychodzących pakietów. Komunikuje się z serwerem sieciowym],

  [*Serwer sieciowy i aplikacyjny*],
  [Serwer ChirpStack],
  [Urządzenie łączące funkcjonalność serwera sieciowego i serwera aplikacji. Oparty na otwartoźródłowym oprogramowaniu ChirpStack.],

  [*czujnik*],
  [sensor],
  [element elektroniczny zdolny do mierzenia warunków
    otoczenia],

  [*element wykonawczy*],
  [aktuator],
  [element elektroniczny zdolny do
    oddziaływania na otoczenie],

  [*urządzenie końcowe*],
  [urządzenie brzegowe],
  [urządzenie komunikujące się z bramką za pomocą
    LoRaWAN],
)

#pagebreak()
= Założenia wstępne
Głównym ograniczeniem w planowaniu automatyzacji i monitorowania w rolnictwie jest
ograniczony dostęp do infrastruktury sieciowej i energetycznej na rozległych
połaciach terenu. Aby temu sprostać, za kluczowe kryteria w doborze technologii
uznano energooszczędność oraz daleki zasięg komunikacji bezprzewodowej urządzeń
brzegowych.

Spełniając powyższe kryteria, system z powodzeniem będzie można wdrożyć na
obszarach, na których automatyzacja nie była możliwa do tej pory z powodu
warunków infrastrukturalnych. Dlatego wybrano technikę modulacji radiowej LoRa,
// #TODO: Wstawić odwołanie do testów z zasięgu
która skutecznie radzi sobie z energooszczędną komunikacją dalekiego zasięgu w
zróżnicowanych warunkach.

LoRa (od ang. Long Range) swój daleki zasięg zawdzięcza modulacji z widmem
rozproszonym typu CSS, zwanym po polsku świergotowym. Ponieważ LoRa definiuje
jedynie warstwę fizyczną jako protokół komunikacyjny wykorzystano LoRaWAN.
Zapewnia on m.in. integralność dostarczonych pakietów, potwierdzenie
dostarczenia oraz szyfrowanie.

Do obsługi bramki oraz serwera sieciowego i aplikacyjnego wykorzystano
otwartoźródłowe oprogramowanie ChirpStack @chirpstack_web. Pozwala to na
wdrożenie gotowego do użytku rozwiązania rozwijanego przez społeczność,
zapewniającego bezpieczną i niezawodną komunikację LoRaWAN.

Jako środowisko do tworzenia oprogramowania i frameworku do urządzeń
brzegowych, wybrano RTOS Zephyr, rozwijany pod patronatem The Linux Foundation.
Wybór ten podyktowany został wymogiem wielowątkowości oraz nadawania
priorytetów poszczególnym zadaniom (co pozwoliło na priorytetyzowanie zadań
krytycznych, szczególnie ważnych w komunikacji bezprzewodowej). Dodatkowo
Zephyr oferuje wiele gotowych modułów, które można zintegrować z własnym
projektem, w tym moduł LoRaWAN, który upraszcza implementację protokołu w
oprogramowaniu urządzeń. Istotną zaletą Zephyra jest także jego ugruntowana
pozycja na rynku embedded jako jednego z najbardziej niezawodnych systemów
czasu rzeczywistego @zephyr_turns_10.

//#TODO: Frontend i backend. Dlaczego tak a nie inaczej

= Projekt produktu programowego

== Oprogramowanie serwerowe

Oprogramowanie serwerowe to monolityczna platforma IoT do agregacji danych
integrująca w sobie interfejs REST API, silnik reguł, oraz potok przetwarzania
zdarzeń zasilających automatyzacje. Aplikacja została napisana w języku C\#
wykorzystując do tego środowisko Dotnet 10, oraz framework aplikacji webowych
ASP.NET core.


=== Specyfikacja REST API

Na potrzeby dokumentacji wygenerowana została pełna specyfikacja API w
standardzie OpenAPI. Załączony #link("assets/api-spec.html")[*plik*] zawiera
statyczną stronę HTML przedstawiającą szczegóły. Poniżej znajduje się spis
wszystkich endpointów.

#let spec = json("assets/api-spec.json")
#let http-methods = ("get", "post", "put", "patch", "delete")

#let rows = ()
#for (path, methods) in spec.paths {
  for (method, details) in methods {
    if lower(method) in http-methods {
      rows.push([*#upper(method)*])
      rows.push(raw(path))
      rows.push([#details.at("summary", default: "-")])
    }
  }
}

#table(
  columns: (auto, auto, 1fr),
  inset: 7pt,
  align: (center, left, left),
  fill: (_, y) => if y == 0 { luma(235) } else if calc.odd(y) { luma(248) },
  table.header(
    [*Metoda*], [*Endpoint*], [*Opis (ang)*]
  ),
  ..rows
)

// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")
