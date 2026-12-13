#import "@local/zpi_docs:0.1.1": zpi_docs
#import "@preview/merman:0.7.0": mermaid, mermaid-figure, mermaid-profile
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

#let diagrams = mermaid-profile(
  typography: (size: 18pt),
  theme: "default",
  figure: (supplement: [Diagram]),
  site-config: (layout: "shoal"),
)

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

#pdf.attach(
  "assets/api-spec.html",
  mime-type: "text/html",
  description: "Interaktywna specyfikacja API",
)

= Wykaz symboli, oznaczeń i akronimów
#table(
  columns: (auto, auto),
  inset: 5pt,
  align: (left, left),
  [*Akronim*], [*Definicja*],
  [*API*],
  [Interfejs programistyczny udostępniany przez aplikację do integracji z innymi
    aplikacjami poprzez ustandaryzowany zestaw funkcji],

  [*CLI*], [z ang. _Command Line Interface_ -- interfejs wiersza poleceń],
  [*DTO*],
  [z ang. _Data Transfer Object_ -- W obiektowych językach programowania obiekt
    przeznaczony tylko do enkapsulacji oraz przekazywania danych. Zazwyczaj nie
    zawiera żadnych metod. W wiekszości implementacji traktowany jako obiekt
    niemutowalny],

  [*Endpoint*],
  [Adres URL na którym API otrzymuje zapytania. Najczęściej przedstawiany bez
    prefixu składającego się z protokołu, domeny i portu],

  [*Framework*],
  [szkielet programistyczny do budowy aplikacji, definiujący jej
    strukturę oraz reguły działania],

  [*GPIO*],
  [z ang. _General Purpose Input/Output_ -- uniwersalne piny cyfrowe
    wejścia/wyjścia],

  [*HAT*],
  [z ang. _Hardware Attached on Top_ -- płytka rozszerzeń montowana bezpośrednio
    na układzie, np. komputerze jednopłytkowym],

  [*HTTP*], [z ang. _Hypertext Transfer Protocol_ -- protokół warstwy aplikacji],

  [*I2C*],
  [z ang. _Inter-Integrated Circuit_ -- synchroniczna magistrala szeregowa do
    komunikacji między układami scalonymi],

  [*IPC*],
  [Komunikacja między procesami (od ang. Inter-process communication). Modele
    wymiany informacji pomiędzy procesami w systemie operacyjnym],

  [*JWT*],
  [z ang. _JSON Web Token_ -- otwarty standard tworzenia podpisanych cyfrowo
    tokenów służących do przekazywania danych uwierzytelniających między klientem
    a serwerem],

  [*MRAM*],
  [z ang. _Magnetoresistive Random-Access Memory_ -- typ pamięci nieulotnej o
    dostępie swobodnym wykorzystujący tunelowy efekt magnetorezystancyjny],

  [*MVC*],
  [z ang. _Model-View-Controller_ -- wzorzec architektoniczny oparty na trzech
    elementach: modelu, widoku i kontrolerach],

  [*ORM*],
  [Mapowanie obiektowo relacyjne (od ang. Object-Relational Mapping),
    najczęściej rozumiany w kontekście narzędzia ORM wykorzystywanego w
    implementacjach integrujących bazę danych],

  [*REST*],
  [Architektura API (_RESTful API_) wykorzystująca jednorodną, bezstanową
    komunikację przy zachowaniu niezależności klienta od serwera.],

  [*ROM*], [z ang. _Read-Only Memory_ -- pamięć tylko do odczytu],
  [*RRAM*],
  [z ang. _Resistive Random-Access Memory_ -- typ pamięci nieulotnej o dostępie
    swobodnym oparta na zmianach rezystancji zawartego w niej dielektryka],

  [*RTOS*], [z ang. _Real Time Operating System_ -- system operacyjny czasu rzeczywistego],
  [*SPA*],
  [z ang. _Single Page Application_ -- aplikacja webowa ładująca jeden dokument
    HTML oraz zmieniająca treść dynamicznie bez przeładowywania całej strony],

  [*SPI*], [z ang. _Serial Peripheral Interface_ -- synchroniczny interfejs komunikacji szeregowej],
  [*SoC*], [z ang. _System on a Chip_ -- system na chipie],
  [*UART*],
  [z ang. _Universal Asynchronous Receiver-Transmitter_ -- moduł sprzętowy do
    szeregowej asynchronicznej wymiany danych między urządzeniami
    elektronicznymi],

  [*UDS*],
  [Unix Domain Socket to punkt końcowy komunikacji służący do wymiany danych
    między procesami działającymi w tym samym systemie operacyjnym typu Unix lub
    Unix-podobnym.],
)

#pagebreak()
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
- webowy interfejs użytkownika służący do monitorowania pomiarów z czujników
  i konfigurowania reguł automatyzacji.

#pagebreak()
= Słownik pojęć
#[
  #set par(justify: false)
  #table(
    columns: (1fr, 1fr, 2fr),
    inset: 5pt,
    align: (left, left, left),
    [*Pojęcie*], [*Synonimy*], [*Definicja*],
    [*ABP*],
    [],
    [z ang. _Activation By Personalization_ -- sposób aktywacji urządzeń w sieci
      LoRaWAN polegający na stałym zapisaniu kluczy sesyjnych oraz adresu
      urządzenia w jego pamięci],

    [*Aplikacja Zephyr*], [], [Program wytworzony w środowisku RTOS Zephyr],
    [*Automatyzacja*],
    [],
    [Autonomiczna i konfigurowalna logika biznesowa wyzwalana zdarzeniem w
      systemie. Pozwala na automatyzowanie procesów w sposób deterministyczny i w
      pełni audytowalny],

    [*EUI*],
    [],
    [z ang. _Extended Unique Identifier_ -- 64-bitowy (najczęściej zapisywany
      jako 16 znaków szesnastkowych) unikalny identyfikator zgodny ze standardem
      IEEE EUI-64],

    [*Hipertabela*],
    [],
    [Abstrakcja TimescaleDB zoptymalizowana pod dane szeregów czasowych,
      nałożona na standardowe tabele w relacyjnej bazie danych],

    [*LoRa*],
    [],
    [Technika modulacji radiowej, operująca na otwartym paśmie 868MHz. Warstwa
      fizyczna protokołu komunikacji LoRaWAN.],

    [*LoRaWAN*], [], [Protokół komunikacji z wykorzystaniem technologii LoRa],
    [*bramka LoRaWAN*],
    [bramka, GW (od ang. _Gateway_)],
    [Urządzenie odpowiedzialne za propagację pakietów LoRaWAN oraz obustronną
      komunikację z urządzeniami brzegowymi i serwerem sieciowym.],

    [*OTAA*], [], [z ang. _Over The Air Activation_  -- sposób zdalnej aktywacji urządzeń w sieci LoRaWAN],
    [*Oprogramowanie serwerowe*],
    [Backend],
    [Oprogramowanie serwerowe, znajdujące się po niewidocznej dla użytkownika
      stronie stosu technologicznego, odpowiedzialne za wykonywanie logiki
      biznesowej aplikacji.],

    [*Serwer aplikacji*],
    [],
    [Element w stosie LoRaWAN odpowiedzialny za szyfrowanie i odszyfrowywanie
      wychodzączych i przychodzących pakietów. Komunikuje się z serwerem
      sieciowym],

    [*Serwer ChirpStack*],
    [ChirpStack],
    [Oprogramowanie łączące funkcjonalność serwera sieciowego, serwera aplikacji
      i brokera MQTT. Oparte na otwartoźródłowym oprogramowaniu ChirpStack.],

    [*Serwer sieciowy*],
    [],
    [Element stosu LoRaWAN odpowiedzialny ze deduplikację i odbieranie
      przychodzących ramek LoRaWAN],

    [*czujnik*],
    [sensor],
    [Element elektroniczny zdolny do mierzenia warunków
      otoczenia],

    [*downlink*],
    [wiadomość downlink],
    [Wiadomość przesyłana od serwera
      aplikacji do urządzenia końcowego],

    [*element wykonawczy*],
    [aktuator],
    [Element elektroniczny zdolny do
      oddziaływania na otoczenie],

    [*ramka LoRaWAN*],
    [ramka],
    [Wiadomość przesyłana w ramach sieci LoRaWAN.
      Może być uplinkiem albo downlinkiem],

    [*uplink*],
    [wiadomość uplink],
    [Wiadomość przesyłana od urządzenia
      końcowego do serwera aplikacji],

    [*urządzenie końcowe*],
    [urządzenie brzegowe],
    [Urządzenie komunikujące się
      z bramką za pomocą LoRaWAN],
  )
]

#pagebreak()
= Stan wiedzy w obszarze przedsięwzięcia

Dostępne na rynku systemy zdalnej rozproszonej automatyki opierają się w
większości na technologiach krótkodystansowych (np. Bluetooth LE, ZigBee) lub
energochłonnych (np. 5G, WiFi), które do działania wymagają odpowiedniej
infrastruktury i stałego źródła zasilania. Rozwiązaniem umożliwiającym
połączenie energooszczędności z długodystansowym transferem danych jest
technologia radiowa LoRa oraz oparty na niej protokół komunikacyjny LoRaWAN.
Alternatywne technologie LPWAN (ang. _Low-Power Wide-Area Network_), jak np.
NB-IoT i LTE-M wymagają stałych opłat abonamentowych, ponieważ oparte są na
sieci komórkowej @compare_lpwan. Z kolei komercyjne platformy automatyzacji dla
rolnictwa (np. _iMETOS_, _Libelium_) to rozwiązania drogie, zamknięte i
skupione na pasywnej telemetrii.

LoRa to stosunkowo nowa technologia w radiokomunikacji. Warstwa fizyczna
została opracowana przez firmę Semtech, a protokół LoRaWAN sformalizowano
dopiero w 2015 roku wraz z powstaniem The LoRa Alliance @lora_book. Z tego
powodu liczba rozwiązań opartych na LoRa jest wciąż ograniczona. Wśród
rozwiązań publicznych i otwartoźródłowych największe znaczenie mają The Things
Network oraz ChirpStack, z którego skorzystano w pracy.

The Things Network (TTN) to społecznościowa sieć LoRaWAN, uruchomiona w 2015 roku w
Amsterdamie. Jej użytkownicy samodzielnie instalują bramki, które współdzielą z
innymi, dzięki czemu tworzą wspólną infrastrukturę. Za warstwę serwerową
odpowiada The Things Stack, rozwijany przez firmę The Things Industries.

ChirpStack to serwer sieciowy LoRaWAN, przeznaczony do samodzielnego
hostowania. Składa się z serwera sieciowego i aplikacyjnego (w wersji
4.0 zrealizowane jako jeden proces) oraz oprogramowania do bramki LoRaWAN
@chirpstack_web.

Projekt _loris_ wyróżnia się na tle istniejących rozwiązań połączeniem
niskokosztowej, otwartej architektury opartej na LoRaWAN z dwukierunkową
automatyką, której podstawą jest silnik reguł sterowany zdarzeniami. System
umożliwia zdalne sterowanie elementami wykonawczymi, takimi jak jazy, śluzy,
elektrozawory i pompy, w oparciu o zbierane dane. Wybór ChirpStack, a nie TTN,
wynika z potrzeby pełnej kontroli nad siecią i danymi oraz swobodnego wysyłania
poleceń do urządzeń, co jest kluczowe dla sterowania.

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
jedynie warstwę fizyczną jako protokół komunikacyjny wykorzystano
LoRaWAN@lorawan_spec. Zapewnia on m.in. integralność dostarczonych pakietów,
potwierdzenie dostarczenia oraz szyfrowanie.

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

Do wytworzenia oprogramowania serwerowego platformy IoT wybrano framework
ASP.NET Core @asp_net_web oparty na .NET 10 oraz języku C\#. Za tym wyborem
przemawiała dojrzałość środowiska, wydajność serwera webowego oraz wsparcie
wielu narzędzi i modułów. Framework dostarcza m.in.:

- Entity Framework Core (EF Core) -- natywny ORM kompatybilny z wieloma bazami
  danych,
- wbudowany kontener serwisów zapewniający wstrzykiwanie zależności z podziałem
  na singletony lub obiekty tymczasowe/powiązane z requestem,
- natywny interfejs zadań w tle, umożliwiający budowę niezależnych "procesów" w
  ramach pojedynczego procesu aplikacji.

Aby efektywnie przetwarzać dane szeregów czasowych, wykorzystano rozszerzenie
relacyjnej bazy danych PostgreSQL -- TimescaleDB. Zapewnia ono automatyczne
partycjonowanie danych w oparciu o czas oraz automatyczną konwersję starszych
danych do formatu kolumnowego utrzymując balans pomiędzy szybkością zapisu oraz
analityką dużych zbiorów danych @timescaledb_paper. Dodatkowym atutem jest
zachowanie wszystkich zalet relacyjnych baz danych oraz nałożenie abstrakcji na
zaimplementowane usprawnienia, dzięki czemu -- z punktu widzenia programisty --
nie ma widocznej różnicy pomiędzy rozszerzeniem a standardową bazą PostgreSQL.

Implementacja serwera webowego dostarczana przez framework zapewnia również
wbudowany tryb nasłuchiwania na socketach Unixowych. Dopuszczalne jest
wyspecyfikowanie wielu ścieżek nasłuchiwania (poprzez porty TCP/IP lub sockety)
z różną konfiguracją. Jest to o tyle istotna funkcjonalność, ponieważ umożliwia
zintegrowanie dwóch typów aplikacji klienckich: CLI oraz interfejsu webowego
bez konieczności budowania odrębnych interfejsów API. Dzieki tej
funkcjonalności możliwe jest zapewnienia bezpiecznej lokalnej komunikacji IPC
oraz zabezpieczonej poprzez TCP/IP w oparciu o pojedynczą implementację API.

Niezaprzeczalnie największym atutem całego środowiska .NET jest bardzo dobra
implementacja modelu asynchronicznego programowania. Środowisko dostarcza wielu
narzędzi i wzorców programowania opartych na asynchroniczności, w tym: kanały
_producent_/_konsument_, wydajne tokeny przerwań, wbudowaną pulę wątków, oraz
nacisk na nieblokujące metody praktycznie w każdej popularnej bibliotece, w tym
MQTTnet do integracji MQTT czy np. wbudowanej integracji z serwisami gRPC.

Przy testowaniu aplikacji szczególny nacisk położono na testy integracyjne z
prawdziwymi zależnościami. Wysokie pokrycie testami jednostkowymi i/lub
mockowanie zależności w większości sytuacji może ukrywać wiele błędów
wytwarzanego oprogramowania. Aby zapobiec takim sytuacjom postawiono na
bibliotekę Testcontainers, która poprzez interfejs programistyczny pozwala na
uruchamianie skonteneryzowanych zależności w trakcie testów. Dzięki takiemu
podejściu możliwe jest utworzenie na czas testów dokładnie takiego samego
środowiska jakie znajduje się w produkcji i wczesne wykrycie błędów
produkcyjnych. Zamiast powszechnie stosowanego Dockera, jako narzędzie do
konteneryzacji wybrano Podmana, w celu uruchamiania testów w trybie _rootless_
(bez dostępu do uprawnień użytkownika root), co zapewnia większe
bezpieczeństwo.

Do wytworzenia aplikacji webowej stanowiącej interfejs graficzny systemu
wykorzystano bibliotekę React @react_docs oraz język TypeScript. React jest biblioteką
umożliwiającą tworzenie przeglądarkowych interfejsów użytkownika za pomocą
szerokiej gamy komponentów i narzędzi, zapewniającą również dużą elastyczność w
ich doborze w porównaniu do frameworków webowych takich jak Angular. TypeScript
jest rozszerzeniem języka JavaScript o typowanie statyczne, co pozwala szybciej
wykrywać błędy w trakcie pisania kodu.

W trakcie projektowania aplikacji interfejsu webowego za istotne uznano płynność
działania interfejsu oraz minimalizację ruchu sieciowego. Z tych powodów
aplikację interfejsu webowego zrealizowano zgodnie z koncepcją SPA, w której
dzięki bibliotece React Router nawigacja pomiędzy ekranami odbywa się bez
przeładowania strony, a adresy URL odwzorowane zostają na poszczególne ekrany
przy zachowaniu historii przeglądarki.

Znaczna część działania interfejsu graficznego jest oparta o udostępniany stan
serwera, którego prezentacja powinna być aktualizowana w regularnych odstępach
czasu. Aby zapewnić niezawodność tego procesu zarządzania stanem skorzystano z
biblioteki TanStack Query, która zapewnia m.in.:

- buforowanie odpowiedzi na zapytania,
- obsługę stanów ładowania i błędów, w tym ponawianie nieudanych zapytań,
- aktualizacja danych w regularnych odstępach czasowych,
- unieważnianie danych po operacjach zmieniających stan.

W celu przyspieszenia prac nad interfejsem graficznym skorzystano z rozwiązań
dostarczających gotowe komponenty interfejsu. Wykorzystywana obszernie w aplikacji
biblioteka Mantine udostępnia szereg najbardziej podstawowych komponentów
wykorzystywanych w interfejsach graficznych, takich jak formularze, przyciski, okna
modalne, zakładki, czy powiadomienia. Do renderowania wykresów odczytów z sensorów
użyto biblioteki Recharts, a jako edytor tekstowy automatyzacji w formacie yaml
wewnątrz przeglądarki wykorzystano edytor CodeMirror.

#pagebreak()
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
      określonych przeze mnie sensorów oraz aktuatorów, aby ich wykorzystanie
      było prostsze dla pozostałych użytkowników systemu.
    + Jako programista urządzeń końcowych chcę mieć możliwość określenia
      jednostki zbieranych przeze mnie danych z czujników, aby uniknąć
      nieporozumień z pozostałymi użytkownikami.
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
      aktuatory), aby uniknąć ręcznego wpisywania jego parametrów po stronie
      serwera.
  + zarządzanie urządzeniami końcowymi i automatyzacjami
    + Jako administrator systemu chcę mieć możliwość zaakceptowania lub
      zignorowania urządzenia końcowego oczekującego na potwierdzenie.
    + Jako administrator systemu chcę mieć możliwość przypisania własnej
      przyjaznej nazwy urządzenia końcowego przy jego akceptacji, aby móc łatwiej
      identyfikować je spośród innych urządzeń.
    + Jako administrator systemu chcę mieć możliwość przywrócenia urządzenia
      końcowego z listy ignorowanych z powrotem do oczekujących.
    + Jako administrator systemu chcę mieć możliwość rozłączenia aktywnego
      (zaakceptowanego) urządzenia końcowego.
    + Jako administrator systemu chcę mieć możliwość uruchomienia aktuatora dla
      aktywnego urządzenia podając wartość parametru (jeśli jest dla niego
      zdefiniowany).
    + Jako administrator systemu chcę mieć możliwość określenia przy uruchamianiu
      aktuatora liczby sekund, po upływie których urządzenie końcowe powinno się
      wybudzić.
    + Jako administrator systemu chcę mieć możliwość zwalidowania poprawności
      napisanych przeze mnie automatyzacji.
    + Jako administrator systemu chcę mieć możliwość zaaplikowania napisanych
      przeze mnie automatyzacji, aby zaczęły obowiązywać w systemie.
    + Jako administrator systemu chcę mieć możliwość edycji aktualnie
      działających automatyzacji.
  + podgląd danych
    + Jako użytkownik chcę mieć możliwość wyświetlenia urządzeń aktywnych,
      oczekujących oraz ignorowanych wraz z informacjami o ich sensorach i
      aktuatorach zdefiniowanymi przez programistę urządzeń końcowych.
    + Jako użytkownik chcę mieć możliwość wyświetlania na interfejsie graficznym
      wykresów odczytów sensorów aktywnych urządzeń końcowych w czasie.
    + Jako użytkownik chcę mieć możliwość wybrania przedziału czasowego, z którego
      wyświetlane będą odczyty sensorów.
    + Jako użytkownik chcę mieć dostęp do dashboardu, na którym wyświetlane są w
      jednym miejscu wybrane przeze mnie wykresy odczytów sensorów.
    + Jako użytkownik chcę mieć możliwość wyświetlenia listy aktualnie działających
      automatyzacji wraz z ich wyzwalaczami, opcjonalnymi warunkami oraz akcjami.
    + Jako użytkownik chcę mieć możliwość wyświetlenia listy ostatnio wykonanych
      akcji w ramach automatyzacji.
  + zarządzanie użytkownikami
    + Jako administrator systemu chcę mieć możliwość utworzenia nowego konta
      użytkownika określając nazwę użytkownika, hasło oraz przypisując rolę
      administratora lub użytkownika z dostępem do podglądu danych.
    + Jako administrator systemu chcę mieć możliwość edycji nazw użytkowników oraz
      przypisanych im ról dla kont użytkowników.
    + Jako administrator systemu chcę mieć możliwość usunięcia kont innych
      użytkowników.
    + Jako użytkownik chcę mieć możliwość zmiany nazwy użytkownika i hasła
      dla swojego konta.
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

