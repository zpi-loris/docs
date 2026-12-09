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

= Wykaz symboli, oznaczeń i akronimów
#table(
  columns: (auto, auto),
  inset: 5pt,
  align: (left, left),
  [*Akronim*], [*Definicja*],
  [*Framework*], [szkielet programistyczny do budowy aplikacji, definiujący
  jej strukturę oraz reguły działania],
  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń]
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
  [*bramka LoRaWAN*], [bramka, GW (od ang. _Gateway_)], [#lorem(20)],
  [*czujnik*], [sensor], [element elektroniczny zdolny do mierzenia warunków
  otoczenia],
  [*element wykonawczy*], [aktuator], [element elektroniczny zdolny do
  oddziaływania na otoczenie],
  [*urządzenie konćowe*], [], [urządzenie komunikujące się z bramką za pomocą
  LoRaWAN]
)

// Add bibliography and create Bibiliography section
#bibliography("bibliography.bib")


