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

#let todo(body) = align(center)[
  #rect(fill: none, stroke: red, inset: 5pt, width: 100%)[
    #text(weight: "bold", fill: red)[TODO: #body]
  ]
]

#let distance_km = 10;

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
#set enum(numbering: "a.")
+ *Epika 1 -- projektowanie i wytwarzanie urządzeń końcowych*
  + Jako użytkownik chcę mieć możliwość wytworzenia urządzenia końcowego
    dostosowanego do potrzeb mojego zastosowania systemu.
  + Jako użytkownik chcę mieć możliwość dostosowania systemu do mojego SoC
  + Jako użytkownik chcę, aby system wspierał dodanie dowolnych czujników do
    oprogramowania mojego urządzenia końcowego.
  + Jako użytkownik chcę odczytywać wartości z czujników z dowolną określoną
    częstotliwością.
  + Jako użytkownik chcę, aby system wspierał dodanie dowolnych elementów
    wykonawczych do oprogramowania mojego urządzenia końcowego.
  + Jako użytkownik chcę mieć możliwość dodania opisu do określonych przeze mnie
    sensorów oraz aktuatorów, aby ich wykorzystanie było prostsze dla reszty
    zespołu.
  + Jako użytkownik chcę mieć możliwość określenia jednostki zbieranych przeze
    mnie danych z czujników, aby uniknąć nieporozumień z resztą zespołu.
  + Jako użytkownik chcę określić wspierane tryby uśpienia przez moje
    urządzenie, aby mieć kontrolę nad sposobem jego pracy.
  + Jako użytkownik chcę mieć dostęp do przykładowego oprogramowania urządzeń
    końcowych.
+ *Epika 2 -- komunikacja*
  + Jako użytkownik chcę mieć możliwość rozszerzania zasięgu komunikacji poprzez
    rozmieszczenie dodatkowych bramek.

== Wymagania niefunkcjonalne
#set enum(numbering: "a.")
#todo[zastanowić się nad wymaganiami niefunkcjonalnymi jeszcze ponieważ te są
dość niemierzalne, natomiast w wielu aspektach to będzie bardzo zależało od
środowiska wprowadzeniowego -- może określić środowisko i parametry w nim
oczekiwane?]
=== Urządzenie końcowe
+ Framework do wytwarzania oprogramowania na urządzenia końcowe powinien
  wprowadzać minimalny narzut pamięciowy, aby system wspierał nawet bardzo
  ograniczone urządzenia wbudowane.
+ Framework do wytwarzania oprogramowania na urządzenia końcowe powinien
  zapewniać optymalne wykorzystanie dostępnych trybów uśpienia urządzenia, aby
  minimalizować zużycie energii.

=== Komunikacja
+ System powinien zapewniać zasięg do #distance_km km w linii prostej pomiędzy
  bramką, a urządzeniem końcowym na terenie otwartym przy zachowaniu linii
  wzroku (ang. _line of sight_).
+ Narzut komunikacyjny związany z serializacją danych ustrukturyzowanych nie
  powinien przekraczać 10% rozmiaru przesyłanej wiadomości, aby ograniczyć
  wykorzystanie używanego pasma radiowego. // TODO: zmienić 10% na coś konkretniejszego
+ System powinien zapewniać mechanizm automatycznego ponawiania nieudanych
  transmisji typu _downlink_ maksymalnie $N$ razy w przypadku braku
  potwierdzenia odbioru ze strony urządzenia końcowego, gdzie liczba
  prób $N$ określana jest w konfiguracji wdrożeniowej systemu.


// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")