#pagebreak()
= Projekt produktu programowego

== Protokół komunikacyjny
Na potrzeby projektu opracowany został protokół komunikacyjny oparty na binarnym
mechanizmie serializacji danych strukturalnych Protobuf @protobuf_docs.

=== Dane przesyłane w ramach protokołu
Specyfikacja protokołu obejmuje:
- 2 struktury pomocnicze:
  1. *Function* -- struktura opisująca funkcję urządzenia; składa się z:
    - unikalnego dla danego urządzenia identyfikatora funkcji nadawanego w celu
      jej późniejszej identyfikacji podczas wywoływania, np. 123,
    - czytelnej dla człowieka nazwy funkcji, np. "Turn on the pump",
    - czytelnego dla człowieka opisu funkcji, np. "Turns on the
      peristaltic pump in the garden",
    - typu argumentu przyjmowanego przez funkcję; pole to może przyjmować
      jedną z pięciu wartości: `void`, `int`, `float`, `string` oraz `bool`.
  2. *Sensor* -- struktura opisująca sensor zintegrowany z urządzeniem końcowym;
    składa się z:
    - unikalnego dla danego urządzenia identyfikatora sensora, wykorzystywanego
      przy raportowaniu wartości, np. 123,
    - czytelnej dla człowieka nazwy sensora, np. "Temperature sensor",
    - czytelnego dla człowieka opisu sensora, np. "Measures the temperature
      inside the greenhouse",
    - typu danych zbieranych przez sensor; pole to może przyjmować jedną
      z czterech wartości: `int`, `float`, `string` i `bool`,
    - znaczenia wartości mierzonej przez sensor, np. `wilgotność` lub
      `temperatura`,
    - opcjonalnej jednostki mierzonych wartości.
- 2 typy wiadomości downlink:
  1. *Call* -- wywołanie funkcji na urządzeniu końcowym; składa się z:
    - identyfikatora funkcji,
    - argumentu funkcji,
    - opcjonalnego czasu (w sekundach), po którym ma nastąpić wymuszone
      wybudzenie urządzenia.
  2. *DownPing* -- wiadomość typu wyliczeniowego; może przyjmować dwie
    wartości:
    - *Hello* -- wiadomość potwierdzająca zatwierdzenie urządzenia w systemie,
    - *Disconnect* -- wiadomość informująca urządzenie o odłączeniu go od
      systemu; urządzenie następnie przechodzi ponownie w tryb łączenia.
- 3 typy wiadomości uplink:
  1. *Capabilities* -- deklaracja urządzenia końcowego dotycząca jego możliwości
    oraz nazwy; składa się z:
    - czytelnej dla człowieka nazwy urządzenia
    - listy struktur *Function*,
    - listy struktur *Sensor*.
  2. *Report* -- wiadomość raportowa zawierająca identyfikator czujnika oraz
    dokonany przez niego pomiar.
  3. *UpPing* -- wiadomość typu wyliczeniowego; może przyjąć tylko jedną
    wartość: *Hello*, która służy do powiadomienia serwera o wybudzeniu się
    urządzenia; wykorzystano typ wyliczeniowy, aby umożliwić rozbudowę systemu
    o dodatkowe komunikaty.

Wiadomości downlink oraz uplink przesyłane są w typach opakowujących o nazwach
odpowiednio *Downlink* oraz *Uplink*, aby umożliwić odbiorcy rozróżnienie
otrzymanego typu za pomocą mechanizmu `oneof`.

=== Wybór Protobuf
W projekcie wykorzystano mechanizm Protobuf ze względu na jego niezależność od
języka programowania, szerokie wsparcie w postaci bibliotek w różnych językach
oraz oszczędność transferu w porównaniu do popularnego formatu JSON.

W celu weryfikacji założeń przeprowadzono testy różnicy rozmiaru serializacji
Protobuf względem JSON (bez zbędnych białych znaków). Badanie obejmowało
serializację po $N = 100$ losowo wygenerowanych wiadomości ze wszystkich typów.
Pola tekstowe wypełniano losowymi ciągami znaków ASCII o długości w przedziale
$[1; 150]$, a dla wiadomości _Capabilities_ generowano od 1 do 5 czujników oraz
od 1 do 5 funkcji. Pola opcjonalne oraz `oneof` wybierano z równomiernym
prawdopodobieństwem.

Różnicę rozmiaru obliczano następująco:
$ Delta_S = (S_"Proto" - S_"JSON")/(S_"JSON") dot 100% $
gdzie:
- $S_"Proto"$ -- rozmiar w bajtach zserializowanej wiadomości za pomocą Protobuf
- $S_"JSON"$ -- rozmiar w bajtach wiadomości zapisanej jako JSON.

#figure(
  caption: [Testy różnicy rozmiaru serializacji Protobuf względem JSON ($N = 100$
    próbek każdego typu)],
)[
  #set par(justify: false)
  #table(
    columns: (2fr, 1fr, 1fr),
    align: (left + horizon, center, center),
    fill: (_, y) => if y == 0 { luma(215) } else if calc.odd(y) { luma(235) } else { white },

    [*Typ wiadomości*], [*Średnia różnica rozmiaru \[%\]*], [*Odchylenie standardowe \[%\]*],

    [Uplink Report], [$-66.1$], [$19.6$],
    [Uplink Capabilities], [$-32.4$], [$3.9$],
    [Uplink UpPing], [$-89.5$], [$0.0$],
    [Downlink Call], [$-68.2$], [$18.9$],
    [Downlink DownPing], [$-90.6$], [$0.6$],
    [*Podsumowanie*], [*$-69.3$*], [*$24.4$*],
  )
]

Średnia redukcja rozmiaru dla wszystkich typów wiadomości wyniosła $69.3%$, co
spełnia wymaganie niefunkcjonalne dotyczące redukcji narzutu przez wybrany
format serializacji danych.

#pdf.attach(
  "assets/protobuf_benchmark_audit.json",
  mime-type: "application/json",
  description: "Plik opisujący środowisko oraz dokumentujący testy serializacji
  Protobuf",
)

Do niniejszego dokumentu załączony został plik `protobuf_benchmark_audit.json`,
który zawiera dokładny opis środowiska wykonywanych testów oraz listę wszystkich
wygenerowanych wiadomości.

=== Przebieg komunikacji
Urządzenia końcowe mogą pracować w jednym z dwóch trybów:
1. _tryb łączenia_ -- urządzenie cyklicznie nadaje uplink _Capabilities_ z
  interwałem określonym przez programistę, oczekując na przyjęcie do systemu,
2. _tryb standardowy_ -- podstawowy tryb pracy urządzenia, w którym regularnie
  przesyła uplinki _Report_ oraz odbiera downlinki. Wymuszone wybudzenia
  wykonywane są w ramach tego trybu.


Na poniższych diagramach przyjęto następujące oznaczenia:
- _X::Y_ -- wartość _Y_ wiadomości typu wyliczeniowego _X_,
- $J$ -- interwał prób dołączenia do systemu,
- $R_i$ -- interwał raportowania czujnika $i$ określany przez programistę
  urządzenia.

W celu czytelniejszego przekazania głównych założeń protokołu, na poniższych
diagramach sekwencji:
- pominięto opóźnienia w dostarczaniu downlinków względem ich przekazania z
  Platformy IoT do Serwera ChirpStack#footnote[Zgodnie ze specyfikacją LoRaWAN
    @lorawan_spec, urządzenia klasy A odbierają downlinki wyłącznie w oknach
    odbiorczych otwieranych po własnym uplinku, a urządzenia klasy B dodatkowo w
    regularnie otwieranych oknach odbiorczych. Downlink przekazany przez platformę
    IoT do Serwera ChirpStack oczekuje więc na najbliższe okno odbiorcze, co
    pozwala urządzeniom ograniczać zużycie energii kosztem opóźnienia
    komunikacji.]\;
- założono, że wszystkie wiadomości są dostarczane, a obsługę ich utraty, w tym
  ponawianie downlinków, pominięto.

==== Dołączenie urządzenia do systemu
Urządzenie, które nie jest zaakceptowane w systemie, pracuje w trybie łączenia.
Proces dołączenia urządzenia został przedstawiony na
@diagram_dolaczania[diagramie]. Poniższa procedura występuje w warstwie
aplikacji i następuje po dołączeniu do sieci LoRaWAN.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji procesu dołączania urządzenia do systemu],
  height: 90%,
  ```
      sequenceDiagram
          participant Dev as Urządzenie końcowe
          participant CS as Serwer ChirpStack
          participant IoT as Platforma IoT
          actor Op as Operator

          loop Co J sekund
            Dev->>CS: Capabilities
            CS->>IoT: Capabilities
            IoT->>IoT: Buforowanie Capabilities

            alt Zatwierdzenie urządzenia
                Op->>IoT: Zatwierdzenie urządzenia
                IoT->>IoT: Zapis urządzenia wraz z jego możliwościami
                IoT->>CS: Zakolejkowanie DownPing::Hello
                CS->>Dev: DownPing::Hello
                Dev->>Dev: Przejście w tryb standardowy
                Note over Dev,IoT: Zakończenie procesu łączenia
            else Zignorowanie urządzenia
                Op->>IoT: Zignorowanie urządzenia
                IoT->>IoT: Oznaczenie urządzenia jako ignorowanego
                loop Każda kolejna transmisja
                    Dev->>CS: Capabilities
                    CS->>IoT: Capabilities
                    IoT->>IoT: Zignorowanie otrzymanej wiadomości

                    break Cofnięcie decyzji o ignorowaniu
                      Op->>IoT: Cofnięcie ignorowania urządzenia
                      IoT->>IoT: Cofnięcie oznaczenia urządzenia jako ignorowanego
                      Note over Dev,IoT: Powrót do początku procesu dołączania
                    end
                end
            else Brak decyzji operatora
              Note over Dev: Oczekiwanie na kolejną transmisję
            end
          end
  ```,
)<diagram_dolaczania>

==== Standardowa praca urządzenia
Po dołączeniu urządzenia do systemu przechodzi ono w standardowy tryb pracy,
którego przebieg został przedstawiony na @diagram_standardowego[diagramie].

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji pracy urządzenia w trybie standardowym],
  width: 100%,
  ```
  sequenceDiagram
      participant Dev as Urządzenie końcowe
      participant CS as Serwer ChirpStack
      participant IoT as Platforma IoT
      actor Op as Operator / Silnik automatyzacji

      Note over Dev: Urządzenie jest<br/>w trybie standardowym

      par Raportowanie
          loop Dla każdego czujnika i, co Ri sekund
              Dev->>CS: Report
              CS->>IoT: Report
              IoT->>IoT: Zapis odczytu, aktualizacja stanu<br/>i wyzwolenie automatyzacji
          end
      and
          loop Zlecanie downlinków
              opt Wywołanie funkcji
                  Op->>IoT: Wywołanie funkcji
                  IoT->>CS: Zakolejkowanie Call
                  CS->>Dev: Call
                  Dev->>Dev: Wykonanie funkcji
                  opt Podano czas do wybudzenia
                      Note over Dev,IoT: Przejście do procesu wymuszonego wybudzenia
                  end
              end
              opt Odłączenie urządzenia
                  Op->>IoT: Żądanie odłączenia urządzenia
                  IoT->>IoT: Odłączenie urządzenia
                  IoT->>CS: Zakolejkowanie DownPing::Disconnect
                  CS->>Dev: DownPing::Disconnect
                  Dev->>Dev: Przejście w tryb łączenia
                  Note over Dev,IoT: Przejście do procesu dołączania
              end
          end
      end
  ```,
)<diagram_standardowego>

==== Wymuszone wybudzenie
Podczas wywoływania funkcji operator może określić czas (w sekundach), po którym
ma nastąpić wymuszone wybudzenie urządzenia. Jego przebieg -- od zaplanowania do
zakończenia -- został przedstawiony na @diagram_wybudzenia[diagramie].


// NOTE: ogólnie to mermaid nie ma takiego UML-owego pokazania upływu czasu i
// nie wiem co z tym zrobić. Dałem ten upływ po prostu jako notkę, wydaje mi się
// to wystarczająco czytelne
#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji wymuszonego wybudzenia urządzenia],
  width: 80%,
  ```
  sequenceDiagram
      participant Dev as Urządzenie końcowe
      participant CS as Serwer ChirpStack
      participant IoT as Platforma IoT

      Note over Dev: W trybie standardowym odebrano downlink Call<br/> z czasem wymuszonego wybudzenia T
      Dev->>Dev: Zaplanowanie wybudzenia za T s
      Dev->>Dev: Przejście w tryb uśpienia

      Note over Dev: Urządzenie jest w trybie<br/> uśpienia przez T s

      Dev->>CS: UpPing::Hello
      CS->>IoT: UpPing::Hello
      IoT->>IoT: Aktualizacja stanu urządzenia
      CS->>CS: Sprawdzenie kolejki downlinków

      opt Kolejka zawiera min. 1 downlink
        CS->>Dev: Downlink
        Dev->>Dev: Przetworzenie downlinka<br/>zgodnie z jego typem
      end

      Note over Dev,IoT: Powrót do standardowego procesu pracy
  ```,
)<diagram_wybudzenia>

#pagebreak()
== Platforma IoT

We wdrożonym systemie użytkownik końcowy ma możliwość interakcji z urządzeniami
oraz dostęp do odczytów ich danych środowiskowych dzięki platformie IoT. Jej
rola sprowadza się do realizacji logiki biznesowej, agregacji danych,
przetwarzania automatyzacji oraz prezentacji. Na całość składa się kilka
elementów realizujących wyodrębnione zadania. Za warstwę prezentacji
odpowiedzialne są dwa rodzaje aplikacji klienckich: aplikacja wiersza poleceń
oraz aplikacja webowa. Za warstwę logiki biznesowej odpowiada oprogramowanie
serwerowe, które jest ściśle zintegrowane z serwisem bazodanowym.


#let platform-context-source = ```mermaid
C4Context

    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System(iot, "Platforma IoT", "Agreguje, przetwarza i udostępnia dane z urządzeń. Dostępna przez klienta CLI oraz interfejs webowy")

    Boundary(b1, "Warstwa LoRaWAN") {
        System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
        System_Ext(gateways, "Bramki LoRaWAN", "Odbierają ramki radiowe od urządzeń i przekazują je do serwera sieciowego")
        System_Ext(devices, "Urządzenia brzegowe", "Wysyłają pomiary i odbierają polecenia")
    }

    Rel(user, iot, "Przegląda dane, konfiguruje i wysyła polecenia", "CLI / interfejs webowy (HTTPS)")
    BiRel(iot, chirpstack, "Nasłuchuje danych (uplink), kolejkuje downlinki", "MQTT / gRPC API")
    BiRel(chirpstack, gateways, "Uplinki i downlinki LoRaWAN", "Chirpstack MQTT gateway")
    BiRel(gateways, devices, "Transmisja radiowa", "LoRa RF")

    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  platform-context-source,
  profile: diagrams,
  caption: [Kontekst systemu -- Platforma IoT.],
  width: 75%,
)

Platforma integruje się z serwerem aplikacji LoRaWAN nasłuchując danych z
sensorów oraz kolejkując wywołanie funkcji na urządzeniach końcowych.
Użytkownik poprzez aplikacje klienckie ma możliwość podglądu danych, interakcji
z urządzeniami oraz utworzenia reguł automatyzacj.

#pagebreak()
=== Backend

Oprogramowanie serwerowe to monolityczna platforma IoT do agregacji danych
integrująca w sobie interfejs REST API, silnik reguł, oraz potok przetwarzania
zdarzeń zasilających automatyzacje.

#let platform-container-source = ```mermaid
C4Container
    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System_Boundary(b1, "Platforma IoT") {
        Container_Ext(cli, "Klient CLI", "Python", "Zapewnia funkcjonalności zarządzania systemem za pomocą wiersza poleceń.")
        Container_Ext(gui, "Klient webowy", "Typescript, React", "Zapewnia funkcjonalności zarządzania systemem oraz odczytu danych z sensorów przeglądarki webowej.")
        Container(backend, "Backend", "C#, ASP.NET Core", "Wykonuje logikę biznesową platformy oraz udostępnia interfejs API")
        ContainerDb(db, "Baza danych", "PostgreSQL, TimescaleDB", "Zapisuje dane z urządzeń i użytkowników oraz reguły automatyzacji")
    }

    System_Boundary(b2, "Warstwa LoRaWAN") {
        System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
    }

    Rel(user, cli, "Przegląda i konfiguruje system, wysyła polecenia")
    UpdateRelStyle(user, cli, $offsetY="100", $offsetX="90")

    Rel(user, gui, "Przegląda odczyty z sensorów, konfiguruje system i wysyła polecenia")
    UpdateRelStyle(user, gui, $offsetX="100", $offsetY="20")

    Rel(gui, backend, "Wykorzystuje API", "TCP/IP" )
    Rel(cli, backend, "Wykorzystuje API", "Unix socket IPC")

    Rel(backend, chirpstack, "Nasłuchuje danych (uplink), kolejkuje polecenia (downlink)", "MQTT / gRPC API")
    UpdateRelStyle(backend, chirpstack, $offsetX="100", $offsetY="-20")

    Rel(backend, db, "Zapisuje dane, wysyła zapytania", "TCP/IP")


    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  platform-container-source,
  profile: diagrams,
  caption: [Diagram kontenerów Platformy IoT -- Backend],
  width: 75%,
)

W dalszej części tej sekcji opisano architekturę backendu oraz
projekt bazy danych. Te dwa komponenty składają sie na całość pojedynczego
artefaktu będącego oprogramowaniem serwerowym platformy IoT.

==== Model bazy danych

Rozpatrywany wycinek rzeczywistości obejmuje *urządzenia*, *sensory*,
*funkcje*, *użytkowników* oraz *automatyzacje*. Wycinek opiera się na definicji
protokołu _loris_. Wyszczególnione klasy obiektów to w dużej części
przeniesienie protokołu _loris_ do warstwy bazy danych, dlatego przy analizie
uwagę skupiono na klasach niewystępujących w protokole.

- *Automatyzacje* -- Reguły logiki biznesowej. Automatyzacja może ale nie musi
  odwoływać się do urządzeń oraz ich sensorów i funkcji. Składa się z nazwy,
  identyfikatora (unikalnego w zbiorze reguł), oraz 3 list bloków logiki
  biznesowej: *wyzwalaczy*, *warunków* oraz *akcji*.
