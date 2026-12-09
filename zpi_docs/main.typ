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
  [*Framework*],
  [szkielet programistyczny do budowy aplikacji, definiujący
    jej strukturę oraz reguły działania],

  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń],
  [*RTOS*], [z ang. _Real Time Operating System_ -- system czasu rzeczywistego],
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
  [*LoRa*],
  [],
  [Technika modulacji radiowej, operująca na otwartym paśmie
    868MHz. Warstwa fizyczna protokołu komunikacji LoRaWAN.],

  [*LoRaWAN*], [], [Protokół komunikacji z wykorzystaniem technologii LoRa],
  [*bramka LoRaWAN*],
  [bramka, GW (od ang. _Gateway_)],
  [Odpowiedzialna za
    propagację pakietów LoRaWAN oraz obustronną komunikację z urządzeniami
    brzegowymi i serwerem sieciowym.],

  [*Serwer sieciowy*],
  [],
  [W stosie LoRaWAN odpowiada ze deduplikację i
    odbieranie przychodzących ramek LoRaWAN],

  [*Serwer aplikacji*],
  [],
  [W stosie LoRaWAN odpowiada za szyfrowanie i odszyfrowywanie wychodzączych i
    przychodzących pakietów. Komunikuje się z serwerem sieciowym],

  [*Serwer sieciowy i aplikacyjny*],
  [Serwer ChirpStack],
  [Łączy funkcjonalność serwera sieciowego i serwera aplikacji. Oparty na otwartoźródłowym oprogramowaniu ChirpStack.],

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

Spełniając powyższe kryteria system z powodzeniem dałoby się wdrożyć na
obszarach, na których automatyzacja nie była możliwa do tej pory z powodu
warunków infrastrukturalnych. Dlatego wybrano technikę modulacji radiowej LoRa,
// #TODO: Wstawić odwołanie do testów z zasięgu
która skutecznie (co wynika z ugruntowanej wiedzy jak i indywidualnych testów)
radzi sobie z energooszczędną komunikacją dalekiego zasięgu w zróżnicowanych
warunkach.

LoRa (od ang. Long Range) swój daleki zasięg zawdzięcza modulacji z widmem
rozproszonym typu CSS, zwanym po polsku świergotowym. Ponieważ LoRa definiuje
jedynie warstwę fizyczną jako protokół komunikacyjny wykorzystano LoRaWAN.
Zapewnia on m.in. integralność dostarczonych pakietów, potwierdzenie
dostarczenia oraz szyfrowanie.

Komunikacja oraz oprogramowanie do bramki oraz serwera sieciowego i
aplikacyjnego oparte zostaną na otwartoźródłowym oprogramowaniu Chirpstack
@chirpstack_web. Pozwala to na wdrożenie gotowego do użytku rozwiązania
rozwijanego przez społeczność, zapewniającego bezpieczną i niezawodną
komunikację LoRaWAN.

Jako środowisko, w którym powstanie oprogramowanie i framework do urządzeń
brzegowych, wybrano RTOS Zephyr, rozwijany pod patronatem The Linux Foundation.
Wybór ten podyktowany został wymogiem wielowątkowości oraz nadawania
priorytetów poszczególnym zadaniom (co pozwoliło na priorytetyzowanie zadań
krytycznych, szczególnie ważnych w komunikacji bezprzewodowej). Dodatkowo
Zephyr oferuje wiele gotowych modułów, które można zintegrować z własnym
projektem, takich jak moduł LoRaWAN pozwalający na bezproblemową integrację
protokołu LoRaWAN w projekcie. Istotną zaletą Zephyra jest także jego
ugruntowana pozycja na rynku embedded jako jednego z najbezpieczniejszych i
najbardziej niezawodnych systemów czasu rzeczywistego @zephyr_turns_10.

//#TODO: Frontend i backend. Dlaczego tak a nie inaczej



#bibliography("bibliography.bib")
