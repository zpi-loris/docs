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

#let todo(body) = align(center)[
  #rect(fill: none, stroke: red, inset: 5pt, width: 100%)[
    #text(weight: "bold", fill: red)[TODO: #body]
  ]
]

#let pad(x, width: 2) = {
  let s = str(x)
  "0" * calc.max(0, width - s.len()) + s
}


= Wykaz symboli, oznaczeń i akronimów
#table(
  columns: (auto, auto),
  inset: 5pt,
  align: (left, left),
  [*Akronim*], [*Definicja*],
  [*Framework*], [szkielet programistyczny do budowy aplikacji, definiujący
  jej strukturę oraz reguły działania],
  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń],
  [*SoC*], [z ang. _System on a Chip_ -- system na chipie],
  [*ROM*], [z ang. _Read-Only Memory_ -- pamięć tylko do odczytu],
)

= Cel i zakres przedsięwzięcia
Celem przedsięwzięcia jest wytworzenie energooszczędnego systemu zdalnej
rozproszonej automatyki umożliwiającego komunikację na odległość do
#distance_km~km#footnote[Odległość mierzona jest od urządzenia końcowego do bramki
w linii prostej.]. Głównym obszarem jego zastosowań jest szeroko rozumiany
agrobiznes.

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
- oprogramowanie serwerowe odpowiedzialne za akwizycję danych i logikę
  automatyzacji,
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
  [*bramka LoRaWAN*], [bramka, GW (od ang. _Gateway_)], [#todo[]],
  [*czujnik*], [sensor], [element elektroniczny zdolny do mierzenia warunków
  otoczenia],
  [*element wykonawczy*], [aktuator], [element elektroniczny zdolny do
  oddziaływania na otoczenie],
  [*urządzenie konćowe*], [], [urządzenie komunikujące się z bramką za pomocą
  LoRaWAN],
  [*downlink*], [wiadomość downlink], [#todo[Nie mam na to teraz pomysłu]],
  [*uplink*], [wiadomość uplink], [#todo[Nie mam na to teraz pomysłu]]
)

= Specyfikacja wymagań na produkt programowy
== Wymagania funkcjonalne
#[
  #let wf-cnt = counter("wf")

  #set enum(
    full: true,
    numbering: (..nums) => {
      let n = nums.pos()
      if n.len() == 1 {
        [*E#pad(n.first())*]
      } else {
        wf-cnt.step()
        [*E#pad(n.first())/WF#context pad(wf-cnt.get().first())* ]
      }
    },
  )
+ projektowanie i wytwarzanie urządzeń końcowych
  + Jako programista urządzeń końcowych chcę mieć możliwość wytworzenia
    urządzenia końcowego dostosowanego do potrzeb konkretnego wdrożenia.
  + Jako programista urządzeń końcowych chcę mieć możliwość dostosowania systemu
    do mojego SoC.
  + Jako programista urządzeń końcowych chcę, aby system wspierał dodanie
    dowolnych czujników do oprogramowania mojego urządzenia końcowego.
  + Jako programista urządzeń końcowych chcę odczytywać wartości z czujników z
    dowolną określoną przeze mnie częstotliwością z rozdzielczością do jednej
    sekundy.
  + Jako programista urządzeń końcowych chcę, aby system wspierał dodanie
    dowolnych elementów wykonawczych do oprogramowania mojego urządzenia
    końcowego.
  + Jako programista urządzeń końcowych chcę mieć możliwość dodania opisu do
    określonych przeze mnie sensorów oraz aktuatorów, aby ich wykorzystanie było
    prostsze dla reszty zespołu.
  + Jako programista urządzeń końcowych chcę mieć możliwość określenia jednostki
    zbieranych przeze mnie danych z czujników, aby uniknąć nieporozumień z
    resztą zespołu.
  + Jako programista urządzeń końcowych chcę mieć możliwość określenia typu
    wielkości fizycznej mierzonej przez czujnik (np. temperatura, wilgotność,
    pH), aby system mógł poprawnie kategoryzować i wizualizować odczyty.
  + Jako programista urządzeń końcowych chcę określić tryby uśpienia wspierane
    przez moje urządzenie, aby mieć kontrolę nad sposobem jego pracy.
  + Jako programista urządzeń końcowych chcę mieć dostęp do przykładowego
    oprogramowania urządzeń końcowych.
+ komunikacja
  + Jako administrator systemu chcę mieć możliwość rozszerzania zasięgu
    komunikacji poprzez rozmieszczenie dodatkowych bramek.
  + Jako administrator systemu chcę, aby nowe urządzenie końcowe po dołączeniu
    do sieci automatycznie przekazywało swoją konfigurację (dostępne sensory i
    aktuatory), aby uniknąć ręcznego wpisywania jego parametrów po
    stronie serwera.
]

== Wymagania niefunkcjonalne
#set enum(numbering: "a.")
#[
  #let wnf-cnt = counter("wnf")

  #set enum(
    full: true,
    numbering: (..nums) => {
      wnf-cnt.step()
      [*WNF#context pad(wnf-cnt.get().first())*]
    },
  )
=== Urządzenie końcowe
+ Framework do wytwarzania oprogramowania na urządzenia końcowe powinien
  wprowadzać narzut pamięci operacyjnej nie większy niż 30~KB, a pamięci
  nieulotnej nie większy niż 40~KB.
+ Oprogramowanie urządzenia końcowego wytworzone za pomocą frameworka
  uruchomione na przykładowym urządzeniu powinno zapewniać średni pobór prądu
  nie większy niż 1~mA podczas standardowej pracy urządzenia przy odczycie z
  czujników i raportowaniu co 10~minut (nie wliczając w to natężenia prądu
  podczas pracy aktuatorów).

=== Komunikacja
+ System powinien zapewniać zasięg do #distance_km km w linii prostej pomiędzy
  bramką a urządzeniem końcowym na terenie otwartym przy zachowaniu linii
  wzroku (ang. _line of sight_).
// NOTE: Potem z tego moglibyśmy to jakoś udowodnić, że spełnione:
// https://protobuf.com/efficiency/
+ Zastosowany binarny format serializacji danych powinien redukować średni
  rozmiar przesyłanych wiadomości telemetrycznych i sterujących o co najmniej
  50% względem równoważnej reprezentacji tekstowej w formacie JSON.
+ System powinien zapewniać mechanizm automatycznego ponawiania nieudanych
  transmisji typu _downlink_ maksymalnie $N$ razy w przypadku braku
  potwierdzenia odbioru ze strony urządzenia końcowego, gdzie liczba
  prób $N$ określana jest w konfiguracji wdrożeniowej systemu.
]


// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")