- *Użytkownicy* -- Osoby wykorzystujące system poprzez interfejs webowy.
  Użytkownicy mają różne zakresy uprawnień korzystania z platformy. Każdy
  użytownik ma przydzieloną rolę oraz unikalną nazwę użytkownika. Użytkownicy
  mogą logować się na platformie.
- *Urządzenia* -- Protokół przewiduje 2 stany fizyczne w jakich może znajdować
  się urządzenie: _łączenia_ oraz _standardowy_. W rozpatrywanym wycinku
  uzupełniono listę o: _ignorowany_ oraz _rozłączony_. Stan _ignorowany_ to
  sztuczne wyłączenie urządzenia z rozpatrywanych jako aktywnie oczekujących na
  połączenie. Stan _rozłączony_ przeznaczony jest dla urządzenia które było
  połączone z systemem i zostało rozłączone. Stan ten utrzymuje się do momentu
  kolejnego nadania uplinku _Capabilities_.
- *Zakolejkowane downlinki* -- Serwer ChirpStack każdorazowo przy
  zakolejkowaniu udostępnia unikalne id ramki. Możliwe jest śledzenie
  informacji na temat tego czy wiadomość została potwierdzona przez urządzenie
  czy nie. Podstawowym mechanizmem powielania jest pomniejszanie licznika o
  jeden przy każdym ponownym zakolejkowaniu downlinku.

===== Model konceptualny

Model konceptualny został uzupełniony o wpisy dziennika automatyzacji aby
zapewnić audytowalność systemu. Dziennik automatyzacji ma za zadanie śledzenie
akcji podejmowanych bez udziału użytkownika, aby umożliwić analizę
przyczyn decyzji podejmowanych przez system.

#mermaid-figure(
  profile: diagrams,
  caption: [Model konceptualny bazy danych],
  width: 75%,
  ```
  erDiagram
      Uzytkownik["Użytkownik"]
      Urzadzenie["Urządzenie"]
      Funkcja["Funkcja"]
      Czujnik["Czujnik"]
      Odczyt["Odczyt"]
      Automatyzacja["Automatyzacja"]
      WpisDziennika["Wpis dziennika automatyzacji"]
      ZakolejkowanyDownlink["Zakolejkowany downlink"]

      Urzadzenie ||--o{ Funkcja : "udostępnia"
      Urzadzenie ||--o{ Czujnik : "posiada"
      Czujnik ||--o{ Odczyt : "rejestruje"
      Automatyzacja }o--o{ Funkcja : "wywołuje"
      Automatyzacja }o--o{ Czujnik : "monitoruje"
      Automatyzacja ||--o{ WpisDziennika : "jest rejestrowana w"
  ```,
)

#figure(
  table(
    columns: (1fr, 3fr),
    align: (left, left),
    table.header([*Encja*], [*Atrybuty*]),
    [Użytkownik], [nazwa użytkownika, hasło, rola w aplikacji],
    [Urządzenie], [identyfikator sprzętowy (DevEUI), nazwa, nazwa przyjazna, czas ostatniej aktywności, status],
    [Funkcja], [numer funkcji w urządzeniu, nazwa, opis, typ argumentu],
    [Czujnik], [numer czujnika w urządzeniu, nazwa, opis, jednostka (opcjonalna), typ wartości, semantyka],
    [Odczyt], [czas pomiaru, wartość (liczbowa, tekstowa lub logiczna)],
    [Automatyzacja], [nazwa, wyzwalacze, warunki, akcje],
    [Wpis dziennika automatyzacji],
    [czas, wyzwalacz, wykonana akcja, spełnione warunki, powodzenie, opis błędu (opcjonalny)],

    [Zakolejkowany downlink],
    [id ramki, licznik, czas zapisu, czas modyfikacji,
      zserializowany downlink],
  ),
  caption: [Atrybuty encji modelu konceptualnego],
)

===== Model fizyczyny i implementacja

Model fizyczny powstał przez przekształcenie modelu konceptualnego zgodnie z
regułami odwzorowania na model relacyjny. Każda encja została zamieniona na
tabelę o nazwie w języku angielskim, zgodnej z konwencją `snake_case` przyjętą
w PostgreSQL. Encje otrzymały sztuczne klucze główne typu `uuid`

Związki jeden-do-wielu odwzorowano kluczami obcymi po stronie "wiele". Związki
wiele-do-wielu łączące automatyzację z funkcjami i czujnikami zamieniono na
tabele asocjacyjne `automation_function` i `automation_sensor`, których klucze
główne składają się z kluczy obcych obu powiązanych tabel. Związek
automatyzacji z wpisami dziennika celowo nie został zabezpieczony kluczem
obcym. Tabela `automation_logs` pełni rolę dziennika zdarzeń, a historia
wykonań ma być zachowana także po usunięciu lub modyfikacji automatyzacji.

`sensor_readings` oraz `automation_logs` zostały potraktowane jako *hipertabele*.
Specyfikacja TimescaleDB narzuca w tym przypadku wykorzystanie klucza złożonego
z czasem, aby umożliwić poprawne partycjonowanie. W przypadku odczytów
zastosowano złożenie czasu oraz klucza obcego sensoru, natomiast dziennik logów
ma złożenie Id oraz czasu. Z powodu zastosowanych optymalizacji i
automatycznej kompresji, fizyczna implementacja modelu nie rozdziela odczytów
na różne tabele w zależności od typu danych. Pojęciowy atrybut "wartość"
rozbito na cztery opcjonalne kolumny o różnych typach (`int_value`,
`float_value`, `string_value`, `bool_value`), z których wypełniana jest jedna,
zgodna z typem wartości czujnika.

Na tym etapie prac nie była znana dokładna struktura bloków automatyzacji. W
szczególności zdefiniowano, że system ma umożliwiać stopniowe rozszerzanie
możliwości budowania reguł dodając nowe rodzaje bloków w miarę rozwoju
oprogramowania. Aby zapewnić taką elastyczność zaproponowane zostało
rozwiązanie polegające na serializacji każdej z list bloków (`triggers`,
`conditions`, `actions`) do formatu JSON, a następnie zapisywanie struktur w
kolumnie o specjalnym typie `jsonb` udostępnianym przez RDBMS.

Typy wyliczeniowe pojawiające się w protokole powielono, natomiast dla stanu
urządzenia zdefiniowano typ wyliczeniowy `device_status` z wartościami
`PENDING`, `IGNORED`, `ACTIVE`, `DISCONNECTED`.

Przy implementacji wykorzystano hybrydowe rozwiązanie łączące przygotowanie
roboczej bazy danych oraz tzw. podejścia "code-first" które umożliwia
generowanie migracji kontrolujących strukturę bazę danych.
Wyszczególniono następujące etapy implementacji:

1. przygotowania diagramu fizycznego i wygenerowania skryptu SQL do utworzenia
  roboczej bazy danych
2. przeniesienia schematu bezpośrednio do kodu za pomocą narzędzi inżynierii
  wstecznej frameworku EF core
3. skonkretyzowania encji i dołączenia tabel dostarczanych przez framework
  (np. tabel dotyczących użytkowników z biblioteki ASP.NET Core Identity)
4. wygenerowania migracji i przeniesienia ciężaru projektowego bezpośrednio na
  modele domenowe w kodzie

Rozwiązanie pozwoliło na szybkie wdrożenie projektu bazy do procesu
deweloperskiego oraz na elastyczne podejście przy projektowaniu systemu który
ewoluował w trakcie trwania projektu.

#let schema-source = "
erDiagram
    Users {
        uuid id PK
        text password_hash
        role application_role
        varchar user_name
    }

    devices {
        uuid device_id PK
        bytea dev_eui
        text device_name
        text friendly_name
        timestamptz last_seen
        device_status device_status
    }

    functions {
        uuid function_id PK
        int device_function_id
        text name
        text description
        func_arg_type arg_type
        uuid device_id FK
    }

    sensors {
        uuid sensor_id PK
        int device_sensor_id
        text name
        text description
        text? unit
        sensor_value_type value_type
        sensor_semantics semantics
        uuid device_id FK
    }

    sensor_readings {
        uuid sensor_id PK, FK
        timestamptz time PK
        int? int_value
        real? float_value
        text? string_value
        boolean? bool_value
    }

    automations {
        uuid automation_id PK
        text name
        jsonb triggers
        jsonb conditions
        jsonb actions
    }

    automation_function {
        uuid automations_automation_id PK, FK
        uuid functions_function_id PK, FK
    }

    automation_sensor {
        uuid automations_automation_id PK, FK
        uuid sensors_sensor_id PK, FK
    }

    automation_logs {
        uuid id PK
        timestamptz time PK
        jsonb trigger
        jsonb action
        boolean succeed
        text? error
        jsonb met_conditions
    }

    enqueued_downlinks {
        uuid queue_itemd_id PK
        jsonb downlink
        int counter
        timestamptz created_at
        timestamptz updated_at
    }

    devices ||--o{ functions : has
    devices ||--o{ sensors : has
    sensors ||--o{ sensor_readings : produces
    automations ||--o{ automation_function : uses
    functions ||--o{ automation_function : \"used in\"
    automations ||--o{ automation_sensor : uses
    sensors ||--o{ automation_sensor : \"used in\"
"

#mermaid-figure(
  schema-source,
  profile: diagrams,
  caption: [Model fizyczny bazy danych z pominięciem tabel Identity Framework Core],
)

#pagebreak()
==== Architektura aplikacji

Architektura aplikacji to modułowa wersja architektury monolitycznej, oparta na
modelu _Event-Driven_ (z ang. kierowana zdarzeniami), zbudowana na szkielecie
frameworku ASP.NET Core. Aplikacja integruje w sobie zarządzanie urządzeniami
brzegowymi w sieci LoRaWAN, obsługę telemetrii, oraz automatyzacje oparte na
regułach. Komunikacja pomiędzy komponentami w dużej części opiera się na wzorcu
*Producent/Konsument* wykorzystując do tego dostępne na platformie .NET
asynchroniczne kanały do wymiany danych `System.Threading.Channels`. Na
@backend_component[diagramie] przedstawiono główne komponenty w architekturze
aplikacji.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram komponentów backendu],
  ```
  C4Component

  System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")

  Container_Boundary(loris, "Loris [ASP.NET Core]") {
      Component(integration, "Integration", "MQTT client", "Integracja danych z
      serwerem ChirpStack, deserializacja payloadu.")
      Component(ingestion, "Ingestion", "Channels, IHostedService", "Weryfikacja
      stanu urządzeń, tworzenie zdarzeń sensorów, zapis danych z uplinków.")
      Component(automation, "Engine", "Compiled delegates, index", "Walidacja,
      kompilacja, indeksowanie reguł oraz wykonywanie automatyzacji.")
      Component(api, "API", "ASP.NET Core MVC, JWT", "Zarządzanie urządzeniami i
      użytkownikami, wywoływanie funkcji, obsługa reguł automatyzacji,
      udostępniane danych analitycznych")
      Component(downlink, "Downlink", "gRPC, ACK Channel", "Kolejkowanie
      downlinków i obsługa ponawiania.")
  }

  ContainerDb(db, "Baza danych", "EF Core", "Urządzenia, użytkownicy, telemetria,
  reguły automatyzacji i dziennik, stan downlinków")

  Rel(integration, ingestion, "Uplinks")
  UpdateRelStyle(integration, ingestion, $offsetX="-30", $offsetY="15")

  Rel(integration, downlink, "ACKs")
  UpdateRelStyle(integration, downlink, $offsetX="25", $offsetY="-30")

  Rel(ingestion, automation, "Przekazuje zdarzenia sensorów do", "EventChannel")
  Rel(automation, ingestion, "Oddelegowuje zapis dziennika automatyzacji do", "DbWriteChannel")
  Rel(api, automation, "Waliduje/Aplikuje reguły poprzez")

  Rel(api, downlink, "Uruchamia funkcje urządzeń poprzez")
  UpdateRelStyle(api, downlink, $offsetX="600", $offsetY="-100")

  Rel(automation, downlink, "Uruchamia akcje funkcji urządzeń poprzez")
  UpdateRelStyle(automation, downlink, $offsetX="370", $offsetY="-40")

  Rel(integration, chirpstack, "Subskrybuje eventy (uplink, ack)", "MQTT")

  Rel(downlink, chirpstack, "Kolejkuje polecenia (downlink)", "gRPC")
  UpdateRelStyle(downlink, chirpstack, $offsetY="-68")

  Rel(api, db, "Odczyt/zapis w", "EF Core")
  UpdateRelStyle(api, db, $offsetX="650")

  Rel(ingestion, db, "Zapisuje telemetrię w", "EF Core / DbWriteChannel")
  UpdateRelStyle(ingestion, db, $offsetX="170", $offsetY="10" )

  Rel(automation, db, "Odczytuje możliwości urządzeń w", "EF Core")
  UpdateRelStyle(automation, db, $offsetX="520", $offsetY="10" )

  Rel(downlink, db, "Odczyt/zapis zakolejkowanych downlinków w", "EF Core")
  UpdateRelStyle(downlink, db, $offsetX="80" )

  UpdateLayoutConfig($c4ShapeInRow="4", $c4BoundaryInRow="1")
  ```,
) <backend_component>

===== Integration
Komponent odpowiedzialny za integrację danych z serwera
ChirpStack. Działanie komponentu oparto na kliencie MQTT subskrybującym tematy
dotyczące uplinków nadsyłanych przez urządzenia brzegowe, oraz wiadomości
potwierdzających odebranie downlinków. Rolą komponentu jest przede wszystkim:
nawiązanie połączenia z brokerem MQTT, nasłuchiwanie danych, deserializacja
oraz walidacja wiadomości a następnie przekazanie danych na odpowiednie kanały.
Na @backend_component[diagramie] przedstawiono przepływ wiadomości z serwera
ChirpStack do odpowiednich komponentów: _Ingestion_ przetwarza wiadomości
zawierające uplinki, natomiast _Downlink_ jest odpowiedzialny za obsługę
wiadomości _ack_.

#pagebreak()
===== Ingestion
Komponent odpowiedzialny za przetwarzanie danych w tle. Jest to krytyczny
element wysokiej wydajności w architekturze aplikacji. Jego rola obejmuje
obsługę uplinków oraz zapis danych produkowanych w czasie rzeczywistym.
Podstawą działania komponentu jest wykorzystanie buforowanych kanałów
asynchronicznych dostępnych w .NET.

@ingestion_flow przedstawia potok przetwarzania danych w komponencie. Źródłem
danych w potoku jest komponent _Integration_ który kolejkuje na kanale
_DeviceChannel_ odebrane uplinki. Pierwszy, a zarazem najważniejszy konsument w
potoku -- _DeviceChannelConsumer_ -- wykonuje główną logikę biznesową. Przebieg
działania dla konsumenta został przedstawiony na
@dev_consumer_sequence[diagramie]. W ogólności jego rola sprowadza się do
oddelegowania zapisu do bazy danych poprzez odpowiednie wiadomości, oraz
tworzenia zdarzeń opartych na sensorach. Zdarzenia zawierają ostatnią znaną
wartość sensora oraz nowo otrzymaną, dzięki czemu możliwe jest tworzenie reguł
automatyzacji opartych na zmianach pomiędzy odczytami.

Wiadomości pojawiające się na kanale _DbWriteChannel_ zostają obsłużone przez
konsumenta _DbWriteChannelConsumer_. Oczekuje się, że przekazane na kanał
wiadomości są już zwalidowane, dlatego w tym miejscu nie dochodzi do żadnej
zaawansowanej logiki biznesowej. Rolą konsumenta jest ciągły zapis. Przy
dostępie do bazy danych posłużono się obiektem _DbContext_ (wyjaśnienie w
sekcji o komponencie _API_), natomiast w celu zachowania czytelności obiekt ten
został pominięty na diagramie.

Ważnym do wskazania jest fakt, że w komponencie nie dochodzi do odczytu bazy
danych. Przy weryfikacji stanu urządzeń oraz śledzeniu ostatnich znanych
odczytów z sensorów wykorzystywany jest przechowywany w pamięci aplikacji
obiekt _StateCache_.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram przepływu danych w komponencie _Ingestion_],
  site-config: (layout: "dagre"),
  ```
  flowchart LR
      integration["<b>Integration</b><br/>[Component]"]
      engine["<b>Engine</b><br/>[Component]"]

      subgraph ingestion["Ingestion — [Component]"]
          direction LR

          dev_channel["<b>DeviceChannel</b><br/>Buforowany kanał"]
          dev_consumer["<b>DeviceChannelConsumer</b><br/>Serwis<br/> w tle"]

          db_channel["<b>DbWriteChannel</b><br/>Buforowany kanał"]
          db_consumer["<b>DbWriteChannelConsumer</b><br/>Serwis<br/> w tle"]

          event_channel["<b>EventChannel</b><br/>Buforowany kanał"]
      end

      cache[("<b>StateCache</b><br/>State store")]
      db[("<b>Database</b>")]

      integration -->|Wiadomości uplink| dev_channel
      dev_channel -->|Wiadomości uplink| dev_consumer

      dev_consumer -->|Aktualizacja odczytów sensorów| cache
      cache -->|Odczyt stanu urządzeń| dev_consumer
      dev_consumer -->|Wiadomości zapisu| db_channel
      dev_consumer -->|Wiadomości zdarzeń sensorów| event_channel

      db_channel -->|Wiadomości zapisu| db_consumer
      db_consumer -->|Zapis| db

      event_channel -->|Wiadomości zdarzeń| engine

      classDef datastore fill:#438DD5,color:#FFFFFF
      classDef component fill:#DBEAFE

      class integration,engine component
      class cache,db datastore

      dev_channel@{shape: das}
      db_channel@{shape: das}
      event_channel@{shape: das}

  ```,
)<ingestion_flow>

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji konsumenta kanału _DeviceChannel_],
  ```
  sequenceDiagram
      participant dev_consumer as DeviceChannelConsumer
      participant dev_channel@{ "type" : "queue" } as DeviceChannel
      participant cache@{ "type" : "database" } as StateCache
      participant db_channel@{ "type" : "queue" } as DbWriteChannel
      participant event_channel@{ "type" : "queue" } as EventChannel

      loop Dopóki działa aplikacja
          dev_consumer ->> dev_channel: Odpytanie o nową wiadomość
          dev_channel -->> dev_consumer: Nowa wiadomość uplink

          alt Report
              dev_consumer ->> cache: Pobierz urządzenie i sensor
              cache -->> dev_consumer: urządzenie i sensor / brak
              alt urządzenie / sensor nieznane || DeviceStatus != ACTIVE
                  Note over dev_consumer: Porzucenie
              else Report zaakceptowany
                  dev_consumer ->> cache: Pobranie ostatniego odczytu
                  cache -->> dev_consumer: poprzedni odczyt (lub brak)
                  dev_consumer ->> event_channel: SensorEventMessage (Previous, Current)
                  dev_consumer ->> db_channel: ReportWriteMessage
                  dev_consumer ->> cache: Zaktualizowanie ostatniego odczytu
              end

          else Capabilities
              dev_consumer ->> cache: Pobierz urządzenie
              cache -->> dev_consumer: urządzenie / brak
              alt DeviceStatus == ACTIVE
                  Note over dev_consumer: Porzucenie
              else pozostałe przypadki
                  opt DeviceStatus == DISCONNECTED
                      dev_consumer ->> cache: DeviceStatus = PENDING
                  end
                  dev_consumer ->> db_channel: CapabilitiesWriteMessage
              end

          else Ping
              dev_consumer ->> cache: Pobierz urządzenie
              cache -->> dev_consumer: urządzenie / brak
              alt urządzenie nieznane || DeviceStatus != ACTIVE
                  Note over dev_consumer: Porzucenie
              else Ping zaakceptowany
                  dev_consumer ->> db_channel: PingWriteMessage
              end
          end
      end
  ```,
)<dev_consumer_sequence>

===== API
Komponent udostępniający interfejs REST API umożliwiający połączenie
aplikacji z innymi aplikacjami klienckimi. Architekturę komponentu oparto na
wzorcu MVC. Wykorzystanie frameworku EF Core narzuca zaimplementowanie
modeli do odpowiadających im tabel bazy danych. Ze wzorca zaczerpnięto również
kontrolery aplikacji. Każdy kontroler definiuje ścieżke zapytania, według wzoru
`api/[controller]/<suffix>`, gdzie `[controller]` to nazwa kontrolera,
natomiast `<suffix>` to przyrostek definiowany przez każdą z akcji (metod
kontrolera).

Implementacja to klasyczna architektura warstwowa z podziałem na:
_controllers_, _services_, _repositories_. W implementacji celowo pominięto
autorską warstwę _repositories_, ponieważ wykorzystywana w EF Core klasa
*_DbContext_* implementuje już dany wzorzec, jednocześnie stosując się do
wzorca projektowego _*Unit of work*_. @api_dfd przedstawia warstwową
architekturę API. Na diagramie celowo pominięto zależności z komponentami
_Downlink_ oraz _Engine_ w celu zachowania czytelności. @api_component
przedstawia zalezności pomiędzy komponentami w rozwiniętym komponencie _API_.

#mermaid-figure(
  profile: diagrams,
  caption: [Uproszczony diagram przepływu architektury warstwowej komponentu API],
  ```
  flowchart LR
      Client([Client])

      subgraph API["API"]
          Controller["Controller"]
          Service["Service"]
          Context["DbContext"]
      end

      DB[(Baza danych)]

      Client -->|HTTP request| Controller
      Controller -->|DTO| Service
      Service <--> |get / add / remove| Context
      Context <-->|odczyt / zapis| DB
      Service -->|"Result"| Controller
      Controller -->|"HTTP Response"| Client
  ```,
)<api_dfd>

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram komponentów backendu -- API],
  ```
  C4Component

  Person(client, "Client", "Wywołuje REST API")

  Container_Boundary(loris, "Loris [ASP.NET Core]") {
      Component(controller, "Controller", "", "Walidacja żądania, mapowanie
      Result na odpowiedź HTTP.")
      Component(service, "Service", "Result pattern", "Logika biznesowa, walidacja
      szczegółowa (np. brak zasobu), zwracanie Result.")
      Component(automation, "Engine", "", "Walidacja,
      kompilacja i aplikowanie reguł automatyzacji.")
      Component(downlink, "Downlink", "", "Kolejkowanie
      downlinków i obsługa ponawiania.")
      ComponentDb(cache, "StateCache", "In-memory", "Stan urządzeń i ostatni odczyt sensorów.")
  }

  ContainerDb(db, "Baza danych", "EF Core", "Urządzenia, użytkownicy, telemetria,
  reguły automatyzacji i dziennik, stan downlinków")

  Rel(client, controller, "Wysyła żądania i odbiera odpowiedzi", "HTTPS/JSON")
  Rel(controller, service, "Przekazuje DTO, odbiera Result")
  Rel(service, db, "Odczytuje/zapisuje encje w", "EF Core")
  Rel(service, cache, "Aktualizuje stan w")
  Rel(service, automation, "Waliduje/Aplikuje reguły poprzez")
  Rel(service, downlink, "Uruchamia funkcje urządzeń poprzez")

  UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
  ```,
) <api_component>


Na potrzeby dokumentacji wygenerowana została pełna specyfikacja API w
standardzie OpenAPI. Do niniejszej dokumentacji dołączony został plik
`api-spec.html` zawierający statyczną stronę HTML przedstawiającą szczegóły.
Poniżej znajduje się spis wszystkich endpointów.

#let spec = json("assets/api-spec.json")
#let http-methods = ("get", "post", "put", "patch", "delete")
#let controllers = (
  devices: [Udostępnia endpointy do zarządzania urządzeniami, a także do
    pozyskania informacji na ich temat w systemie],
  auth: [Uwierzytelnia użytkownika oraz udostępnia token JWT],
  users: [Udostępnia endpointy do zarządzania użytkownikami przez administratora
    oraz do przeglądu listy użytkownikoów.],
  automations: [Udostępnia endpointy do walidacji oraz zaaplikowania reguł
    automatyzacji, a także do wypisania aktywnych reguł oraz dziennika.],
  sensors: [Udostępnia endpointy do danych analitycznych, z możliwością
    filtracji przez czas.],
  functions: [Udostępnia endpointy do wywoływania funkcji na aktywnych
    urządzeniach],
)

#let capitalize(s) = {
  if s.len() == 0 { return s }
  upper(s.first()) + s.slice(1)
}

#for (controller, description) in controllers {
  let rows = ()
  for (path, methods) in spec.paths {
    if (regex(controller) in path) {
      for (method, details) in methods {
        if lower(method) in http-methods {
          rows.push([*#upper(method)*])
          rows.push(raw(path))
          rows.push([#details.at("summary", default: "-")])
        }
      }
    }
  }

  if controller in ("auth", "functions") {
    pagebreak()
  }

  [====== #capitalize(controller)Controller]
  [#description]
  table(
    columns: (1fr, 5fr, 3fr),
    inset: 7pt,
    align: (center, left, left),
    fill: (_, y) => if y == 0 { luma(235) } else if calc.odd(y) { luma(248) },
    table.header([*Metoda*], [*Endpoint*], [*Opis (ang)*]),
    ..rows,
  )
}

#pagebreak()
===== Engine
Autorski komponent silnika automatyzacji _loris_, w którym
wyszczególniono następujące bloki składające się na automatyzację:

+ *Wyzwalacz* -- Wyzwalacz to warunek początkowy podjęcia ewaluacji
  automatyzacji. Każda automatyzacja może posiadać listę wyzwalaczy. Każdy z
  wyzwalaczy określa rodzaj zdarzenia, które ma rozpocząć ewaluację, przy czym
  elementy tej listy są niezależne od siebie. Po skompilowaniu reguł, dla
  każdego wyzwalacza tworzony jest wpis w indeksie. Indeks to struktura w
  pamięci którą w całości zarządza silnik. Jest to typ słownikowy mapujący
  wyzwalacz na skompilowaną automatyzację.
+ *Warunek* -- Warunek to opcjonalny blok w regule, który umożliwia budowę
  bardziej złożonych automatyzacji. Każda automatyzacja może posiadać listę
  warunków. Semantyka warunków jest zbliżona do wyzwalaczy, natomiast różni je
  moment ewaluacji -- sprawdzane są dopiero po wyzwoleniu automatyzacji.
  Każdy z listy warunków musi zostać spełniony, aby automatyzacja została
  ukończona wyzwoleniem akcji.
+ *Akcja* -- Akcja to rdzeń automatyzacji. Umożliwia wykonanie konkretnego
  działania. Każda automatyzacja może posiadać listę akcji. Przy wyzwolonej
  automatyzacji, która spełniła wszystkie dodatkowe warunki, każdy obiekt z
  listy akcji zostaje wywołany. Rezultat każdej wywołanej akcji jest zapisywany
  (akcje mogą zakończyć się niepowodzeniem z przyczyn niezależnych od silnika).

Wyszczególniono dwa obszary odpowiedzialności
silnika, które można podzielić ze względu na miejsce oraz czas działania.

Pierwszym obszarem działania jest potok przetwarzania reguł. Potok jest
wywoływany na żądanie przez inne serwisy (np. serwis API). Do jego zadań
zaliczyć można walidację oraz kompilację reguł automatyzacji, a także
aplikowanie skompilowanych reguł w indeksie. Potok silnika udostępniany jest
przez interfejs _IAutomationPipeline_ tak jak pokazano na
@engine_pipeline_class[diagramie].

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram klas potoku silnika],
  height: 35%,
  ```
  classDiagram
      class IAutomationPipeline {
          <<interface>>
          ValidateAsync()
          ApplyAsync()
      }

      class AutomationPipeline {
      }

      class IAutomationIndex {
         <<interface>>
         Update()
         TryGet()
      }

      class DbContext {
      }

      IAutomationPipeline <|.. AutomationPipeline : implements
      AutomationPipeline --> IAutomationIndex : uses
      AutomationPipeline --> DbContext : uses
  ```,
)<engine_pipeline_class>

Walidacja oraz kompilacja reguł odbywa się za pomocą dedykowanych dla każdego z
bloków interfejsów. Wyodrębniono wspólny schemat -- każdy blok jest
reprezentowany przez obiekt danych DTO oraz dedykowany kompilator. Diagramy
@trigger_class[]@condition_class[,] @action_class[oraz] przedstawiają klasy
dla każdego z bloków. W diagramach wykorzystano konkretne klasy
zaimplementowanych bloków dla zobrazowania wykorzystania. Szczegóły każdego z
bloków opisano w @implementacja[rozdziale].

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram klas wyzwalaczy automatyzacji],
  height: 80%,
  ```
  classDiagram
  class ITriggerDto {
    <<interface>>
  }
  class ITriggerCompiler {
    <<interface>>
    Compile()
    ValidateAsync()
  }
  class SensorBlockBase {
    <<record>>
    GetSensorAsync()
  }
  class TriggerCompilerBase~TDto~ {
    <<abstract>>
  }
  class TimeTriggerDto {
    <<record>>
  }
  class TimeTriggerCompiler {
  }
  class SensorTriggerCompiler {
  }
  class SensorTriggerDto {
    <<record>>
  }
  ITriggerCompiler <|.. TriggerCompilerBase : implements
  ITriggerDto <|.. TimeTriggerDto : implements
  ITriggerDto <|.. SensorTriggerDto : implements
  SensorBlockBase <|-- SensorTriggerDto : inherits
  TriggerCompilerBase <|-- TimeTriggerCompiler : inherits
  TriggerCompilerBase <|-- SensorTriggerCompiler : inherits
  TimeTriggerCompiler ..> TimeTriggerDto : compiles
  SensorTriggerCompiler ..> SensorTriggerDto : compiles
  ```,
)<trigger_class>

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram klas warunków automatyzacji],
  height: 90%,
  ```
  classDiagram
  class IConditionDto {
    <<interface>>
  }
  class IConditionCompiler {
    <<interface>>
    +Compile()
    +ValidateAsync()
  }
  class SensorBlockBase {
    <<record>>
    +GetSensorAsync()
  }
  class ConditionCompilerBase~TDto~ {
    <<abstract>>
  }
  class TimeConditionCompiler {
  }
  class TimeConditionDto {
    <<record>>
  }
  class SensorConditionCompiler {
  }
  class SensorConditionDto {
    <<record>>
  }
  IConditionCompiler <|.. ConditionCompilerBase : implements
  IConditionDto <|.. TimeConditionDto : implements
  IConditionDto <|.. SensorConditionDto : implements
  SensorBlockBase <|-- SensorConditionDto : inherits
  ConditionCompilerBase <|-- TimeConditionCompiler : inherits
  ConditionCompilerBase <|-- SensorConditionCompiler : inherits
  TimeConditionCompiler ..> TimeConditionDto : compiles
  SensorConditionCompiler ..> SensorConditionDto : compiles
  ```,
)<condition_class>

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram klas akcji automatyzacji],
  height: 90%,
  ```
  classDiagram
  class IActionCompiler {
    <<interface>>
    Compile()
    ValidateAsync()
  }
  class IActionDto {
    <<interface>>
  }
  class FunctionBlockBase {
    <<record>>
    GetFunctionAsync()
  }
  class ActionCompilerBase~TDto~ {
    <<abstract>>
  }
  class HttpRequestActionDto {
    <<record>>
  }
  class HttpRequestActionCompiler {
  }
  class DeviceCallActionCompiler {
  }
  class DeviceCallActionDto {
    <<record>>
  }
  IActionCompiler <|.. ActionCompilerBase : implements
  IActionDto <|.. HttpRequestActionDto : implements
  IActionDto <|.. DeviceCallActionDto : implements
  FunctionBlockBase <|-- DeviceCallActionDto : inherits
  ActionCompilerBase <|-- HttpRequestActionCompiler : inherits
  ActionCompilerBase <|-- DeviceCallActionCompiler : inherits
  HttpRequestActionCompiler ..> HttpRequestActionDto : compiles
  DeviceCallActionCompiler ..> DeviceCallActionDto : compiles
  ```,
)<action_class>
#pagebreak()

Na każdym z poprzednich diagramów pojawiła się jedna z klas:
_FunctionBlockBase_ albo _SensorBlockBase_. Klasy te zapewniają mechanizm do
wykorzystania określonego czujnika lub funkcji urządzenia w automatyzacji.
Dostarczają odpowiednich pól do klas DTO a także metody do pozyskania encji
urządzenia oraz encji czujnika lub funkcji z bazy danych. Dzięki takiemu
rozwiązaniu każdy z dedykowanych kompilatorów nie musi definiować własnej
ścieżki walidacji danych o czujniku lub funkcji. Dodatkowo, potok przetwarzania
reguł ma gotowy interfejs, po którym może śledzić które reguły odwołują się do
konkretnych urządzeń.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram klas bloków wykorzystujących czujnik lub funkcję urządzenia],
  height: 70%,
  ```
  classDiagram
      class ISensorBlock {
          <<interface>>
          GetSensorAsync()
      }
      class DeviceBlockBase {
          <<record>>
          string device
      }
      class IFunctionBlock {
          <<interface>>
          GetFunctionAsync()
      }
      class FunctionBlockBase {
          <<record>>
          string func
      }
      class SensorBlockBase {
          <<record>>
          string sensor
      }
      class IDeviceBlock {
          <<interface>>
          GetDeviceAsync()
      }
      IDeviceBlock <|.. ISensorBlock : implements
      IDeviceBlock <|.. DeviceBlockBase : implements
      IDeviceBlock <|.. IFunctionBlock : implements
      ISensorBlock <|.. SensorBlockBase : implements
      DeviceBlockBase <|-- FunctionBlockBase : inherits
      DeviceBlockBase <|-- SensorBlockBase : inherits
      IFunctionBlock <|.. FunctionBlockBase : implements
  ```,
)

#pagebreak()
Drugim obszarem działalności silnika jest przetwarzanie zdarzeń w tle oraz wywoływanie
automatyzacji. W tym obszarze wykonuje on operacje w pętli przez cały czas
działania programu. Na @engine_events_flow[diagramie] przedstawiono przepływ
danych w opisywanym obszarze działania.  Silnik nasłuchuje na kanale zdarzeń
wszystkie dostarczane wiadomości, a następnie odpytuje indeks o automatyzacje,
które mają być przez dane zdarzenie wyzwolone. Dla każdej wyzwolonej
automatyzacji silnik sprawdza dodatkowe warunki wykonania. Każdy z warunków do
ewaluacji ma przekazywany stan systemu (_StateCache_). Dopiero po spełnieniu
wszystkich warunków, silnik uruchamia akcje zdefiniowane w automatyzacji. Dla
każdej wyzwolonej automatyzacji silnik rejestruje powodzenie sprawdzanych
warunków a także wynik podjętej akcji. Dla każdej wyzwolonej automatyzacji
tworzony jest wpis w dzienniku, którego zapis jest oddelegowywany do komponentu
_Ingestion_ poprzez wpis na kanał _DbWriteChannel_. Na
@engine_events_sequence[diagramie] przedstawiono sekwencje działania konsumenta
_EventChannelConsumer_ pokazując kolejne kroki działania.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram przepływu danych w komponencie _Engine_ -- Pętla zdarzeń],
  site-config: (layout: "dagre"),
  ```
  flowchart LR
      subgraph ingestion["Ingestion - [Component]"]
          event_channel["<b>EventChannel</b><br/>Buforowany kanał"]
          db_channel["<b>DbWriteChannel</b><br/>Buforowany kanał"]
      end

      subgraph engine["Engine — [Component]"]
          direction LR
          event_consumer["<b>EventChannelConsumer</b><br/>Serwis<br/> w tle"]
          index[("<b>Index</b><br/>Indeks automatyzacji")]
      end

      cache[("<b>StateCache</b><br/>Stan w pamięci")]

      event_channel -->|"1. Wiadomości zdarzeń"| event_consumer
      event_consumer -->|"2. Zapytanie o automatyzacje (klucz: zdarzenie)"| index
      index -->|"3. Wyzwolone automatyzacje"| event_consumer
      cache -->|"4. Stan do warunków"| event_consumer
      event_consumer -->|"5. Zapis wykonania automatyzacji"| db_channel

      classDef datastore fill:#438DD5,color:#FFFFFF
      classDef component fill:#DBEAFE
      class index,cache datastore
      class event_consumer component

      db_channel@{shape: das}
      event_channel@{shape: das}
  ```,
)<engine_events_flow>

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji konsumenta _EventChannelConsumer_ w komponencie _Engine_],
  ```
  sequenceDiagram
      participant event_consumer as EventChannelConsumer
      participant event_channel@{ "type" : "queue" } as EventChannel
      participant index@{ "type" : "database" } as AutomationIndex
      participant cache@{ "type" : "database" } as StateCache
      participant db_channel@{ "type" : "queue" } as DbWriteChannel

      loop Dopóki działa aplikacja
          event_consumer ->> event_channel: Odpytanie o nową wiadomość
          event_channel -->> event_consumer: Nowe zdarzenie (IEventMessage)

          event_consumer ->> index: Pobierz automatyzacje dla zdarzenia
          index -->> event_consumer: skompilowane automatyzacje / brak

          alt brak automatyzacji dla zdarzenia
              Note over event_consumer: Porzucenie
          else automatyzacje znalezione
              loop Dla każdej wyzwolonej automatyzacji
                  loop Dla każdego warunku
                      event_consumer ->> cache: Odczyt stanu do ewaluacji warunku
                      cache -->> event_consumer: stan
                  end

                  alt warunki niespełnione
                      event_consumer ->> db_channel: AutomationLogWriteMessage (warunki, brak wyników akcji)
                  else wszystkie warunki spełnione
                      event_consumer ->> event_consumer: Wykonanie wszystkich akcji równolegle
                      Note over event_consumer: Wyjątek akcji lub niepowodzenie<br/> są zapisywane
                      event_consumer ->> db_channel: AutomationLogWriteMessage (warunki, wyniki akcji)
                  end
              end
          end
      end
  ```,
)<engine_events_sequence>



#pagebreak()
===== Downlink
Komponent jest odpowiedzialny za kolejkowanie downlinków w
serwerze ChirpStack, a takżę obsługę ponawiania. Komunikacja z serwerem
ChirpStack odbywa się poprzez serwis gRPC. Komponent pozwala na skonfigurowanie
polityki ponawiania określając liczbę prób (domyślnie wynosi ona 3). Ponowienie
opiera swoje działanie na nasłuchiwaniu na odpowiednim kanale wiadomości _ack_,
a następnie podjęciu decyzji o zignorowaniu lub ponowieniu. Na
@sequence_retry[diagramie] przedstawiono cykl życia wiadomości downlink.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram sekwencji obsługi oraz ponawiania downlinków],
  // height: 100%,
  ```
  sequenceDiagram
      participant CS as Serwer ChirpStack
      participant backend as Backend
      participant DB as Baza danych

      backend ->> CS: Zakolejkowanie downlink (gRPC)
      CS -->> backend: id zakolejkowanej wiadomości
      backend ->> DB: Zapis zserializowanego downlinku, id oraz maksymalnego countera z konfiguracji

      Note over CS: Serwer przesłał downlink w oknie nadawczym.<br/>Urządzenie nadało kolejny uplink z opcjonalnym<br/>bitem potwierdzenia

      alt confirmed: true
          CS ->> backend: Wiadomość ack (id)
          backend ->> DB: Usunięcie zakolejkowanej wiadomości po id

      else confirmed: false
          CS ->> backend: Wiadomość ack (id)
          backend ->> DB: Odczyt zakolejkowanej wiadomości po id

          alt wiadomość nie istnieje
              Note over backend: Liczba prób wyczerpana, brak dalszych działań
          else wiadomość istnieje
              backend ->> DB: Zmniejszenie countera o 1
              alt counter == 0
                  backend ->> DB: Usunięcie zakolejkowanej wiadomości
              end
              backend ->> CS: Zakolejkowanie downlink (ponowna próba)
              CS -->> backend: Nowe id zakolejkowanej wiadomości
              opt counter > 0
                  backend ->> DB: Podmiana id na nowe
              end
          end
      end
  ```,
)<sequence_retry>

#pagebreak()
==== Wykorzystane wzorce projektowe i architektoniczne
Podczas projektowania oprogramowania serwerowego wykorzystano wzorce projektowe
i architektoniczne:
1. *Producent--Konsument* -- asynchroniczna komunikacja między komponentami
  backendu z wykorzystaniem buforowanych kanałów (`DeviceChannel`,
  `DbWriteChannel`, `EventChannel`),
2. *Wstrzykiwanie zależności* -- zarządzanie zależnościami oraz cyklem życia
  serwisów (singletony, obiekty tymczasowe oraz powiązane z żądaniem) za pomocą
  wbudowanego kontenera serwisów w ASP.NET Core,
3. *MVC* -- organizacja komponentu `API` w oparciu o modele odwzorowujące
  tabele bazy danych (EF Core) oraz kontrolery obsługujące żądania HTTP,
4. *Architektura warstwowa* -- podział komponentu `API` na warstwy
  `Controller`, `Service` oraz `DbContext`,
5. *Repozytorium oraz Jednostka Pracy* -- obsługa dostępu do bazy danych
  realizowana bezpośrednio przez klasę `DbContext` z Entity Framework Core, co
  pozwoliło pominąć autorską warstwę repozytoriów,
6. *DTO* -- obiekty przekazywania danych używane między warstwą `Controller` a
  `Service` oraz do reprezentacji bloków automatyzacji,
7. *Result* -- jawne zwracanie wyniku operacji w warstwie `Service` zamiast
  polegania na wyjątkach, co pozwala kontrolerom na bezpośrednie mapowanie
  rezultatu na odpowiednią odpowiedź HTTP,
8. *Architektura sterowana zdarzeniami* -- reakcja backendu na ramki LoRaWAN
  oraz wewnętrzne zdarzenia sensorów napędzające silnik automatyzacji,
9. *Modułowy monolit* -- budowa pojedynczego artefaktu serwerowego
  podzielonego na wyraźnie odseparowane komponenty: `Integration`, `Ingestion`,
  `Engine`, `API` oraz `Downlink`,
10. *Strategia oraz Metoda szablonowa* -- ujednolicenie walidacji i kompilacji
  bloków automatyzacji w komponencie `Engine` poprzez wspólne interfejsy bloków
  automatyzacji.

=== Klient CLI
#let platform-container-source = ```mermaid
C4Container
    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System_Boundary(b1, "Platforma IoT") {
        Container(cli, "Klient CLI", "Python", "Zapewnia funkcjonalności zarządzania systemem za pomocą wiersza poleceń.")
        Container_Ext(gui, "Klient webowy", "Typescript, React", "Zapewnia funkcjonalności zarządzania systemem oraz odczytu danych z sensorów przeglądarki webowej.")
        Container_Ext(backend, "Backend", "C#, ASP.NET Core", "Wykonuje logikę biznesową platformy oraz udostępnia interfejs API")
        ContainerDb_Ext(db, "Baza danych", "PostgreSQL, TimescaleDB", "Zapisuje dane z urządzeń i użytkowników oraz reguły automatyzacji")
    }

    System_Boundary(b2, "Warstwa LoRaWAN") {
        System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
    }

    Rel(user, cli, "Przegląda i konfiguruje system, wysyła polecenia")
    UpdateRelStyle(user, cli, $offsetY="100", $offsetX="90")

    Rel(user, gui, "Przegląda odczyty z sensorów, konfiguruje system i wysyła polecenia")
    UpdateRelStyle(user, gui, $offsetX="100", $offsetY="20")

    Rel(gui, backend, "Wykorzystuje API", "TCP/IP" )
    Rel(cli, backend, "Wykorzystuje API", "Unix socket IPC")

    Rel(backend, chirpstack, "Nasłuchuje danych (uplink), kolejkuje polecenia (downlink)", "MQTT / gRPC API")
    UpdateRelStyle(backend, chirpstack, $offsetX="100", $offsetY="-20")

    Rel(backend, db, "Zapisuje dane, wysyła zapytania", "TCP/IP")


    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  platform-container-source,
  profile: diagrams,
  caption: [Diagram kontenerów platformy IoT -- Klient CLI],
  width: 75%,
)

Klient CLI pośredniczy w komunikacji między użytkownikiem a Backendem.
Komunikacja z API udostępnianym przez Backend odbywa się za pomocą protokołu
HTTP i warstwie transportowej UDS. Dostęp do gniazda jest kontrolowany przez
uprawnienia systemu plików, dlatego przesyłane żądania nie wymagają dodatkowej
autoryzacji na poziomie aplikacji.

=== Klient webowy

#let platform-container-source = ```mermaid
C4Container
    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System_Boundary(b1, "Platforma IoT") {
        Container_Ext(cli, "Klient CLI", "Python", "Zapewnia funkcjonalności zarządzania systemem za pomocą wiersza poleceń.")
        Container(gui, "Klient webowy", "Typescript, React", "Zapewnia funkcjonalności zarządzania systemem oraz odczytu danych z sensorów przeglądarki webowej.")
        Container_Ext(backend, "Backend", "C#, ASP.NET Core", "Wykonuje logikę biznesową platformy oraz udostępnia interfejs API")
        ContainerDb_Ext(db, "Baza danych", "PostgreSQL, TimescaleDB", "Zapisuje dane z urządzeń i użytkowników oraz reguły automatyzacji")
    }

    System_Boundary(b2, "Warstwa LoRaWAN") {
        System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
    }

    Rel(user, cli, "Przegląda i konfiguruje system, wysyła polecenia")
    UpdateRelStyle(user, cli, $offsetY="100", $offsetX="90")

    Rel(user, gui, "Przegląda odczyty z sensorów, konfiguruje system i wysyła polecenia")
    UpdateRelStyle(user, gui, $offsetX="100", $offsetY="20")

    Rel(gui, backend, "Wykorzystuje API", "TCP/IP" )
    Rel(cli, backend, "Wykorzystuje API", "Unix socket IPC")

    Rel(backend, chirpstack, "Nasłuchuje danych (uplink), kolejkuje polecenia (downlink)", "MQTT / gRPC API")
    UpdateRelStyle(backend, chirpstack, $offsetX="100", $offsetY="-20")

    Rel(backend, db, "Zapisuje dane, wysyła zapytania", "TCP/IP")


    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  platform-container-source,
  profile: diagrams,
  caption: [Diagram kontenerów platformy IoT -- Klient webowy],
  width: 75%,
)

Klient webowy realizuje komunikację pomiędzy użytkownikiem i Backendem systemu
poprzez przeglądarkowy interfejs graficzny. Zakres funkcjonalności klienta webowego
pokrywa się w znacznej części z klientem CLI, interfejs webowy dodaje jednak wizualną
prezentację danych pomiarowych w postaci wykresów. Klient webowy nie zawiera logiki
biznesowej. Wszystkie operacje, takie jak odczyt pomiarów sensorów czy konfiguracja
systemu, są wysyłane jako żądania do interfejsu REST API Backendu systemu.
Komunikacja odbywa się przez protokoły HTTP i TCP/IP, a uwierzytelnianie zapewnia
użycie tokenów dostępu JWT dołączanych do każdego zapytania.

==== Makiety interfejsu webowego

#align(center)[
  #figure(caption: [Makieta ekranu z urządzeniami końcowymi oczekującymi na akceptację])[
    #image("assets/gui_wireframes/pending_devices.png")
  ]<wireframe_pending_devices>
]

Na @wireframe_pending_devices[rysunku] przedstawiona została makieta ekranu
odpowiedzialnego za zarządzanie urządzeniami końcowymi oczekującymi na akceptację.
Użytkownik ma możliwość podglądu informacji o oczekujących urządzeniach, w tym ich
identyfikatorze sprzętowym, nadanej nazwie oraz udostępnianych sensorach i
aktuatorach. Administrator systemu ma również możliwość zignorowania urządzenia,
tak aby nie wyświetlało się na liście oczekujących urządzeń, oraz jego zaakceptowania.

#align(center)[
  #figure(caption: [Makieta okna modalnego z akceptacją oczekującego urządzenia końcowego])[
    #image("assets/gui_wireframes/accept_pending_device.png")
  ]<wireframe_accept_pending_device>
]

@wireframe_accept_pending_device[Rysunek] przedstawia makietę okna modalnego
wyświetlanego po wybraniu opcji akceptacji urządzenia końcowego. Administrator systemu
ma na tym etapie możliwość określenia własnej nazwy urządzenia, pod którą urządzenie
będzie identyfikowane na kolejnych ekranach i w ramach definiowanych automatyzacji.
Istnieje również możliwość pozostawienia dotychczasowej nazwy urządzenia końcowego
poprzez pozostawienie pustego pola tesktowego.

#align(center)[
  #figure(caption: [Makieta ekranu z wykresami odczytów sensorów i aktuatorami dla aktywnych urządzeń końcowych])[
    #image("assets/gui_wireframes/active_devices.png")
  ]<wireframe_active_devices>
]

Na @wireframe_active_devices[rysunku] przedstawiono makietę ekranu umożliwiającego
monitorowanie aktualnych wartości zwracanych przez poszczególne sensory urządzeń
końcowych. Na ekranie prezentowane są również pomiary z danego przedziału czasowego
w formie wykresów otrzymanych wartości w czasie. Dodatkowo widnieje informacja, czy
dane urządzenie końcowe komunikowało się w ostatnim czasie z serwerem. Użytkownik
może dodać poszczególne sensory do dashboardu, aby widzieć jego odczyty w formie
wykresu na ekranie głównym aplikacji.

Z tego miejsca administrator systemu ma możliwość rozłączania urządzeń oraz
uruchamiania elementów wykonawczych urządzeń wraz z określeniem argumentu wywołania
(jeśli występuje).

#align(center)[
  #figure(caption: [Makieta ekranu z dostosowywalnym dashboardem pokazującym wybrane wykresy odczytów sensorów])[
    #image("assets/gui_wireframes/dashboard.png")
  ]<wireframe_dashboard>
]

Na @wireframe_dashboard[rysunku] przedstawiono makietę ekranu głównego (dashboardu)
aplikacji webowej pozwalającego użytkownikowi śledzenie na wykresie odczytów dla
wybranych przez użytkownika sensorów urządzeń końcowych.

#align(center)[
  #figure(caption: [Makieta ekranu z listą aktualnie działających automatyzacji])[
    #image("assets/gui_wireframes/active_automations.png")
  ]<wireframe_active_automations>
]

Na @wireframe_active_automations[rysunku] przedstawiono makietę ekranu
wyświetlającego automatyzacje zdefiniowane przez administratora systemu. Dla każdej
automatyzacji prezentowana jest jej nazwa, wyzwalacze, opcjonalne warunki oraz
akcje, które mają wywołać się po wystąpieniu zdarzenia wyzwalacza i spełnieniu
opcjonalnych warunków.

#align(center)[
  #figure(caption: [Makieta ekranu z historią wykonań automatyzacji])[
    #image("assets/gui_wireframes/automations_log.png")
  ]<wireframe_automations_log>
]

Na @wireframe_automations_log[rysunku] przedstawiono makietę ekranu prezentującego
dziennik zdarzeń ostatnio wykonanych automatyzacji.

#align(center)[
  #figure(caption: [Makieta ekranu z edytorem aktualnie działających aktualizacji])[
    #image("assets/gui_wireframes/edit_automations.png")
  ]<wireframe_edit_automations>
]

Na @wireframe_edit_automations[rysunku] przedstawiono makietę ekranu pozwalającego
administratorowi systemu na edycję aktalnie działających automatyzacji w formie
tekstowej. Poprawność zmodyfikowanych w postaci tesktowej automatyzacji można
następnie zwalidować oraz zaaplikować wprowadzone zmiany.



#pagebreak()
== Serwer ChirpStack
ChirpStack jest otwartoźródłowym serwerem sieciowym LoRaWAN, odpowiedzialnym za
zarządzanie urządzeniami końcowymi, bramkami oraz aplikacjami w sieci. Funkcje
sieciowe i aplikacji zostały zintegrowane w ramach jednego procesu, co jest
obecnie powszechnie stosowanym podejściem. @lora_book
#let platform-context-source = ```mermaid
C4Context

    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System_Ext(iot, "Platforma IoT", "Agreguje, przetwarza i udostępnia dane z urządzeń. Dostępna przez klienta CLI oraz interfejs webowy")

    Boundary(b1, "Warstwa LoRaWAN") {
        System(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
        System_Ext(gateways, "Bramki LoRaWAN", "Odbierają ramki radiowe od urządzeń i przekazują je do serwera sieciowego")
        System_Ext(devices, "Urządzenia brzegowe", "Wysyłają pomiary i odbierają polecenia")
    }

    Rel(user, iot, "Przegląda dane, konfiguruje i wysyła polecenia", "CLI / interfejs webowy (HTTPS)")
    BiRel(iot, chirpstack, "Nasłuchuje danych (uplink), kolejkuje downlinki", "MQTT / gRPC API")
    BiRel(chirpstack, gateways, "Uplinki i downlinki LoRaWAN", "Chirpstack MQTT gateway")
    BiRel(gateways, devices, "Transmisja radiowa", "LoRa RF")

    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  platform-context-source,
  profile: diagrams,
  caption: [Kontekst systemu -- Serwer ChirpStack],
)


#pagebreak()
=== Architektura Serwera ChirpStack

W typowym wdrożeniu serwera opisywanym w dokumentacji ChirpStacka @chirpstack_docs
wymieniono kilka współpracujących elementów. Niezależnie od instalacji
najważniejszymi są: broker MQTT oraz sam serwer. Na
@chirpstack_container[diagramie] przedstawiono zależności. Ramki LoRaWAN
odebrane przez bramki trafiają do brokera MQTT, a z niego do serwera
ChirpStack. Ponieważ ta sama ramka może zostać odebrana przez kilka bramek
jednocześnie, serwer dokonuje jej deduplikacji. Następnie weryfikuje
integralność ramki oraz poprawność licznika ramek. Poprawnie zweryfikowany
uplink jest odszyfrowywany, a jego zawartość przekazywana do integracji, w tym
do platformy IoT, poprzez brokera MQTT pod postacią zdarzeń. Serwer poprzez
MQTT udostępnia również inne zdarzenia, takie jak: status urządzenia,
dołączenie do sieci czy potwierdzenie downlinku.

Klienci mają możliwość kolejkowania downlinków poprzez MQTT lub serwis API gRPC
(zalecane przez ChirpStack).  Downlinki są umieszczane w kolejce i wysyłane do
urządzenia przez najlepszą dostępną bramkę, zgodnie z klasą urządzenia.

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram kontenerów Serwera ChirpStack],
  ```
  C4Container
      System_Ext(client, "Platforma IoT", "Agreguje, przetwarza i udostępnia dane
      z urządzeń. Dostępna przez klienta CLI oraz interfejs webowy")

      System_Ext(gateway, "Bramka LoRaWAN", "Odbierają ramki radiowe od urządzeń i przekazują je do serwera sieciowego")

      System_Boundary(system, "ChirpStack") {
          Container(cs, "Serwer sieciowy<br/> i aplikacyjny ChirpStack", "", "Zarządza urządzeniami, aplikacjami i ramkami")
          ContainerQueue(broker, "Broker MQTT", "MQTT", "Wymiana wiadomości
          między komponentami")
      }

      BiRel(cs, broker, "Uplinki i downlinki", "MQTT")
      BiRel(gateway, broker, "Ramki radiowe", "MQTT")
      UpdateRelStyle(gateway, broker, $offsetX="90", $offsetY="-150")

      Rel(client, broker, "Nasłuchuje eventów ChirpStack", "MQTT")
      Rel(client, cs, "Kolejkuje downlinki", "gRPC")


      UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
  ```,
)<chirpstack_container>


#pagebreak()
== Bramka LoRaWAN
Bramka LoRaWAN pośredniczy w wymianie ramek pomiędzy urządzeniami końcowymi a
ChirpStackiem. Do poprawnego działania systemu wymagane jest wdrożenie
przynajmniej jednej bramki, przy czym zwiększanie zasięgu sieci odbywa się
poprzez dodawanie kolejnych jednostek.

W projekcie przyjęto architekturę bramki opartą na systemie ChirpStack, którą
można uruchomić na dowolnej platformie sprzętowej wyposażonej w wielokanałowy
moduł koncentratora LoRa (układ firmy Semtech z serii SX130x). Elementy
składowe takiej bramki oraz ich funkcje przedstawiono na
@diagram_bramki[diagramie].

#mermaid-figure(
  profile: diagrams,
  caption: [Diagram kontenerów bramki LoRaWAN],
  ```mermaid
  C4Container
      System_Boundary(b1, "Bramka LoRaWAN") {
        Container(mqtt, "ChirpStack MQTT Forwarder", "Demon systemowy", "Przesyła ramki pomiędzy koncentratorem a ChirpStackiem")
        Container(conc, "ChirpStack Concentratord", "Demon systemowy", "Przesyła ramki pomiędzy układem Semtech a MQTT Forwarderem")
        Container(semtech, "Układ Semtech", "SX130x", "Odbiera i nadaje ramki za pomocą technologii LoRa")
      }

      System_Ext(sc, "ChirpStack")
      System_Ext(dev, "Urządzenia brzegowe")

      BiRel(mqtt, conc, "Przesyłanie ramek", "IPC")
      BiRel(conc, semtech, "Odbieranie i nadawanie ramek", "SPI / USB")
      BiRel(semtech, dev, "Transmisja radiowa ramek", "LoRa")
      BiRel(mqtt, sc, "Przesyłanie ramek", "MQTT")
  ```,
)<diagram_bramki>

#pagebreak()
== Urządzenia brzegowe
Urządzenia brzegowe w systemie loris odpowiedzialne są za raportowanie odczytów
z sensorów oraz wykonywanie akcji w ramach funkcji aktuatorów. Komunikacja
urządzeń brzegowych z resztą systemu odbywa się za pomocą protokołu LoRaWAN.

#let edge-context-source = ```mermaid
C4Context

    Person(user, "Użytkownik", "Operator / administrator korzystający z danych i zarządzający urządzeniami")

    System_Ext(iot, "Platforma IoT", "Agreguje, przetwarza i udostępnia dane z urządzeń. Dostępna przez klienta CLI oraz interfejs webowy")

    Boundary(b1, "Warstwa LoRaWAN") {
        System_Ext(chirpstack, "ChirpStack", "Zarządza siecią LoRaWAN, aplikacjami oraz integracjami")
        System_Ext(gateways, "Bramki LoRaWAN", "Odbierają ramki radiowe od urządzeń i przekazują je do serwera sieciowego")
        System(devices, "Urządzenia brzegowe", "Wysyłają pomiary i odbierają polecenia")
    }

    Rel(user, iot, "Przegląda dane, konfiguruje i wysyła polecenia", "CLI / interfejs webowy (HTTPS)")
    BiRel(iot, chirpstack, "Nasłuchuje danych (uplink), kolejkuje downlinki", "MQTT / gRPC API")
    BiRel(chirpstack, gateways, "Uplinki i downlinki LoRaWAN", "Chirpstack MQTT gateway")
    BiRel(gateways, devices, "Transmisja radiowa", "LoRa RF")

    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  edge-context-source,
  profile: diagrams,
  caption: [Kontekst systemu dla urządzenia brzegowego],
  width: 100%,
)
W trakcie projektowania urządzeń brzegowych zauważono potrzebę ujednolicenia
sposobu tworzenia ich oprogramowania, aby pozwalało na szybką
i niezawodną integrację z resztą systemu, dlatego też zdecydowano się na
stworzenie frameworku dla urządzeń brzegowych.

#pagebreak()
=== Framework dla urządzeń brzegowych
Framework dla urządzeń brzegowych z systemem loris został napisany jako moduł
RTOS Zephyr. Ma on na celu bezproblemowe umożliwienie podłączenia dowolnego
urządzenia opartego na mikrokontrolerze do systemu.

#let edge-container-source = ```mermaid
C4Container

    System_Ext(gateway, "Bramka LoRaWAN", "Odbiera ramki radiowe i przekazuje je do serwera sieciowego")
    System_Boundary(b1, "Urządzenie brzegowe") {
        Container(loris, "Framework ", "Moduł Zephyr", "Zarządza urządzeniem w systemie")
        Container(app, "Oprogramowanie urządzenia", "Aplikacja Zephyr", "Definiuje możliwości urządzenia: sensory i funkcje wraz z callbackami")
        ContainerDb(nvs, "Pamięć nieulotna", "Zephyr ZMS", "Odczyt i zapis do pamięci nieulotnej urządzenia")
    }

    Rel(app, loris, "Rejestruje możliwości, korzysta z bilbioteki frameworku")
    Rel(loris, app, "Wywołuje callbacki sensorów i funkcji")
    BiRel(loris, gateway, "Uplinki / downlinki", "LoRaWAN")
    Rel(loris, nvs, "Zapisuje i odczytuje stan")

    UpdateLayoutConfig($c4ShapeInRow="2", $c4BoundaryInRow="1")
```

#mermaid-figure(
  edge-container-source,
  profile: diagrams,
  caption: [Diagram kontenerów urządzenia brzegowego],
)

Framework opiera się na możliwościach (_capabilities_) urządzenia, które należy
zdefiniować w aplikacji Zephyr. Możliwości urządzenia zostały podzielone na
funkcje oraz sensory. Funkcje mogą być jakimkolwiek zdefiniowanym przez
użytkownika działaniem programu, może być to zarówno fizyczne działanie
aktuatora lub abstrakcyjne działanie w kodzie. Sensory z kolei opierają się na
okresowym raportowaniu wskazanej wartości. Po zdefiniowaniu możliwości
urządzenia należy połączyć się do sieci LoRaWAN oraz uruchomić główną pętlę
biblioteki udostępnianej przez framework, przekazując jej obiekt możliwości.
#figure(
  ```c
    capabilities_init(&capabilities, "food_dispenser", DEVICE_CLASS_A);
    capabilities_add_sensor(
        &capabilities,
        "Weight",
        SENSOR_VALUE_TYPE_INT,
        SENSOR_SEMANTICS_WEIGHT,
        "g",
        &report_weight, // Callback do funkcji pobierającej dane z sensora wagi
        30 // Częstotliwość raportowania (sekundy)
    );

    capabilities_add_function(
        &capabilities,
        "Dispense food",
        FUNC_ARG_TYPE_VOID,
        &turn_on // Callback do funkcji aktuatora
    );

    lr_lw_join_otaa(&cfg, LORAWAN_REGION_EU868); // dołączenie do sieci LoRaWAN za pomocą OTAA
    lr_start(&capabilities); // główna pętla programu
  ```,
  caption: [Przykład integracji inteligentnego paszownika do systemu],
)

W ten sposób wytworzony system nie wymaga od użytkownika wchodzenia w szczegóły
implementacyjne, a jedynie dołączenia własnego urządzenia do systemu za pomocą
przygotowanego API.
#pagebreak()



==== Architektura frameworku

#let edge-component-source = ```mermaid
C4Component

    Container(app, "Oprogramowanie urządzenia", "Aplikacja Zephyr", "Definiuje możliwości urządzenia: sensory i funkcje wraz z callbackami")
    ContainerDb(zms, "Pamięć nieulotna", "Zephyr ZMS")

    Container_Boundary(fw, "Framework") {
        Component(cap, "Capabilities", "Podmoduł capabilities", "Obiekt możliwości: raporty (uplink) i funkcje (downlink)")
        Component(loris, "loris", "Podmoduł loris", "Środowisko wykonawcze modułu")
        Component(nvs, "NVS", "Podmoduł nvs", "Zapis i odczyt w pamięci nieulotnej urządzenia")
        Component(lorawan, "LoRaWAN", "Podmoduł lorawan", "Odpowiada za komunikację LoRaWAN")
        Component(codec, "Protobuf codec", "Podmoduł codec", "Serializacja i deserializacja wiadomości")
    }

    Rel(app, lorawan, "Łączy się do sieci LoRaWAN", "ZMS API")
    Rel(app, loris, "Uruchamia silnik", "loris API")
    Rel(app, cap, "Definiuje możliwości urządzenia", "capabilities API")
    Rel(loris, cap, "Odczytuje możliwości, wywołuje callbacki")
    Rel(loris, codec, "Koduje i dekoduje wiadomości", "codec API")
    Rel(loris, lorawan, "Nadaje uplinki, odbiera downlinki", "lorawan API")
    Rel(loris, nvs, "Zapisuje i odczytuje stan", "nvs API")
    Rel(nvs, zms, "Zapisuje dane", "ZMS API")

    UpdateLayoutConfig($c4ShapeInRow="3", $c4BoundaryInRow="1")
```
#mermaid-figure(
  edge-component-source,
  profile: diagrams,
  caption: [Diagram komponentów frameworku integracyjnego],
)
Silnik frameworku opiera się na przepływie danych między podmodułami, na
które został podzielony framework. Każdy podmoduł odpowiada za wyodrębnioną
funkcjonalność, udostępniając interfejsy gotowe do wykorzystania w
ramach ich integracji. Wspomniana architektura pozwoliła na niezależny od
siebie rozwój oraz testy jednostkowe w obrębie pojedynczego podmodułu.
Rezultatem były przetestowane, gotowe do integracji podmoduły, z których
wyszczególniono:

===== `loris`
Podmoduł loris jest podstawą działania całego silnika. Łączy funkcjonalność
wszystkich podmodułów i stanowi środowisko wykonawcze całego frameworku.

Zarządza wykonywaniem instrukcji z przychodzących poleceń downlink oraz
okresowym raportowaniem uplink, odbierając i nadając pakiety dzięki podmodułowi
LoRaWAN. Do serializacji i deserializacji przychodzących oraz wychodzących
danych używany jest podmoduł kodeku Protobuf.

loris odpowiada także za nawiązanie połączenia z oprogramowaniem serwerowym
oraz zarządza aktualnym stanem urządzenia, zapisując go w nieulotnej pamięci
mikrokontrolera za pomocą podmodułu NVS.

Przepływ danych w trakcie działania programu zorganizowany jest wedle wzorca
asynchronicznego. Dzięki temu program może współbieżnie przetwarzać kolejki z
wiadomościami oraz priorytetyzować przychodzące wiadomości, jako te ważniejsze
do wykonania w momencie ich otrzymania.


===== `capabilities`
Podmoduł możliwości opiera się na zdefiniowaniu zachowania urządzenia, które
opiera się na raportowaniu -- uplinkach oraz funkcjach wykonawczych --
downlinkach. Tym samym powstaje obiekt możliwości który jest częścią
systemowego protokołu komunikacji, obiekt ten jest następnie serializowany i
przesyłany do oprogramowania serwerowego.

===== `nvs`
Podmoduł `nvs` (z ang. _Non-Volatile Storage_ -- pamięć nieulotna) odpowiada za
zapis danych w pamięci nieulotnej urządzenia końcowego. Wykorzystywany jest
m.in. do zapisu licznika `DevNonce` @lorawan_spec używanego podczas OTAA oraz do
trwałego przechowywania stanu systemu.

Wybór ZMS (Zephyr Memory Storage) @zephyr_zms_docs jako modułu bazowego
umożliwia szerokie wsparcie różnych typów pamięci nieulotnej -- na przykład NOR
flash, RRAM i MRAM -- i zapewnia ich optymalne zużycie dzięki funkcji
wyrównywania zużycia (ang. _wear leveling_) na obsługujących ją rodzajach
pamięci.

===== `lorawan`
Podmoduł `lorawan` pełni rolę warstwy pośredniczącej nad wbudowanym stosem
LoRaWAN systemu Zephyr. Enkapsuluje konfigurację parametrów regionalnych oraz
klasy pracy urządzenia, obsługę procedury dołączania do sieci metodami OTAA i
ABP, a także interfejs nadawania _uplinków_ oraz asynchronicznego odbioru
wiadomości _downlink_ przekazywanych do silnika `loris` za pomocą funkcji
zwrotnych (ang. _callback_).


===== `codec`
Podmoduł `codec` odpowiada za serializację (kodowanie) i deserializację
(dekodowanie) danych do i z formatu binarnego Protobuf. Oparty jest na
bibliotece Nanopb, która jest specjalnie zaprojektowana z myślą o systemach z
ograniczonymi zasobami @nanopb_docs. Wybrana biblioteka charakteryzuje się
narzutem rzędu 7~KB pamięci nieulotnej i 1~KB pamięci operacyjnej oraz domyślnie
nie wykorzystuje dynamicznej alokacji pamięci, co eliminuje ryzyko fragmentacji
sterty.

#pagebreak()
==== Wykorzystane wzorce projektowe i architektoniczne
Podczas projektowania frameworku wykorzystano wzorce projektowe i
architektoniczne:
1. *Result* -- jawne zwracanie wyniku operacji za pomocą specjalnego typu
  zamiast polegania na kodach błędu,
2. *Fasada* -- udostępnienie uproszczonego interfejsu API
  (np. `capabilities_init`, `lr_lw_join_otaa`, `lr_start`), który ukrywa przed
  programistą urządzenia złożoność wielowątkowości RTOS Zephyr, serializacji
  Protobuf oraz obsługi stosu LoRaWAN,
3. *Budowniczy* -- stopniowe konstruowanie struktury możliwości urządzenia
  poprzez inicjalizację obiektu oraz rejestrację kolejnych sensorów i funkcji
  przed uruchomieniem pętli głównej frameworku,
4. *Odwrócenie kontroli i funkcje zwrotne* -- przekazanie kontroli nad
  odczytywaniem wartości z sensorów oraz wykonywaniem funkcji do środowiska
  wykonawczego frameworku poprzez rejestrację w nim funkcji zwrotnych
  użytkownika,
5. *Mediator* -- odseparowanie podmodułów (np. `capabilities`, `codec` i
  `lorawan`) i scentralizowanie komunikacji między nimi w głównym podmodule
  `loris`,
6. *Maszyna stanów* -- modelowanie cyklu życia urządzenia w
  oparciu o rozłączne tryby pracy (tryb łączenia oraz tryb standardowy),
7. *Producent--Konsument* -- asynchroniczna wymiana danych pomiędzy wątkami z
  wykorzystaniem kolejek wiadomości,
8. *Adapter* -- izolacja zewnętrznych modułów (np. Zephyr ZMS) za pomocą
  spójnych interfejsów wewnętrznych frameworku.

#pagebreak()
= Implementacja <implementacja>
== Bramka LoRaWAN
W ramach implementacji bramek LoRaWAN wytworzono dwa obrazy Docker,
plik Docker Compose służący do ich automatycznego i powtarzalnego wdrażania,
skrypt Bash zapewniający odpowiednie przekazanie urządzeń do uruchamianych
kontenerów oraz przykładową konfigurację dla pasma 868 MHz.

=== Docker
Wytworzono obrazy:
- aplikacji ChirpStack Concentratord,
- aplikacji ChirpStack MQTT Forwarder wraz z systemem dynamicznej konfiguracji
  na podstawie przekazanych do kontenera zmiennych środowiskowych.

Wdrożenie może być konfigurowane dynamicznie za pomocą zmiennych środowiskowych:
1. `MQTT_BROKER_ADDR` -- adres brokera MQTT Serwera ChirpStack,
2. `MQTT_USERNAME` -- użytkownik połączenia MQTT,
3. `MQTT_PASSWORD` -- hasło połączenia MQTT.

Plik Docker Compose zawiera konfigurację wdrożeniową obu obrazów. Jego zawartość
przedstawia @compose_bramki[listing].
#figure(caption: [Zawartość pliku `docker-compose.yml`])[
  ```yml
  name: gateway-chirpstack-stack
  services:
    init-ipc-permissions:
      image: busybox
      command: ["chown", "-R", "1000:1000", "/tmp/chirpstack"]
      volumes:
        - chirpstack-ipc:/tmp/chirpstack
      restart: "no"

    concentratord:
      build:
        context: ./concentratord/
      devices:
        - "/dev/gpiochip0:/dev/gpiochip0"
        - "/dev/spidev0.0:/dev/spidev0.0"
        - "/dev/i2c-1:/dev/i2c-1"
        - "/dev/ttyAMA0:/dev/ttyAMA0"
      volumes:
        - chirpstack-ipc:/tmp/chirpstack
      group_add:
        - "${DIALOUT_GID:-20}"
        - "${GPIO_GID:-986}"
        - "${I2C_GID:-987}"
        - "${SPI_GID:-989}"
      depends_on:
        init-ipc-permissions:
          condition: service_completed_successfully

    mqtt-forwarder:
      build:
        context: ./mqtt_forwarder/
      depends_on:
        - concentratord
      volumes:
        - chirpstack-ipc:/tmp/chirpstack
      environment:
        - MQTT_BROKER_ADDR=tcp://192.168.1.10:1883

  volumes:
    chirpstack-ipc:
  ```
]<compose_bramki>


Ponieważ komunikacja kontenerów oparta jest na IPC, wykorzystano również lekki
obraz `busybox` do jej inicjalizacji poprzez nadanie odpowiednich uprawnień
systemowi plików we współdzielonym wolumenie.

Do kontenera `concentratord` przekazywane są następujące urządzenia:
- `/dev/gpiochip0` -- kontroler GPIO wykorzystywany do zarządzania układem
  Semtech SX130x,
- `/dev/spidev0.0` -- kontroler SPI wykorzystywany do komunikacji z układem
  Semtech SX130x,
- `/dev/i2c-1` -- kontroler I2C wykorzystywany do odczytów z czujnika
  temperatury na płytce HAT,
- `/dev/ttyAMA0` -- urządzenie wykorzystywane do komunikacji z odbiornikiem GNSS
  na płytce HAT za pomocą UART.

=== Skrypt inicjalizujący urządzenia
Ponieważ wytworzone obrazy polegają na odpowiednim przekazaniu do nich
fizycznych urządzeń, wykonano skrypt w języku Bash do inicjalizacji i
zapewnienia właściwych uprawnień interfejsów sprzętowych.

Działanie skryptu obejmuje m.in.:
- weryfikację dostępności urządzeń,
- wdrożenie koniecznych reguł `udev`,
- przypisanie urządzeniom odpowiednich grup, zgodnych z regułami `udev`,
- przygotowanie pliku `.env` zawierającego prawidłowo przypisane zmienne
  środowiskowe z identyfikatorami grup urządzeń, które są wykorzystywane w pliku
  `docker-compose.yml`,
- opcjonalne wstrzymanie standardowego serwisu `systemd`
  `serial-getty@.service` blokującego działanie UART.

== Opis implementacji silnika frameworku do urządzeń brzegowych
Główny silnik frameworku opiera się na przepływie danych między podmodułami.
Aby sprawnie zaimplementować współbieżne procesowanie kolejek z wiadomościami
postawiono na logiczny podział silnika na wątki wedle kierunku komunikacji.

W ten sposób silnik został podzielony na 5 wątków:
- główny wątek programu,
- wątek przetwarzania kolejki uplink,
- wątek komunikacji uplink,
- wątek przetwarzania kolejki downlink,
- wątek komunikacji downlink.

Komunikacja między poszczególnymi wątkami odbywa się za pomocą kolejek z
wiadomościami (ang. _message queue_). W ten sposób wątek downlink, może
oczekiwać aż w kolejce _downlink_q_ pojawi się wiadomość, którą należy
przetworzyć. Jądro systemu Zephyr ma możliwość usypiania urządzenia jeżeli
wszystkie wątki są bezczynne. Bezczynność wątków rozumiana jest jako brak
aktualnie wykonywanej przez nie pracy, gdzie oczekiwanie na komunikat również się do
tego zalicza. Pozwoliło to na wykorzystanie responsywnej i modularnej
architektury, której wdrożenie cechuje się wysoką energooszczędnością urządzeń.

Sensory wykonujące pomiary mogą mieć różne interwały wybudzeń, dlatego
potrzebny jest sposób zaplanowania ich kolejności bez cyklicznego przeglądania
całej kolejki sensorów. W tym celu zastosowano strukturę kopca minimalnego
(ang. _min heap_), w której priorytetem jest czas najbliższego wybudzenia. Po
wykonaniu odczytu przez sensor do kopca trafia jego kolejny termin wybudzenia.
Następnie z korzenia kopca pobierany jest najwcześniejszy z zaplanowanych
terminów, który wskazuje sensor do obsłużenia w następnej kolejności. Dzięki
temu pomiary są wykonywane w prawidłowej kolejności czasowej, a koszt wyboru
kolejnego sensora wynosi tylko $O(log n)$ zamiast $O(n)$ przy przeszukiwaniu
całej listy.

== Automatyzacje

=== Dostępne automatyzacje

Automatyzacja składa się z identyfikatora (`id`, UUID), nazwy (`name`) oraz
trzech list bloków: wyzwalaczy (`triggers`), warunków (`conditions`) i akcji
(`actions`). Wyzwalacze są od siebie niezależne -- zdarzenie pasujące do
dowolnego z nich rozpoczyna ewaluację reguły. Akcje zostają wykonane tylko
wtedy, gdy spełnione są wszystkie warunki. Urządzenia, czujniki i funkcje
wskazywane są za pomocą nazw, przy czym urządzenie (określane nazwą przyjazną)
musi mieć status `ACTIVE`. Dostępne typy bloków zestawiono w
@tab_bloki_automatyzacji[tabeli].

#figure(
  caption: [Dostępne bloki automatyzacji],
)[
  #set par(justify: false)
  #table(
    columns: (1fr, 1fr, 2fr, 3fr),
    align: (left, left, left, left),
    table.header([*Rodzaj*], [*Typ*], [*Parametry*], [*Działanie*]),
    [Wyzwalacz],
    [`sensor`],
    [`device`, `sensor` oraz opcjonalnie `above`, `below`, `value`, `crossed`,
      `top-bottom`, `changed`],
    [Reakcja na nowy odczyt czujnika],

    [Wyzwalacz], [`time`], [`time`], [Uruchomienie o określonej godzinie],
    [Warunek],
    [`sensor`],
    [`device`, `sensor` oraz `is`, `not` lub `above` i/lub `below`],
    [Sprawdzenie ostatniego odczytu czujnika],

    [Warunek], [`time`], [`after` i/lub `before`], [Sprawdzenie, czy bieżąca godzina mieści się w przedziale],
    [Akcja],
    [`device-call`],
    [`device`, `function`, opcjonalnie `value`, `wake-after`],
    [Wywołanie funkcji urządzenia końcowego],

    [Akcja],
    [`http`],
    [`get`, `post`, `put`, `patch` lub `delete`; opcjonalnie `text` lub `json`,
      `headers`],
    [Wysłanie żądania HTTP(S)],
  )
]<tab_bloki_automatyzacji>

==== Wyzwalacze

Wyzwalacz `sensor` działa w jednym z czterech trybów, zależnie od podanych
parametrów:
- *nowy odczyt* -- bez dodatkowych parametrów; reakcja na każdy odczyt,
- *wartość* -- `value`; odczyt jest równy podanej wartości,
- *zakres* -- `above` i/lub `below`; odczyt spełnia warunek
  $"above" <= x < "below"$,
- *przekroczenie progu* -- `crossed`; wartość przekracza próg w górę lub, przy
  `top-bottom: true`, w dół względem poprzedniego odczytu.

Tryby zakresu i przekroczenia progu dotyczą wyłącznie czujników liczbowych.
Parametr `changed: true` w trzech pierwszych trybach ogranicza wyzwolenie do
odczytów różnych od poprzednich. Przekroczenie progu może zostać również
zapisane jako osobny typ `sensor-crossed` z parametrami `value` i `topBottom`.

Wyzwalacz `time` przyjmuje godzinę w postaci napisu `"HH:MM"` lub obiektu z
polami `hour` i `minute` (domyślnie 0). Zdarzenia czasowe generowane są raz na
minutę.

==== Warunki

Warunek `sensor` porównuje ostatni odczyt przechowywany w _StateCache_:
`is` sprawdza równość, `not` -- różność, a `above` i `below` -- przynależność do
przedziału domkniętego z lewej i otwartego z prawej strony. Jeżeli czujnik nie
przesłał jeszcze żadnego odczytu, warunek nie jest spełniony.

W warunku `time` granica `after` należy do przedziału, a `before` nie. Gdy
`after` jest późniejsze niż `before`, przedział obejmuje północ. Wyzwalacze i
warunki czasowe korzystają z czasu lokalnego serwera.

==== Akcje

Akcja `device-call` kolejkuje downlink _Call_. Typ parametru `value` musi być
zgodny z typem argumentu funkcji, a dla funkcji typu `void` parametr należy
pominąć. Opcjonalny parametr `wake-after` określa liczbę sekund do wymuszonego
wybudzenia urządzenia.

Akcja `http` umożliwia integrację z usługami zewnętrznymi, np. serwisem
powiadomień. Treść żądania (`text` albo `json`) jest dołączana dla metod `post`,
`put` i `patch`. Nagłówki definiuje się jako listę par `header` i `value`, których
wartości mogą zawierać wyłącznie znaki ASCII. Żądanie ma limit czasu 5~s, a kod
odpowiedzi spoza zakresu 2xx oznacza niepowodzenie akcji.

Wszystkie akcje danej automatyzacji wykonywane są równolegle, dlatego reguła nie
powinna zakładać kolejności ich zakończenia.

=== Format reguł i jego transformacja

Użytkownik zapisuje reguły w formacie YAML, który jest czytelniejszy przy ręcznej
edycji, natomiast REST API przyjmuje i zwraca format JSON. Pliki i edytor
zawierają listę automatyzacji. W YAML typ bloku jest kluczem, pod którym
znajdują się parametry (@listing_reguly_yaml[listing]).

#figure(caption: [Przykładowa automatyzacja w formacie YAML])[
  ```yaml
  - id: 7c1e4b2a-9d53-4f0a-b8e6-2a41c9d7f315
    name: Przegrzanie gleby
    triggers:
      - sensor:
          device: Plant monitor
          sensor: Soil temp sensor
          above: 30
          changed: true
    conditions:
      - time:
          after: "08:00"
          before: "20:00"
    actions:
      - device-call:
          device: Plant monitor
          function: Beep for n msecs
          value: 500
      - http:
          post: https://ntfy.sh/loris-demo
          text: Temperatura gleby osiagnela 30 C
  ```
]<listing_reguly_yaml>

W formacie JSON typ bloku trafia do pola `$type`, obok pozostałych parametrów
(@listing_reguly_json[listing]). Pole to pełni rolę dyskryminatora, na podstawie
którego biblioteka `System.Text.Json` wybiera właściwą klasę DTO.

#figure(caption: [Ta sama automatyzacja w formacie JSON])[
  ```json
  [{
    "id": "7c1e4b2a-9d53-4f0a-b8e6-2a41c9d7f315",
    "name": "Przegrzanie gleby",
    "triggers": [{
      "$type": "sensor",
      "device": "Plant monitor",
      "sensor": "Soil temp sensor",
      "above": 30,
      "changed": true
    }],
    "conditions": [{
      "$type": "time",
      "after": "08:00",
      "before": "20:00"
    }],
    "actions": [
      {
        "$type": "device-call",
        "device": "Plant monitor",
        "function": "Beep for n msecs",
        "value": 500
      },
      {
        "$type": "http",
        "post": "https://ntfy.sh/loris-demo",
        "text": "Temperatura gleby osiagnela 30 C"
      }
    ]
  }]
  ```
]<listing_reguly_json>

Transformacja odbywa się po stronie klientów, dzięki czemu Backend obsługuje
tylko jedną reprezentację danych.

#pagebreak()
=== Obsługa w kliencie CLI

Polecenia `loris validate` oraz `loris apply` przyjmują jeden lub więcej plików
YAML. Klient przekształca każdy blok do postaci z polem `$type`, łączy listy
reguł ze wszystkich plików i wysyła je jako jeden dokument JSON odpowiednio na
endpoint `/api/automations/validate` lub `/api/automations/apply`. Błędy zwrócone
przez Backend są wypisywane wraz z nazwą reguły i wskazaniem błędnego pola.

=== Obsługa w interfejsie webowym

Aktualne reguły pobierane są z `/api/automations`, a następnie przekształcane z
JSON na YAML z pominięciem pól o wartości `null`. Edytor CodeMirror na bieżąco
sygnalizuje błędy składni YAML. Przed walidacją lub zapisem tekst jest ponownie
konwertowany do formatu JSON. Poprawność merytoryczną reguł sprawdza wyłącznie
Backend, a zwrócone przez niego błędy wyświetlane są pod edytorem.

=== Obsługa w oprogramowaniu serwerowym

Backend deserializuje dokument JSON do obiektów DTO, odrzucając przy tym reguły
o powtarzających się identyfikatorach. Następnie każdy blok jest walidowany, m.in.
pod kątem istnienia urządzeń oraz zgodności typów. Walidacja i aplikowanie reguł
dostępne są tylko dla administratora.

Operacja _apply_ zastępuje cały dotychczasowy zbiór automatyzacji -- reguły
nieobecne w przesłanym dokumencie zostają usunięte. Jeżeli choć jedna reguła jest
błędna, żadna zmiana nie jest wprowadzana. Poprawne reguły są kompilowane do
delegatów, umieszczane w indeksie i zapisywane w bazie danych w kolumnach typu
`jsonb`. Po ponownym uruchomieniu serwera są one odczytywane z bazy i
kompilowane na nowo, a reguły, które przestały być poprawne, zostają pominięte.

#pagebreak()
= Demonstracja produktu programowego
== Przykładowe urządzenia końcowe
W ramach przykładowego wdrożenia systemu przygotowano 3 różne przykładowe
urządzenia końcowe pozwalające zobrazować 2 ważne sytuacje dla systemu:
- automatyzacja na podstawie danych z czujników na tym samym urządzeniu,
- automatyzacja na podstawie danych z czujników z innego urządzenia.

=== Urządzenie 1 -- monitor roślin
Głównym zadaniem monitora roślin jest pomiar warunków uprawy i hodowli za pomocą
trzech sensorów:
- czujnika temperatury otoczenia DS18B20,
- sondy temperatury gleby opartej na DS18B20,
- pojemnościowego czujnika wilgotności gleby DFRobot.

Urządzenie posiada również 4 elementy wykonawcze:
- czerwoną diodę LED,
- żółtą diodę LED,
- zieloną diodę LED,
- aktywny brzęczek z generatorem.

Do celów informacyjnych do układu dołączona została również dioda LED RGB o
wspólnej katodzie.


==== Schemat elektroniczny i budowa
Schemat monitora został przedstawiony na @schemat_monitora[rysunku].

#align(center)[
  #figure(caption: [Schemat elektroniczny monitora roślin])[
    #image("assets/plant_monitor_schematic.pdf", height: 43%)
  ]<schemat_monitora>
]

Aby zabezpieczyć urządzenie, zaprojektowano i wydrukowano w technologii 3D
obudowę do niego, która została przedstawiona na @obudowa_monitor[rysunku].

#align(center)[
  #figure(caption: [Urządzenie 1 bez pokrywy (po lewej); urządzenie 1 w pełnej
    obudowie (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/monitor_bez_pokrywy.webp"), image("assets/monitor.webp"),
    )
  ]<obudowa_monitor>
]

==== Oprogramowanie
Poniższa procedura demonstruje wykorzystanie frameworka _loris_ z perspektywy
programisty urządzeń końcowych na przykładzie integracji monitora roślin w
ramach wdrożenia demonstracyjnego. Ze względu na to, że proces tworzenia
aplikacji Zephyr dla kolejnych urządzeń przebiega analogicznie i różni się
jedynie obsługą konkretnych czujników oraz funkcji wykonawczych, pełny przebieg
pokazano wyłącznie dla urządzenia 1.

Wytworzenie oprogramowania składało się z następujących kroków#footnote[Część
  detali specyficznych dla urządzenia została pominięta w celu zachowania
  przejrzystości -- pokazane zostały jedynie przykładowe elementy potrzebne do
  obsłużenia brzęczka oraz sondy temperatury]:
1. Pobranie RTOS Zephyr zgodnie z dokumentacją systemu @zephyr_getting_started,
2. Utworzenie nowej aplikacji Zephyr,
3. Pobranie repozytorium systemu _loris_,
#pagebreak()
4. Dołączenie modułu `loris` do aplikacji za pomocą pliku `CMakeLists.txt`
  przedstawionego na @monitor_cmake[listingu].
  #figure(caption: [Zawartość pliku `CMakeLists.txt` dołączającego moduł `loris`.])[
    ```cmake
    cmake_minimum_required(VERSION 3.28.0)

    list(APPEND EXTRA_ZEPHYR_MODULES
      # ścieżka do modułu libloris w pobranym repozytorium
      ${CMAKE_CURRENT_SOURCE_DIR}/../../modules/libloris/ 
    )

    find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})

    project(
      plant_monitor
      VERSION 1.0
      DESCRIPTION "Plant monitor"
      LANGUAGES C
    )

    target_sources(app PRIVATE src/main.c)
    ```
  ]<monitor_cmake>
#pagebreak()
5. Włączenie wymaganych modułów za pomocą pliku konfiguracji `prj.conf`
  przedstawionego na @monitor_conf[listingu].
  #figure(caption: [Fragment pliku `pjr.conf` odpowiedzialny za włączenie modułu
    `loris` oraz modułów do obsługi brzęczka i sondy.])[

    ```ini
    CONFIG_LORIS=y
    CONFIG_LORIS_RECONNECT_INTERVAL=10
    CONFIG_LORA=y
    CONFIG_LORAWAN=y
    CONFIG_LORAWAN_SYSTEM_MAX_RX_ERROR=100
    CONFIG_LORAWAN_REGION_EU868=y
    CONFIG_MIN_HEAP=y
    CONFIG_ZMS=y
    CONFIG_FLASH=y
    CONFIG_FLASH_MAP=y
    CONFIG_MAIN_STACK_SIZE=16384
    CONFIG_IDLE_STACK_SIZE=2048
    CONFIG_ISR_STACK_SIZE=2048

    CONFIG_PM=y
    CONFIG_PM_DEVICE=y
    CONFIG_PM_LOG_LEVEL_DBG=y
    CONFIG_COUNTER=y

    # włączenie modułów potrzebnych do obsługi brzęczka i sondy
    CONFIG_BUZZER=y
    CONFIG_BUZZER_GPIO=y

    CONFIG_SENSOR=y
    CONFIG_W1=y
    CONFIG_W1_NET=y

    # reszta ustawień, specyficzna dla danego urządzenia
    # ...
    ```
  ]<monitor_conf>
#pagebreak()
6. Zdefiniowanie konfiguracji sprzętowej urządzenia -- zwłaszcza modułu LoRa --
  w pliku `app.overlay`. Wybrany fragment pliku zawiera @monitor_dto[listing].
  #figure(caption: [Fragment pliku `app.overlay` definiujące potrzebną
    konfigurację sprzętową.])[
    ```c
    &spi3 {
      status = "okay";
      cs-gpios = <&gpio0 5 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
      sx1276: lora@0 {
        compatible = "semtech,sx1276";
        reg = <0>;
        reset-gpios = <&gpio0 21 GPIO_ACTIVE_LOW>;
        dio-gpios = <&gpio0 16 (GPIO_PULL_DOWN | GPIO_ACTIVE_HIGH)>,
          <&gpio0 17 (GPIO_PULL_DOWN | GPIO_ACTIVE_HIGH)>;
        spi-max-frequency = <1000000>;
        power-amplifier-output = "pa-boost";
      };
    };

    // przykład konfiguracji brzęczka oraz sondy temperatury
    / {
      aliases {
        lora0 = &sx1276;
        soil-temp-sensor = &soil_ds18b20;
        buzzer = &buzzer;
      };

      buzzer: buzzer {
        compatible = "gpio-buzzer";
        gpios = <&gpio1 0 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
      };

      w1_bus: w1-bus {
        compatible = "zephyr,w1-gpio";
        gpios = <&gpio1 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
        status = "okay";

        soil_ds18b20: soil_ds18b20 {
          compatible = "maxim,ds18b20";
          family-code = <0x28>;
          resolution = <12>;
          status = "okay";
        };
      };
    };

    // reszta konfiguracji sprzętowej układu
    // ...
    ```
  ]<monitor_dto>

7. Zdefiniowanie funkcji obsługujących czujniki oraz funkcje w pliku
  `src/main.c`. Przykład obsługi sondy temperatury przedstawia
  @monitor_sonda[listing].
  #figure(caption: [Funkcje obsługujące sondę temperatury w pliku
    `src/main.c`.])[
    ```c
    static const struct device* soil_temp_sensor =
      DEVICE_DT_GET(DT_ALIAS(soil_temp_sensor));

    bool read_temp(const struct device* dev, struct sensor_value* out) {
      if (sensor_sample_fetch_chan(dev, SENSOR_CHAN_AMBIENT_TEMP) != 0) {
        return false;
      }

      if (sensor_channel_get(dev, SENSOR_CHAN_AMBIENT_TEMP, out) != 0) {
        return false;
      }

      return true;
    }

    result_t report_soil_temp(report_t* out, sensor_t* sensor) {
      set_info_led(0, 80, 0);

      struct sensor_value sensor_value;
      float value;
      if (!read_temp(soil_temp_sensor, &sensor_value)) {
        set_info_led(0, 0, 0);
        return ERROR;
      }
      value = sensor_value_to_float(&sensor_value);

      *out = (report_t){ .sensor_id = sensor->id,
                         .which_value = REPORT_VALUE_FLOAT,
                         .value.float_val = value };
      set_info_led(0, 0, 0);
      return OK;
    }
    ```
  ]<monitor_sonda>

  #colbreak()
  Przykład obsługi brzęczka został przedstawiony na  @monitor_brzeczek[listingu].
  #figure(caption: [Funkcje obsługujące brzęczek w pliku `src/main.c`])[
    ```c
    static const struct device* buzzer = DEVICE_DT_GET(DT_ALIAS(buzzer));

    result_t function_buzz_beep(void* v_msecs) {
      int32_t msecs = *(int32_t*)v_msecs;
      if (msecs < 0) {
        LOG_WRN("Invalid beep time: %d - smaller than 0", msecs);
        return ERROR;
      }

      buzzer_beep(buzzer, msecs);
      k_sleep(K_MSEC(msecs));
      return OK;
    }
    ```
  ]<monitor_brzeczek>

8. Konfiguracja i dołączenie do sieci LoRaWAN w pętli głównej w pliku
  `src/main.c`. Proces ten został przedstawiony na @monitor_lora[listingu].
  #figure(caption: [Proces konfiguracji i dołączenia do sieci LoRaWAN na
    urządzeniu brzegowym])[
    ```c
    uint8_t dev_eui[] = LORAWAN_DEV_EUI;
    uint8_t join_eui[] = LORAWAN_JOIN_EUI;
    uint8_t app_key[] = LORAWAN_APP_KEY;

    lr_lw_join_otaa_config_t cfg = {
      .dev_eui = dev_eui,
      .join_eui = join_eui,
      .app_key = app_key,
      .nwk_key = app_key,
    };

    while (lr_lw_join_otaa(&cfg, LORAWAN_REGION_EU868) != LR_LW_OK) {
      k_sleep(K_SECONDS(REJOIN_RETRY_SECONDS));
    }

    if (lr_lw_set_datarate(LORAWAN_DR_5) != LR_LW_OK) {
      LOG_ERR("Failed to set datarate!");
    }
    ```
  ]<monitor_lora>
#pagebreak()
9. Inicjalizacja frameworku i podpięcie czujników oraz funkcji w pętli głównej w
  pliku `src/main.c`. Przykład dla brzęczka i sondy zawiera
  @monitor_capabilities[listing].
  #figure(caption: [Proces inicjializacji frameworku i dodania brzęczka oraz
    sondy])[
    ```c
    capabilities_t capabilities;

    capabilities_init(&capabilities, "plant-monitor", DEVICE_CLASS_A);
    capabilities_add_sensor(
        &capabilities,
        "Soil temp sensor",
        "Measures the temperature of the soil",
        SENSOR_VALUE_TYPE_FLOAT,
        SENSOR_SEMANTICS_TEMPERATURE,
        "C",
        &report_soil_temp,
        60
    );

    capabilities_add_function(
        &capabilities,
        "Beep for n msecs",
        "Buzzer beep",
        FUNC_ARG_TYPE_INT,
        &function_buzz_beep
    );
    ```
  ]<monitor_capabilities>
10. Wywołanie głównej pętli frameworku w pętli głównej w pliku `src/main.c`.
  Odpowiedzialny za to fragment kodu przedstawiony został na
  @monitor_main_loop[listingu].
  #figure(caption: [Wywołanie głównej pętli frameworku na urządzeniu
    brzegowym])[
    ```c
    lr_start(&capabilities);
    ```
  ]<monitor_main_loop>
11. Zbudowanie aplikacji i wgranie jej na mikrokontroler za pomocą poleceń w
  powłoce. Polecenia w odpowiedniej kolejności zawiera @monitor_flash[listing].
  #figure(caption: [Zbudowanie i wgranie aplikacji na urządzenie brzegowe])[
    ```bash
    # w katalogu aplikacji
    west build -p always -b "doit_esp32_devkit_v1/esp32/procpu" 
    west flash
    ```
  ]<monitor_flash>

Po udanym wgraniu skompilowanego oprogramowania na mikrokontroler urządzenie
jest gotowe do pracy w systemie _loris_.



#pagebreak()
=== Urządzenie 2 -- irygator roślin
Przeznaczeniem irygatora roślin jest automatyzacja podlewania upraw na podstawie
odczytów z monitora roślin. Wykorzystana do tego została pompa perystaltyczna
zasilana napięciem 5~V.

Urządzenie udostępnia 3 funkcje wirtualne:
- włączenie pompy,
- włączenie pompy na $N$ sekund,
- wyłączenie pompy
oraz 1 wirtualny czujnik:
- stan pompy (włączona/wyłączona).


==== Schemat elektroniczny i budowa
Schemat irygatora został przedstawiony na @schemat_irygatora[rysunku].

#align(center)[
  #figure(caption: [Schemat elektroniczny irygatora roślin])[
    #image("assets/plant_irrigator_schematic.pdf", height: 43%)
  ]<schemat_irygatora>
]

#pagebreak()
Do tego urządzenia również została zaprojektowana i wydrukowana obudowa
(przedstawiona na @obudowa_irygatora[rysunku]).

#align(center)[
  #figure(caption: [Urządzenie 2 bez pokrywy (po lewej); urządzenie 2 w pełnej
    obudowie (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/irygator_bez_pokrywy.webp"), image("assets/irygator.webp"),
    )
  ]<obudowa_irygatora>
]

#pagebreak()
=== Urządzenie 3 -- inteligentny paszownik
Schemat prototypu inteligentnego paszwonika został przedstawiony na
@schemat_paszownika[rysunku].

#align(center)[
  #figure(caption: [Schemat elektroniczny inteligentnego paszownika])[
    #image("assets/food_dispenser_schematic.pdf", height: 43%)
  ]<schemat_paszownika>
]

Do urządzenia zaprojektowano układ elektroniczny wraz z obudową z elementami
druku 3D przedstawioną na @paszownik[rysunku]. Pomiar wagi w urządzeniu został
zrealizowany na podstawie tensometrów połączonych w mostek Wheatstone'a.

#align(center)[
  #figure(caption: [Paszownik z zewnątrz (po lewej); Układ elektroniczny (po prawej)])[
    #grid(
      columns: 2,
      gutter: 1em,
      image("assets/paszownik.webp", height: 35%), image("assets/paszownik_uklad.webp", height: 35%),
    )
  ]<paszownik>
]

== Bramka LoRaWAN
Do przykładowego wdrożenia systemu wytworzono dwie identyczne bramki LoRaWAN.
Każda bramka składa się z:
- komputera jednopłytkowego Raspberry Pi 5,
- modułu WM1302-SPI-EU868 firmy Seeed Studio opartego na układzie Semtech SX1302,
- anteny LoRa dla pasma 868 MHz,
- anteny GNSS,
- HAT-a firmy Seeed Studio umożliwiającego podłączenie modułu WM1302 za pomocą
  interfejsu SPI.

Dla bramki zaprojektowano i wydrukowano obudowę 3D, którą przedstawiono na
@obudowa_bramki[rysunku].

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

#pagebreak()
=== Wdrożenie
Każdą bramkę wdraża się niezależnie. Proces ten składa się z następujących
kroków dokonywanych na Raspberry Pi 5:
1. Pobranie repozytorium _loris_ i przejście do odpowiedniego katalogu:
  ```bash
  git clone https://github.com/zpi-loris/loris.git loris
  cd loris/images/gateway
  ```
2. Włączenie interfejsów SPI, I2C oraz UART za pomocą polecenia:
  ```bash
  sudo raspi-config
  ```
  Funkcje interfejsów:
  - SPI -- komunikacja z SX1302,
  - I2C -- odczyt z czujnika temperatury na płytce HAT,
  - UART -- komunikacja z odbiornikiem GNSS na płytce HAT.
3. Upewnienie się, że wszystkie potrzebne urządzenia są dostępne:
  ```bash
  ls -l /dev/spidev0.0 /dev/gpiochip0 /dev/i2c-1 /dev/ttyAMA0
  ```
4. Uruchomienie skryptu zapewniającego odpowiednie przekazanie urządzeń do
  kontenerów Docker i wyłączającego blokujący UART serwis `systemd`:
  ```bash
  sudo ./setup-devices run
  ```
5. Dostosowanie konfiguracji w pliku `docker-compose.yml`. Należy odpowiednio
  ustawić zmienną środowiskową `MQTT_BROKER_ADDR` na adres brokera MQTT Serwera
  ChirpStack -- definiuje się ją dla kontenera `mqtt-forwarder` w bloku
  `environment`. Przykładowa konfiguracja:
  ```yaml
  mqtt-forwarder:
    build:
      context: ./mqtt_forwarder/
    depends_on:
      - concentratord
    volumes:
      - chirpstack-ipc:/tmp/chirpstack
    environment:
      - MQTT_BROKER_ADDR=tcp://192.168.55.36:1883
  ```
6. Opcjonalne dostosowanie konfiguracji w ChirpStack Concentratord w pliku
  `concentratord/concentratord.toml` -- repozytorium domyślnie zawiera
  konfigurację dostosowaną pod pasmo 868 MHz.
7. Uruchomienie oprogramowania bramki za pomocą polecenia:
  ```bash
  docker compose up -d
  ```
#pagebreak()
8. Odszukanie identyfikatora bramki (Gateway EUI) w logach uruchomionych serwisów:
  ```bash
  docker compose logs concentratord
  ```
  Identyfikator bramki składa się z 16 znaków w zapisie szesnastkowym i wygląda
  w następujący sposób: `0019b125faa73ca9`.
9. Dodanie bramki z uzyskanym identyfikatorem do Serwera ChirpStack za pomocą
  interfejsu webowego (@dodanie_bramki[rysunek]):
  #align(center)[
    #figure(caption: [Dodanie nowej bramki do Serwera ChirpStack])[
      #image("assets/dodanie_bramki_do_chirpstacka.png")
    ]<dodanie_bramki>
  ]

Po dodaniu bramki do Serwera ChirpStack jest ona gotowa do pracy w systemie
_loris_.

#pagebreak()
== Platforma IoT
=== Klient CLI
==== Instalacja
Aby zainstalować klienta CLI, należy wykonać polecenia zaprezentowane na
@cli_instalacja[listingu].
#figure(caption: [Instalacja klienta CLI])[
  ```bash
  git clone https://github.com/zpi-loris/loris.git loris
  cd loris/cli
  uv tool install .

  # można wykorzystać inne narzędzia do instalacji, np.
  # pipx install .
  # pip install .
  ```
]<cli_instalacja>

==== Konfiguracja
Konfiguracji klienta CLI dokonuje się za pomocą zmiennej środowiskowej
`LORIS_SOCKET`, która wskazuje ścieżkę do gniazda UDS wykorzystywanego do
komunikacji z backendem. Domyślnie przyjmuje ona wartość `/tmp/loris.socket`.

==== Wykorzystanie
Wykorzystanie klienta, po jego zainstalowaniu, opiera się na poleceniu
`loris`.

Aby wyświetlić dostępne opcje należy skorzystać z flagi `--help`. Wynik wywołania został przedstawiony na
@cli_help[listingu].
#figure(caption: [Wynik wywołania klienta CLI z flagą `--help`])[
  ```man
  $ loris --help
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
  ```
]<cli_help>

#pagebreak()
W poniższych przykładach przyjęto następujące oznaczenia:
- `<arg>` -- miejsce na wpisanie argumentu o nazwie "arg",
- `[arg ...]` -- lista argumentów o nazwie "arg",
- `[...]` -- fragment pominięty w celu utrzymania czytelności.

Klient CLI udostępnia m.in. podpolecenia:
1. `loris devices` -- narzędzie wypisuje wszystkie urządzenia zarejestrowane w
  systemie. Jego przykładowy wynik przedstawiono na @cli_devices[listingu].
  #figure(
    caption: [Przykład wywołania podpolecenia `loris devices`.],
  )[
    ```man
    $ loris devices
    ############ Plant monitor #############

    devEui: 2EF2C23B9E789774
    deviceName: plant-monitor
    deviceStatus: active
    Functions:
        1. Name: Set LED green
           Description: 0-100
           ArgType: int
           [...]
    Sensors:
        1. Name: Environment temp sensor
           Description:
           Semantics: temperature
           Unit: C
           [...]

    ########### Plant irrigator ############
    [...]
    ```
  ]<cli_devices>
2. `loris device` -- zbiór podpoleceń do zarządzania urządzeniami obejmujący
  m.in.:
  - `loris device accept <nazwa_urzadzenia>` -- zatwierdza oczekujące urządzenie
    w systemie,
  - `loris device disconnect <nazwa_urzadzenia>` -- odłącza aktywne urządzenie
    od systemu,
  - `loris device rename <aktualna_nazwa> <nowa_nazwa>` -- zmienia nazwę
    urządzenia.

  #colbreak()
  Pełny zbiór podpoleceń `loris device` przedstawiony został na
  @cli_device_help[listingu].
  #figure(caption: [Podpolecenia `loris device`])[
    ```man
    $ loris device --help
    usage: loris device [-h] [-d] [-l] {accept,disconnect,ignore,get,rename,replace,remove,invoke} ...

    positional arguments:
      {accept,disconnect,ignore,get,rename,replace,remove,invoke}
                            Device actions
        accept              Accept the device
        disconnect          Disconnect the device
        ignore              Ignore the device
        get                 Get information about the device
        rename              Rename the device (changes the friendlyName)
        replace             Replace the device (requires the same capabilities)
        remove              Remove the device
        invoke              Invoke the device function

    options:
      -h, --help            show this help message and exit
      -d, --by-eui          Select the device by EUI
      -l, --long            Use a long listing format
    ```
  ]<cli_device_help>
3. `loris validate [plik_automatyzacji ...]` -- walidacja podanych plików reguł
  automatyzacji,
4. `loris apply [plik_automatyzacji ...]` -- zastosowanie podanych plików reguł
  automatyzacji.

W celu uzyskania dodatkowych informacji na temat wybranego podpolecenia należy
wywołać polecenie `loris <podpolecenie> --help`. Przykład takiego polecenia
został przedstawiony na @cli_subcommand_help[listingu].
#figure(caption: [Przykład uzyskania dodatkowych informacji na temat
  podpolecenia `loris device get`])[
  ```man
  $ loris device get --help
  usage: loris device get [-h] device

  positional arguments:
    device      Friendly name (default) or EUI (-d) of the device

  options:
    -h, --help  show this help message and exit
  ```
]<cli_subcommand_help>

#pagebreak()
=== Klient webowy

Klient webowy jest aplikacją typu SPA, której wynikiem budowania są statyczne pliki
(HTML, JavaScript, CSS). Z tego powodu w środowisku produkcyjnym nie wymaga ona
środowiska uruchomieniowego Node.js, a pliki mogą być serwowane przez dowolny
serwer HTTP, na przykład nginx.

==== Wdrożenie

Do wdrożenia klienta webowego wymagane są:

- Środowisko Node.js w wersji 26 lub wyższej wraz z menedżerem pakietów npm
  (wymagane jedynie do zbudowania aplikacji, na serwer HTTP wystarczy skopiować
  zbudowane pliki). Instrukcja instalacji znajduje się na stronie projektu
  @nodejs_install.
- Uruchomiony Backend platformy IoT (wdrożenie opisane w dalszej części
  dokumentacji).
- Serwer HTTP (tylko dla wdrożenia produkcyjnego).

Aby wdrożyć klienta webowego w środowisku produkcyjnym należy w pierwszej
kolejności zbudować statyczne pliki przy użyciu poleceń przedstawionych na
@web_gui_prod_deploy[listingu]. Zbudowane pliki statyczne będą znajdować się w
folderze `dist`, jego zawartość należy udostępnić za pomocą serwera HTTP
(przykładową konfigurację dla serwera nginx opisano w oficjalnym przewodniku
@nginx_beginners_guide).

#figure(caption: [Budowanie wersji produkcyjnej interfejsu webowego])[
  ```bash
  git clone https://github.com/zpi-loris/loris.git
  cd loris/web_gui
  npm ci
  npm run build
  ```
]<web_gui_prod_deploy>

Aby uruchomić klienta webowego w trybie deweloperskim umożliwiającym automatyczne
przeładowanie aplikacji, należy wykonać polecenia przedstawione na
@web_gui_dev_deploy[listingu]. Aplikacja będzie serwowana lokalnie na porcie 5173.

#figure(caption: [Uruchomienie klienta webowego w trybie deweloperskim])[
  ```bash
  git clone https://github.com/zpi-loris/loris.git
  cd loris/web_gui
  npm install
  npm run dev
  ```
]<web_gui_dev_deploy>

==== Konfiguracja

Aby określić adres API serwera, do którego aplikacja webowa ma wysyłać
zapytania, należy przed zbudowaniem aplikacji ustawić wartość zmiennej
środowiskowej `VITE_API_BASE_URL`. W przypadku, w którym zmienna ta nie zostanie
ustawiona, domyślnie tym adresem będzie #linebreak(justify: true)`http://localhost:5158`. Zmienna
środowiskowa jest dołączana do aplikacji na etapie budowania plików statycznych,
dlatego zmiana adresu API wymaga ponownego zbudowania aplikacji.

#pagebreak()
=== Backend

Oprogramowanie serwerowe przeznaczone na systemy produkcyjne powinno zostać
odpowiednio przygotowane przed wdrożeniem. Zalecane są dwie ścieżki:
wykorzystanie skonteneryzowanej aplikacji lub uruchomienie jej jako usługi
_systemd_ w systemach GNU/Linux. Niezależnie od metody zaleca się również
zabezpieczenie aplikacji poprzez warstwę pośredniczącą w komunikacji TCP/IP,
jaką jest _reverse proxy_. W dokumentacji frameworku ASP.NET Core opisano
proces wdrażania opartych na nim aplikacji @asp_net_docs_publishing.

==== Wdrożenie

Aplikacja umożliwia uruchomienie w dwóch trybach określonych przez zmienne
środowiskowe: `Development` oraz `Production`. Poniżej opisano przykładowy
przebieg wdrożenia i uruchomienia aplikacji na serwerze Debian GNU/Linux 13 w
środowisku `Development`. Wymagania systemowe:

- Dostępne środowisko .NET SDK w wersji 10. Opis instalacji znajduje się na
  stronie firmy Microsoft @dotnet_install.
- Narzędzie CLI Entity Framework Core. Przy zainstalowanym środowisku .NET
  należy użyć komendy:
  ```bash
  dotnet tool install --global dotnet-ef
  ```
- Docker

Proces składa się z następujących kroków:

1. Pobranie repozytorium _loris_ i przejście do odpowiedniego katalogu
  ```bash
  git clone https://github.com/zpi-loris/loris loris
  cd loris/images/timescaledb
  ```
2. Weryfikacja konfiguracji docker-compose.yml. Przygotowany plik zawiera
  domyślne zmienne środowiskowe przeznaczone do przykładowej pracy. W
  zastosowaniach produkcyjnych rekomendowana jest modyfikacja danych
  dostępowych do bazy danych. Należy nadmienić, że plik konfiguruje panel
  administratora pgAdmin 4 z opcjami, które nie nadają się do środowisk
  produkcyjnych.

3. Uruchomienie serwisu bazodanowego za pomocą polecenia:
  ```bash
  docker compose up -d
  ```
4. Przejście do katalogu oprogramowania serwerowego a następnie skonfigurowanie
  aplikacji (opisane w #link(<konfiguracja_backend>)[konfiguracji]):
  ```bash
  cd loris/app/src/loris
  # konfiguracja pliku appsettings.Development.json opisana w dalszej części
  ```
#pagebreak()
5. Zaaplikowanie migracji a następnie uruchomienie aplikacji:
  ```bash
  dotnet ef database update
  dotnet run
  ```

#pagebreak()
==== Konfiguracja aplikacji<konfiguracja_backend>

@appsettings przedstawia zawartość pliku z przykładowymi ustawieniami. Aby
skonfigurować aplikację należy skopiować plik oraz zapisać go pod ścieżką
`appsettings.Development.json` oraz uzepełnić pola według opisu.

#figure(caption: [Zawartość pliku `appsettings.Development.Example.Json`])[

  ```json
  {
    "Logging": {
      "LogLevel": {
        "Default": "Debug",
        "Microsoft.EntityFrameworkCore": "Warning"
      }
    },
    "Kestrel": {
      "Endpoints": {
        "Http": {
          "Url": "http://0.0.0.0:5158"
        }
      }
    },
    "ConnectionStrings": {
      "Timescale": ""
    },
    "Chirpstack": {
      "Integration": {
        "Host": "",
        "Port": "",
        "ApplicationId": "",
        "ReconnectInterval": "",
        "ConnectTimeout": ""
      },
      "DeviceService": {
        "Host": "",
        "Port": "",
        "ApiToken": "",
        "Downlink": {
          "RetryCount": 3
        }
      }
    },
    "JwtSettings": {
      "Key": "this-is-a-demo-key-please-replace-with-a-long-random-secret",
      "Issuer": "https://loris.com",
      "Audience": "https://loris-api.com",
      "ExpiryMinutes": 15
    }
  }
  ```
]<appsettings>

#pagebreak()
Wyjaśnienie elementów konfiguracji:
- *`Kestrel.Endpoints.Http.Url`* -- _Wymagany_ -- Określa adres i port na którym serwer webowy
  będzie nasłuchiwał zapytań HTTP. Adres `0.0.0.0` oznacza wszystkie adresy.
- *`ConnectionStrings.Timescale`* -- _Wymagany_ -- Ciąg znaków uwierzytelniający połączenie z
  bazą danych. Dla przykładowej konfiguracji bazy danych z pliku
  `docker-compose.yml` jest równy:
  `Host=localhost;Port=6543;Database=loris;Username=postgres;Password=password`
- *`ChirpStack`*
  - *`Integration`*
    - *`Host`* -- _Wymagany_ -- Adres brokera MQTT Serwera ChirpStack.
    - *`Port`* -- (_1883_) -- Port brokera MQTT Serwera ChirpStack.
    - *`ApplicationId`* -- Id aplikacji ChirpStack dla zaawansowanych wdrożeń.
    - *`ReconnectInterval`* -- (_5_) -- Czas (w sekundach) oczekiwania na.
      ponowną próbę połączenia do brokera w przypadku niepowodzenia.
    - *`ConnectTimeout`* -- (_5_) -- Limit czasu (w sekundach) łączenia do brokera. Po upłynięciu próba zostanie przerwana, i ponowiona po _ReconnectInterval_ s.
  - *`DeviceService`*
    - *`Host`* -- _Wymagany_ -- Adres IP lub domena, pod którą dostępne jest API
      Serwera ChirpStack.
    - *`ApiToken`* -- _Wymagany_ -- Token API służący do autoryzacji operacji na
      Tenancie ChirpStack. Można go uzyskać z CLI lub interfejsu webowego ChirpStack.
    - *`Port`* -- (_8080_) -- Port API Serwera ChirpStack.
    - *`Downlink`*
      - *`RetryCount`* -- (_3_) -- Liczba ponownych prób wysłania niepotwierdzonej
        wiadomości downlink.
- *`JwtSettings`* -- Wartości z pliku `appsettings.Development.example.json` są
  gotowe do użycia w omawianym środowisku.
  - *`Key`* -- _Wymagany_ -- Klucz tajny o długości co najmniej 256 bitów. W
    środowisku deweloperskim wczytywany z appsettings, na produkcji zostanie
    zastąpiony bezpieczniejszym rozwiązaniem.
  - *`Issuer`* -- _Wymagany_ -- Wystawca tokenu JWT (claim `iss` z RFC 7519).
  - *`Audience`* -- _Wymagany_ -- Odbiorcy, dla których przeznaczony jest token JWT
    (claim `aud` z RFC 7519).
  - *`ExpiryMinutes`* -- _Wymagany_ -- Czas ważności tokenu (w minutach). Ze względów
    bezpieczeństwa powinien być krótki.

// Add bibliography and create Bibiliography section

#pagebreak()
#bibliography("bibliography.bib")
